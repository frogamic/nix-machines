{ config, lib, pkgs, ... }:

let
	inherit (lib) mkIf mkEnableOption;
	cfg = config.mine.android;
in

{
	options.mine.android = {
		enable = mkEnableOption "useful android utilities";
	};

	config = mkIf cfg.enable {
		users.users.me.extraGroups = [ "adbusers" ];

		environment.systemPackages = with pkgs; [
			droidcam
			android-file-transfer
			android-tools
			scrcpy

			(myPkgs.mkAdbApp {
				bin="adbscreen";
				extraOptions = [
					"--max-size=1440"
					"--max-fps=15"
					"--keyboard=uhid"
					"--video-codec=h264"
					"--video-bit-rate=2M"
					"--turn-screen-off"
					"--stay-awake"
				];
			})
			(pkgs.writeShellScriptBin "adbshot" ''
				FILENAME="$(date --iso-8601=seconds).png"
				adb shell screencap -p > "$FILENAME" && \
				${pkgs.file}/bin/file "$FILENAME"
			'')
		];

		impermanence.persistence.user.directories = [
			".android"
		];
	};
}

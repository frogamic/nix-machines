{ config, pkgs, ... }: {
	users.users.me.extraGroups = [ "adbusers" ];

	environment.systemPackages = with pkgs; [
		droidcam
		android-file-transfer
		android-tools
		scrcpy

		(mylib.mkAdbApp {
			bin = "fgo";
			name = "com.aniplex.fategrandorder.en";
			title = "Fate/Grand Order";
		})
		(mylib.mkAdbApp {
			bin = "arknights";
			name = "com.YoStarEN.Arknights";
			crop = "1080:2140:0:100";
			title = "Arknights";
		})
		(mylib.mkAdbApp {
			bin="adbscreen";
			extraOptions = [
				"--max-size=1440"
				"--max-fps=15"
				"--keyboard=uhid"
				"--video-codec=h264"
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
}

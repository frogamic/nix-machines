{ cfg, lib, ... }:
{
	options.enable = lib.mkEnableOption "fingerprint reader support";

	config = lib.mkIf cfg.enable {
		services.fprintd.enable = true;
		security = {
			pam.services.login.fprintAuth = true;
			polkit.extraConfig = ''
				polkit.addRule(function (action, subject) {
					if (action.id == "net.reactivated.fprint.device.enroll") {
						return subject.user == "root" ? polkit.Result.YES : polkit.Result.NO
					}
				})
			'';
		};
		mine.impermanence.persistence.directories = [
			"/var/lib/fprint"
		];
	};
}

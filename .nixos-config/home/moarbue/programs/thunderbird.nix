{ ... }:

{
  programs.thunderbird = {
    enable = true;
    profiles.default = {
      isDefault = true;
      settings = {
        "datareporting.healthreport.uploadEnabled" = false;
        "toolkit.telemetry.enabled" = false;
        "app.update.auto" = false;
      };
    };
  };

  accounts.email.accounts.ktbase = {
    primary = true;
    realName = "Thomas Kaufmann";
    address = "thomas.kaufmann@ktbase.eu";
    userName = "thomas.kaufmann@ktbase.eu";

    imap = {
      host = "mail.infomaniak.com";
      port = 993; # SSL/TLS
    };

    smtp = {
      host = "mail.infomaniak.com";
      port = 587;
      tls.useStartTls = true; # STARTTLS instead of implicit SSL/TLS
    };

    thunderbird.enable = true;
  };
}

Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34383.1798721606772337942
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Kl7jBb0m;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so13422185eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721606; x=1799326406; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WuDW+WyNBKKYQoznxwOW36HK2B/n4qJcHUWiY7/YqQM=;
        b=Kl7jBb0mEmACpov14K1X5MWnOSxxV2ovcE2r2FCO7uQsoKa5r1jZorDc9FSxc5T3hu
         QL6TR5JFXqPqHuSEl7MFcjTURFclEBR57Qo4dVw2pxwur6IT/ardT4ySaX+stsUlt6J4
         4MJWGZSHP9nrK3Ba06yA7FL4KB6vIq7Gb2xb8qsZ1m9SKaD/H938h3bYB1ZE4jwfiVSI
         Idk9CXsxaGk7kRw5DHmil+0jDBnC3etNCf02AJSPHrs8UQJ+Dt4KS4IqUSTeTP9/vsfR
         3uUilLJ+dzvmVdLaRJpt7jb/tRs6VWqLqfjEXoyjhfcsa9eRJzpLIjDhjWEP1MvJmTA0
         0x5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721606; x=1799326406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WuDW+WyNBKKYQoznxwOW36HK2B/n4qJcHUWiY7/YqQM=;
        b=jqiMHbw/G8207Evmx3h7sbEDH2qxqKQwH/JhET6V1Pgs7EOWGGulnKtut6+DWA7qQv
         7TqmpwM5la2V1aAoih1IC0YiMTNdhxsvYwZCpkqSkVKp94F/GvYTshUI4EgIKVqI47Bm
         FqkkuGnm/gaMjWI3V32UaXJNPPe6fpija/TQ57x1LpZe4726ZCztTwm4UkeroptN/7my
         kg9l7bXKNE0vX1y1AGH5fbWiHGlitYvyWmcynC+By2fY2lt6/wElx1aSmnTU0xz91RoP
         CPYVXV0sw4pCNGfCW7KAXHTXXZ1mq88GNle0V+2XNZIs9+LcLBvJXTTPXtyfjJJUp4qe
         ngYg==
X-Gm-Message-State: AB4q+uF5yddGKJftp4dx5BAat4xoLLBHOp6vEUGY3EI7XPAotPO3cXkd
	DGn/YJ7g+g/UktKA70yCTutY55u+Fqpl/RVYfTezVY3QBsNYLNkW1VlDeChNcmUG0CA=
X-Gm-Gg: AZFdTZdPTssMrxwRrbZU/DVde0ZAV/OO7phesBknWdSv9tXTFXnUUF5LR6E1IePO4Fv
	O2r1+U/t1hv1PVVJhgmYvb1FScBDBeNbP/mvsx0MnW3xrQjgJ3grz0m3tYdsALuCLMHXqRzdlGl
	S9JMpT+bHiRISeJC0cm6QkYoHK6E3t1n+Fb//C09KaFx2r9b9iBombUsKYUjiv+47LrHZWftcWd
	rVud7cmYcqxGZLkkPsphO2caRGrTy/4EZyYHbUYR4Iuh3eYoMnX4eHAluSaapCdiz4vJsNnUgMA
	a1C/d643RDQ5dsEWlZTs29IZV+AesyUFdUfAjCxElxU6+B3TK5f99MdghrvorhmmbxLK6WWPpGj
	DRkpfyenyWCgBtRfDgj06cswymRQk7bF467Jel2d1gBjAv/Jvm6kKSinltOyrI9Rtiru8dbTTpi
	ylsHAyvaHB+99ah//+ToQVFv0/uy1GweJYyHCSk1rJDmwo/MZtJWc702uaTNAx3r2xEPV84XX+J
	OFseucU+lAWyy0QceGH9pc9fEUENGzWDaF/L6QO8IWa+YO/WS9wSupVW0FKB3X1FDLoT2eEGl17
	lErtOdwpV3jOI3lBpK9br95WTq9tMiXNrhArFii0W6zRdRDuaw5w8/tEebBSCPgvpjR2D2Qdgi1
	6tvo99y0fYuOPF9WHys6rITQstdYtN2RJsgbE45QHASVnvLHlWoPAwbx/w3biiOB5cb5RoMPkNw
	penpJqToDpWKg2MCDxjlZdQVDNC4772yQ2tjhJKYmEfLQBzVNFCNyVcgFQu02XKyYNYCKBXmo/7
	MXvhv2fw4Eqy4PZIb73GDGovQBErL8UNK1bNKxpmFlUdl00j46f+3OcALuMRT3RPwj4eJcYTR4E
	d5O3J9ihOWTlEM2uNHs++xRl2w==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr44390784eec.7.1798721605997;
        Thu, 31 Dec 2026 04:53:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 00/11] Upgrades, including freeipmi 1.7.1
Date: Thu, 31 Dec 2026 04:53:13 -0800
Message-ID: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135209
Content-Type: text/plain; charset="utf-8"

Point releases, and two upgrades with incompatible changes:

- freeipmi 1.7.1 changes the soname of libfreeipmi and removes options
  and config file paths that were deprecated for a long time.
- simpleiot 0.39.0 stores samples by their shape by default, instead of
  every one.

7zip 26.07 fixes vulnerabilities in the archive decoders.

The inotify-tools patch goes on top of "inotify-tools: Upgrade 4.26.330 ->
4.26.334", which is on the list already.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl.
The inotify-tools ptest passes on qemux86-64 and qemuarm64 with both.

Khem Raj (11):
  7zip: Upgrade 26.06 -> 26.07
  exiftool: Upgrade 13.71 -> 13.72
  fastfetch: Upgrade 2.73.1 -> 2.74.0
  inotify-tools: Upgrade 4.26.334 -> 4.26.346
  libpaper: Upgrade 2.3.0 -> 2.3.1
  parallel: Upgrade 20261122 -> 20261222
  pcsc-lite: Upgrade 2.5.5 -> 2.5.6
  tmux: Upgrade 3.8a -> 3.8b
  tree-sitter-yaml: Upgrade 0.7.2 -> 0.8.0
  simpleiot: Upgrade 0.38.2 -> 0.39.0
  freeipmi: Upgrade 1.6.20 -> 1.7.1

 .../perl/{exiftool_13.71.bb => exiftool_13.72.bb}      |  2 +-
 ...-sitter-yaml_0.7.2.bb => tree-sitter-yaml_0.8.0.bb} |  3 ++-
 .../7zip/{7zip_26.06.bb => 7zip_26.07.bb}              |  4 ++--
 .../{parallel_20261122.bb => parallel_20261222.bb}     |  2 +-
 .../recipes-extended/simpleiot/simpleiot-go-mods.inc   |  1 +
 .../recipes-extended/simpleiot/simpleiot-licenses.inc  |  1 +
 .../{simpleiot_0.38.2.bb => simpleiot_0.39.0.bb}       |  2 +-
 .../tmux/{tmux_3.8a.bb => tmux_3.8b.bb}                |  2 +-
 .../{fastfetch_2.73.1.bb => fastfetch_2.74.0.bb}       |  2 +-
 .../freeipmi/{freeipmi_1.6.20.bb => freeipmi_1.7.1.bb} |  2 +-
 ...ify-tools_4.26.334.bb => inotify-tools_4.26.346.bb} |  2 +-
 .../libpaper/{libpaper_2.3.0.bb => libpaper_2.3.1.bb}  |  2 +-
 .../{pcsc-lite_2.5.5.bb => pcsc-lite_2.5.6.bb}         | 10 ++--------
 13 files changed, 16 insertions(+), 19 deletions(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.71.bb => exiftool_13.72.bb} (95%)
 rename meta-oe/recipes-devtools/tree-sitter/{tree-sitter-yaml_0.7.2.bb => tree-sitter-yaml_0.8.0.bb} (68%)
 rename meta-oe/recipes-extended/7zip/{7zip_26.06.bb => 7zip_26.07.bb} (95%)
 rename meta-oe/recipes-extended/parallel/{parallel_20261122.bb => parallel_20261222.bb} (94%)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.38.2.bb => simpleiot_0.39.0.bb} (98%)
 rename meta-oe/recipes-extended/tmux/{tmux_3.8a.bb => tmux_3.8b.bb} (90%)
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.73.1.bb => fastfetch_2.74.0.bb} (98%)
 rename meta-oe/recipes-support/freeipmi/{freeipmi_1.6.20.bb => freeipmi_1.7.1.bb} (94%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.334.bb => inotify-tools_4.26.346.bb} (94%)
 rename meta-oe/recipes-support/libpaper/{libpaper_2.3.0.bb => libpaper_2.3.1.bb} (81%)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.5.bb => pcsc-lite_2.5.6.bb} (84%)


Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36366.1796056389000243764
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:33:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=d/TtrbM3;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso17449646c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056388; x=1796661188; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qBW0qdYoainKDwlLepaE+kCC4ZUDL31/kz8/70xo4k=;
        b=d/TtrbM3XwOAy3rgaFC2gG0s4Q2tMSQBTH9XTZyJ6FtgaiwlP7wVCCUf0LM3Zk6Gh8
         YNdnIHKs+VZTRVTS+0igq+OF2hwArfJePHfSJxSBw/QK2wLH/Ijsf1Q9bTOoYcYDgkLp
         zf76OUQBFlFksh8oQd19o4LrHETMA6kUUt7E5E8O7ToVFtEnquyRVgK6lD9fGe6j0puV
         WbZj4KgnDSb6HUHMajruugrCHC3ga2DIrzVluXSeLcFh/7JzpbSQj6eaRW+pBYtdS3yw
         sr2pP9T65fZZ31cCoTHcmj1qDkJNTOA6bZ8YiDC0DxNlZTJ/zykeQdFrNJOzZEa/ac9V
         9FPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056388; x=1796661188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qBW0qdYoainKDwlLepaE+kCC4ZUDL31/kz8/70xo4k=;
        b=eNPor1jmtP4S9vBrcl0yox0NmSdqN54asOQF2cD0MhfojHbV31Xca8Ai9Y/rbE7dsP
         xaUJuyga7qrRInKur+UWN9+64bDn/UBtYV5fT+JOMoaIsbOPVzNTII9BNP/AhVdGPoG3
         d8d7xcvqrQ9HpFyBbkoAEpUV/2745I1taqnue9TWh80KfH1cttwdw008QNWUW4HjV5wa
         1L5qMZW0yHYCPr7L3sL9jpIdneNgODBcL+5lnEpDRTxY5ovkW1lTBIKMAucqsgnU950R
         MkLr1MqqRVjEKZ82JwnACQJOlWOMQH8bQ47unFVY+iu30OtiJPwpL7bpAEdGeyqvf4En
         Jp4w==
X-Gm-Message-State: APuU4Z+TREtdIqpL5hzsJyXX9whTL4jkiDOyEFQc3aXYwBpz9zkzGQGj
	uQl0D0zp1gRSZ8eknPb+LhLorzPo1vrOhbqDxdPQSXS64HHqVmOWFNtkGN9NNIAQ
X-Gm-Gg: AZFdTZd/iaJigIg3XbERr0poLELu0+WXYpqhQbEB/p0LUM3w9klg1QYRuOY2Z59DdPm
	dZqThXbUrqWW0ASvnmN0pnQwV4vmkal6aBdR263vmuRpT9CIw2CIx+nioEW3OPoFi4EKG8gvH0U
	gFWkbvMqGzI748XCfSOGVN6YN0nfikd5UlMyNTPNKyyZ2VZ7SyH5VKhmkFwISDQBR3ev5y3lVhq
	2UzS2WyDu87iKZxg5CueDJe5gXH0PumlE4QMofoO6JXMbgJ9+6ynK4pGN6qfjD3TEyaxM6A6uNq
	opWN35p5OJNBo1Ar9fTlL5nAaGmYyvSlk/awmLU8hIk802RGlvmXF9O6tOOHq00PvKQr9Z/Xzmo
	vZJVRPG0AJQy8OHqPdSv/Of5gdvIMlO/2mnFxYvS9PXbppMJLuieM/7U0FMmDqSisC6Sd8Q+g7Q
	ui/8NPZV04f4w/WZIcRH18uHR07gnmW17+jqxfGlH3HsQmaIf0Rq8OROVJhPHgqCcT9diSzWlxE
	yUel1ew1mSu8B7grw6ImBeUG+qB1EwoHxp9tyX1beNQSXRlvALCeGpOWOlm0cSVnkEGKg9gmrzh
	7NNUZBqPzZE2xU2iWXOdgZ6L5bKHoOWYV1s31/g3g8NxBXf/dIaVwMOiDs+5YTD3YH+w0+vNsZV
	YS6aQLyLkYKtZ8W0sFAUbB7Mthpoo53CCYzShiJwHeomfA+Sdbli60bUNcC7PglEzIAQqzsZ6N/
	r+mZDd50daqW/exVaSWL8daESD++WsvHj1Zk+uybGYcZdBU6UhbvebxowiT9rtJ3XW4ikDUGzG4
	xBxAi2lnkeeJwaMzSyeIfCrPbLZnbBVd6FE+BEUXISaYaQYIECksZ/+DXF66O0wxJP7qtY2sZZ9
	5+eO
X-Received: by 2002:a05:701b:2616:b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5568e0a27mr29625263c88.19.1796056388166;
        Mon, 30 Nov 2026 08:33:08 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm73850769c88.0.2026.11.30.08.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 4/4] webmin: Upgrade 2.670 -> 2.680
Date: Mon, 30 Nov 2026 08:33:01 -0800
Message-ID: <20261130163301.1629894-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
References: <20261130163301.1629894-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133574
Content-Type: text/plain; charset="utf-8"

- TLS for fast RPC calls and file transfers on SSL servers (remote peers
  must be upgraded first).
- New SQLite database browser and editor.
- Terminal color schemes and per-user terminal preferences.
- NTFS3 mount support, protection against recursive symlink loops and
  automatic OpenRC detection.
- New UI library widgets, Framed Theme and File Manager updates, and SVG
  module icons.

Refresh disable-version-check.patch: the OS version refresh block was
reworked and also tracks the full OS version now.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../webmin/files/disable-version-check.patch  | 19 +++++++++++--------
 .../{webmin_2.670.bb =3D> webmin_2.680.bb}      |  2 +-
 2 files changed, 12 insertions(+), 9 deletions(-)
 rename meta-webserver/recipes-webadmin/webmin/{webmin_2.670.bb =3D> webmin=
_2.680.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/webmin/files/disable-version-c=
heck.patch b/meta-webserver/recipes-webadmin/webmin/files/disable-version-c=
heck.patch
index 3122786bdf..a427eefae9 100644
--- a/meta-webserver/recipes-webadmin/webmin/files/disable-version-check.pa=
tch
+++ b/meta-webserver/recipes-webadmin/webmin/files/disable-version-check.pa=
tch
@@ -9,34 +9,37 @@ Signed-off-by: Paul Eggleton <paul.eggleton@linux.intel.c=
om>
=20
 --- a/webmin/webmin-lib.pl
 +++ b/webmin/webmin-lib.pl
-@@ -1234,52 +1234,6 @@ my %miniserv;
+@@ -1464,55 +1464,6 @@
  &get_miniserv_config(\%miniserv);
  &load_theme_library();	# So that UI functions work
=20=20
--# Need OS upgrade, but only once per day or if the system was rebooted
+-# Refresh OS details daily, after a reboot, or when the full version is m=
issing
 -my $now =3D time();
 -my $uptime =3D &get_system_uptime();
 -if (&foreign_available("webmin")) {
 -	my %realos;
 -	my @st =3D stat($realos_cache_file);
--	if (!@st || $now - $st[9] > 24*60*60 ||
+-	&read_file($realos_cache_file, \%realos);
+-	if (!@st || !$realos{'real_os_version_full'} ||
+-	    $now - $st[9] > 24*60*60 ||
 -	    $uptime && $now - $st[9] > $uptime) {
 -		%realos =3D &detect_operating_system(undef, 1);
 -		&write_file($realos_cache_file, \%realos);
 -		}
--	else {
--		&read_file($realos_cache_file, \%realos);
--		}
 -	my $new_real =3D $realos{'real_os_version'};
 -	my $old_real =3D $gconfig{'real_os_version'};
 -	$new_real =3D~ s/\.\d+$//;
 -	$old_real =3D~ s/\.\d+$//;
 -	if ($realos{'real_os_type'} eq $gconfig{'real_os_type'} &&
 -	    $new_real eq $old_real &&
--	    $realos{'real_os_version'} ne $gconfig{'real_os_version'}) {
--		# Only the minor OS version has changed, just silently update it
+-	    ($realos{'real_os_version'} ne $gconfig{'real_os_version'} ||
+-	     $realos{'real_os_version_full'} &&
+-	     $realos{'real_os_version_full'} ne $gconfig{'real_os_version_full'}=
)) {
+-		# Save minor and display version changes without an OS upgrade prompt
 -		&lock_file("$config_directory/config");
 -		$gconfig{'real_os_version'} =3D $realos{'real_os_version'};
+-		$gconfig{'real_os_version_full'} =3D $realos{'real_os_version_full'} ||
+-						 $realos{'real_os_version'};
 -		$gconfig{'os_version'} =3D $realos{'os_version'};
 -		&write_file("$config_directory/config", \%gconfig);
 -		&unlock_file("$config_directory/config");
diff --git a/meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb b/meta-=
webserver/recipes-webadmin/webmin/webmin_2.680.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb
rename to meta-webserver/recipes-webadmin/webmin/webmin_2.680.bb
index c6647c310f..0107edf55a 100644
--- a/meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb
+++ b/meta-webserver/recipes-webadmin/webmin/webmin_2.680.bb
@@ -18,7 +18,7 @@ SRC_URI =3D "${SOURCEFORGE_MIRROR}/webadmin/webmin-${PV}.=
tar.gz \
            file://mysql-config-fix.patch \
            file://webmin.service \
             "
-SRC_URI[sha256sum] =3D "617af07a890bea18a83dca5c9d7168de1ad4d5f3076d8a1df3=
475f123748dc21"
+SRC_URI[sha256sum] =3D "9a6bed457f73993c05306646faf3fc01809082696fa3d040e2=
96e96bbc2c8a7e"
 UPSTREAM_CHECK_URI =3D "https://sourceforge.net/projects/webadmin/files/we=
bmin/"
 UPSTREAM_CHECK_REGEX =3D "webmin/(?P<pver>\d+(\.\d+)+)/"
=20

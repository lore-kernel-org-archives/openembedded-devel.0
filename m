Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36127.1796056322279991670
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JmWuHbgJ;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3146950c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056322; x=1796661122; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMZuzk0mD7zFkncyhnErDbtXx822kgrEgzlrdiA3ikU=;
        b=JmWuHbgJfrQ5Pz9kmThEpiDaP61hJ9gzXIHpupbO5lq9Jh1wgEvGDNwmFfT5MO4v5T
         +/wC2VydvOrqRQ+2fUqNw9ClBBG0Z90l9SmXD0+4wrfYkuJ8Kn5izrM3yArJ3GY3t3gK
         6bn/zbp6DxAyGxYWJVnRDpf3aTEYT7S+sQ/WTTKU9cB9xKbVIZbPsw+JBURX3Qire7do
         jqHCQhDJt2MpA7vka8rBpthLMTxgACgJAneivNBHVs8kdAVl7lNucZQXZR/9JP4ygKqQ
         dOO9XgNSX78ZtCzNyE0OOyslpkKmJd9yK1djxjiQYVzxq5yIr2XQCrIQWJXrMUz5Qm3B
         uvmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056322; x=1796661122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AMZuzk0mD7zFkncyhnErDbtXx822kgrEgzlrdiA3ikU=;
        b=GbfnorN/YuyKV3cINUI1Y23TnIDjPATQMFSEl+vunrGE2/Tj+VBDhv8Vt8yAYFLLE4
         ryQOqTEIUEyGrvsrU0O7yHSU04ixg6cZOiJJTjLgP/B2UxDGeN6EkbA4gsj9Dgi2EuUX
         KbKm4Jh+KsnzsL3X8F7GeXbMZKofREf4Gw8a+Z0tPAAZmYOJaXbqptNaltalmMWKEdbo
         0+2vW5xLDzi7SqFSNySrTSFCYuOejiO2m6o7PtOdkuCADHvqDve4If0bRohw/62ww72b
         +N5d8+PAQq0N05QQbph6mJ2DJuScYq2EjckZYDYGT3HIJIZie1ub9FEL1ABM9AOvOVS+
         Gogg==
X-Gm-Message-State: APuU4Z/FQTW+FYm3fDyGQaidBkuKV3pA0OhVU6p4ZLCBgVAY4MQaXcZa
	6dmiHIsX91bnMNkGv0X/yqo8skL9uvzUhP1owDDhf9Gju+dH3qrw3QYwznCU7Jhp
X-Gm-Gg: AZFdTZcyHj5AZ0SUs+9streB8ccNuNrSZeTdzYYAN6Off84qXcUoMx7JIk/2UcaAFco
	5UnJKA9omX348elg9njs0Sr/s/+3L61WEVEySJ67L/muGo4vIXu4WWQAFnHC+IxoGyvzL+T+2H7
	7fryOOzOjcOILqOsyNmWjli6Wf29SE6jd8uDrMnDQFtOC0HxC/dDPvDcGCs7yEf6o7jaVy9C0Zl
	O6H+x87ZWnwCqLFB+2S/Y2VTONGTXn7ZkFHyMuCeGbY8eG044gE5xZWIYfrR2Ijubs0Jp9VnTI6
	0sos3kDAr3Q0b74gZIg9HS7/vF6jM73J0b+WeZp85Kk7wemx7h2Vo+M+XU+2NYli9EOfbtNPP46
	gNog6/O6/GyGX9h5goqaECeOrbEFo+q08MzHDb+Y90/sJ9G3dTrvEU0EP1ZjVxuI+0AoYH6FLnb
	r1EYnMy//HykUARopJaPXUlMFueeZ7VLaGyBNbetr9gsckQsU5MNe6NPAfrzmPyLiywOPmHolQq
	FlVP9Ln+llyBF81HsLCFQQkAnypV9eV/OH9+r/+Wcnu//kV70lDoDBHw81P+boLjqs8gm8oMxX+
	QtJQmMQAb3FvmPOuNGuSee9WB/xfQh4yhUiTrYqxitlriSq3kfDc+tEsGJ4t0QDLm5HfyzSaaFj
	jLW/QQ7xYZByvg9RoVt7qjhEUWHRHhJGrctMF2qFZX69rj6pBC0lGynNR0rZqK302claVZlWqAk
	/p1jtsx84Pkh9uXBI7QY190N48GBGNc1CJ/RyEN9rPv6obBNBRS3dQPLb+YpDeE6jZA9q+8pasY
	k9sqJbxXjqWHFhv/TEeSIu1HAr6hffZqqk8vs0WhVt0YhDqLTHiVy/f4OWKVTCyfFbzOQz3pfkt
	rxtrhB8xnngzfH0RTVjZPN/waQ==
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32672244c88.40.1796056321527;
        Mon, 30 Nov 2026 08:32:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 05/15] drbd-utils: upgrade 9.36.0 -> 9.36.1
Date: Mon, 30 Nov 2026 08:31:41 -0800
Message-ID: <20261130163151.1629071-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133545
Content-Type: text/plain; charset="utf-8"

drbdmeta opens the device read-only for commands that only read it.

The release is tagged on the 9.36.x branch, so fetch from that branch
instead of master. drbd-headers is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../drbd/{drbd-utils_9.36.0.bb =3D> drbd-utils_9.36.1.bb}       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-support/drbd/{drbd-utils_9.36.0.bb =3D> drb=
d-utils_9.36.1.bb} (97%)

diff --git a/meta-networking/recipes-support/drbd/drbd-utils_9.36.0.bb b/me=
ta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
similarity index 97%
rename from meta-networking/recipes-support/drbd/drbd-utils_9.36.0.bb
rename to meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
index 4fb147127d..c89f4c96ed 100644
--- a/meta-networking/recipes-support/drbd/drbd-utils_9.36.0.bb
+++ b/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
@@ -7,13 +7,13 @@ SECTION =3D "admin"
 LICENSE =3D "GPL-2.0-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D5574c6965ae5f583e55880e397fbb01=
8"
=20
-SRC_URI =3D "git://github.com/LINBIT/drbd-utils;name=3Ddrbd-utils;branch=
=3Dmaster;protocol=3Dhttps \
+SRC_URI =3D "git://github.com/LINBIT/drbd-utils;name=3Ddrbd-utils;branch=
=3D9.36.x;protocol=3Dhttps \
            git://github.com/LINBIT/drbd-headers;name=3Ddrbd-headers;destsu=
ffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/drbd-headers;branch=3Dmaster;protocol=
=3Dhttps \
            file://0001-drbdmon-add-LDFLAGS-when-linking.patch \
            ${@bb.utils.contains('DISTRO_FEATURES','usrmerge','file://0001-=
drbd-utils-support-usrmerge.patch','',d)} \
            file://0001-fix-the-hardcoded-legacy-helper-path.patch \
            "
-SRCREV_drbd-utils =3D "e25b7d4d17e53811c6fd57f3ae7add0b9028cced"
+SRCREV_drbd-utils =3D "1089386bd64e03d7ea16b4040b5cf8b08d7680f3"
 SRCREV_drbd-headers =3D "4e1c1486d274c28878f1d2e98b6f9983f27fe9ca"
=20
 SRCREV_FORMAT =3D "drbd-utils_drbd-headers"

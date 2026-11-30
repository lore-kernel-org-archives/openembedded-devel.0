Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36361.1796056376926998819
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kuHI3/oC;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b3b4944a0eso7863496c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056376; x=1796661176; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=os0HoyxjIOcykeHDiVv9Y3WpnBsM2GkQBKxWa/0HyvQ=;
        b=kuHI3/oCBt8YTsP3Y+ErCnhK8IFCaO4cxkD9cyMfRx6phsY3Ozt//1rhkezM0UXJBm
         SpgkuKgRtdSN6OlY1pHGKioNtnVg8Y4x2Nj9MWQCBBAijOEj5DJhSWE/xphig9or9zJ4
         2J4S+tfTmDmP8Z3dtxxSRsvUamWA/3nUoMG/HmTcm6TuzddDdki+i3FK5f1UPDfitEQP
         5Mo82Z/w8vcfurnAZ5KBdEt9Jfzi5Y+p17sPQRZgdQxhXbsS2o4ZViPcAy72RqkSKPdd
         gExSobBU361M1A0jz6Rf03tzmr3GoqwbK/jF7ardBHrQwnktDCJC+dT2tkyk3C/QhXbv
         x6AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056376; x=1796661176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=os0HoyxjIOcykeHDiVv9Y3WpnBsM2GkQBKxWa/0HyvQ=;
        b=S0YYWVSP0FVo++8rB7kvZCJLsrAm/W57K75+9cgsVRd+BJGuMbyEiajcy42IBVR2TY
         Lpu8TQZxB8Dq7QnnJaXEnc3LPUTMZkJBw9QKLUN6K312O/hUNs15grGBGoPpq21bRiv0
         Z6bk9PotEWiAxeTvo6YrB4+1hokgd878yY9X1MdMztDb50S8RMCLsZjAiZHEyPxd86/6
         h6XrAvHfNmE+2c8awhbwaSExVVg9ymz5Yw+hT7+1n5AeJ9LRpK4uEi2WRVwuB681Fx8p
         wBlcGI53YEckSGzzneNa3SBKwmIVwd3lbbLCVl1lp62tEB8hprZEYWseDBWwO9XwdSZb
         bniw==
X-Gm-Message-State: APuU4Z852TZVXhglxkD/dOFBlOyui87hNbNf5megqV+Iqcfslb4NP1l4
	oDhDBeqiXPZm+TzoCPNsK9MnRwaWKOeZT27AA8avgcbvJhR6x1J8gRYzbfyy6cfQ
X-Gm-Gg: AZFdTZdR3AvqT/e5LMmZvrX1qujwPa4zXUwyMLSbB1BBE9kkcGt96nN7g4MmmW/ISX+
	fSTR73UGIu39a9sk27Q8M6fNS1jxp2WjhsiV4KQuTYm+r7kM5VAXckQl5eOSX/IitrGhtw+qonP
	6slEBYXSMukG401AqX9ChIZOXmPg9a8ylTl3lziGcGILFeqQzkg9W+W0rPqw8BQGfDdDuYWKodc
	buSutNBq+vl+PiR2iScHa/TdwD5JBr0hrwY25abuQ2snVdH14cWNid622YIh9xgR4VO7d7WMrfP
	3gR+YU67aErw6j18Fv5LURdY2zIQOGDjdu/dggWV3+0ppM6IEDPbWVAZPTxdI+1n+db3p/f+bDH
	kGyIpsk1oypb4/1OEhS17YqJp+PYn6n6+tqzrRZ2DOX+d5764mpVYO+1qJ/SPkYfZ2TMvfM3rx6
	ySyuSsepaVHCC9JeyLzeAK34Eu7FPybomj2xvTULE0vZEYXHwNpiBaA389SiMqOjbIgnmYorM71
	XY+ICoqIYNgsPDuc/X5x0nu3i+6P6asNSh1fIklFtXaRMt0QD19+mSTsbkPhZjAPP81QBzOlhes
	Ur7XEaL7Qpq16Dw/esGiV4yQizVWzYyuLW6R0mNYR1cc+lxCTvxUgYED5seeGsRm9PpMOu4qHY/
	BGEfB7/qSrBZGYaxVyUExMq7ew+9VtdKDQTLmWLgOdkfLOoUhir7QK4svFcVgaZmloCB9BIzNKn
	Pb8+2X5iJ14gw9yc6M0p1ymd2NW0/kBI6WP0zxmAd0OLlhkWrGGCk3u8TorxlAxS5zz1Nsy65wF
	tF7GYppiAAN7oekb2ejW9uReYwkjQXUkksYCW+PqHUG0CLohAo6Q0CHjcam9WXJi15O3B5MxJTw
	4bcl
X-Received: by 2002:a05:701b:4648:b0:149:1feb:6da4 with SMTP id a92af1059eb24-1b5568f12a5mr29722055c88.32.1796056376052;
        Mon, 30 Nov 2026 08:32:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm43677770eec.2.2026.11.30.08.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-perl][PATCH] adduser: upgrade 3.159 -> 3.160
Date: Mon, 30 Nov 2026 08:32:53 -0800
Message-ID: <20261130163253.1629757-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:33:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133569
Content-Type: text/plain; charset="utf-8"

- Do not hand out the same ID twice, and keep separate counters for UIDs
  and GIDs; new REUSE_IDS and ID_COUNTER_INIT options are documented.
- Man page and translation updates (Portuguese, Romanian, Dutch,
  Swedish).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-perl/adduser/{adduser_3.159.bb =3D> adduser_3.160.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/adduser/{adduser_3.159.bb =3D> adduser_3.160=
.bb} (96%)

diff --git a/meta-perl/recipes-perl/adduser/adduser_3.159.bb b/meta-perl/re=
cipes-perl/adduser/adduser_3.160.bb
similarity index 96%
rename from meta-perl/recipes-perl/adduser/adduser_3.159.bb
rename to meta-perl/recipes-perl/adduser/adduser_3.160.bb
index ab2a143bef..39e14a5468 100644
--- a/meta-perl/recipes-perl/adduser/adduser_3.159.bb
+++ b/meta-perl/recipes-perl/adduser/adduser_3.160.bb
@@ -11,7 +11,7 @@ SRC_URI =3D "https://launchpad.net/debian/+archive/primar=
y/+sourcefiles/adduser/${
            file://0001-adduser-set-default-shell-with-sbin-nologin.patch \
 "
=20
-SRC_URI[sha256sum] =3D "f732ec215661c4f1d36593493852d29fb5b17ebc4e7614730f=
ea47dab2a888cd"
+SRC_URI[sha256sum] =3D "389320b856d93f30037d476f4ad1c997b8f007c5627faed48f=
7976b4b9df5611"
=20
 UPSTREAM_CHECK_URI =3D "${DEBIAN_MIRROR}/main/a/adduser"
 UPSTREAM_CHECK_REGEX =3D "adduser_(?P<pver>\d+(\.\d+)+)"

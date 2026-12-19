Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10325.1797657085992921686
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=h22j+Uj9;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3472159c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657085; x=1798261885; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sg8cHnSXicFAhGe5BbBexX2EP44rzao4jzrv7Ifbx68=;
        b=h22j+Uj9VBf80SKSeqGth/49CHYtn2rfTHdjrNjpRgiMvC2JPAzBnVcGOob92KjHCe
         KLyGjGE5/F/F1216u+3wBAgN39NdQJKbHQZRzAQtY5DrTU2ch0NRVRFV0NLLVk2a93++
         TGfy09jSZlJNvhlhNuzsm+XaOxZzGNo39GWiv/xk1HMN7fFsBn8Ea+eeRp9JmYI+29cv
         9uaJD0BCoGv7SCDr1x54XbMFm3qXt+1zc+Ap4tue/SEKMBbGpOAjKMc4m0zBR/E3hCBi
         2cZB+rYxdlCPmAhQP4NRnmkyVCSzKDHVf70SWv74t26bUmeFtqPc2cT2jx62u0Wb9jBq
         VNIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657085; x=1798261885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sg8cHnSXicFAhGe5BbBexX2EP44rzao4jzrv7Ifbx68=;
        b=wFPKBlu0VN794ZaPHljuWtmQnVeauXlS0yEV3l4/9mfbEAA7i0cPs6B4Bl0DKdsJoR
         EwXc6BIblWM9qd85p9jc5q6ye2HHP6tUrTt+e310B/k2y+pvPm5zmOHHqQ8egBQbyoQi
         tiD+FZ2rshevCRtf46VfFmB4yiGJPMom5qEiOOvqK1M48fka4QRx6Yfi+G7IxySptdbq
         zCz6CbW4uWyyjbid7x/11BT8lF1+F6XzzlVDAaKFzzIO2Hzo5pLCuqhDFn/U6Df1gxKr
         BgVAfZfz0c1lxzHQKZ20EYzTips70QWOkft+eVnpsX2xdd/2r8qySW0NS5DxRUlZXC15
         Jzkg==
X-Gm-Message-State: AB4q+uHNrNen9BrKbBUVo3J5Gsj6oPDI/Hg0NYu+6ngY5XfuYM08KCyi
	u5sIOT5eMCbtfPnKI7AoROLXllMd7EXvvuTfh8bOoxoKTcqP9UeE+Igb3AikC10A/lE=
X-Gm-Gg: AZFdTZe/wpaA6/vOYshV50S5Yw88o+LGLErds6k3oZoa1IJO2HT+8F5hI9M1GqQmlmA
	Bagn8TqceCqvRm7ny8AhV0hn2aZGgiQWRLeOHY43N7myTQBg3kvaerNYOBYJSMuzVckhBDVauoX
	Vg5Qd3ei0uhJUFjU4K02qVzv4QOtLZ00nwdMLHECd3U7Hh1Pk30EUOxXdY1h9JepttkRFnP0GXQ
	AgXbKEXeuTU8Lw8ETvWqWJXn5rVs+exAKdwGzzkMEJjiXS3dWddrzFsiC6aUVBWEAgUnqG69Yuk
	v1+Ef+b3a+a1UevpNhNdmmp/dbVMfghOJQ9C2gCdb5qMmo7Bos7UrVpu6LG/gRqRjJ2+4Q7B8k9
	1w50RnKM6/10F3kHyUX6C/sNqDVYhzwJlfCE+4OZKEPS0I2gSHCW/De7rENYwZ/I+5VmWyiYIVd
	8EYSIEOaHFLxDWbcyfW13Gl6keoCOg6Angmbg845NhnfWQfomqSo/yMjrGyVqs/2wcTNk/FhUnV
	NNxWWV9pdX1E3uXS3OMyQsdqOSM9C8QZyzj2IK6Pva7izWxFu4DbuH7b+CTUeP41ypPKmzDO7Lf
	nYmTFleyzFocCLSBBW3UG4jJoSiGrn8TN3R0amgjkJM1B6Xbqmym/E20I9n5HU5V3JMCiz6W5dm
	IA+JqJ4aw9EHkivSvyTY6in+gXqMYdkhEPZW0uISudjXX4iYMabKVn3BCeMkwM5MIdA2eREC4Et
	9vNruPyiyywefD6bToCQs85Zaegj+5sHJUc6anMs5wLf8/qoT62XpLdNow71dsIbiYCj1LJ3KY7
	yiqTq4TYnYAwAOBtOX2Mi94y80zysBGO7LT6l+sxgplBuXbGczBI4dpFGdk1LnldCjgOZqqd5aO
	Y9ed3k3l5INFt8P5Gsnj7R2/rA==
X-Received: by 2002:a05:701a:cc5a:20b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1c150e6d1a9mr1017193c88.32.1797657085249;
        Fri, 18 Dec 2026 21:11:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 5/9] proftpd: Upgrade 1.3.9f -> 1.3.9g
Date: Fri, 18 Dec 2026 21:11:14 -0800
Message-ID: <20261219051118.75060-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134649
Content-Type: text/plain; charset="utf-8"

Security and bug fix release on the 1.3.9 branch:
- mod_sftp: NULL pointer dereference with a mismatched public key type,
  key exchange messages for a non-negotiated algorithm are rejected.
- mod_tls: several TLS SNI / session resumption / PSK vhost confusion
  fixes, stricter client certificate checks with OCSP (nonce, signal
  handling) and CRLs (future-dated CRLs), session ticket keys rotated
  on SIGHUP.
- FTP HOST commands can no longer avoid TimeoutLogin; mod_ifsession
  resets on a vhost change; <Limit OPTS> honored before login.
- AllowOverwrite off uses O_EXCL for uploads (issue #2541).

Fixes CVE-2026-145552, CVE-2026-145553, CVE-2026-145554,
CVE-2026-145555 and CVE-2026-149063.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../proftpd/{proftpd_1.3.9f.bb => proftpd_1.3.9g.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9f.bb => proftpd_1.3.9g.bb} (99%)

diff --git a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9g.bb
similarity index 99%
rename from meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
rename to meta-networking/recipes-daemons/proftpd/proftpd_1.3.9g.bb
index ce0d375fbf..74b6a9235f 100644
--- a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9f.bb
+++ b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9g.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://www.proftpd.org"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=fb0d1484d11915fa88a6a7702f1dc184"
 
-SRCREV = "d06d978448e2f58007873f30ac14ce74873b00ae"
+SRCREV = "d8176df984d2a6dbce8875bc4027de43b0ad2c39"
 BRANCH = "1.3.9"
 
 SRC_URI = "git://github.com/proftpd/proftpd.git;branch=${BRANCH};protocol=https;tag=v${PV} \

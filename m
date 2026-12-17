Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17966.1797503793181953923
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jYoRCJ6i;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a43c0b706so930774eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503793; x=1798108593; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEBfd64SufiwB8Zvwpr49zKSMJ9hg81DY0Yo3E9tgFs=;
        b=jYoRCJ6i6EJNi59JFGH4DSsK9z+U7J5iRT/inxTAvj8iiY2ZxWcaBk67uZGUV8621M
         RKjctruZSCkb03MA43pKTtFiOdvS0VT1k9jvdvejyeXApVFuUOYHYSou4z59KoG/VDro
         uHflbQzaK3eQjcwSp/1Wh8mcCm45UzeoVmvFqzudllF+fTbLv0jT3dxMlGoSkHPkxMYL
         zYmIJzszB9siCrDatEpXTCe0Q2qZMwF3JVNcjDRKrQ4zjBt3ZTE/vxQxllcJd/Fzdqk2
         jqzD2yWIUMYKLFEdhWFd7sEKp8+31xehYKzNFT4lCwWYnyrFeNRCSQFtn3yyp+TMZcMg
         yd9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503793; x=1798108593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEBfd64SufiwB8Zvwpr49zKSMJ9hg81DY0Yo3E9tgFs=;
        b=Gu/gmN5wKvDpCi89bDDmsp6Wy1VR69gmO2uu7I4Si0GjeCFJ5+pRGsQotdfu3tanbz
         uIJs2ZsSRhiBMjTIDwRbcUMaZwVmpsCXI875cht6c8xkA5jO1nnUnFgMJPHi2pr67EU3
         XiR/JcCCWYYt8TkChACbhlJyKzF1rQCijg7UPn+iKdWKc/Yj/o+R4K/ayZmtdu6hRjd9
         6k1A8Sg1Opb+95h2BTgXl+duTIpFBTyOTR9+5Pc3+mLin3OUDD23eoCcX7BIyjvDI8s4
         MDoDpYXnoaaGNpT6JaN1Er7krO51JxqtM1/628vW8lKaxti3K4mJDat1v1ukmZqQ/oVc
         Qh7w==
X-Gm-Message-State: AB4q+uEbu6g4OgU3GZYREKXnf8v8i/HO97XoRRCVGwCVd2S+nB8/YlPK
	5lmD0TvBP133jLDI9G5LCU0pzxUnKar4jhUgASrHwAsAYLdpxaQ3BsHbOyVq3so5wx4=
X-Gm-Gg: AZFdTZd8hqX6JsczAQTbdW6oSROqf62rFnyX90MsWor8f9p9puylxo5DctUblX5JEW3
	q+8Cx/mYe1eXLQM27sDBlc67o02vnV54pmsC6Mmte9TRi5/aEUc+bHhM9R3XDtDGUWyB4HrhSRv
	QJwm2pzA9xheqsM/cjxsu+wgo/kamkSK7HYzbzP29LsS3HPa33uJ8TIZZd3ZXWA6CCIa2MvVEl7
	6skiozzX4PDJwHjDDxzOaSnQqiR1cMaEOaQSFZ+WaYXjDB0i3YlvmCY7AnshrSwQlSd1R8D1Lft
	QrraEQeWSC7ZMfbxtZ6z+uF67XYabMEdBlDHwOlp5yqo+YoK5pOAvukYWrSojTmAuq7aXh4CMXe
	xRAy5EhxiXlEfQWx1ZgLY/Jh/NO5yR1IeXxX2iOWRViTksA9BbsDiVSa9Kv54/xR5GsbiU9aO4K
	/TIpQQU2vVajy0hciGRUmFV9cwGvagUTNPJFZvOIPZ0zurP5ofN0J+wgL1pLFbyOPMwCXzkmN6m
	ZvLAErSCX0RWdRm8jmDD4BJwBuz+XgLKIfGP7zdeUCMwhmmxzM15SVHZHob/eQi7UYMcgRKp02t
	0gntVGfBVSmHQTyXDEma4htjy+UFWaujjkRYdsiusgW/VEqyOIIXPMdhul2cuzjl5JSJi0I/4y4
	C4R9HRFY/eoQejt2dNPdcTiBjW9Eog4SDP9m1yQ2D/JN75/P2aNwxUREMaare85Rz2DAY7/vYMc
	xNXmHLwpAFZk3Dpi09OP3M+5ex3qYYvyvpKIME3C80ad5PjEnl2OISgXMf81pi8DD/l2zj8SsCw
	Vp9m7n20HsuJRa1v3r9vO3jLfCqMiIqdMEK/fBGTk1/XmHce2hORgXGC4R4bqNx92DqGfQDjaqk
	qd6CPJboI+G2yrhmoQiuGoEysE8Tpcw+zUVOHGdHObhFy38=
X-Received: by 2002:a05:7301:9c83:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38a725d1853mr1697757eec.17.1797503792485;
        Thu, 17 Dec 2026 02:36:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 18/30] python3-qrcode: Upgrade 8.2 -> 8.3
Date: Thu, 17 Dec 2026 02:35:58 -0800
Message-ID: <20261217103610.603544-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134584
Content-Type: text/plain; charset="utf-8"

- Requires Python 3.10 or later
- Mask evaluation follows ISO 18004, so the same data can give a
  different looking code
- SVG output drops the svg: prefix and the hardcoded id attribute
- Embedded images keep their aspect ratio; DataOverflowError is a
  ValueError
- New QRCode.get_ascii(), GappedCircleModuleDrawer and python -m qrcode
- The misspelled embeded_* arguments and old drawer imports now warn

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-qrcode_8.2.bb => python3-qrcode_8.3.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-qrcode_8.2.bb => python3-qrcode_8.3.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-qrcode_8.2.bb b/meta-python/recipes-devtools/python/python3-qrcode_8.3.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-qrcode_8.2.bb
rename to meta-python/recipes-devtools/python/python3-qrcode_8.3.bb
index 78532d9cec..80134cb8f5 100644
--- a/meta-python/recipes-devtools/python/python3-qrcode_8.2.bb
+++ b/meta-python/recipes-devtools/python/python3-qrcode_8.3.bb
@@ -3,7 +3,7 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=4b802d2a65df4626623c79757f486af9"
 
-SRC_URI[sha256sum] = "35c3f2a4172b33136ab9f6b3ef1c00260dd2f66f858f24d88418a015f446506c"
+SRC_URI[sha256sum] = "9af5188109df722bd6b629bc66753d863f4c14023f4bf6086720b4e0d0a15155"
 
 inherit pypi python_poetry_core
 

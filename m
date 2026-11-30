Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36335.1796056319612660774
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:31:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=B8zkZi7v;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso17446279c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056319; x=1796661119; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DniE8KTJqQLxCA0Emml18o06PZDsszi2QdI3wEnJN0=;
        b=B8zkZi7vgl30S3nIRPhDaLkYUomgTU5w0d77AFCsUoReYud9QbZu+lrrGE6fkTf7kY
         vc/nrauZV5ijThmA3sB8W3lwM4ynavdljiWU3AzOg5t6YFPkXNi/W/NT7PxrDBTAMxPG
         Pk9e7t9G3rPShOds+gjw39ldU2iGRbyXupu2Fw0Wbtdwcrp1h4oXHeVrQwldR7IoEKSS
         kJARmbSvLjYBIQGh5Fdgz6KzoWTUDcxtQMUZIFGyrh2OXfzi8pbOuD6LgvVd+KXHsE15
         r1lJDWvq3g4q22k7rknT4CO4VuZleKoylMM2Oca5He1Ww4hrSmy1AxNZQ2ctd7r8xWlx
         Da3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056319; x=1796661119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DniE8KTJqQLxCA0Emml18o06PZDsszi2QdI3wEnJN0=;
        b=UHtjkyYPukH+9dzcOIqS/WS3UAvWVkp4DRvKjJDkpxVPFoy5VtbgwMMWmCPW2kDv5j
         umU5PRRTeFBGDln9qiXqiGvFj5ku+vO/Ln+hzxzCf3f4Q/Me9ma8EB6ZIrMwG7bAAuAM
         4BlCOhu2HtEO5uZLPDYQKW2ZTKYI/HAYKyLnAT+lqQR+sSa9403Vllwj9jM6/7zA6InG
         sAvBK03+Ysy+A59SAL3ATnUjlY35Z2J0KH6c6AC3XhV0LAQ8L+V5WXnzF4aV6TzzIJuS
         4kvBrxfzpaxlFXwbGC9U9LjOjtnCUJOlDzbmUeimhaTmE5E9ag1S+IBnAdPSQMtJNuz4
         qv9Q==
X-Gm-Message-State: APuU4Z+ZI4qWKm/a5eIQf22bEtO+sjKBpUjUNEQKb85216TDlpatYwE1
	TEGdCm77R+USQL9FlaiCh9IMICouVB+I38f+krg5IUXLKh8uoHB4F1l6OxsHXRbp
X-Gm-Gg: AZFdTZfF1nj5Ctpge6SzJJUIuWnbtePfECPajR3NhZ6fAEC8v/kvRtTKu29DsHVudoc
	t3niShOqkkOrBaiKSNl8+hjbrXJny+eucRSzZAcoFRVEFoQZLJXt1IDAoSl2scZYZwXEnJ4DQxj
	ZgCaV3qJqeN9TTShZd/G/KGc6f04qATkbMX7ly0u7era6r6Kqorvz2+B/2y28hLTQ7d1h8s+rmD
	r/m2KMSnDB9hq5EJMnj4bVCWg/5lwFPiP0oupSYy78aqbVCfQSNNFmVnFCnSNyduCO+bzSDw5r2
	q1vx9jgEMU9x72rThjDCOZTqup5e0hYvx/1aw8KgQKESfJC5Xrm9AEBMsXleXIhVsOrPDTYhAld
	yqvJyRubGAqZBvoJscqdnixOnTN378pLCabNROuTsOMSa9WBOq8Lzc0y3cvnsm8/bugzeVxRHih
	CiIToZM5ParB8hENoKenvmcCcKkGrQXiXsxOmuSAiwlffNKrF/XUrU3x9QifoHJpH+lUlR8HvRt
	rhrchjXt/gkhITNWS9uZCeE2ecNNhotTbSlje7e74oOVANDgv+SktfKnuVM1RcZk4YJwDJvqz+p
	B0c2Orn8ime8DUqgd4RzFSbRVMzrBe9aOsXd2EsBqbw6Dp1bwEcPlykxP2uarvMi9HB4+lZUIv7
	LjvF0y5bkEkDo5W1FqicJHJ/pj5BxOXpUUWlgZygwQEPGVCawIB5WF17/sBhk839RwmxIC9YNNy
	pCXKE7Mb+GwPrPEHcWpevyanNi2DoWnNsO+aK77Ig49qtuP9nNTDCW6uQn3MpMq3efWgkw+GuUV
	cVhe2dU6jsBuThUMuQftMBTbuQHqxdXnmRrmUdkxgf3WFINN7CnGsNT/TLz6s0r8V21EDvrh3io
	oNrn
X-Received: by 2002:a05:7022:e80e:b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b55690bcf3mr39103513c88.32.1796056318707;
        Mon, 30 Nov 2026 08:31:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 03/15] libtevent: upgrade 0.17.3 -> 0.17.4
Date: Mon, 30 Nov 2026 08:31:39 -0800
Message-ID: <20261130163151.1629071-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133543
Content-Type: text/plain; charset="utf-8"

Fix a race in the threaded immediate wakeup: the wakeup is now written
while the event context mutex is held, so the main thread cannot free
the event context and have the wakeup fd number reused for another file
before the write. A test for it is added. The ABI is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libtevent/{libtevent_0.17.3.bb =3D> libtevent_0.17.4.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/libtevent/{libtevent_0.17.3.bb =3D>=
 libtevent_0.17.4.bb} (96%)

diff --git a/meta-networking/recipes-support/libtevent/libtevent_0.17.3.bb =
b/meta-networking/recipes-support/libtevent/libtevent_0.17.4.bb
similarity index 96%
rename from meta-networking/recipes-support/libtevent/libtevent_0.17.3.bb
rename to meta-networking/recipes-support/libtevent/libtevent_0.17.4.bb
index ef00b3cc6f..3ee27b73e6 100644
--- a/meta-networking/recipes-support/libtevent/libtevent_0.17.3.bb
+++ b/meta-networking/recipes-support/libtevent/libtevent_0.17.4.bb
@@ -17,7 +17,7 @@ SRC_URI =3D "https://samba.org/ftp/tevent/tevent-${PV}.ta=
r.gz \
=20
 LIC_FILES_CHKSUM =3D "file://tevent.h;endline=3D26;md5=3D47386b7c539bf2706=
b7ce52dc9341681"
=20
-SRC_URI[sha256sum] =3D "8eaa1b1b8d3c36ce8ddeae6d79c9a05360dcba5930115112c0=
78415bcbe0d16d"
+SRC_URI[sha256sum] =3D "ffe5eff04c26fba4f710942635a4e520f9000c96cf1ad0c7ca=
b16a516d93c852"
=20
 UPSTREAM_CHECK_URI =3D "https://download.samba.org/pub/tevent/"
 UPSTREAM_CHECK_REGEX =3D "tevent-(?P<pver>\d+(\.\d+)+)\.tar\.gz"

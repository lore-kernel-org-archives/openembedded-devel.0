Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28756.1796028507825555245
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v6UZAHZO;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so19289495eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028507; x=1796633307; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaonPro3jCNT2lBe0FmNMm+TyONv8UJFbKbtSdYl1cY=;
        b=v6UZAHZOx5qBHRpvcCRTCDB4tgPws6GIg/kItFNaxtuA7DzPXQU9RbWZ3+LPvvaSox
         0Z7TZuzI1n3j/RpuE+92gQtTNezt6TS2cb1GxiI7hdI8Gy4lrsQPrvRyo0Hh3KT6BwuK
         4O4LBAOHE2dU/xP8aW4ukat0uSgB3ZjtCDuDSL+tVjnMa3QMF1tr8d8Lnn8i6qKIxRds
         04Ym+jHhjDO95q3b8EukBMHo40dw/ukMSoganw7yValAw2fstoP95cWhsy8Gc8G5YMv7
         04dTDzjduUtOMyP+/a+QfN/4MveCRh3z9zeemypQHE7jf9R3ed6IUuOmNYFEYJVtngCB
         OQ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028507; x=1796633307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NaonPro3jCNT2lBe0FmNMm+TyONv8UJFbKbtSdYl1cY=;
        b=nw8XUo7xJWaVroYJCKWwHA/zwr8dbV+V7vK6MVZZ8EiiGGz+et+jaKqdIcmH+Fn38g
         DZhuTpWzKde2xzROpaPbR5JLOa1ke8nA7ph8t3vSQmDVzGe6dZeUBqge2U3u5Im+qjV7
         lR09p2pMjqhulavogUAMQwil9YdIbBOoZ0JbRzIufS4HcDt6RACF8F9je9eaTFm7drsQ
         NXBO9oOYbPQn7rY7L/BYOZtUvXsUs5t/GGqnM3xwiI/v45oBiV+PZiLDhdLTfVVqgkFW
         fCcjZtc9ulVwlCSDcIkLkRw/4nEM+CEaLNa41aYVmEC7d3BXIoC7crXD1gMD7u7+6gsS
         gnzw==
X-Gm-Message-State: APuU4Z+B4OT5oiEEUPoBrglgUclWTJXXzZhaJdW1QbhKCoofPw5AzxM8
	riCy8ffUk/qzB4HN7SJdpCn/kPn+Y9CGSlVyC9ZAB4BKZYPn4Fl6RwbtJO4xWBlh
X-Gm-Gg: AZFdTZcY1l2tnDa8ECu/P2o4GDWEw5gtRTJngSPwlB/0UEQHqmiAntqC8vQmU8yM05i
	mMSY2q4a8+PvxypxNGZjvdLDMfvBzPK1C6cz/2R7Q+Mj1VRcJxFKH5uZxX/6i+ooSz25S780ONf
	afypuOznWIAT2N/y2IEPf75e2H1Grh1HPSfS5TO+vKHGtg3dOiE9KwfwMLcwijz6UCRYe0hQZvA
	FGSXjsn2oX7Qp596igMShWJADLyQmyeTM6f9J+NuqA4KOeK/rxR25ritxNaDJROaImuQiOEdQfd
	3C2pieD0+rn3WsjGSr0AthBm018jSkmIVBY4/8015AesMYo2NfceYhaTRFtGPryWDWtzwthFllz
	P1Csl5euMaerhWvlf+BiITpE19ExPLYuh7y9xpmxc0q5iU8A/qrsZbQDCRCXIJ/HEV1zXJtJyUH
	WVEBBdySv3DVwsyEYtEHVLuBi5SU0/oPd18cGMyezGEmg4lkWjr74VrpKPRkakVfGJ3uR76Ne0E
	MujptXrCDqPPVQpO0ZepEh0Ec0rCgIiqMx96pwhl1rKjW42uKNEgzprg2NObbOE9sSZ1/psmza/
	tdpXMgTvMs51ZQH5NYgCHB2H279j/hRjMwfvV5TROSKb4NXiu0U1XC1DBKeKiDbp+H6IOQGNCkV
	DjS0ROT/n18689eMq4pweEAAhw7mR3J3jExO6squVKaplXRs0Xz1twa+pLgLF38tuM2wjqBB+FD
	zHPE2ha7kd6+9s3OmbZHHABPIL/WqXjA+kmYiwLPMg5LFfQQizzbC2TXQTh9DE2S9tF920lA0Uk
	tgf9bOkpSEgLovSnc/2tHdfp5G+H281rE5EJsYYQUi87qMe2UhR91pQ/JcS8h/1PTuSj+ZbbORV
	wbsM
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr23739815eec.41.1796028507023;
        Mon, 30 Nov 2026 00:48:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/22] python3-discovery: upgrade 1.9.7 -> 1.9.8
Date: Mon, 30 Nov 2026 00:48:00 -0800
Message-ID: <20261130084821.1501209-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133511
Content-Type: text/plain; charset="utf-8"

Bug fix release: the interpreter probe no longer hangs on macOS when the
forked child blocks closing an inherited file descriptor.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-discovery_1.9.7.bb =3D> python3-discovery_1.9.8.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-discovery_1.9.7.bb =3D=
> python3-discovery_1.9.8.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-discovery_1.9.7.bb=
 b/meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-discovery_1.9.7.bb
rename to meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb
index 98b3c43fad..b45e64df54 100644
--- a/meta-python/recipes-devtools/python/python3-discovery_1.9.7.bb
+++ b/meta-python/recipes-devtools/python/python3-discovery_1.9.8.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D11610a9d8fd95649=
cf8159be12b98cb7"
=20
 PYPI_PACKAGE =3D "python-discovery"
=20
-SRC_URI[sha256sum] =3D "cea89e8a8b86e19731c67f8393f34eb1a2f96c9f97f3e40692=
9a99c646a2358d"
+SRC_URI[sha256sum] =3D "5d66dd004e6972687438a799fa0895b7a900c1b7324a525196=
f1826bf7cebb03"
=20
 inherit pypi python_hatchling ptest-python-pytest
=20

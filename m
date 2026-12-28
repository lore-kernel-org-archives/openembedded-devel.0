Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25841.1798440304365299893
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MtIVqDE8;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so6552254c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440304; x=1799045104; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o/vJG3xM08GEoAKQIYE5/86CFjjhaRZIaRlxBaJuPGA=;
        b=MtIVqDE8SUL2me8HCXYQdGrh07rg90GavTsSC1zvO9AbLLr2e8vlJBdpEC00S5fEOR
         NZynYB48p9wl2RR4TCmF7y4EbKm3DWZ+0EkLSWNKTAr45MQnL4+lfe0Tx0tG0mANM9ZC
         /vkLpIVdQR0B4L0TE1R0dLS78TNanornG5vuD1U56704b5UftP4r31sQZab7o1jpGN0p
         j+af9q/DU+1hWMezhCQegginQlBK/h/nB2/QGiZmvoHxWtrAZx2fdiWEcVqIOWnHokCH
         8f9ZT1kkgTlsA287vKzji2tRHlOUb337VXtXN/JWvtjqN1YQmn3c90EaewXBHcozw0J3
         4zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440304; x=1799045104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=o/vJG3xM08GEoAKQIYE5/86CFjjhaRZIaRlxBaJuPGA=;
        b=lXhiYS12Ct7NIVAHVjtx9ULGOkDsX4V9u6YUbW7qaUYB3XMEE50QytsyLi7yh2JxMz
         n+7ejPFaDnvTMHoHnOrnQ6BYcCnkomm++fPgYLEAVsUdLjTMiLSpzepuMjIcmnRUZ6jv
         OKfP2kavnDc+vUbzEWWGdFn8iqbGiX8HAmc4f9MXDGCaSP1NLaXuFYn6MmKcBPY9hydj
         5CnIWc5pZjn1Cs/3+I7UXmjKtXqdDZsWy5XQkykJLF1O2pcVcF9Oqzoa1IJ0zzDVzaBN
         pPLr/gRGypUjWC1zrR6ZhDLuoqk2R5W7ixLli1CL/ca0oURchz6Z9xzPTiCC7k2/Z4EY
         Vb5Q==
X-Gm-Message-State: AB4q+uHNWg1y0t3qgq5dWWLtTKlak1CIMS1tuxbjRSJh/D2BivVLwyf8
	2hLFArH1Oqm05Vxly9WGWsfwj67RU0w2/+ZBwlZaBYx4XtG5CdSduen0AYu5xy+nbN0=
X-Gm-Gg: AZFdTZdrVjZfpmO8BbBzynEYTKeskBm7xGYXy2ZznDAQkWOl+XMxVvbbR1/b9dXePst
	T45pCqI6WdQvrhfS38R6/dsbGOiiBjBg3Kz+vPIuqACxKvDnxg/mhTeSSNl/w96uBt/nHlnXA8j
	UhPA6CldFqzVp07lrVB7jjdb6WX5bjbS3z6J6EPiAqL1T0A4oYWf17ye56BcxNPtU5yx+x+Ga9J
	T8uNDr2dYdfL3atS+IHbxPWdTaxM7PXYMJ2oLzvH+xLQzBcost4PLP5yl2px9TvatfbR6t8GK8S
	8AqscBZ0CFDFEFGdPrHofF3/tGFuB9rVbLRw+e1hcOhzsEAtzNxi6O9B8Q74J0UJ4hEA4gE24li
	PRAIh3igxKiKGq2WUotdINd6guDJRvYCmC1SC20aIIRMCRboM+rnNOb+qgxBZUP6GbC0k+cRYIe
	LfHdAiA6RTuKrKx/fIEerO1JOVdCOcG55ZLfnTWaZQtNx3gIha0rZni6Zr3wmEvEvehuC4RHOPC
	htagWkTGDS3r0/1GCm3YtfPo+Pbc9wAY4/DewEpA3PTj/gQRYSVaK+q+Dzlt7/V5f1AC/4wPsq0
	lTPqJNgpck9qpJnhxUYeHX2SKBf9HHkUvvOjWsAJ+QgmHp7mn9Q+xiThVCSNfaXZOzLWMIhJEL/
	t2M4LNXQFqfZdN2Mu6FR5xYHVWRJo5iZnF1DB7Mney0D/PBKG6TXBkmRrFgL7n3HAW0zwv/dAMT
	fhpVDMUn3xWI8GgZrbStUDpgZqqKWgXl6bnZ7qi7Y165VvkqVWnZam5y87DemTEQ7CXyeocQu8k
	QXSONm4SAFRy+N1QExUNotqJQJZibtkarPKoW0jBUZXuoTgK2Fcl52qo6rgBv5dK7EJ946n/4HK
	n/bCAii4rjnOpDloFf4XO6OFiKj4a3QbAR43Z5uKQabX//0=
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id 5a478bee46e88-38b27877a58mr27908271eec.25.1798440303689;
        Sun, 27 Dec 2026 22:45:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 14/19] libsdl3: ignore the desktop OpenGL dlopen dependency without x11 and glvnd
Date: Sun, 27 Dec 2026 22:44:43 -0800
Message-ID: <20261228064448.1120267-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135105
Content-Type: text/plain; charset="utf-8"

mesa only builds libGL with x11, and libOpenGL comes from glvnd. Without
either of them do_package warns:

  cannot find any provider for dlopen dependency: {'feature':
  'egl-opengl', ..., 'soname': ['libGL.so.1', 'libOpenGL.so.0']}

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
index 3417f5c3e9..76ed3095cc 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb
@@ -77,3 +77,5 @@ FILES:${PN} += "${datadir}/licenses/SDL3/LICENSE.txt"
 BBCLASSEXTEND = "native nativesdk"
 
 DLOPEN_DEPENDS_IGNORE_FEATURES = "egl-es-pvr storage-steam"
+# Desktop libGL/libOpenGL is only available with x11 or glvnd
+DLOPEN_DEPENDS_IGNORE_FEATURES += "${@bb.utils.contains_any('DISTRO_FEATURES', 'x11 glvnd', '', 'egl-opengl', d)}"

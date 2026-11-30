Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28582.1796028508776986541
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DvNwIVgh;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so7275761eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028508; x=1796633308; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyyPcI/PYgK+SUQONbQIyyYaN+vHLj01Fa1QZ2iLoeU=;
        b=DvNwIVghfVU9vCO5p5FV0fUv6HQml0Q4V+CrmsUPq3irjL2pvixzUwMO/HkoIQP38P
         j3K33mCaVTune38jPbFDHd8wVRAr75HFa9BRj9vzpntrq06wI9UBVL72xM93v8d0lBbk
         5JPLG7PqIiJuDD4FcDfzAzQKuOegpiqMrmFAZCdiTfCkO6470kVavDbU5/vMe+f15mx3
         NlHRq6UwRK8THURnSPkJHXuK4wdxQtB64QKb8nhqo0ldRgAv/goRrvHGNcY0xW5iWkpg
         iPoNa9ljOXH4US46mSXxPnbxwmAEa7C2YIX91ednLdcLEYsWJU1d/OajMMi9fiIDSj88
         9lgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028508; x=1796633308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyyPcI/PYgK+SUQONbQIyyYaN+vHLj01Fa1QZ2iLoeU=;
        b=mXCZtGh4pOMUepMmLYgwEnIxEqyZWix6eSAJSyL7NcWMrGmyMpb0sXrw8tdsjnB+n/
         T6C7Hvg0573rskFFdUY7a9Cy/Qc+ky538eEkiEj3WiiqFZxL+I9utVY6F5CWfhQkPo/u
         kREM49lns1IPQtsTM5yfQxOalP2D6dFpOv9DF+vREJKyN1b1033syWXpcIQZ0MecL01B
         d7EZrPh+7htcpDU+cyVYjdHGkzmWQCEIBNxQXDozBNBQ61UcOvQpKBx8oAis5O6MJJ8Y
         xiK0GFOeX+AV4ILvMOaJTd9OLdSewhe0myXBkIIKTmFMcRQHUBqfRFf+OMIhl4ghEUwl
         74eA==
X-Gm-Message-State: APuU4Z+mg7DEFEDbDQgu9QZnJxM3onT2FWd3AeX9wM+qEg6piJ9ZDMdT
	eaYJhjD4LFtKfZv/wz6BzuE/3hxfWD7Mscvqs1CLk2Or9mPrzVZEyvxC4vmDcRIp
X-Gm-Gg: AZFdTZetYEVNJM2QsiwRGj7gMOUejoTBk64GtFMwMaAM9jwZPofwP9wOZMKlYdmoUYK
	CUUTAn4zam13TzVLVdxS018gu9RyayKiCn9C9imWsCkUWeO335zfz1/xQSbQilUiCKC2WicOs46
	1AlNTVckijZAopt/BuQ8vseo/QTfDnMPQMwky+c8hGPCI5ObkuuCctM5WGOe6MjDhs5mo3mgXur
	lOMAdwZmEWeMIaib7xubJtSsX6O3IIC15QHwCX9kb5YpT3GAESG4lsIi89dNhmNbJrRbrNL6LUB
	G5SXgp8qJi7aTOI54W4Cu+49LqkC0D7rRJdgzG+StPUuD1Nvx8YFnj1G0ZrGnBO3cv2lhRahTJg
	Zu1RN73MEC3eZCx39hLzLNVQLSMEKyqvT3yFtzc/NrSolvsToyMqU+MYosHSUFrWI2vpATV6Nsg
	qea4Tj8ReVN14ekPkK5L5Xupwm+yNny5eI6SL4catJQIDN0jsAduqH8R8tb1sJSxaENRrzGv51W
	KHP30zh4B55iwe0ZGdLcKDpXr+y50c0IKy+Fn0N09fcJcDfZBjCu0QdpB590Bs2VGJE1S+M4RAi
	lNerouCREgvizeNI4RD+BzoOXvfpqVNRX/ncc4fAG0c2bzt4k6IEgxISxJqmi9nc6eggSP7gCrs
	1iJZRLmHWnCHQXIUO9Ttr2qr8qhqb20KKgRIXex/WFsBlVrCbEfK/Z3t0TNxykUQhFy7Jk8cYXo
	HtyN3ebf7etsq6K1KEljlQ1mJGLqnBWWkfAhR0xO3j0eyka/egM3b2NHk2esw4n8LJjCeEWhMeW
	oxIZgFZofON2pIl2F6kq5QHkQeDx5HybaNSmebY6dEi1hvnUJ08kgRL37XCTv3CmUvQHP+Dpeyp
	H2Fb
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id 5a478bee46e88-386a4166fdemr26482080eec.20.1796028507992;
        Mon, 30 Nov 2026 00:48:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/22] python3-filelock: upgrade 4.3.1 -> 4.3.2
Date: Mon, 30 Nov 2026 00:48:01 -0800
Message-ID: <20261130084821.1501209-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133512
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Acquiring a FileLock with a group- or world-writable mode on blobfuse2
  no longer fails with EIO.
- filelock can be imported from macOS subinterpreters without loading
  the native PID lookup library.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.3.1.bb =3D> python3-filelock_4.3.2.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.3.1.bb =3D>=
 python3-filelock_4.3.2.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.3.1.bb =
b/meta-python/recipes-devtools/python/python3-filelock_4.3.2.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-filelock_4.3.1.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.3.2.bb
index 5e1759599e..e505d5412c 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.3.1.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.3.2.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT =3D "tox-dev:filelock"
=20
 SRC_URI +=3D "file://run-ptest"
=20
-SRC_URI[sha256sum] =3D "4c5ee627c401f1863ac6a0de9a14a28d3bb5f8c730b45e2fd6=
e5dbc79cf34b9e"
+SRC_URI[sha256sum] =3D "4f0a21c70447782453c06bb20a9863ee385ead1abaef22049a=
f79289496851b3"
=20
 BBCLASSEXTEND =3D "native nativesdk"
=20

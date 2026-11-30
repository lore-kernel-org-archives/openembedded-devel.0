Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36142.1796056345517852344
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fGSK08jZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so15921935eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056345; x=1796661145; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lRewsprZtp6AkVOPLbVH7tj0Fd/iA8yHQvltyYmRHT8=;
        b=fGSK08jZyki4Yv1lXJIfJByi/o8m97itsv5xOmkUqDcbaNXiNSRNrAn7na+bhwikWf
         HPG+rXDZfVVZdKl6JQ5HnT79KarRve1e738iEDkrTf1DVysftmwNy7ngQA35hdWIZPnU
         bT/n12kT/DPEqWnIdXRv2Tpr0T7tDdvQiDQ7xp/QQQeP2pU+6MHihCdi3tnZ3woDpaD+
         VGvW/1dAgTGmw/xO/7MhXosOXa0A+PrssXk/aIkSyUeaQ1vgmH43GBpgtapncKyAiGrW
         WTSE91SPp23Lm/etpmkHapTjSnUAnlj/JBPFAyC9x1CBwOFKp5lyjSbCwPUMid3UAZwb
         tOww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056345; x=1796661145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lRewsprZtp6AkVOPLbVH7tj0Fd/iA8yHQvltyYmRHT8=;
        b=ZRZHRXoBJSyvOHbV0gHR1CRQzpNHfFd8jBYRqSJ76V7FRw45dyV6+rrO1HYyJuPLik
         pvviKXpeJKq7U0865KIvtvFwZXRNNShqFC8OnfhX0VL1dTMtp6gWWZjji/5XkpJn3ldc
         RZWw0nAcWAhDIApjGf0vnVWQnF4fPz8MkcRpBFoLEt6seevpyHLUA0lpIIVkfQ5QEmvo
         Z9uUuYDpYlEGsKRWp+nkb0EjJFXKcD6aMsXGXpdp4t7HCZwBglz3c2r1lNmpUghKXess
         OxqqZlqohlDrmxd+AFNXunokqL8/+aNdK3b/vXVtBSiwtuYWBiz9zanVq8CPiXxsJkko
         vM3A==
X-Gm-Message-State: APuU4Z9dhvlxxdDwKgkFnPwchmGXlq7s7MqNUdxKfkqCsPHhLh6CB7Xm
	7wWbv7mSxVSgfl6EHPJURQPzwK7+xoG/fJjvOWiw1xPRW7afIW0Fv0ybM/x4hIiQ
X-Gm-Gg: AZFdTZfVLo+gDSy3EcHfLsZ52t5jFUl/EPVfP4McOCCaXl/x/IoMrBrdtbjEPdQocQ2
	ItYdqys9AGGH6GYi2s83RTBW6SWl2WxH8bGWKmrhfHE0EoxzmVCCicxrdD8uT53gUyXiX2APWrF
	tJDjrGHiOFraXjqGMe9+RwiqPNVok1BJ7xKBC/nxhmiSFXrCS0iw5FlGeB0eITrXtMfIdN8jQHk
	vKzvWtloTOqgdgyZFzNGUf8oYe44TMg0nJiMKnvGJxA8yVd/XR3/34EvOaGi1UPU//W4rFFFMdd
	H73Puo2p3B0Ghk4f3RHSPSHy7rNfA6/1utQ/0FWZlw7TciGQh7ykuiFOjfAfzGGZJQ96rNPAtGl
	kMhCK5fLIONUOPwVJnSS0L0IOYEqF9RzYaoMJaCOhHEMRg9ORsB9FtmzzuYpfyHTv1snJYpaxAH
	wuxQt1+P1kA4roENmEeiyvClfGXUTN/qHPzwO6Sdx0YGB7UvR5opWhRooAQ1lEF6qO5pVwj3BG0
	OoHEu9A2rWCwYhChuFfxBI/Ra2qvObKhNxiesWiTk7wnbKuPuvLksQgvDd+6oK4V7yYnUqyNJ76
	0y1ptAgMijB+NxZmWvhFgQQkpEA4HmOHUDn2V3H4ZR1wpr6pLkxnnFuI4xitgoteNXyu+Ir/p5k
	9FxwPmfYkGQTY9AfqNfGmh5JgGZJ4y6342J2yWrohp3uvEAy1kZGQQqDuoOVqr/Monv5VSOlxh/
	/pF37gpwdubOtUCZnXj9xoxcI6CE0Gx09L5ob8e3FdUoP7Gp+8khzkEg++WT++7UlH4uZPLgEut
	NKYvMGy1n7iuYKv9O2ipMT8gn+MSZqwwRNQGcGQHs/Q5oJYI1dnmurPGRDbxlM2eCHpKZa+vl2L
	oeQkxA==
X-Received: by 2002:a05:7301:2e30:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-3856c2c4a0dmr36785257eec.5.1796056344747;
        Mon, 30 Nov 2026 08:32:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 2/6] libupnp: upgrade 22.2.4 -> 22.2.6
Date: Mon, 30 Nov 2026 08:32:14 -0800
Message-ID: <20261130163218.1629289-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
References: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133558
Content-Type: text/plain; charset="utf-8"

22.2.5:
- Drop all chunked trailer fields instead of adding them as headers, and
  fix the framing of UpnpOpenHttpPost() and XML alias responses.
- Do not free a node name twice when ixml runs out of memory, and fix
  ixmlElement_setAttribute() on an existing attribute.
- Wait for device callbacks in UpnpUnRegisterRootDevice(); a failed
  UpnpOpenHttpConnection() or UpnpOpenHttpPost() returns no handle.

22.2.6:
- Guard SOAP callback registration with the web server, and fix the
  build and tests without the web server.
- The XML parser accepts an empty CDATA section.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libupnp/{libupnp_22.2.4.bb =3D> libupnp_22.2.6.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.2.4.bb =3D=
> libupnp_22.2.6.bb} (98%)

diff --git a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.4.bb=
 b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.6.bb
similarity index 98%
rename from meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.4.bb
rename to meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.6.bb
index 2b3fb1cea2..afe765fe16 100644
--- a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.4.bb
+++ b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.2.6.bb
@@ -8,7 +8,7 @@ HOMEPAGE =3D "http://pupnp.sourceforge.net/"
 LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D394a0f17b97f33426275571e1592043=
4"
=20
-SRCREV =3D "6c41983894f343ebaae78dc5f2a1f28581a4f88e"
+SRCREV =3D "661db97c1a485c0dc2ab464b23ba5156cd9d40c0"
 SRC_URI =3D "git://github.com/pupnp/pupnp.git;protocol=3Dhttps;branch=3Dma=
in;tag=3Drelease-${PV} \
            file://run-ptest \
           "

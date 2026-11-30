Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28551.1796028442856619286
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K7hCtmfh;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso7103179b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028442; x=1796633242; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjVlHLXshgauHyNwcfrGDM69ZU3nmMtg0+q8rjkIKE8=;
        b=K7hCtmfhzcT6IOOO6qde7belEHFtvjMHkWzYybHoriA8WOuJObmftuDd6vLEgP+oKO
         fNy8Ud8Y/5E2vqqe6NNeZ7/AUOAuNDck1cQdtnPeeVdfUrp96lUNzCDCgSv5yJMTLQgF
         8DKPSWzKtZO3AhHQcnSDnKt7ZdPZbUg/UNjPcSJwMwOpRWBzkNWjZqEKMjQ8FhE2qc45
         i5xF8DJfgZ3T5lvIKX5kgriYxOaaslnhIrF0zfv5tfC3vnnNe0C7SZeHcLw7NRdu+8Dh
         IbTtoBz0qRKYg5zZbbsXDHFRulzxHwsXCgydDTpx2vEQKpNYkJNhwUUHJ+PUOtzvF75D
         vqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028442; x=1796633242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjVlHLXshgauHyNwcfrGDM69ZU3nmMtg0+q8rjkIKE8=;
        b=lkmSbgQ6g5EeYjj/B+s8A6yJ8rOHMwDbyD2D+vKubne71BZp5rhytZe1ZPiC66/rfA
         irssghHaS8UjVCIFpg67oqSfD9VqKP6akiiYDoDlVQ2zHql+LziHGfMa573xvN4BcdHE
         2G8L8He6SJuVQFSo+RY5iNkkVVOs1A10d4u8y66JmkVlPfzs/fQEK95QUzFHt2NQ+ZkD
         iHFjc9VB2ofDadovhCQMBVsZiMyfEQ8io4fcMLo6zVJiOP+wlcenviK3/96PjxANCjLv
         JO6BKeq850OsZ81d59+6f1WImZU/GhICeQN2oUkexWb8ZY2iX/m0qwaopoVlBlmoAq2J
         iR9Q==
X-Gm-Message-State: APuU4Z/KUeFLHy/YIV3E0eEZ7mYJl+sRKwyMKwTMc6vuIqIxlc3EuHJy
	Aq7AwDXd3y8cyzIMH37Q9ZHTbRxEhuyHqe6j+ZE5uBG7OWSpvLru2od5wPOhlCVZ
X-Gm-Gg: AZFdTZf5nW36REOcowISA6anMZ+nN2Lj+o/HL9onfRAu/XGk/H7rtM/pv0EC4KZvEob
	YzGMg8t5dlMz4YonLnGM50s9l4UVuvfWbu7To3XUezA58/erjiln08s/G17JcfzwkN4EGEKZWIh
	hN9mWP8SgRMF74aTnsBqAMK9afYJ61pvPzjiojqCvczu9PtgzaUaWrBYgrfIHoes1H6+u3vhh/k
	awDa8qtTDkbXLyyNM34q+9x+UTV+ydIo5/Z3897pV9vIVtRf4vwvTrKEo8cPLfUQ5mSH7tT9t+S
	eqwOgfa0CX+LP8RnvC9m3/hz1r28ns170oJRzxem6uWDWy0X7UPPf74nX6syelgeidkaOMUeVEB
	s6/PV4UZx3zlCwrPWuLCoVhALilCcjTpFey0w6mAILOAnNfFxJTIH9cGUFQkNdYAYJdzBkr5VZX
	aEQNi+nRFWHf3a/Pd8Pm69ue3spumDIgVxswYPL5oTn7eKVFW/odXOIMSrM8w3mLuaK3YHAAO37
	LY2N0ZjmffSyVs7i7t5tI9OdCnIljIrbxB6MHH4pOgyAAISBhlT1q+a6CeOzZ1+tk3J4Yx07RCR
	ClrkQWfPgE+8bDdFj48yq7L1reB9ij+wydgmx6YXdm2oomMw1vsmydjJlY8RGMrX7BjMy/E34jg
	7ljhAsFTyWEpRTeZZ5qGThHjCjpu8H5m90VvlHbVOeFvWLgQZLntmEervU4fbDMR2V8ca5C29LD
	j1FjzrZqdAPWYuGFTybdOH1Kp3f8596XMKpzRc7Ge/OQ6yqv+J+QLc3P4IKQG2IAE97Toyo3DRB
	WzVOkgGLMePYHI//V29qDySt8/RLTF6b9obHfBY5m15wcOOyDmjJSnJvKO2pUx/knldeVvgrD6H
	kVkS
X-Received: by 2002:a05:6a00:419b:b0:8a5:a8a2:95a0 with SMTP id d2e1a72fcca58-8c87cf2a808mr34195101b3a.52.1796028442107;
        Mon, 30 Nov 2026 00:47:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 34/72] parallel-deqp-runner: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:05 -0800
Message-ID: <20261130084643.1500716-35-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133470
Content-Type: text/plain; charset="utf-8"

Move SRCREV from e1642fb691d2 (2020-05-14) to 7b210ecac945 (2022-06-20), 5 =
commits.

Adds --print-failures, fixes hang detection with several queues and an
invalid queue priority, and fixes the build with recent GCC.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../parallel-deqp-runner/parallel-deqp-runner_git.bb            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-ru=
nner_git.bb b/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-r=
unner_git.bb
index 9793e0db42..9a05f50e68 100644
--- a/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-runner_gi=
t.bb
+++ b/meta-oe/recipes-graphics/parallel-deqp-runner/parallel-deqp-runner_gi=
t.bb
@@ -8,7 +8,7 @@ SRC_URI =3D "git://gitlab.freedesktop.org/mesa/parallel-deq=
p-runner.git;protocol=3Dh
=20
 # Modify these as desired
 PV =3D "2020.06.15+git"
-SRCREV =3D "e1642fb691d29b1462504b58916f7f514a963e80"
+SRCREV =3D "7b210ecac9453682bc64d569c2a4f756b90f5e4e"
=20
 # Upstream only has mesa-ci-YYYY-MM-DD tags, which the default tag regex
 # truncates to the year (e.g. "2020") and which use "-" separators that do=
 not

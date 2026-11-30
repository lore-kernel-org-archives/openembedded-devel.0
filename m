Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28724.1796028427226587202
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p6OcYEN/;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3959187b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028426; x=1796633226; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFYxpFcO/saMB4otsDOtvpIV6RQOnz6mvPVrmYay+I4=;
        b=p6OcYEN/ExJEHxJkFFCs9SlKByE/SdRbOMtXLxOTcX85EPcwVImGfZ/wx8I10FXgGz
         6gX+Ne2tJyQ4vFpz9ak1FaBXetJmiAh2XICTSaGdKbbb2nO8Wy6U3bDBV1eXjS4rx4Uz
         d6OsF/3FyX34ezQdavUA1v7JxymRNxrVyBBenE/IM2r8ZPgW9x/OfMEGExxR9MJ63QmK
         qtcMDc9/KJNx8WBSgkVE8bYZgizodmuT5qmYklIMX1fGJ5I1I4dj9HiYoeLd3dIvqONp
         NtiztlYmEP/+87MzoGnGJUNFAJ31dnvhxnYlxyd1xA02wwJQSuonQ74n0MWChgF0o9Jk
         UYNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028426; x=1796633226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFYxpFcO/saMB4otsDOtvpIV6RQOnz6mvPVrmYay+I4=;
        b=aGulzgsc63Q+jJCFQ49FKKIBk3J3TLWuGDxKS6hpfkDaGChW007hk3EbZ3M6eBpU5Z
         eOymqfKGScW01Sm4bHH/HsQja/88kjPIwGJxmlDrm4MjsJwIFG1aMtHLtx66+HIZnMFz
         2tToL0EBe+kSxE3Ak97WcUpMEp1el7ddYN1McJpme4eOEZyuq2NT2gm0uWuywivb2kNO
         0OXrnZUNh6QZG/C2Jwf7uct6DBBBBLZnsku1hBVRgyDGWD2JCgVmRfgFalh7oJ6CH4Vn
         v7sZkO5zIGpOhJqKQEKEmHSPcl3fTJ/s4l8xvXZTxFGy/Oua7ueMd91EGC4cZewRpZYa
         2B2w==
X-Gm-Message-State: APuU4Z8gq6hy38hU9YjBNVzPFf4xUlGyqtl5ybAY6pAVqE7Pycza7QJl
	ZgscrQdiG28/1Ggf9Mg5W6Xfh7lJxn8ZjNOrRwfLrfmWAqq0ltZVgyxkEkxi11jT
X-Gm-Gg: AZFdTZdLQOhoABXs95SDOPgDdbkVcVmY4J8SgY3xWiaTojzBnzP2x9iCkhWndagvPUY
	mx1nJ1wt7rWb4f4kKF1MTV7B+sKMXRu39GihSgvTkysmV2Sgm0UXFuTslzBQY6z7btRbKbzGzgQ
	LKePHpqHh6ix5Mj+7k8Knjk8hxlwhTlM6hwJG2MEw1uHPaXQzx6WrsrcGMywQXzrJJd1iMhykhX
	rgc5IyHBm3ryJeK+qZX7ejGEBctetHKqnqewihKsBGrkTcmYaJw0R8Zgzcew17ri82vUUxi3tEO
	iYEg5ys/aY1WeIWmVTlc9HdVVOdV00lusyEAiz6s/cyG+QusxRmFTX+0Qp+vg6h3ur0mjA2dZN1
	2aypH6QF3WLw8r3kg8o6rGkpH4RoGDwymyb57O+VllEU2ArBBRssynfhKnFDwbScGHOKwwQw+RT
	H8pohhLZ5KZ6kHTvezoV8XEEpuciOTlUXLzTvIvnxAhC79pmXwCJofpM2iwjbklG3awcdVVXJ8N
	7P9fbMsRYJje8sQQT0cy0VdPajKDMQ/4BxJVXv0WZDDa1MtK+f5qtLxToDy7NuyUaTPI26oankE
	roNoVq4cFSqJxhro+feloLK9v8jCEL2B64EwoN0yAbJixUCNlCTR9yEFbof5OsNQpo2qz8W/MT/
	OIM3c7S04X/GItaPaoIjYWYLEF6Ly26eChI/KqrRKLsXpsVglv3TYK0N9dKWCS2bP07uXr5y8vV
	xHuPZMFKxQt3dKqztgpqp1TrDyhxNJPMIy3uJ1nGFrt+SFNx7BoI9VJbNY0nHK1An9EOkHcZdRl
	6MtLFBaRPN7moHFMQM7WKKqWslm9fkwmngmCPWgpT90XX2gwNK+O8/HfEzu526hcwKCtFpn9BmV
	iwa8
X-Received: by 2002:a05:6a20:6a0e:b0:3e1:a4ac:2d5b with SMTP id adf61e73a8af0-4014d25dba4mr35003643637.41.1796028426550;
        Mon, 30 Nov 2026 00:47:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 20/72] valkey: upgrade 9.2.0 -> 9.2.1
Date: Mon, 30 Nov 2026 00:45:51 -0800
Message-ID: <20261130084643.1500716-21-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133457
Content-Type: text/plain; charset="utf-8"

Bug fix release (upgrade urgency moderate):
- Restore pre-9.2 TLS loading, so the server starts when a loaded
  certificate is outside its validity period.
- Fix crashes in PHGET during a forkless save, COMMAND GETKEYS EXEC with
  more than 256 conditions and a cluster bus forgotten-node extension.
- Fix a double mutex unlock when reducing IO threads and dual-channel
  replication on a broken primary link.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../valkey/{valkey_9.2.0.bb =3D> valkey_9.2.1.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/valkey/{valkey_9.2.0.bb =3D> valkey_9.2.1.=
bb} (98%)

diff --git a/meta-oe/recipes-extended/valkey/valkey_9.2.0.bb b/meta-oe/reci=
pes-extended/valkey/valkey_9.2.1.bb
similarity index 98%
rename from meta-oe/recipes-extended/valkey/valkey_9.2.0.bb
rename to meta-oe/recipes-extended/valkey/valkey_9.2.1.bb
index 453204b434..50f5dbf8c8 100644
--- a/meta-oe/recipes-extended/valkey/valkey_9.2.0.bb
+++ b/meta-oe/recipes-extended/valkey/valkey_9.2.1.bb
@@ -15,7 +15,7 @@ SRC_URI =3D "git://github.com/valkey-io/valkey.git;branch=
=3D${@oe.utils.trim_version
            file://0001-src-Do-not-reset-FINAL_LIBS.patch \
            file://GNU_SOURCE-7.patch \
            "
-SRCREV =3D "d23684e3ec302240754664417e3b99df23e8e4c9"
+SRCREV =3D "d1a551720f5feb1a2ff5b9a7b5e22520ae77eeef"
=20
 RPROVIDES:${PN} =3D "virtual-redis"
=20

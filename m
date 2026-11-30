Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28553.1796028444570223741
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mHAE2zNc;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5287893b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028444; x=1796633244; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjJd7ioHz8fAt1rA4NjTCeSvdZpPymB985hCUeRsFv8=;
        b=mHAE2zNcN/OCH1LJBjc1Bnz509I2fvtH7Ne3ZKhd/LY1sNnJD0gMiVN7bkmUjMDa5D
         5TMGvrEayAHN28EgKxbOJIaUssB6evfGDNeK3xHOove/wYlOMm7eGWFXu2NUDCvOy8NA
         oc68ITyILiDCNPIe3Kk4LjATIdFb7dFAnr4V00ciwdFckxWoxD61JH/AlUOIcWKSYa/M
         f/1FKevF4t7RnNxCH1NRhGmnQyyHc+aGnijh8rermhO0HKTjlP1S4oX0r0VnwP1Iyw34
         ulRK0GEZKiqUzOJzeNjC1jgMmPcSDx1v3UbDqmfeu+jH+FVWVy/fTngrIoBVLkfhxEWm
         whHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028444; x=1796633244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjJd7ioHz8fAt1rA4NjTCeSvdZpPymB985hCUeRsFv8=;
        b=ZNh/fJRC1iF1iNZ5zczU83JKZCBHLjRXDnzL6Uk9qCyq7vjpMLRZ/lOjJte8W6KAkm
         PheFwYc7NtZ653r/QJfh+FFnX2Lh6mXd8FJ59vbIsW6/KGhgQEXVCeC8ecp+iLuHrDSi
         VZtshgmUH9nC4IgsrS3g6Zo0flJG2Aozn1Csn7gpKatuh2h6pY2myT5JwORuJR9KbcjJ
         SQS74GWbuZu4g+4NiLDN07vjsKe/yQesc/gUL1HwT4fjxIl/IM3we14tE958XgrlV6xF
         P+eq69Shy0B66h/rXVr4C71krrA5fkD4W8Fo6f5jR4B0aQN49vBMQwOy58Mi6S8ae30E
         iD+A==
X-Gm-Message-State: APuU4Z8nSeodKHGSfdsavn3TYXbwzK5D7VcfGMyG5zCpSRYqKkdKapxH
	G7M/FOPsaLMO1NO0dCaILM+qMoUV+UoEoSOXQY17WlDIiV+m4P1LZOA8+SBYP4tf
X-Gm-Gg: AZFdTZeL0IPKqmyZcA0bwYRVDaQruaptA20CQsMktWe6WKd8zaTaLl3hxmDbChx1NSX
	gzYlu1T8WaQP9zv47XqFhBqnbkIoidvFEWQcQIpUPfs6ayq93p0CLqmBPiqfhBldqB+OsxNoKXK
	b/M5SuiCGQ9TSIq24O4kNqOZkd0pVYO7cSPraiRq8tooz/ktW6KBOD5CRoxzQzDXktxNYolj2DE
	r5kZmqy4gIVT+b1rxeVjF3K4rrYUTGIA1slSHAQLAXRluedXsvlsD4DFw/cSpIAWJpRgJiYQfLu
	j1SF1cFoqX7G4Kfa2u+x7gC7Prb10xQp4WRR2A452vqNMtdqDSrzL1BCIobqA3CbyZYy0Fch6sQ
	1IOAy9/HvUCmh8G5TLM9K/6OjgBKQZ7zGhUMAZUI+WIq3mTMiPKs9q00E+28mi0Tgzds2s8JT9G
	lnPj/qh+cRWVQlWwWvO+oqruN2Nx9hz6bQcaXN8wEQDztgs/Hgm1ulCM/idrdFPEfqFBAKBc9Wt
	w6v2hFzMfsc0PVh4J5ckvpwaWc6R+e8l1ofuYwQb5FoErusVCLBMgWKStAxufHbS4gE0cP047QR
	qXH6k4c5ekw7xj52E1YY7K6YGiKM83/AMXaNE4hwJQYd6EUeQSCNPihjb+vqBqmsbMr3Y4EFwcg
	r+tDozyBPr7+H4LIy/m66NGYyu3XKTWdj7w0EMbQDeT5vGsahWQBjx+lPAAQ0KKN9HAb7LSM9DG
	rJY4mn98e3Mrfo4kqsYViIPVbaViNa7/6iR0O8ejTqVq8JHVuGpZ5fANxlg4QEr/8nBJFuksQKy
	8YsGKfLHpjt0VysARF1W+iFnfayN2SSNN2OOgPqjoultp50x6EXuUhmK7UOxbHsLRvD8ppTj7Xj
	2CAS
X-Received: by 2002:a05:6a21:2002:b0:40a:4b8e:b987 with SMTP id adf61e73a8af0-40a4b8ecad2mr11022323637.24.1796028443851;
        Mon, 30 Nov 2026 00:47:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 36/72] reboot-mode: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:07 -0800
Message-ID: <20261130084643.1500716-37-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133473
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 84831b20512a (2021-09-14) to 79ee4bec82a9 (2023-10-23), 1 =
commits.

CI change only (alpine:latest image).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb b/meta-=
oe/recipes-support/reboot-mode/reboot-mode_git.bb
index 4172de857c..b62ca0bf7f 100644
--- a/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb
+++ b/meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb
@@ -4,7 +4,7 @@ LICENSE =3D "GPL-3.0-or-later"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D84dcc94da3adb52b53ae4fa38fe49e5=
d"
=20
 SRC_URI =3D "git://gitlab.com/postmarketOS/reboot-mode.git;protocol=3Dhttp=
;branch=3Dmaster"
-SRCREV =3D "84831b20512abd9033414ca5f5a023f333525335"
+SRCREV =3D "79ee4bec82a910a29967b8608ab6750bcb0736ad"
=20
=20
 # Upstream repo has not made releases/tags after 1.0.0

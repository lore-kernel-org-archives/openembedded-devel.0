Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28727.1796028430887506311
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uBc4JZxG;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso5314203b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028430; x=1796633230; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfQLQoA/AUfFUIeowcRvispnz0/cZAo47t/nBqVlaQw=;
        b=uBc4JZxGxKyasDOEC7Gr7iJD+n32+s6l20PSHEiQzNoUQTfBOAwm2CGsyU5zMlHMVR
         uGOIfqO1ZVAKBLVxGd865M8xBg1qPXh1+zG+S1guhg0OmNcZxuyKIAgwteFGyrd5RB2K
         R2MdMtgMmYOKtNEqEcyVHohRSUfKeEEBslOG0quzwvKCyZWTzmoCHdMazRckmhbsXfnV
         nEYRdjJ2voLUOBnSaFOEsR6ZKjTC1aLZ3646bGD2VWki9vTmEfSKha7HrxMtr33Q+vD2
         FAOSbpKDrJ8O2qXZjhmaIboBUeZNSaOrbA3ZeBf1LXmFDLpItNVQcYxQXu89TOXXeg+A
         KfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028430; x=1796633230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfQLQoA/AUfFUIeowcRvispnz0/cZAo47t/nBqVlaQw=;
        b=ET0Yh1BG+sUB897oyZbaF+HsNXSmP5w7G3C3SWLI8Gsu1b9gBdkXV+FCdgjEYUyrM6
         ARc5qXrNUjIQWGdow56EntW8p/s2p24eewiwkK/GFW5UNSI0+c8r8RNSJg2BRT02YmWQ
         4IijmdAP57VknDUg3kpulj4ZFvvdp6kjKgpYJpNV4HVSQ2yiX7LYjgnuaZ3sNiVxLvrx
         Rbj05pCFjpnAziX3foICYMa1XNRKqIpPk3D3GUJtN/nd32WRgaAU3Q33ndA0lyGLktOX
         2C9i98PfJbq04SY+xoSHrgEm8qWTdDPNORPMMqUS7qDJ40Q/fqZ6cb2hWBgqlVTDqO6N
         fqxQ==
X-Gm-Message-State: APuU4Z/vewO84Fz6OIvfTpIio5QcPiNoKswIMj1uKgzOBsur6XfbgduG
	xzlC2RJjcxNJz4jXxGA6bet8mGJfmyE1UR3f/bI6cK1QOctaFsgoRMZduwP1QdJX
X-Gm-Gg: AZFdTZeB16D0JONEbY5NxxS+GHzE/XINYYfPVZGzwHsKgvy0wveOp30ueK2cTosTQ8M
	R80bS/5f+gOi1xPvw2A7XX1z6faiRSA/oFZq2dwUymDZvU5lW1NN1YpbD+59LXB7TtGfiRQ6bYj
	lbyhcOyi7rjWncOqQR4pLUucUDEfW0VYTSf2it4hpXdeS4JhTE807lRWJ03Z6lJKV/J/MTVwCwy
	RObT/LGFa1psEI7WjXBZDsjHlyDG2s/AykFoquIv2AxRTuizRwpzecI7wubiry7e06fNwuxmQC/
	dCHDv27Ukw5Le7GtMxsfjwB7wF5+PSxUUbIQAUJY2DvwDQFZsLwX3X3wFYb/MhvzCD8VEwPdAti
	BGQ8TnNHxsAe3enqP5xI/8YYyrqBASk3Tclfhcz0UWal+Ts6+r4Vekj56GWuyHuNKRVbCBz6nGi
	m6Rf/1BrI5HPSGnES7rYPdApjB3GkJmP6c7Q3mNOqjM4po9HS+i5oj+lgQXWHKeVY1XD6pPbOhU
	3D8upebbZKdB05PUg8G3sq0FBVUM2yMvvI4zgFCteKvROwaZA65bcTTIXSs83uRXkPOwMylHaH1
	XB9lvZ8rNXEIdy4VdoRI32uWV06Sbagaap5a0tdGucCp0UTTdamkkoC+aVq9K7LbnXV/lG9ILWc
	6qQ2wMSVsWPLUcrX5h/79hNOvuKEG4qRzTqnmiUbmxSK9urPmY26L4nIl0/E+KHvZIaTsMLVXEZ
	B3+7Qh5GOF/NcdOik5lEoptiSMU7cAKtGMCUXDHMvgqG/75N+JYXMBnYofSHcdInPY3fA2U/LH2
	t1EhCsUOPhLJ5hueT03xEbC9JcCNhkx1nL+LM+L9Rf2DHXFAy/i/TUsj1HXuM1eVxcajQgXlBcj
	frcc
X-Received: by 2002:a05:6a00:1f11:b0:8b7:5ef4:4b1f with SMTP id d2e1a72fcca58-8c7db1ec09dmr19505458b3a.6.1796028430140;
        Mon, 30 Nov 2026 00:47:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 24/72] blktests: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:45:55 -0800
Message-ID: <20261130084643.1500716-25-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133461
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 9aa2023312bf (2025-04-15) to de6b6b785ce6 (2026-11-28), 28=
5 commits.

Adds many new nvme, md, loop, zbd and block tests, skips tests whose
required tools (fio, xfs_io, hexdump, mkfs.ext4) are missing, lets the
nvme tests run against a remote target, and adds IGNORE_FAILURE to the
check script. Some block tests and src/dio-offsets.c are relicensed
from GPL-2.0 to GPL-3.0+; the recipe already declares GPL-3.0-or-later.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-kernel/blktests/blktests.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-kernel/blktests/blktests.bb b/meta-oe/recipes-=
kernel/blktests/blktests.bb
index 5922036952..dae30e1c36 100644
--- a/meta-oe/recipes-kernel/blktests/blktests.bb
+++ b/meta-oe/recipes-kernel/blktests/blktests.bb
@@ -5,7 +5,7 @@ RDEPENDS:${PN} +=3D " bash coreutils gawk util-linux fio"
 LICENSE =3D "GPL-3.0-or-later"
 LIC_FILES_CHKSUM =3D "file://LICENSES/GPL-3.0;md5=3Dd32239bcb673463ab874e8=
0d47fae504"
=20
-SRCREV =3D "9aa2023312bfcdd6b31c24b6e4a4a5c2d4f870d2"
+SRCREV =3D "de6b6b785ce640f0ca830855ce9a5d36f4a48fc8"
 SRC_URI =3D " \
 	git://github.com/osandov/blktests.git;branch=3Dmaster;protocol=3Dhttps \
 	"

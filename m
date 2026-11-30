Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28734.1796028445474228273
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RO8Z/Mxe;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so4510108b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028445; x=1796633245; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oltP2I5TveFri/W7I98Hc9b8MOSZaRsTqUVK4vpGQNg=;
        b=RO8Z/MxeqnNKyvjaXBmu6ZKL5aJsosCcXjSaK6jmkAr/1+O+qsNkW4ookGac3JdaTo
         2q5GmvjTwbWcOn3vIA/vTTe/wFWPlMBSj+ZAYuAcFHl6mIVjTeHLir38cmJrfIl1fkvC
         ztz36O65MoOK9iEdKm+Tu2bF7nxQIXYh5Ceztmjsc7IxyTgEbiYav9M8YB4EW1n/SpVp
         UCKtAazWAF20izXqOgw7kbwlDuI12/98z4TSup0s/NgpGr9Wqn7QrE+5nLpJZWLyzWcY
         WEYvkz4yKtxvXKwMfjTfYWhv/VkloeeQSHDamefRnJ1KUJ/vJRKvm6M+49P0CRJWOGW3
         NIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028445; x=1796633245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oltP2I5TveFri/W7I98Hc9b8MOSZaRsTqUVK4vpGQNg=;
        b=zjKkKd/xPCavUBYKzWvRj9gGyQGlG+ZueZHktwYeDAcSbttifm0PxcSGwtbk+Wa/pO
         /ZAE2zzxqzrRVtMSnNB0AAMqNiOCiHy6Vu/pa8cBB74psk4Hk7FOrsrqpR5z1aJNIZqE
         p5Q+ZBFII+KK3f97Ru6L3W++qmLyXnSvcixQnTV9ROFbFAheXeQp5sDUltkpYpH/KuWr
         2WqC7nX6jcZKIgUSlOFq40MzDYT9+xf2fzAErIMPfie32rJZfkWNjkMYEO4MmXMBUK07
         L3Uj1tl7qcCd0Yu9ob0Ycdd1yLQC2B1Gh0og3g1h/Crjcb2czKqh92w6wgY7vKukpKwb
         1Rtg==
X-Gm-Message-State: APuU4Z/e+iaI5tZHqh1ZAbR6aWgYcT1Q5jRVlQwDmD6p1hi8Wh+hDvAr
	5Bxl28SKfPgxb4y7Hb19ZdfbV1giNZe8h0JLHYqTrxwg1xh/uA+nGSydNsxX9fAn
X-Gm-Gg: AZFdTZfXCjLd4cqFByFzfN17daaWpNQLKpc6FYJGWdN1W5PF5Clo6tlsvS9iOwc2OCC
	JKfflrdjCKklj+HQU+8OyWru46iW+BXm7JD6IWxkSQfQlcnBGN8FZlPg+s2HRABZkh0c+z51Jua
	E7ui+8tKfFbGCONpuWxpXK6m93dxjs+WEwVt9WvvNNxy42YR1LXqZTD/bvpf0faskU1EcXPdvXd
	qwXEWAYLPN0nYaZiCjt8evJ21tkPeZSpCrv345nNBnkuLCmcMSCKf14QJlSdtN1hA/Xd1Rlo/zI
	sSzAzDgcgSQj3cJFtHFTO4ztTYYR6DbEGiRxzm0INUtmBZffNOIBQ1Glx+dmtpUw6qhaG/PPClX
	6lWQXpM2NmKe8u2AAtLAaBvQeFFt2/zGvkWzjEVa8/i88KQSBfxUQGRxGt05FqSR0pYIvVaCOy0
	rY+t4rCh8iDc4/9WWmkfnry5IBOXN6DAGrV0Z8iracLyYEKmen9KKugdxWhM7MP4waL4/HB+Mbk
	YP1LE3JJkWPpUA5g7MtvlNsZTJbUqxoYN1tnOk2AAEluA8ZDmdQciQgZkRUUC6w38hztc5dKHM6
	z7EDZMK+Yv96JW0OJR3mE3oyGLd50dxj8t/uN258x3de25a94Zyop3Naiu+LcbW3yFKHtXaIHwB
	gGi8nSjTxEi7k0zJ/2K8YyplAswPT9N3afAkXxkOWg1Br/vOuAaPanCt1pkOwKTOz43fFk3ypw8
	gXb9TO91WwQc+Z/HMlbzpC3CcxWDb17hD/LwVpCPbOhbxhv4w794KCN6u/7TJKLLe2c4PVwlM95
	JELWKS0Q+Hi4/FsUm1GULWptqSe1dNQPROFuaFx78K0drGwPoWVOwr4ehxd/GCudoByWZy+3S48
	bR4N
X-Received: by 2002:a05:6a00:1f17:b0:8a0:f375:d1c0 with SMTP id d2e1a72fcca58-8c87c57b5fcmr28897032b3a.33.1796028444757;
        Mon, 30 Nov 2026 00:47:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 37/72] serialcheck: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:46:08 -0800
Message-ID: <20261130084643.1500716-38-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133474
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 45eb2ffa5378 (2019-08-13) to ebc86844b2db (2020-06-25), 1 =
commits.

Adds termios custom_divisor support.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb b/me=
ta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb
index 6b92d9c376..d8525ad6d0 100644
--- a/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb
+++ b/meta-oe/recipes-devtools/serialcheck/serialcheck_1.0.0.bb
@@ -7,7 +7,7 @@ SRC_URI =3D " \
     git://github.com/nsekhar/serialcheck.git;branch=3Dmaster;protocol=3Dht=
tps \
 "
=20
-SRCREV =3D "45eb2ffa5378396e85432872833890b0a1cba872"
+SRCREV =3D "ebc86844b2db5fcc6a07958b6192650f989d0cd5"
 # Upstream repo has no tags/releases; track commits.
 UPSTREAM_CHECK_COMMITS =3D "1"
=20

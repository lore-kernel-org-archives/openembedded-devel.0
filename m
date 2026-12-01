Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18255.1796149591820902259
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 10:26:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TMIYFoJ9;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso4693854a12.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 10:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149591; x=1796754391; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GyT6+iQc5CnR7BVQ2fjI2c9tqH9dRcnkLBdedrv/XDo=;
        b=TMIYFoJ9r8GwDAN3InPkuIEIRhtQ/BW0zMSWHtenD9n6mZ3eLsEdOnbAPk2D9yC/Ry
         YCsXWABVMTWt6b49O69aWBCmjjmY4nEOqjZZelEKU/rm5eHeA4frDRTCp5kChVeKjt3I
         lY7HRXU1zej700IuCoVvhHrvjbvDZQ1emH3Ku/AjVFhNA3SO4Ywq1rD2odfD/lV1SuL6
         q+AoPYa8bWXIDksOa79oE36Of9RJ2mhgfEcRLMimhBruehglrjm+bI/sC6/Gfp8X3mPX
         CrTh+vADltEIUnINu/petG7dGpgnRUr3Y1Oz23IjcbDq4gTrklPSm8CBFpklFQdgcIGn
         KOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149591; x=1796754391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GyT6+iQc5CnR7BVQ2fjI2c9tqH9dRcnkLBdedrv/XDo=;
        b=Bj1fIzNDzQ41YStIeq4TQG8DYhSoVzJVFqRubGi7EzpJ5PZnf/B9myFLbmwJkTesNH
         nTBHIL+pUHnu/sBz2LUGFDwpKf5/gVeLvhzrzFCZfM9oCX/nbSLQpqSaLNEgrcArHyY2
         jzTLSQlWyeR/hkGkZXxYgEZ9jq9ClQx5I2CSwhikKQ+IbyuADjv6xTPfz/KDFkqHPjds
         HkZaX3QEGTACWFOe9pCkuK/Rn7E2QlJpCpXY+lAyDWC9HqIJTwjUcwN1EzRxXeQBV/6A
         JtYAbUC4DVrvTm9BwHUV6gPZ2xAENPmQStDPKUofk1l9EKvn/DkxoocdqbLqDRyFMRXz
         WVXQ==
X-Gm-Message-State: APuU4Z9dqgrKbTgPZ8ab2x4KWzZl9dURkR40w+A93WHijcP608U0lUuB
	xFvbzlpCbnsqxFodAE/HTRT3yrsb+c/kpcDMpLedLWHYePZSe05cEtywVRKUA7/Xws1RlQ==
X-Gm-Gg: AZFdTZdEFw44sPkMl/8QnsiYH5nanWk1UnlU41QpCcrjAf7v/C0ZLGX0DWApGxBIYDG
	VOcryfrEczsa6ne8yY9rOP9eHChK9ujrynZd55C+W7F/IN+7m/P3slLPTcQLtV/rdWPJR0qBGJY
	ElyfZCTGT4zidKsjeGZTTaYgKwAA4SM78jS++XPjmhG37V6bXeJyO8m0vNlnVJm6beqVv+dilWB
	XPXqWttAtGR7y0MfaL/Lg5ucHjHSBulsksim+zAa7MQIYKZRMUXLVKgPOzlZaUF3+KQueb1vHH7
	gFpDbW79St56bCj6uiyuYSBgAgiUe9bgfqEEDzCyCwwK/h3gAHLR6px/q6PrVZ8C5ljUSb4/aGb
	kjeOVH4TxL6xwX/DggvcZyhpzodZaMRa+rUQyPndH7YxkBLLs4FH0gZ+R2zwLES9VWMc+asHawy
	fh79e/AsGc4TCgRIzjcdnqtQFQt6hpXmMjgKTfAfa7RcsSr5/wpqBEcJWqhv6LX+h+IaNyTwLdC
	2LcwHrVPHLFSL5AyY8aXMIXle9QZQfoqr5PPRZoFDMfojKnUaAnPCW1EB+pLF+qxOvypbGXD/Jv
	G3dw9fheDfsaTIOYMza1Ds0vSxSKB6ryHQC86w0+RLJktSzRCltl0SfvsVzUPww=
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr35009638a91.31.1796149590961;
        Tue, 01 Dec 2026 10:26:30 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecb486sm61553010a91.16.2026.12.01.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:26:30 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] pgvector: add recipe
Date: Tue,  1 Dec 2026 18:26:30 +0000
Message-ID: <20261201182630.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 18:26:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133754
Content-Type: text/plain; charset="utf-8"

pgvector adds vector similarity search to PostgreSQL.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-dbs/pgvector/pgvector_0.8.7.bb | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pgvector/pgvector_0.8.7.bb

diff --git a/meta-oe/recipes-dbs/pgvector/pgvector_0.8.7.bb b/meta-oe/recipes-dbs/pgvector/pgvector_0.8.7.bb
new file mode 100644
index 0000000000..450493b0e1
--- /dev/null
+++ b/meta-oe/recipes-dbs/pgvector/pgvector_0.8.7.bb
@@ -0,0 +1,15 @@
+SUMMARY = "Vector similarity search for PostgreSQL"
+DESCRIPTION = "pgvector adds a vector data type to PostgreSQL with exact \
+and approximate nearest neighbour search (HNSW and IVFFlat indexes) over \
+L2, inner product, cosine, L1, Hamming and Jaccard distance."
+HOMEPAGE = "https://github.com/pgvector/pgvector"
+BUGTRACKER = "https://github.com/pgvector/pgvector/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=6bedd2a758e5e1613ecc4d7260725267"
+
+SRC_URI = "git://github.com/pgvector/pgvector.git;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "f37c13f68b57d2c3472b2214fbcff699d6d34876"
+
+inherit pgxs
+
+EXTRA_OEMAKE += "OPTFLAGS="
-- 
2.43.0


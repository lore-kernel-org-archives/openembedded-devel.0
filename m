Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51535.1797864974839217070
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qrRUWBoF;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso2567677eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864974; x=1798469774; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E8/eC1NKYgLBndhs2qOpAgM6ngjmraCJJD83u7ICOx8=;
        b=qrRUWBoFkpg6zLEnArqi3ke3OCKxMsTKq2T2dtM7ugxZP7brqLZAWj+JuDDb4JUP4d
         /i0opuzkjEObVOD3bxRTLNjbhRcjBaQqn9EOcRCA+WJbeh7Yqg/MFt+5XksTQLBFju+8
         A294Hep3BsyY4yN1sM836GmUCy2LjwEOT0z0dPLNAtzGCOyMy3GwMuu26DT0/fNsNL0t
         dcmGHYVPLFa0dDnwmGP6HVCR7fy4hN5kKRP4yKMczt2MPzMv7m1Vx5qR6vsjawxCz4rc
         97YwuSopxuLI40i/ROySsam3bV5szjO3SqWnqCSV8WpjYjIXbFEp0sdf4CbdxKlvK2jp
         f9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864974; x=1798469774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=E8/eC1NKYgLBndhs2qOpAgM6ngjmraCJJD83u7ICOx8=;
        b=rxEegCF+YwkZBLEkzuP5dZd6wGwgKeYETvLSY0oBoANYn1YMvmdKlraKeyqebomu8/
         Ne9l90/akAAtlx1tFgiuipPW61n1xCRzFL1jXQG1qF9DpFqZIC5zynAFPrq51toJmdfm
         3DzwvlgiJkiAFxkuHHjNJZ6yYMfhaREbgKZaSYFZxNqbEvseOfFSQoVcra8v8O5RkGOR
         xwWqVCZONMKX5t771fDeYlDO20yvbbfHGb8ZR0SOuUXnZex669s3ube/HUisIuqPQB4/
         gfb77WoNOFn+VnbvofA5XiYLm7X8o4uqRu0LSW3KySBpixZR6bQptDEHaxzt3OuuNqDF
         7k2Q==
X-Gm-Message-State: AB4q+uElFu3PTO/idJS3UpH5CPKyT4hoSvpLAhBRVp9ooYhbPM28y4v+
	WH6T9+NudX3ZEgJkSjHv484HAXrBt2iXyiWltJoktJlXPLYCkMSE4Ro3ULnA4goeOY/msrYO
X-Gm-Gg: AZFdTZfBJORGASy3m55fC0+0uP+29HP6Kvnx/Dna0uDFNUIjlNht2n7CQ3WBJ6rX7oZ
	ZxITEqLpkWYtyi2CPYT4u7nzrYbuH2Wh38/FU487+AMGa65Ys4WIr5bgAYeIt5J9KP9sHjjICGb
	ZnUt3F0e7rY/BSBnISITlG3G4cCul/TEOcmi/DtvNJDxKqsmbyMkZgY0RYuJzn+hQwda9amHYDo
	r/l3qn7MxVGvHPssJKB1hXN88zajajNc7aMztHFkEm++clyKXA90SlDX2xRfMNiFCjBqq9EpHYt
	6j9T7/sutlXQPzJ1B2cQf4zFvtvDzBL9eW+BH8RcD3nZTTOQYlv+zoS75JGh9EBl9TkHPbBjRGr
	63v0sH12FtzkFGkPmj2U7LY3XF1Z+JnlY7RhVn0oLQgzjTNzrX7Rux/ebVUHt3DtxtpsG4eAwdI
	H3Der4m4w28iB6erEu4GQb29e6azYyzs/VqgIdvHAEmBLnpPoGc4l0bdWrDbmAOeSMor7wZB+L8
	RQLgfn0S4FAhnjwmyCWNiMmAOv5yDmJIPEgQvP99AGvbDoCSpNPnZtAyDHfH6bU7T/7M/cfz8Ru
	bE7ZT+ZNUblP4sf/A6SRPW/FOCqOx/TyuuxBrUQyo8+hSlQKxm0o5EqrVejNnFAiHFckRZn3Frf
	4c0Rr5uGCJt3ImlvsGWWQKnFaIcvMNIZllRiEZEz233UmzH7SoJgjJo2yJZo4uS+ZzU5l1AhF1X
	pC4YVgrA5VlyKLYPDvcjCTFPC9I4oomHzVgtd/us6uNi1mCOyhCop4SUexovHgq/lb+CCXJWbu8
	S3UZWrZfksjvAmFm30LVGBzdESx8Q+VfjKWOeaADmKSqf4iZc3k1ymBBtElojIhrCRTpgagW3yK
	modV+rEU+nJQMCg6PiQwjveU1w==
X-Received: by 2002:a05:7300:8b2b:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38a9a55758cmr11187520eec.27.1797864974110;
        Mon, 21 Dec 2026 06:56:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm24918177eec.28.2026.12.21.06.56.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/3] python3-pyee: Upgrade 16.1.0 -> 16.1.1
Date: Mon, 21 Dec 2026 06:56:09 -0800
Message-ID: <20261221145610.4042781-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
References: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134780
Content-Type: text/plain; charset="utf-8"

Bug fixes:
- Track cancelled asyncio handlers until their cleanup and error
  handlers finish
- Keep replacement listeners registered while an event is emitted
- Wait for executor handlers and their error callbacks on shutdown with
  wait=True, and honour supplied executors regardless of truthiness

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pyee_16.1.0.bb => python3-pyee_16.1.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyee_16.1.0.bb => python3-pyee_16.1.1.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-pyee_16.1.0.bb b/meta-python/recipes-devtools/python/python3-pyee_16.1.1.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-pyee_16.1.0.bb
rename to meta-python/recipes-devtools/python/python3-pyee_16.1.1.bb
index a632cc18ad..0c2512d38b 100644
--- a/meta-python/recipes-devtools/python/python3-pyee_16.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pyee_16.1.1.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b2b1cc8797dff32cec5d783148fceab5"
 
 DEPENDS = "python3-setuptools-scm-native"
-SRC_URI[sha256sum] = "fe092d3a2a66f0f6a277fb227b078d3d849318da9a9d5d2f6576143236e84e48"
+SRC_URI[sha256sum] = "2d72d5f560ee9091502ee07d2dcbecc9e90bc72e588ec877a9ba90e432a54438"
 
 inherit pypi python_hatchling ptest-python-pytest
 

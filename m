Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18391.1795980634121702523
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jyuD6lLY;
 spf=pass (domain: konsulko.com, ip: 209.85.215.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb2893531bso5110962a12.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980633; x=1796585433; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DmOsCoccWdosQYMrPAgqDH9jnoGeu5WHk43GGTzP80E=;
        b=jyuD6lLYQc6d3ptcLO4f8VHzgsF+bUan/YlKghMhBMVY4Asbxtv/kRiuVUnGRfInEF
         uRujyzg0PaIGoO5KSU4NafqfGjHkvEvCAivoH9EeOG7aCltuIVpDH5JMH9NN6nc9aC60
         I9h+DGyBcLnJHuStbQ3KCRWALlzaa20Zo1PxA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980633; x=1796585433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DmOsCoccWdosQYMrPAgqDH9jnoGeu5WHk43GGTzP80E=;
        b=Fg2Uk20Nk3+zNGbvqCSRTdisvNWdQM72r364wdoeFGSPjeIZ797m2ZHe6n62HYtcxo
         axhgsOgRTsTzsOgERegBnBWPebPR0ks8v88+9Ximls/84+qIq9UFO9e1wcUMnAi2cQmU
         uiJpYgCChseR0QXLZgVEiBKZJF3B7Lh2b8RNekNuUMT8w9ApxHvUpibwkow6f8wPkwF0
         EHGCXtyWxFyXKIwijXKvL2uWk6DWKCqjCDEv+q5Q2N5awbB0kZp2IjJ6VuOteK22sxV0
         K6NQ+Quw2BGMCuQkIzNX4Ekb8kgj5BFJIMKcNzXm2fGVlKZDB8qaOcz8338mg1tZ9ayk
         hb+A==
X-Gm-Message-State: APuU4Z8hMmjZ3MIAiTpMS/6lf5J/pDKu3GGeNKUlpLIZGC++mKB1K/v7
	58N/vlQ7r29/EPJxdAWj7Ya2henVqt6sbfqEUXl9rq4s0VUXMK2zG99s3axHeHBPcrGEWBmDCuD
	oyqASaSU=
X-Gm-Gg: AZFdTZcEimGw2oohQJQVe5I6MaQOYbXw8WAZRRrDVKc62sG8r6R4u9tKx5YGoPLNmfj
	kmwYW+5nJg7AbklREQmXRcRuNdAj+cCzzDafToG3gQ7/ucwWSxy/v4fQ7tODFUOd2VdjPiOMBGC
	L+xDM3e0dyFWPTU0gVeaYJtbBygduv31aXCoUsnAHIkmaL1HKn/Ljo8fmeEGca+ri/VduUi1y3p
	aguCaoeF0oy91ZOv5RmAwWK920Xdo4My5kIbxGgoLyZUxf7X5HHo0A7R2KRsjg3+wz22xmSiXSa
	6ONuN7kLBh6t8YtVY5vfSedG/YF8Fl0TFo1RRBdVXTSRZ8AJhov/k3+4gFA7PZfqVHVzi3aX0Dl
	RC4fiOwzsSpGkUDO6wOH2mfoXFt5nLGkqrYrvFiyb24MYhcBcf1XEG6X1a/juiuBIo62/aDaQo0
	6CWSBlesrOAxfRSi0btEqyuRcWsYxEAvU3jhLO6F1wBG31OkIkystUi3Wi1jjt8OR35ZobvJiGS
	daLG0E1yWmg0n/UnFl8qDEPTe2lNOVOG/tHBxjDRSqW/6Pisuk06EvUfV+1WOLNMeK2Ttortbrz
	Ea0avcxyHdUBubYZfAK690WfI4L0D0HHBTYqnXdtedNdOvMpKr5J2Mh3FsXvqpD3HvToTFSelVr
	ww/4NMKhGrms7v9muvOepmA9ky0WOcfR08rU8K5hfhUClpz3fO7AoKSxOfDQ0/NaPaC8=
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b41c9324bcmr28641896a91.39.1795980633467;
        Sun, 29 Nov 2026 11:30:33 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm24086600a91.2.2026.11.29.11.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:32 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 26/26] python3-truststore: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:29:09 -0800
Message-ID: <20261129192919.14731-27-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133426
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. This
backports the pyproject.toml part of the upstream change.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...001-Lock-deployment-dependencies-241.patch | 21 +++++++++++++++++++
 .../python/python3-truststore_0.10.5.bb       |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deployment-dependencies-241.patch

diff --git a/meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deployment-dependencies-241.patch b/meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deployment-dependencies-241.patch
new file mode 100644
index 0000000000..2a058f61a4
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-truststore/0001-Lock-deployment-dependencies-241.patch
@@ -0,0 +1,21 @@
+From: Damian Shaw <damian.peter.shaw@gmail.com>
+Date: Mon, 2 Nov 2026 11:34:39 -0500
+Subject: [PATCH] Lock deployment dependencies (#241)
+
+[Only the flit_core bound in pyproject.toml; the rest of the commit
+changes CI files that are not in the sdist.]
+
+Upstream-Status: Backport [https://github.com/sethmlarson/truststore/commit/187fb20e410ee14d9911fc9ce879603674fc6879]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 64c6a44..100d4dc 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.11,<4"]
++requires = ["flit_core >=3.11,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-truststore_0.10.5.bb b/meta-python/recipes-devtools/python/python3-truststore_0.10.5.bb
index 0fe2c8e9ee..70f04e62d1 100644
--- a/meta-python/recipes-devtools/python/python3-truststore_0.10.5.bb
+++ b/meta-python/recipes-devtools/python/python3-truststore_0.10.5.bb
@@ -6,6 +6,7 @@ HOMEPAGE = "https://github.com/sethmlarson/truststore"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=74420fc3965c4558a4a1529e63c2867f"
 
+SRC_URI += "file://0001-Lock-deployment-dependencies-241.patch"
 SRC_URI[sha256sum] = "30d36967ccaded5cbb38d602c433f53600036c79d502f4533a49b60a03bbefcd"
 
 inherit pypi python_flit_core
-- 
2.47.3


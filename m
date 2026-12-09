Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3829.1796794224992185302
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l1vJ1+tm;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso178979a12.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794224; x=1797399024; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qNWnkOOoUMs5zH0iZGR/EX5qXOVpP6OOcEPHIOvNilg=;
        b=l1vJ1+tmaCtN5BTC3Ft0ILtucPwvwtQlqAwhIQoql5XiPzSAY9DzjRVu2WDfd7cn6Y
         30hpsD6JGzM7T6tVOhgavaO1YTk0n/d5MtNYSjPuE5jqUy1bNvZhKYukF4o3HBuvpngL
         7QJ5/8KW65MdBVvNdVfS5yg+1Z0ubMLZuwF37S7K4sPvSJNtn5axQPvfeeL/QkNSEHTv
         PDsb2vrooRRBkwNUGsWKNZxw7PQweDKr+EHvvomKj00BHeTO3qhxp/ZeznEqAzLiIm2G
         L9G7hqLFPvR30O8Ps0a9HLbhr/15rf7Y1/tWyak0c4/O2YuiYy5oxY7bMDuVhObMxnlZ
         ITEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794224; x=1797399024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qNWnkOOoUMs5zH0iZGR/EX5qXOVpP6OOcEPHIOvNilg=;
        b=ftNvIsn2X5y5Dt0PeO8ydQieSocaza6K8+qnnVX3LNmi7s/bXFl5NLZMOkM6ptYalN
         t9Fr52a/o8TAniS2PPdZ/J9cCh6imAQukhfNht86P5Ffni93quMCv6TKqHTtOt+wVTyv
         /jBX9GMqbRcv2aRdXOM5DR5BymZQm+lZ6IGZoahZU0UvA1aG8rA/kVmVIBiepTBiljIi
         eI/cfahn+dIaQtgJSD6EtwhaYqyEG6LUcTFllV0D6Lb9J8SbJdHi/lbPXK1koTp4bKCN
         ZW+/pufcZ1HgsyE6vLxz8WadxWp3NS175QjB96iHpSRcW0bsyTL9cZ9qXD6udCjCIOjP
         Kz0w==
X-Gm-Message-State: APuU4Z9SdHAa7YasUYihr0VRoMu6Wp/vKRGdkS0WhDK5YoiRkzHSwR67
	lq/B4a940bCOixBK38iTvFK+iXGNxye7NCmDANT9fR20mgu7pJU1SHrcU4j/XJ+s
X-Gm-Gg: AZFdTZdepEO9f+lFYo9Ol5mbyE91Dqy/Qe2JlzfXiVvHzI+dPnxM5GJh6Ss50HyZ1RN
	sLcOjSy09uuTwZeFVRZfLwNDBWjmAn9SclIinzccIDEdFoEo+a4wyeO6vqPWDzr+rPzd8pr3OrD
	j11G6LSm6N3FBwau+2TKaz61BodY0sH700di9wcXKJgWMyXLYfwG7OposcnL1kFMjy2NK7rsuFF
	MQ/s5fgRwH7CpU5SivoCrliQJfbihnybWMipjMufcOn7FHrnqAkW6+NcinZwCu4isHF1f5C7Ioc
	to1WKFdYOEG/J6/jbBXux9FWxelZdp826IghVTcb+q2Zy7D3ovVPheIbfxBHErbMc61GfqyE6kh
	bHlk3Wn+3uM/vd1EiONDo2AaoFjudaMm7xeXFPbrZg3YToYf6TamiNSC8aUjjy38vpCmIC6Iijh
	IGt3hwhKDarjz9AN9xk7DmU3Jbphi+EzdcGPpAEwvTroBJVewjsDK1yRj2LAoXX++cbrHL8ysps
	AUtW+BfMM7q2nDH0AGMWvsnDHmXrvq1b4hVpRz2qPrWtIrLYzimhEYqiG7/4kVekijvAbFwXY/d
	TBWoBOBRhtBt3lYJIm19fw4tlSryqt8DQud0ISkWVEmmxobFwi6Zal6pB3+RHWE=
X-Received: by 2002:a05:6a21:4cc2:b0:3dd:85aa:452a with SMTP id adf61e73a8af0-41c5bfcd6a0mr1825222637.37.1796794224279;
        Tue, 08 Dec 2026 21:30:24 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:23 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 1/8] hypopg: add recipe
Date: Wed,  9 Dec 2026 05:30:14 +0000
Message-ID: <20261209053022.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134237
Content-Type: text/plain; charset="utf-8"

HypoPG adds hypothetical indexes to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc |  1 +
 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb          | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 09f78517e3..1a498d0370 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -25,6 +25,7 @@ PTESTS_FAST_META_OE = "\
     gcab \
     googletest \
     hunspell \
+    hypopg \
     imagemagick \
     jemalloc \
     jq \
diff --git a/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb b/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
new file mode 100644
index 0000000000..a1fa8892ba
--- /dev/null
+++ b/meta-oe/recipes-dbs/hypopg/hypopg_1.4.5.bb
@@ -0,0 +1,13 @@
+SUMMARY = "Hypothetical indexes for PostgreSQL"
+DESCRIPTION = "HypoPG adds hypothetical indexes to PostgreSQL. A \
+hypothetical index costs no CPU or disk to create, and EXPLAIN shows \
+whether the planner would use it for a query."
+HOMEPAGE = "https://github.com/HypoPG/hypopg"
+BUGTRACKER = "https://github.com/HypoPG/hypopg/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=fd5e330374c6705d84fcf650c9daaa1b"
+
+SRC_URI = "git://github.com/HypoPG/hypopg.git;protocol=https;branch=REL1_STABLE;tag=${PV}"
+SRCREV = "9ab5c4fd3701b14ca3c996da360bba9fa5e9b970"
+
+inherit ptest-pgxs
-- 
2.43.0


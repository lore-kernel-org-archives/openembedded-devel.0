Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3833.1796794227394830045
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sSgKKtjp;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so183012a12.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794227; x=1797399027; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gU9PiiTQtoxbW+Jac9ZA9sBxAgWplMWpTDpinA1wzSY=;
        b=sSgKKtjpedPW8pqT3b4e667E6oNJAh96gMposIPkH6qoQrzIpS6+99d8peNxpQp/dh
         9q5FgEziae7/8rrkx0B7TOH2PPKhB0dbYTdKA855KGO5aLlIngUCCh6N5eqjOPXXooG7
         y7PF+EVQbB3Zu0yfpm/8ozDUkqtw2qkLga4XvQ0hWtEDt0Wv4Poh67/OR7CywZkY3dK4
         fPcxqnsZ4Tq4AH+JTXtlIbyef44lGErZGK4THJpNTD/LnDnm2j9aiRna6yi47EX5BTyt
         mpOS8as3+JXJBQNrzh5ssOFuwjZalb67qFoks6k6zu9nZ/yZmSWiHQF9Bm/vVfZMOCL6
         UvZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794227; x=1797399027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gU9PiiTQtoxbW+Jac9ZA9sBxAgWplMWpTDpinA1wzSY=;
        b=YQ8C0ONCazaFuDcPEoGm1fgW9lhKTzynEgft/Cj06CrwihtuDWxbz64WyxhxtCOqCi
         0cApn8KX8OIO//YyfEPWPRwV1s3mRv4281rKBi5despMsePyZHnYMEXBPqncVX6/9DFs
         8ADIDsx5pLKYBMH/q97sgxgjEqSaLPduJsa70O0xHOTnkNO0RUtjYianTPtU5ZqehhuN
         GWxVnux7ED4NLfxFGlVEHdJUlJbFNsNypudqbY4oyeJ6v+7lwoznvMgP48rTwJmBawMZ
         EoAwrvMIN2X2aOTd8lFmPYP5fLPBypma2YyPBes9VtF67tNpoQjfJrJrzuBN7sdw2+8q
         EQ7A==
X-Gm-Message-State: APuU4Z84QsDnxykU6wzio0NwZQ5DNIlWB9cajR95AP71QSZsw5rfLTDI
	MCmSUpC1JORj6FgieiYD1AIWT8EhhRQz6KfUJKZYc048lxud1l8HKmZurofnWkDU
X-Gm-Gg: AZFdTZfpjhVVmaX1JYstQUtavEUzXnMz281/TzykVnW1G8Zdpwz6tNZqDoelglMiv4n
	+2uA/1038f8sV7p5441hrrfD90Mz6bIFGdWzZgRlMFfhgQWsTrxCGObS3OzXcg8KWZrOKg38bp8
	27lTFkxmAI55OurvsvFsex9FKXb+iPSiQkSRtEDqc1BoQ7koXK2y2MXwX33blD8YOsswzRygSuY
	l+V0pWogQITkd2S1Ss7OpmlLbPUudoWpZnjiQom3lTEpZ7jz76PkLz2+ju3Z349XEa0OUQq54SV
	A8Qb5BmT1KKOj0q1teGxvwmEIjMXVJyMxKl9Acfltf7b3h1PDEhTVCXoE7c6bcNMRb9RW5wq8BA
	adtbNhK3DyY4KyMTgu6c9CUZdjj7mCeDwyq7xKMXLkEe6s6iMW2noSOhd8KHFyNgKFQSBx7ys5Z
	02FXVurXz3SInwV7yC7jgelfwbOr1FLSVGp4OraeFadtnnCRsNg2XgQCOTqgD3X9jqo9DCb4qU+
	ojrc6VcmJclWUq8P28lMLizpZJQTwzVp5zj+D5GVkL5lsltcgVt5ZfUF/xoSczCAHWb66bwgp/d
	BobZWiGBX7SW+i7ZJjPm13wPzx6mFcQBQueFtSe8TNHkhZO60kawL+caOWHTKRo=
X-Received: by 2002:a05:6a21:398e:b0:3e2:9025:5c50 with SMTP id adf61e73a8af0-41c5b3dd29dmr1945027637.24.1796794226773;
        Tue, 08 Dec 2026 21:30:26 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:26 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 4/8] pg-ivm: add recipe
Date: Wed,  9 Dec 2026 05:30:17 +0000
Message-ID: <20261209053022.7-5-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134240
Content-Type: text/plain; charset="utf-8"

pg_ivm adds incremental view maintenance to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../conf/include/ptest-packagelists-meta-oe.inc   |  1 +
 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb         | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a8a66eb92b..a7c982a748 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -59,6 +59,7 @@ PTESTS_FAST_META_OE = "\
     oprofile \
     pegtl \
     pg-cron \
+    pg-ivm \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb b/meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb
new file mode 100644
index 0000000000..cc8915c38a
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-ivm/pg-ivm_1.17.bb
@@ -0,0 +1,15 @@
+SUMMARY = "Incremental view maintenance for PostgreSQL"
+DESCRIPTION = "pg_ivm adds incrementally maintainable materialized views \
+(IMMVs) to PostgreSQL. An IMMV is kept up to date by triggers on its base \
+tables, applying only the changes, so it needs no full refresh."
+HOMEPAGE = "https://github.com/sraoss/pg_ivm"
+BUGTRACKER = "https://github.com/sraoss/pg_ivm/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=9802afb4f01687471056ec21eb8299c1"
+
+SRC_URI = "git://github.com/sraoss/pg_ivm.git;protocol=https;branch=main;tag=v${PV}"
+SRCREV = "678c37861080aa221b859cefaca98725646dbf7c"
+
+inherit ptest-pgxs
+
+RDEPENDS:${PN} += "postgresql-client"
-- 
2.43.0


Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20533.1796156222677193925
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:17:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aTulIfOf;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b600fae14dso4673421b3a.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156222; x=1796761022; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qnUvQUeyKWADDVmi7d/6mlYU6kw/gr2uCWwe+ZuWvU=;
        b=aTulIfOfOABIOaesjfB8I5j9uyFFKoOjNZKJCOSLRAZDihWH8l+vC4tIwLu2Vr1ohy
         JTuwLB8iLnSSoeVCf/zKTaS2tfdBmG5hIC52RXBik2MZ+DQjHbKNadkJ0LQviMjd6hu2
         0iKo5HTQfT+bWBogOKMu/RXpisF1aC8A+qswsbYdB4g96u6ojL4PAdHIsVFgjW4btYrr
         tZEwOBZpIIFekswdfh1cf3/y95mMqSnxE69j5WvOUbKYIyg6ERkzoscNI/0ucuHLNYEW
         CRYm/SD0wYDqQr92ftfGoyLTKaU04SWhWM/Hpme4U5IpzxxeKh2ZL2lcy6rc6cQktR3P
         kIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156222; x=1796761022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qnUvQUeyKWADDVmi7d/6mlYU6kw/gr2uCWwe+ZuWvU=;
        b=jm6u83FP4YAmxEy/0xmAvTsKhRtdeX101COKzQRnq0vsrHlmUV/ZhKNFTN53qASnUA
         bz3xRN55hTJQHSl6EIHr0cY2Ox/EpD9whwOmsyBhemxtPxoIydBVu2iUYQ+cmewU+KTD
         iudVxt2I+DmMWoQdtzHFfvIpvrJsxCK85BA3JmQ7OQjfCL/FDTgb3R0ERkgyUIIeBoIk
         AdZKFeIZ88+OhkOjw331Ay6tolxcHZAGDVTgO2TiGqpDPZLEGQ2ZbzASI6jkY3hJvOXD
         ffw+XJq74HtR14gl05tRZrCFe8Vj30QtZEaH1ejWKXHoT0UxoPDkiCrUIUtD3D3scw4c
         9kHg==
X-Gm-Message-State: APuU4Z/YZRIUIYuayyXXJNXvHOYCBjp+7Dmbw41LnNTpiy+oWxMnySTA
	vnAuRpjEUJh6P1Vz7zG7AhaIpKHpPJCphG191GYe2g1YkyaRN9OajjJk9aGFI8IRF6rzmg==
X-Gm-Gg: AZFdTZeVUsUXBgIxLtXcNyKTVqY3dRf16hHjY5+jgAhgPfmYoKTB8NVpJbx/QVgGKFK
	qgrj0FMQYPibuQeoNQ2RDuAPnUWeHOdOQGS7GYSVrDu6GygWkzZS+t3KYzvSfPHV2SCoIcg1CiW
	2F5sUkqAYE6RfYFxMGoFfY+RCP5EOgb5Ug7idDzYbFHTjDKo3jLQ1EvCmYUzdzwKsysqGc+aoRc
	A9G2VRrykMXoeCdf+HS4uUeQ1fJL9QUTnacGVeXQOutoarlrl8sJbGwuYvx2T3/gX0fnBLtIs3i
	5dzf7KECXHCLBr78+VzWvFFxP8KcgkJJK8NXez1ZbIH/hDfpg48cz/Os5b009jrpmRV9yMUhJkS
	AXVNcS5iw67s6EVmE2R+EkWYdCA2sugk00ZbwVcsSDGT1HKOtxEmB+fR5VU1MqNI/DAxeBwfh9L
	vFVug/AcFVYTTDHQAhg0WNS4dqD+FwKISe/hCiDwfyAlo0sB1A4NuqZE909kGxofKQmTX4vQ75v
	YWFCJow54PMHk6aBkEoPMR7OP5Z/8upMcn+nyXDDqvM/51kpo3unxn9g7IgSwaE9n0XoyseD9tq
	nmOw5zsNzD1zgiBtmRmWrnVIOB7btCYkpG9omGTrtB8q5BfT+V8KnE2q1UOlH28=
X-Received: by 2002:a05:6a00:10d3:b0:892:a02d:b6c8 with SMTP id d2e1a72fcca58-8c87c28fabamr35317245b3a.22.1796156222016;
        Tue, 01 Dec 2026 12:17:02 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm20571597b3a.33.2026.12.01.12.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:17:01 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 1/3] postgresql: package pg_regress in postgresql-regress
Date: Tue,  1 Dec 2026 20:16:58 +0000
Message-ID: <20261201201700.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201201700.7-1-bbnpreetsingh@gmail.com>
References: <20261201201700.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133758
Content-Type: text/plain; charset="utf-8"

pg_regress is needed on the target to run the regression tests of
extensions. Give it its own package, so a ptest does not have to pull
in postgresql-server-dev.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/recipes-dbs/postgresql/postgresql.inc | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-dbs/postgresql/postgresql.inc b/meta-oe/recipes-dbs/postgresql/postgresql.inc
index 00545ec74e..cf7ffc134e 100644
--- a/meta-oe/recipes-dbs/postgresql/postgresql.inc
+++ b/meta-oe/recipes-dbs/postgresql/postgresql.inc
@@ -359,7 +359,7 @@ postgresql_fix_sources () {
 }
 PACKAGESPLITFUNCS =+ "postgresql_fix_sources"
 
-PACKAGES =+ "${PN}-client ${PN}-client-doc ${PN}-server-dev ${PN}-timezone \
+PACKAGES =+ "${PN}-client ${PN}-client-doc ${PN}-regress ${PN}-server-dev ${PN}-timezone \
     libecpg-compat libecpg-compat-dev \
     libecpg libecpg-dev libecpg-staticdev libecpg-doc \
     libpq libpq-dev libpq-staticdev \
@@ -421,6 +421,8 @@ FILES:${PN}-timezone = "${datadir}/${BPN}/timezone \
     ${datadir}/${BPN}/timezonesets \
 "
 RDEPENDS:${PN} += "${PN}-timezone"
+FILES:${PN}-regress = "${libdir}/${BPN}/pgxs/src/test/regress/pg_regress"
+RDEPENDS:${PN}-regress += "${PN}-client"
 FILES:${PN}-server-dev = "${includedir}/${BPN}/server \
                           ${libdir}/${BPN}/pgxs \
 "
-- 
2.43.0


Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.677.1796582669727698979
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:44:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AYXUjhuV;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso12584025ad.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796582669; x=1797187469; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHkR5IRxsatRTezgjl9K6vbOOxG1dT6M97Z59pEgv4A=;
        b=AYXUjhuVJvBPW54tXZS0eHJhsLFzYbXonniXjVDfL14jMFzilUGKfSdAWMleGt/nlt
         NWLyAB97XI0WE0aDJd1Gu4xmwOySINq0uCmynLGjVXWw8xfoi9FOePyHxgIZuwsPGrRE
         GmLgNjsS3FKHuiPM9t2QPcgJV28TlSNP5YjSTs2ZKqeP6Dd9ZvSwWp0UobSWFMs4P0QI
         Jk8ZoZQMyuxGF7GfU4VPEfiUSSdGHUKYBmHajWKOK6HtPbBp/LHXhmZc8VTOKvUU/+o3
         hrLfznCChfrYai0jc6WyPGew426kIReoQ8xJtxHcMbechrT+49WpefVJ3s2PfpkG9ILM
         72eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582669; x=1797187469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHkR5IRxsatRTezgjl9K6vbOOxG1dT6M97Z59pEgv4A=;
        b=YrhewKEdUEW9nL5jaRVUdBNN0Ac9pf9mIUJ/IgxAdjhZhA2FQSMGS2fmt3ciprUkoS
         sP/thc+4SkduOm+V9ZbS2EGE2iW5PecHI+qboeNlkRmB/zOGzT5ty7JTcP6J9/04nz07
         G6mU0+vAZ2JZ9lLWduGrh5lc7WD5C/03pZwQ/ny5Yz4NKR5uJWE8agMqiWOnO1psZ0lq
         6F36DwBKnTfsxBG7hnMgAw0tk44ILg26a3ywIgiQTNRy9eBbIANMhBeMBChfQZNybZ3P
         kk9qAgdMC2g7itJJU7mcmpOSdzPxAOWBzM2ZV+jcvGwgZpbEmMQZ6AO3qBidUgSKmsXn
         RfQw==
X-Gm-Message-State: AB4q+uGAMRfe15mBJF5g3P9ks6l+jKlX9EiY7eviuPRX8e7eGJeTYsH8
	cIZ513WvdaZx+0rJcAR6ouHNGDY3s/Gkh5JKy3Qpq+547sxvM4dnXQfhm13LRGUG
X-Gm-Gg: AZFdTZeQ/4E5SAfbhqRjqzqxdmJ2ak8R1/RGfat2WlKwP8F6w4Nqiwr7Isip1d+azKG
	M7QsbeS7Tm/rk1EImVmEWIka4JwFYcqk8mZNyCIhcw704qRIu6UwX7uP9vQPM0PG05NUTygXaUm
	kvmFA7ZCCQZ7XRs8LVBvQm7RgjvrAXfNNaltePeVRZX+otFwk277iIw1gR41Uty32aKNw7FnvZg
	zY2tOo+j/suLXV62yj6PLDfCHyHGKUl8mXctiJjxROsvGr6esC17p7kNUrQr0fWpS6YAfhQyS8/
	ardfeOCHD84NJ28sUKwNMyiAsQo09GAq3mPshXXHTq+M47nNglvjJ0L5HytkNQJXsdPPFYnzWbn
	O5KE00UVKvuQSkwc55rpzlrLPnQYfNxn89MQeZUDd+/zbfdtPrkqtn6OnH8jsv6nOaEIc+fC57Q
	jciCWXQLmJ6/G1g1OZdzCdlGPAZJHmbx9ftbUGryhar0TvMFugNi+JTmF2lwoR+fc6zykjBtmt+
	VyicNh8XKcRN+XQXupNVCjjfPacAwmB9xSNlrC27jPHVjig4eTMML67rXh0UESd7zHFJFFp67F+
	nONL59QokLRG7Rqu3xpkzQn0O9U8s1779hw+jWXCSWse5VbHZc6p3M47VRzcP7c=
X-Received: by 2002:a17:902:fc8e:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f1ba24fe83mr80251565ad.61.1796582669091;
        Sun, 06 Dec 2026 10:44:29 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm36011495ad.35.2026.12.06.10.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:44:28 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 7/8] plpgsql-check: add recipe
Date: Sun,  6 Dec 2026 18:44:17 +0000
Message-ID: <20261206184418.7-8-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206184418.7-1-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:44:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134159
Content-Type: text/plain; charset="utf-8"

plpgsql_check checks PL/pgSQL functions for errors the PL/pgSQL compiler
does not report.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../conf/include/ptest-packagelists-meta-oe.inc    |  1 +
 .../plpgsql-check/plpgsql-check_2.11.3.bb          | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a0c5babd76..2d6deffefb 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -61,6 +61,7 @@ PTESTS_FAST_META_OE = "\
     pg-cron \
     pg-ivm \
     pg-wait-sampling \
+    plpgsql-check \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
new file mode 100644
index 0000000000..5bb4ceb5c2
--- /dev/null
+++ b/meta-oe/recipes-dbs/plpgsql-check/plpgsql-check_2.11.3.bb
@@ -0,0 +1,14 @@
+SUMMARY = "Extended checks for PL/pgSQL functions in PostgreSQL"
+DESCRIPTION = "plpgsql_check is a PostgreSQL extension that checks PL/pgSQL \
+functions for errors the PL/pgSQL compiler does not report, such as \
+references to missing tables or columns and type mismatches in embedded \
+SQL. It also provides a profiler and a tracer for PL/pgSQL code."
+HOMEPAGE = "https://github.com/okbob/plpgsql_check"
+BUGTRACKER = "https://github.com/okbob/plpgsql_check/issues"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=ea648cd65ba33a15b34c3b1ca0007916"
+
+SRC_URI = "git://github.com/okbob/plpgsql_check.git;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "e4ac8784f36d9a5730dc014d75e222130c3e2441"
+
+inherit ptest-pgxs
-- 
2.43.0


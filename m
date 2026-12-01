Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21205.1796157132208294164
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=dEtm54gE;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so155508015e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157130; x=1796761930; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1HjNnTPt2FAcsLJR8W66QT01OK3QQz3ZF2qnW9H3caM=;
        b=dEtm54gEuLYqUPT3gSOq2fbBSOAniRHmgKlGQQuYffYCi6I6KZc9I+z573cMT7pcll
         HvjWp0C/YBblTwfU7lOQDqQhvBcZ8JOnD1qh9qfaaaxeLjDffXVq02tqonO8pQ6hYHLY
         8kkFS7ZQjMsFa4s3P6fkDeH7qoUnoArNdOVxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157130; x=1796761930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1HjNnTPt2FAcsLJR8W66QT01OK3QQz3ZF2qnW9H3caM=;
        b=MjNaoexo7QcIwNACOhCS419VrFTd0SG6XwHddByXIi4qLepEgJ3RZFqW+rldSgwLOR
         US/tczX9bUi1iehz37XSyUtmNFwYCj1SZV+lq/ec9ZYALFWs0BGL+mpyYEat1UrDOcB3
         rxOzqCw2aJ6p/O3XDfj9UznvnuDr5ZLWHxcExOdVs4iM4BjRLb38InS+VNmvRePDUYpX
         3W63xDghPZEotHTvWmYOm0BAiIbVgKbgXa+cOsnFJSs2oCoyii/6JJd1Ag+o8mETBE6j
         ZAXgKury2PSkB75S4E+B/5uI0Ekjzt5wiYQyPrXxYmqGt8tc5E0rU/r5S0agN2l1otvu
         MUxQ==
X-Gm-Message-State: APuU4Z9R32D6md4kWb2gBvkupQUGm5aSAsj1CwUe5tq7lv9u+yiGsWB5
	I+Ri9+KPcTGdEzi/akkedySrbU+F66zCTzT/7xpe4c15mrILK66e4vrCmbbvSYPr3T8yjapQGlj
	z2vFM
X-Gm-Gg: AZFdTZcEoBFMXnScp8LV/snVGRgEAGQfs0gBTeh6oQlXfuKc3JOVnaGA8oDHC5ZiVGo
	c3S2or1MqgOORs/xZ3cRAwLWz/6nBJjKdeTUjZhyOT+vfmqb1SVCa11pEHh8ld8JOQBNRv0G3hj
	imEO4BfLA65KTrdfLfZkJVvOjs+kUqWWuEMttv3AhIU7oY6aJglUqm3AxTQvAbwYCQSmvb+Oe5W
	HXcinEDb6fR6lYNpR1FE4o5bTJtUwtYp2buAASXB1syP65GzmmBqlHJq8cgrLsIxVqYO/H2PWnQ
	0SzX5/EAzqW1QEL55apK+a93cLyLypVVkDJiDtGPKkBwSyR2KHrSsXm++DtT2FHoMnkJndrwxgf
	99OliUBLG7m3NXzH+Zp+VPYpGIIW0p1RbUNyFVJMrkK60qurNeMp4jwKe/ZeYkR+iHO3kuFe+b+
	ax5esl5MwwLTqV5Mf+Pod+6MAulI13PNsYq2D6XcIZAxUqicGA8+4pCKWruCYBRR7ISRddM6VWy
	sg08OZIJj9+2UG5NntkaLpzGEyvyusrgq9tagYbG38tCeNSSkRdHtrpCJkxc4YLnjFvaVwgvjRS
	nPgF4TFFNsVL+KVHsIjh/hjyqrD7eYHRqUS3HvR0ndGxkaTT8zoCOcCpmcp9h+eneMj61kZRA+k
	ptGgKG0aSQxR7zppnkgGmh9Amxd7WO8JXbZtWv1zs9aU0DErO/eKfMA==
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr758211535e9.16.1796157130530;
        Tue, 01 Dec 2026 12:32:10 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:08 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 14/18] python3-regex: Upgrade 2026.11.25 -> 2026.11.30
Date: Tue,  1 Dec 2026 22:31:41 +0200
Message-ID: <20261201203145.3954930-14-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133777
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2026.11.30:

- Adding clear links to the unicode documentation so that users can
  find the valid values for the \p{} syntax
- Ignore the case flags of uncased characters when checking the
  firstset

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...{python3-regex_2026.11.25.bb => python3-regex_2026.11.30.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.11.25.bb => python3-regex_2026.11.30.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.11.25.bb b/meta-python/recipes-devtools/python/python3-regex_2026.11.30.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.11.25.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.11.30.bb
index ac9be78eb5..ef8f47dab4 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.11.25.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.11.30.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "d3ea8d9698f13f3fd08c65f9bed0bb07bcfff80b61dfa14d86b8cc398f886588"
+SRC_URI[sha256sum] = "6f40525f29f780b384f85511d83c4be4ae3832ed1a5eb786cc13cf3d62a7fef4"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
-- 
2.47.3


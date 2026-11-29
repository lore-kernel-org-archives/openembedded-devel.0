Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18123.1795980599992753130
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=uwta1qHU;
 spf=pass (domain: konsulko.com, ip: 209.85.214.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f046b0adc0so54965905ad.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980599; x=1796585399; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mYGA24HdFfcYFXgsIvZwHakvssfd8QncqoDtpMdj0U=;
        b=uwta1qHU0SDXbsN7M0LRhEaMGzoG7qbKJMEowf1awMhbcBcyEEw1KaDY2VHE49zv1u
         KDgANCPNzjoP0pS08ZXqVnLLs+DXswZB/m0W2MlujVeJ0o7iqh1CNjiOlXIUM5OFQucI
         ovGAKXBX9U2x6XpRJOTO72L34Pmvn2KaSuNKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980599; x=1796585399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mYGA24HdFfcYFXgsIvZwHakvssfd8QncqoDtpMdj0U=;
        b=jaocSo/WC7hsMNU6QNXnROcH71pYgcJk9r+1ez+SDo913ehG+SEVeFHHH95UF5CZkU
         U1rXsv0/mOp1F/2+LNv2EKut5FF+X6Elh0tHyNDfswWYy3P6sN8CtVtU+A3gRpAxWrpc
         LKX6HP4zRXnM8bMmrLWZ7/j1Bp2jNTmNKI09j2Zd+fSg1UZvXqTRbOQxYUcjWEhJeJby
         GfdDrgBfnxHY3qHX4mm60MTFUutbugN4BytFFw/hjNmnIdhebL9XXNpqfiWzP/gVL0sR
         EsSObrSQUhJWZEquNIHQVDPCBsW32/yTtGHMbPrFWtaUqMxYvrMAwmB7Vmd2DB+9igmG
         b1Ug==
X-Gm-Message-State: APuU4Z8OvvPKQgJKvS18xhMnEvd7iXxHMyZA/ApoSf0mj7VCLPK3yphL
	T8MUrYUEErRYCEEX2C/baVB80ce7h0YxUA+3uSfe60qnYqs+KkBFwNYqu5C9/JVL9WvEazazw8q
	YEWlOPxU=
X-Gm-Gg: AZFdTZf9m98TNPk7VmxFCWe68mKiKX/6fRqLxQMqW7dCDGIethaQeVl6KSs85o8X2sa
	Lk4lsoj5PU3FmlQSaRzkyVpvW3fm5UvQ08Br2nPnzQAeOSyqD2zPga1qNESgIauTm93TCoqKYFf
	y/02U6nHUUsalUTLvuz50v67Esm6RAcAsUxKDrunr/g4YNsf/G2EZTCJlBm2JxGp+4v55wMIW9t
	Yyk9n0NwvJQkEYDYDOo4Y4oND9B3O/gvJPAzBfFy5fsJkZ+KAHcQzmtkegy4DXFZ/1i3P8US6Xn
	UACXYEkrdMVZvdamy9+88Vhf85lSSFRwQpTD9aOLUfK2MqlRN6YPn09O5IFYJb8cYUjFsWGJUmP
	sl2oR4zomXtmUNyCVri7isMGJhTDSVwXpSkGt/LIeWpKOsLFRTH/GLO248R5ODw8URpkU2k1bYN
	NM0bqT4DJ7oX7/eYGSjYFLELGZaqnzCqp8DpWbKExTuko07Z/AVe8cC0qBkzmVvJ2l/UQWcF6by
	KcchA9pfEQEaGHZbvnR3Zfqw9+f78yULcgcG/xaJYvq5A7zDkyYy5E96w4aK9jKT2i7gQKRSYl9
	uzQOyTlfWO6BKzsHOvzS17D+333wEjctKTzawmDPz2j27+v66eBcMtzR/l5LPBfVKBzRS0RxwY4
	raBqWJBNbbOg0nUJAlhxtZepLl52dpq+l/0ZfEJGnzOdRBT6VH7jwmScvftbrCdOajw==
X-Received: by 2002:a17:902:ce0b:b0:2e9:5059:4468 with SMTP id d9443c01a7336-2f03ef594efmr310747185ad.7.1795980599359;
        Sun, 29 Nov 2026 11:29:59 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm147392825ad.26.2026.11.29.11.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:59 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 12/26] python3-mdit-py-plugins: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:55 -0800
Message-ID: <20261129192919.14731-13-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133412
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-mdit-py-plugins_0.7.0.bb   |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..8577115c1e
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,23 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 5d7b19c..b030062 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.4,<4"]
++requires = ["flit_core >=3.4,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb b/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb
index 2b9936003c..f5baeaef90 100644
--- a/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb
+++ b/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://github.com/executablebooks/mdit-py-plugins"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a38a1697260a7ad7bf29f44b362db1fc"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "26d2179227aaf4d1dc7acffe7a738cbd15cade6b5a61cff0a2cbf9fed93efede"
 
 inherit pypi python_flit_core
-- 
2.47.3


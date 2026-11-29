Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18373.1795980604913393485
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=SdxAFfpz;
 spf=pass (domain: konsulko.com, ip: 209.85.215.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so2127360a12.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980604; x=1796585404; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwAkZMDnqIJRVKofN9Mky6lMixQojyXEDAzMJwkuCvM=;
        b=SdxAFfpzHfIA40zD55db9GZ0rfqQ79nAqQ9yESqovoRCK/1CFUqq4xO7bBybaHyVBO
         hjUYfYDS0m3sLiF3fW2cNkMhoY6ONkzQjS8oG26aYCDkklnZoS2pwSa6yOU7AcSFb9y+
         ey80zFKNhp2a3pJ4i6nYqWM86MFF8D8XeVuxg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980604; x=1796585404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwAkZMDnqIJRVKofN9Mky6lMixQojyXEDAzMJwkuCvM=;
        b=rO/A8O4E07oAwo3nJhFx4EDn/gt1APoTyLlISBmS+ngA17Fm1iSTTmWmROUtBWrB9x
         mmwteAC2Nh2WxeAwe7tqJ6otidAnalvoCpcTrC6IAg5oIoNthsRd+Ec+DoY6D3LUuZ/p
         qGfGKnVlRfmAzXe0XyS4Vl72qsRqSjug/v6aHO4pAfzIBgUtliqKOv1o0kRDaMckCj7a
         F4djcOZfMpRMc6Kst2tctF5+KHIpw4kCgW5uL9Qj89hEZMHQhN/7F8kLI7mzGIJ2g4uu
         CVHZJMhTZ2HPAPoJrDuF5Hr4GMJrjveLmxO08OZG7VljvtL8sgMv+iSC17nEZcw1KGM9
         zk5w==
X-Gm-Message-State: APuU4Z+bOwQVUSxYZShleI9G4Lm7n4EJIgNJFiJ6IlRfOTWySvD+oRLb
	BTtkX90iqFBC/iXlkAYiDllUe8FOg7+P+X7JTnzqC4TWx3VkbwREoyyLeYQ6inMQEW2WFn53hIj
	mNFuTbSw=
X-Gm-Gg: AZFdTZdlQv5qMziEiCor7mx1TxvngKgDDvg5AkYHDh8pZqIq5OC5Hn6mk845cu3dpF+
	KZcfQsG3ulr9T2GmlnrJe0dFwLuRpS5JvQQTpk7jg8/rAdKOSHn7Rnr9HfNRhxNa1EJigy3O/cN
	ajM1+Huxh93+3EhX2sIMyYoL86cVFRw2eHs+Vhq/hFA/6FRU2PD5pnib1Dcovc/Hvydmv39qFOg
	95OeTbelNddZ179IXEzRk1v0Es30PGO6m/MgGmNfrtdGhptLQdtd24Fkgiz9kPNRbVh2IJEYKaw
	B70wFin4dTz/wnojEmIVK3WKUo8YQZ+vXgUHEwbKm5d3oefGvQ1DAI5WlIGe+uYytXCriauQgQf
	jO2/y/KsHxBpSo2eIp+qDj2LYCwER+YWrJolfgg/WVfB0NrOPgn8KAghFBQtkqULPRavKRir/R9
	LzpYbgLfPFK28L+Dp1NY1ETQvw5uEG+RQGADzLQwcmX2q3IPbyEla7+/rs7LfOYJjKlHKsWMJJ/
	dYdIVgqxGVdqvB18wjnkkUzc2QyghV8rrkW/tybN1wQFguTJ/Rt8GJ0D32JmhMLarcJlKgOXj8j
	FzYJP2jKJSBwDAtmoKbH/BvGLGdFECj0CELVuZt98+ghse85lfMU3OAUAYqO3K+wHMFqUiei+PS
	3Qf35TOiwOSTKGFr8nSHqbp+Q1Fj0azsPk6apfgsi8WBBlzLbBuMIOCCaASFwqRfzxZU=
X-Received: by 2002:a17:90b:39a8:b0:3ac:b764:8521 with SMTP id 98e67ed59e1d1-3b40a60f535mr25135466a91.38.1795980604303;
        Sun, 29 Nov 2026 11:30:04 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdea2aed207sm10156171a12.11.2026.11.29.11.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:03 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 14/26] python3-ordered-set: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:57 -0800
Message-ID: <20261129192919.14731-15-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133414
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-ordered-set_4.1.0.bb       |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..e0a8d804c7
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-ordered-set/0001-pyproject.toml-allow-building-with-flit_core-4.patch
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
+index a15e706..8bee880 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-ordered-set_4.1.0.bb b/meta-python/recipes-devtools/python/python3-ordered-set_4.1.0.bb
index c5750a777e..6bf273ba81 100644
--- a/meta-python/recipes-devtools/python/python3-ordered-set_4.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-ordered-set_4.1.0.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://github.com/LuminosoInsight/ordered-set"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://MIT-LICENSE;md5=3bf5e1ad64c0d99032c3143361fa234e"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "694a8e44c87657c59292ede72891eb91d34131f6531463aab3009191c77364a8"
 
 inherit pypi python_flit_core ptest-python-pytest
-- 
2.47.3


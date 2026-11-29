Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18111.1795980585322133157
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DWohFzd7;
 spf=pass (domain: konsulko.com, ip: 209.85.215.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdece95eca4so919565a12.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980585; x=1796585385; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9A2r+cCmH9QjANpUVIX30MHlCcnsFc7LBt/0fb6ZzE=;
        b=DWohFzd7PrKmrpJI0wDdEV/QE84JwpQgWWXO1v4eK1q9J6x9NddiT42by8CcV5CP1e
         dhkCfaI8rSHnbJV3Rt+xCqymE2DNWMaqigBlL4rEBlBGWZxz8nNt3Ao6JDheY7bz9g7o
         lPbDhX1ptZ2MF7lXTa3nIueol+tL/JiEgA8Cc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980585; x=1796585385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9A2r+cCmH9QjANpUVIX30MHlCcnsFc7LBt/0fb6ZzE=;
        b=ijYAQNzXNzoIrWWMO/zFlLUzx8O+aFPnrhleinXcKPMcPDdLDUYAyhtfzcgBVicxjv
         X94MDGgfIUVdcvSe1COgwB0lsKTgapCjgEx3nfBAZcIYVSdmKp2uEvku+Y67kso0ogYo
         FZGpcOlRm/pLBE+sSdmjiRbLgiaYQ7VplMw/AlhfeUe3RGWo8l4lcB+tQNStHt/kH5FX
         axf39LTtiOhIjNIdWlvou7Kab0At6hGgk41x/ETPWla1bcO/fyj9JFTDWYj3U0Vr+ehK
         SV/455U3UiUEU85+NvTkDmPQFZV15gffirqsR4lyR3uk47OB+zuNAZ1S/nzDKRo+RSaD
         ISsA==
X-Gm-Message-State: APuU4Z+qtc8CqCETZIMKxqGugqvkyK9Xhxzj+MyG4RkW3+N+ggBnuiG/
	Uo0KzekIfxhNd9OiwGZ+UscUumAq7te4n+SWhzi2jYFEMfAHv+X8C15X15tGHzMKUZnOou+AFhf
	Wg1Zp
X-Gm-Gg: AZFdTZc5J+pxJw2Gxq1myjF6TUOXHjnBYV0+CxLTJVwh3c1lUGzXYLUcQqV06c+mnh2
	HCiTtheIxCHkAsrSV5hJPk+7xe44wwfL1XKFdL5EqCZzsSMT4CHotJ8tHo8DuAUaz9G2TKhGjz3
	+M2rc1K0eD2SKrlj480bKGHAwZvyjy3WL+H7g8p9zRbtHisoVX5ZukE2SR19vbXuJG0Ogkr6PZ/
	btqBJgseAJ8hRFiz+pq6DkAfUwWVIb2hhU5wQEDYGyPXoRCIQBs8hva038tq6UdMDrxMi0+Ky4A
	w8KGrXpJwealHtDOUd5nDiiscb+RlNsD63dQ2cd0a6lVNG/Ap6OwQw7NO8r5r+GYmt1QWBBYDK6
	8VLp9n7PeNV2t5UJZ27f3ba+CBjLbs0KMW0W8D1djjEM8Ttz5WnW9natuVkmBVPj+f3n39U93cE
	1BZq4r+Hu22BU+qbAKJ/fqdUiv9aE4ROYCW0taTyyZaripHBgBTjHMY0Vpoq8bq94di7MwM+PGS
	HKcz/IkQUEvTlZkmuN9Y1f59WQXjU9f699G3OIwhq+shRZRldl/C0GB6/GJYp8MbUPfG4yiWzCv
	ULCW+kHNhNrz8Qgv3sf2tlsWVzBhHnIcEUXPd3HIPnV8dCs9os9Du4A5D3XvDEB5TqdNjU3bBIO
	X7PW2H5XcI3oXwY+q9KDoHHtmgJ3AyP7Z1LuMXXyb6qyyjie57IwAPQrh1GAmMOqcr6fIeiZoCv
	PBa6elrDi3L4Ku
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5728d2ed0mr1736041a91.50.1795980584685;
        Sun, 29 Nov 2026 11:29:44 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm51683098a91.12.2026.11.29.11.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:44 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 05/26] python3-backcall: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:48 -0800
Message-ID: <20261129192919.14731-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133405
Content-Type: text/plain; charset="utf-8"

flit_core 4 no longer reads the [tool.flit.metadata] table, so move the
metadata to the standard [project] table and allow flit_core <5.
Upstream has been inactive since 2020.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...use-PEP-621-metadata-for-flit_core-4.patch | 43 +++++++++++++++++++
 .../python/python3-backcall_0.2.0.bb          |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.toml-use-PEP-621-metadata-for-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.toml-use-PEP-621-metadata-for-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.toml-use-PEP-621-metadata-for-flit_core-4.patch
new file mode 100644
index 0000000000..5c86baa316
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-backcall/0001-pyproject.toml-use-PEP-621-metadata-for-flit_core-4.patch
@@ -0,0 +1,43 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: use PEP 621 metadata for flit_core 4
+
+flit_core 4 no longer reads the [tool.flit.metadata] table, so move the
+metadata to the standard [project] table and allow flit_core <5, as
+upstream ptyprocess and cloudpickle did.
+
+Upstream-Status: Inactive-Upstream [lastcommit: 2020]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 21c0b58..550405e 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,16 +1,20 @@
+ [build-system]
+-requires = ["flit_core >=2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+-[tool.flit.metadata]
+-module = "backcall"
+-author = "Thomas Kluyver"
+-author-email = "thomas@kluyver.me.uk"
+-home-page = "https://github.com/takluyver/backcall"
+-description-file = "README.rst"
++[project]
++name = "backcall"
++authors = [
++    { name = "Thomas Kluyver", email = "thomas@kluyver.me.uk" },
++]
++readme = "README.rst"
++dynamic = ["version", "description"]
+ classifiers = [
+         'License :: OSI Approved :: BSD License',
+         'Programming Language :: Python :: 2',
+         'Programming Language :: Python :: 2.7',
+         'Programming Language :: Python :: 3',
+     ]
++
++[project.urls]
++Homepage = "https://github.com/takluyver/backcall"
diff --git a/meta-python/recipes-devtools/python/python3-backcall_0.2.0.bb b/meta-python/recipes-devtools/python/python3-backcall_0.2.0.bb
index 18f52dd06c..fe6d34d30c 100644
--- a/meta-python/recipes-devtools/python/python3-backcall_0.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-backcall_0.2.0.bb
@@ -4,6 +4,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=40e56b724d016484a7f790ec826d3ffc"
 
 
+SRC_URI += "file://0001-pyproject.toml-use-PEP-621-metadata-for-flit_core-4.patch"
 SRC_URI[sha256sum] = "5cbdbf27be5e7cfadb448baf0aa95508f91f2bbc6c6437cd9cd06e2a4c215e1e"
 
 inherit pypi python_flit_core
-- 
2.47.3


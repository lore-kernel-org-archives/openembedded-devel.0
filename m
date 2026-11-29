Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18114.1795980589126148899
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=X7RdtMSA;
 spf=pass (domain: konsulko.com, ip: 209.85.214.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0464dd6b6so58545225ad.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980588; x=1796585388; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y005Y0sg05n0X6egPa3zTt0PC4wRo53+ac8zXFE3hl8=;
        b=X7RdtMSAh8x04TjzPxe3R+SW3jsBhHoQnhIf3/k2p4YNiLLywSG7KFrghG4DZpNeOd
         HbKj8V22c1oyN9wrkcP/AFQmIfq0rIpu0ynpfnnQDq9PfGbpyi/qHiuCig62iP7XSdWT
         0cIVIbN8VNQBVuGef8soeBeFGdOBpYJGxKj4g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980588; x=1796585388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y005Y0sg05n0X6egPa3zTt0PC4wRo53+ac8zXFE3hl8=;
        b=t3DdzGI3KfK8Re6xaCt9Oo1EzU0NY81ZugxpJB9QV3bS2vrBLPkyXzvP87w0zZ8o+M
         to2kbQ+7H5Cv73zWHnZVnFIArwTd0jUV4/acwY0yLMw/TmNYDO7YYHUEP3aU9M32dTCo
         rB+/4xjMc8Oxslu40KFYm+w2sCwik2QLO99EBy+L82MXbAYO/LA4isAliW5JSnGvThvL
         q8UKki5dkjpRRtDYI7FcpnjfHqmz5UjDhGpupPuMf2qO8MCEV2OrvB29KPgZgF+2GEpE
         s3j2KCz7tKr5HfpI8bn2SpRZVbafcFpOpY3I1lMbOjQ3kyK41Ynxeh1tgrRcY6DUUGxm
         +hdA==
X-Gm-Message-State: APuU4Z96usr/yOsxw61xdiZ3QXTUzQfVF45Mb4FGoXavbbQcFjG2eYfF
	RfxKV0wogZIx07IbHRqrm0d4KkWKq21tEqXzD6O0bWB/8Mqn0B28B6/9fDBPVgjE0C2B6At2pRQ
	3sIiu4gY=
X-Gm-Gg: AZFdTZeXhg10LTxSoCOsbe6Z8B/g5GjAN1pi0UDypVC+ZgEz3S5cqsWJLZw49XvdZCD
	GUU4YZm21OiKc3fGg5YmheqPlucroKbJOP+Qb9ErmN/jfjWA+JFkEVZgS34sn/KYZAVTa7t7xWe
	bBOfdIH3JH7gbdDixcyx/Za8gDjHJjlN9v6sRP0/+eK4mtqG1CdW+YtYhDVE5ju4daBkuEzHmSq
	zDaj3bO/v4lAkxx3TvCXPg+CJG1ZMX2TQ6VF5NITx12ZFTVSazhImHNdKaOskGJ1DdELWUxY3lz
	JUtWKtxqgf5G4sMC00qjITVignTxbLeXvi957sXSi6y06hiFJgvjIdWm4KHUqwLU9Bx17XTPYLu
	wScIAnpLcHAdZz6WIFCEeo6INy9MFQqwr/+MCGxaXZ6VmMI5rI4eRiBcP1EQIBSBqfJPzBqj60B
	r9b92Hi1Om1nmFqUUm8+buquv/B7tky8q1iT8Yz+xB8NCM2ab4U6FdBrBq3b2lEX/vHjokMnIJY
	a1AgC6w+e74G+Fcr7M3/jAJnSs23OFfhi5kWoSEXm4pUrYEezeM1gtWJTavbl9HNQHcHUJpduo7
	trrLq16v8sbBHUPwKRN/muiQQe3KYtbrjkdlCyvWjW5+nT0JewjJpmPKZyHT2yarz9aWWaioxjC
	Oz0LI9x6/PMXtJ5Q7hT9xdUe2GpIrGFRKq5sN5h5sX3J4VvkAGdbanclzzxemnlYsXQ==
X-Received: by 2002:a17:902:dacc:b0:2ed:3f47:9691 with SMTP id d9443c01a7336-2f03f18c744mr310553675ad.42.1795980588559;
        Sun, 29 Nov 2026 11:29:48 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm156533805ad.1.2026.11.29.11.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:47 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 07/26] python3-flask-mail: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:50 -0800
Message-ID: <20261129192919.14731-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133407
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. Upstream
declined the same change, as for the other pallets projects.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-flask-mail_0.10.0.bb       |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..98a8997ddb
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-flask-mail/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Denied [https://github.com/pallets/jinja/issues/2232]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 5b9d713..65340b1 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -26,7 +26,7 @@ Source = "https://github.com/pallets-eco/flask-mail/"
+ Chat = "https://discord.gg/pallets"
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.module]
diff --git a/meta-python/recipes-devtools/python/python3-flask-mail_0.10.0.bb b/meta-python/recipes-devtools/python/python3-flask-mail_0.10.0.bb
index 2054e0483a..1a5b2703b6 100644
--- a/meta-python/recipes-devtools/python/python3-flask-mail_0.10.0.bb
+++ b/meta-python/recipes-devtools/python/python3-flask-mail_0.10.0.bb
@@ -4,6 +4,7 @@ HOMEPAGE = "https://github.com/rduplain/flask-email"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=201f2b80112efa61b78515bd54e9f138"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "44083e7b02bbcce792209c06252f8569dd5a325a7aaa76afe7330422bd97881d"
 
 inherit pypi python_flit_core
-- 
2.47.3


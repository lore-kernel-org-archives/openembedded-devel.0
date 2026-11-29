Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18109.1795980582924908857
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:29:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=XCAvhAeB;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4551057b3a.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980582; x=1796585382; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nji55CfdxjaIwtUq2ae3Ae22bK0CU/6MohGVhvwFGGk=;
        b=XCAvhAeB2lg2diGWtuBKhAiQ23/wMKfWu15Muew6SMGhZsB2c0nKyKeTdCo6uwkn7Z
         BTq1LjxypDDW4rnKJfr43YYirFcJyj6HWGvaCTX9jgNeiY6Olg3uVhkKMcrP3JvduJLG
         i2SMq+z1Zku+nl8eNMgAIuXb+mS+rNsS+YPVs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980582; x=1796585382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nji55CfdxjaIwtUq2ae3Ae22bK0CU/6MohGVhvwFGGk=;
        b=0GP0xdA0nr/cqmlGZ0bQIw7ExrbN8zUziOI683OyYoXUIYKg8CSDY4n5BiujVQgWnc
         hGbnSPRMGQfoSyepXdV3sMfwxoNpJN6VvByG2Mq966Bgas3TjfnwEWSG3j2c0RmNuDWS
         YYCRxLaxwiLWMBsx4MLGH7gb0TUaoHcnFinjqzZ8qi8XI6yHox31li5MXJKtOsZko8HT
         ag4OypMWxQMYzKy7SDTaxsouvONxA0dYsqeWbam4ZkdHVief3ZVBsoU1vGrMiZalWdaF
         IrqzqhqSMrAshXG6dVOx+q5IhC7OszgybY9QYXaqlesbNuIcX7Q+JMcVezn0UvOXRZyt
         BPWw==
X-Gm-Message-State: APuU4Z+PCtqbc8LwxApAWqj5FunZn9lHzq1fima8Q1U3+GfHAww6cl6H
	1hB6HQTdEhgNwGENNcCZm7akPVVOSqqzQ65iNgNaMH56cXfNFINR3fXBTyiNAfyFioOVn+gKusq
	g7koSpEw=
X-Gm-Gg: AZFdTZcwFHisuiq+2u02EP5+ffTcZ1BfjiueXrF2H+94RntCoCBH0RoUd2BAMyoIwQS
	zIHVVhHgsMhclc034L9Gwc47SNlGvf1l3BO+HW9O53wh5Nn7swwcLvTI9Ao64FiTs4k+AkljrVm
	O8Fxsguy90Xwez6lZijygefINE2kPHFV7vtbEo1upNltcG4yewMgVEkAvwRymP61poLXqITD7dR
	CzzYDAVHe03qrjF2t08tMc9ywPY8DNOWx7KHL9Rh3xtosdwm+WI2HbXBoaBKekcLBDwoFVdI4JX
	D1tOsoWKHXiXlUAcfQSssHy7VFUBkTbyLZRAvuzJ45WBBaDdw9MPluhW7JaZcb7Up2xHDgLtEg1
	yWkLcxGtb4ebdysMsIFYOTJW3bPBJ5rYGyg9iXDvLh0GqNbwDx++90QkQlLWqcEK9jYVwBUuBns
	FXYZf3kJ3j8ecdKPFqmgn3NaRaid1G9cpI0bCJzUhRFp2+op4mMY0k/epMdrVYAlZjcHX0NStxJ
	ZamxpQQlx9wp60K9j3jtRa2RJUQlR9SWgtFxsfNTPtAt9auFOVWvtyUezXxX49CoIcNV81MAQO2
	TOWO075tqYc72M/4WwMXalHhSc7RAxF7kWw7Jzo1hoNlXL8Aw+QmKzDdQRUMMSlFnw+FVbHWbY7
	g+2+KaU34p1wqyawMSJ2li9vaXIrbmxkKJ+7jyhkQ2MbioTmG7wPlM3nGwab6JAC35w==
X-Received: by 2002:a05:6a00:8717:b0:89e:779b:d03 with SMTP id d2e1a72fcca58-8ceed599789mr11978885b3a.6.1795980582189;
        Sun, 29 Nov 2026 11:29:42 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm16035784b3a.57.2026.11.29.11.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:29:41 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 04/26] python3-asyncinotify: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:47 -0800
Message-ID: <20261129192919.14731-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133404
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 22 +++++++++++++++++++
 .../python/python3-asyncinotify_4.4.4.bb      |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..7dcae5bc2e
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-asyncinotify/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,22 @@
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
+index b87e15c..f766b2b 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -39,4 +39,4 @@ documentation = 'https://asyncinotify.readthedocs.io/'
+ 
+ [build-system]
+ build-backend = "flit_core.buildapi"
+-requires = ["flit_core >=3.12,<4"]
++requires = ["flit_core >=3.12,<5"]
diff --git a/meta-python/recipes-devtools/python/python3-asyncinotify_4.4.4.bb b/meta-python/recipes-devtools/python/python3-asyncinotify_4.4.4.bb
index 5a51601f47..8b9234f944 100644
--- a/meta-python/recipes-devtools/python/python3-asyncinotify_4.4.4.bb
+++ b/meta-python/recipes-devtools/python/python3-asyncinotify_4.4.4.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://gitlab.com/Taywee/asyncinotify"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f75d2927d3c1ed2414ef72048f5ad640"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "a8afc92bec6666807ca50524156fca22655325cba6e2b51d842b8ec0d399c708"
 
 inherit pypi python_flit_core
-- 
2.47.3


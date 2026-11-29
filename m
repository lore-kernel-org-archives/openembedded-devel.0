Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18372.1795980602313312580
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:30:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Y/8ILVk4;
 spf=pass (domain: konsulko.com, ip: 209.85.214.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f041f88577so51904315ad.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 11:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980602; x=1796585402; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ty07pKZzjVFIrxsuCCM4TeIBgDsG7HBrc0axUSyTeRM=;
        b=Y/8ILVk4ZKvSp/PsQdnunW5GaVGp8s/p3+1lUvHRKbOP5If0o0+jh1cC1vpPIo3H3n
         Y89uFZjvn5JGSYDp8KlOL7NON6xzq3g7CZJD/8vsxFOaObAGdC/h2XPFdJJ15ZsNsJz0
         54UnjJwss7BXwd+Fh9llyIJFFyFXE5qPzJLGQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980602; x=1796585402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ty07pKZzjVFIrxsuCCM4TeIBgDsG7HBrc0axUSyTeRM=;
        b=Lvzumm2XE4MwtyLUxTnDTAkjvYmhWTZWkoaMzHoxTUSjwPz3DRWE8GbqE6ilWHTEDR
         Beho3Bw/HR/LsBcGjXT6eVOTvVjvM3QK7zCwUQZ9psaOx3Qm07NsJM5rwx24xF4fDBoh
         gNQwth7g+ChS+dAOPFZlwHTlT2YixmVTQzjalAcnUXji6lJ5BgXpxXdrnGs5ebZFH44k
         zg5XrDN6iIZ62Dh3zIRGoATZmt5exZ1jgYnc2iifhE1xrZ32SGD509/+sT+7aVzPJvSQ
         7SttkY+nKXTjXpWJE9Py0iOur2nrEQloEPecFHM+QO+1B6XBKMqg3W6bfPfcmLNGNm8X
         RRxQ==
X-Gm-Message-State: APuU4Z8Fuxip1qd50WXHWBPJKXUtoeCcW5G4vVIqCPub5DyVjTgip5CK
	HOrNLiupeSVYApKZwtLm/1Nseyi4uA+nWk8pLobU1tHYV3V7yvRdqmqgc8gOixDBn1VSyDZUKr8
	sgflPHiU=
X-Gm-Gg: AZFdTZeHCp7AdgpeYruUpWx/01LnYI/QfvWWiEe7jW89N4XQqVXMRhjpzyeZ1kw1/le
	Qu3wN9NJ+bcTHlzKIotP9PwwKZO7GqgNkCJy3r1jCcOsxzpDV7maKq8syzVLn9CakFgsTlYDM6B
	dQVshoqL/gxlrhpntjCm3W+cpNobV61ZAjzxSyW0vpyNENX5xtdqFdmEPdr2nulRfwSNh0MDGoQ
	2+xWQ3Qf0D0XkVa30XzI9yQNvFF1aS9Z8hUZB/VuyDAKAN3w78PrQivS8ekwaMhzXFvwZKy2MuS
	BzEK5+HLPFiCRaOwRRoNgmXC+j0uKxSVw1hBOnNGlZ8JTXI/82chklT6hjGNQ4yb0DTuLvmhR5n
	wYIuLLFfRwbp3jS9dowISg66fWwRptI7KM1PNaEZ3a+kRS/8mtN2nfiMLoptKuKrUuXCdMb+6s7
	8oI0H+m/gevZYS2ODciW3DjuvsqOiJpz4XyTxfd43//bKYcwTFHZLyOcQBLPpf0HvAKt9jzc1fH
	Cs/8jewxCzb51F9yqz45b1oWG5GAPamNzcwrUytfJelansIRi0zWN11iJFdDdg61x6dgfPz+maq
	BIIrzs8XS6rk43hIii81kdionwHAxWgYIvJthHYRnSGTxjP63bkN4+TFuKgVHvS4nCp4Tgm0rok
	/jWwWUemsuRtNMjKVlplNt+5hTo60BsCb5ZrcGWQwhz4pR/mnbs7pzuqW6i7TTWA0Bg==
X-Received: by 2002:a17:902:db08:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f03ef5a24fmr343707865ad.2.1795980601712;
        Sun, 29 Nov 2026 11:30:01 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0f8sm151787885ad.27.2026.11.29.11.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:01 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-python][PATCH 13/26] python3-mdurl: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:28:56 -0800
Message-ID: <20261129192919.14731-14-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192919.14731-1-tim.orling@konsulko.com>
References: <20261129192919.14731-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:30:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133413
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-mdurl_0.1.2.bb             |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..06c27fca4c
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-mdurl/0001-pyproject.toml-allow-building-with-flit_core-4.patch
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
+index 916a588..7e1058b 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core>=3.2.0,<4"]
++requires = ["flit_core>=3.2.0,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta-python/recipes-devtools/python/python3-mdurl_0.1.2.bb b/meta-python/recipes-devtools/python/python3-mdurl_0.1.2.bb
index b5b3c2ad50..66f1483319 100644
--- a/meta-python/recipes-devtools/python/python3-mdurl_0.1.2.bb
+++ b/meta-python/recipes-devtools/python/python3-mdurl_0.1.2.bb
@@ -4,6 +4,7 @@ HOMEPAGE = "https://github.com/executablebooks/mdurl"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=aca1dc6b9088f1dda81c89cad2c77ad1"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
 
 inherit pypi python_flit_core
-- 
2.47.3


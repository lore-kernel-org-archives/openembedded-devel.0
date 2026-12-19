Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10339.1797657111085208170
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NVAvR1qQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3904506eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657110; x=1798261910; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=01ZYJqhP+lYqpOcKgW7Unaz/NSrFpNAgP5zpkY1Em08=;
        b=NVAvR1qQYSBQCfj4dIeKudrcNrjqiuSC6XdJy6rGmnOeLdtD1/39EIwznifWdKki66
         kUE+FDotBXbGphkE1yKaodHZGqE9SG8pg4UrVe+P+JqEU061++41//scQmJRdickaGTx
         COTH+Tmkd/VY+ns0iVNlsldCS/jfzr/9z13At08k7zJHrBtbgnRXcuWryiH+aQYcWo5B
         RXz+2LdAgPF3hXlBcwUHQIZOsLihWiZQoKni2pA5sGLEePWmwWISpjfKb8wnxrePRwkp
         z4PkfGM5VcuDMglhC4Gx9c28siGQaIxRWfSKboIwzst3/QwN/fuwyY6kJqJ9v0MPbQyc
         3hzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657110; x=1798261910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=01ZYJqhP+lYqpOcKgW7Unaz/NSrFpNAgP5zpkY1Em08=;
        b=ktR1sLCx6mgmuaOwi9tDLhW5AEt+0LsZ3wCSRTqeRw7BbsdL8by7SOeKhMdHH9tA1i
         GEU/pBqeZh1udixp4u1K9C2NPdjoIhu5HFtIw1+aI2DEsE+R+/Ia7B7BLo8A/BPSVuoq
         /wSZY5hK2VTSI3QCSMqQvP/xv475aKRZ93GDCaouOl04x4emKiD2w2O2hgGYrLYj8LwS
         n06d2n1u6zPTssAQug7xOrFtBwORsVTnO71NhVnWRH+mWwcdfCO9wXPrY4SFppxJ20/Y
         r0EQmB3mzFjxJUPcZZ34jWyvpfYdRnB0ivachwil24mEiFRxjak4O87u0p2t8wTU45n5
         Hfcw==
X-Gm-Message-State: AB4q+uECJLdStNWWn4YsDsChDQslir5x4yXlg9x/EnQQVPX+jCNN4AlO
	36gg5DrWJvUE2gsiLAhE+XMV7XOecS2K2A8J8cn+DssswYUXNX3WWuSwUMq/lkog4ew=
X-Gm-Gg: AZFdTZcBCeAbZsuTfi9rq/6mmuSTlK+d+XW94/NlHXn8gzx4I3GtaymZlYncsz4Q3t0
	7hCfyeZBUGQC2jO7a3PzyMerz4l/e7kbyrf7ZLQz2CFOueQGrUduq5pvLw9q8L8Xb2Oas0i5DyV
	9Lr3/r9/QWhMqArFpNV1BPROgl5l83Jak2pefrpEE1vF7R3UUQfxYrjHjNyUqCTnO4He6tlRPmK
	72CuXU6DSyOUE73z47R0+1hWODNS7RQ6KPuUtNdE5fod54x8WTPz02tuZ3LwuzBHHLnOwGkjsFx
	kOxKqo5YV1Ul3ib+BcFKpYa9wjxacwV/8wug/u+CWWwiLHCQVyo9qsuM1Mtg0KYAKVWvwbZjXkq
	pnbi+otWOGT1gtrinJPnST7u9KKC5iheD7qntw/QHiqEk0jLmALW3FyLlZWaO91Dumd86zgiGKN
	+LsYUmClLKug5qrOfB642YJp1NB6zzFNsPol36yh5E+vMLvL18gN7PBvYcIkS1SLn+l6IzCcn06
	6iEqNrYj2Oq1+skWeAk7Cu+6tQYT4IJIdQZ0DCNCpbSEdrPTV6jlF1z+eB41muB9wbGZ+sB9xde
	BOAABaUEcbyg0EC59RybfGfRgLa3fwQ9tRYTyDawd95Uo8Ddbrz5/DUfyTEdC/rZsRdUQpdVdi2
	qH6trVj/zPtPscwZjRKAaaq3kHJELtRgmT7FTbvDLP2JYwlutk405IiMIcg+6pxyabT88qVExe7
	VyOPhR6FQMvPjlLqDF2evy1L27+cQ9c5H7WwDGZ3Wi+6hqkqZBxGxuX0WhGc9EFY9RB4SPUSNip
	GFdvUejI3H9s5z/o1IRjYHAHuZRqYdm+jYlU+lSPm+8E2A5lEkbCprO5JGCSKYEc42fUswusQzq
	3Z4qYC9vxBTYMkSM60UqngXEs3A=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr648608eec.30.1797657110437;
        Fri, 18 Dec 2026 21:11:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/32] python3-mdit-py-plugins: Upgrade 0.7.0 -> 0.8.0
Date: Fri, 18 Dec 2026 21:11:16 -0800
Message-ID: <20261219051144.75146-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134671
Content-Type: text/plain; charset="utf-8"

Security and bug fix release:
- Fix inputs that took quadratic time to parse in gfm_autolink,
  amsmath, attrs, texmath, anchors and tasklists.
- Escape env["docId"] in footnote ids and links.
- Fix an IndexError several block plugins raised when the source ends
  with an empty quoted line.
- Some rendered output changes: tasklists checkbox after a tab,
  anchors without slug-able characters get no id, deflist line breaks,
  escaped colons in field_list names, dollarmath at the start of
  inline text, amsmath token map includes the closing line.

Drop 0001-pyproject.toml-allow-building-with-flit_core-4.patch,
pyproject.toml now allows flit_core < 5.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 -------------------
 ....0.bb => python3-mdit-py-plugins_0.8.0.bb} |  3 +--
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch
 rename meta-python/recipes-devtools/python/{python3-mdit-py-plugins_0.7.0.bb => python3-mdit-py-plugins_0.8.0.bb} (65%)

diff --git a/meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch
deleted file mode 100644
index 4c77a4b608..0000000000
--- a/meta-python/recipes-devtools/python/python3-mdit-py-plugins/0001-pyproject.toml-allow-building-with-flit_core-4.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From: Tim Orling <tim.orling@konsulko.com>
-Subject: [PATCH] pyproject.toml: allow building with flit_core 4
-
-flit_core 4 only drops features this project does not use (the
-[tool.flit.metadata] table, sdists from VCS and --setup-py), so
-raise the upper bound to <5, as the flit 4.0 release notes suggest:
-https://flit.pypa.io/en/stable/history.html#version-4-0
-
-Upstream-Status: Submitted [https://github.com/executablebooks/mdit-py-plugins/pull/180]
-AI-Generated: Uses Claude Code (Claude Opus 5.5)
-Signed-off-by: Tim Orling <tim.orling@konsulko.com>
----
-diff --git a/pyproject.toml b/pyproject.toml
-index 5d7b19c..b030062 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -1,5 +1,5 @@
- [build-system]
--requires = ["flit_core >=3.4,<4"]
-+requires = ["flit_core >=3.4,<5"]
- build-backend = "flit_core.buildapi"
- 
- [project]
diff --git a/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb b/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.8.0.bb
similarity index 65%
rename from meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb
rename to meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.8.0.bb
index f5baeaef90..f5174d84a8 100644
--- a/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.7.0.bb
+++ b/meta-python/recipes-devtools/python/python3-mdit-py-plugins_0.8.0.bb
@@ -3,8 +3,7 @@ HOMEPAGE = "https://github.com/executablebooks/mdit-py-plugins"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a38a1697260a7ad7bf29f44b362db1fc"
 
-SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
-SRC_URI[sha256sum] = "26d2179227aaf4d1dc7acffe7a738cbd15cade6b5a61cff0a2cbf9fed93efede"
+SRC_URI[sha256sum] = "7a6e8cfb7e01906ea60ac6d81b2375090a06e32484fcf2f6aa55dd56b00c3c26"
 
 inherit pypi python_flit_core
 

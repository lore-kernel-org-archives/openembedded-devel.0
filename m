Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4807.1798097496573019946
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Bo59actC;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1668811c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097496; x=1798702296; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Omo5MKTRgbcQudllRmNC20nqjyk5TQk9PgqMmkmogk=;
        b=Bo59actCdR6xUddp9UVenrZ65S80QisePLHaUbVOPjjLegXLMH91pzQsnm8zT3aPrj
         OyuA5ej+PxDDysb8wQXQse/FSjDvZ6GDQhMMKa97aO78y4+Ie6LV9pdhlfo2Pr1fkF5s
         LsoEzxhcmG3w5KaT4hi4cbJRlgz3BXGuDDop5XZN+vCAPxK0BGVSjHQ6w6Rd/nrrPiZk
         FSKx5t2qdcshOf5ZOXOzRbA7VbX6EWiOQvVI25ty7bsaP6194BjoqJvqlBlasMHokMTB
         QsE9obIjAAfc8h/MwipHV2VyXsWmuH5dPF1f3j8TRKVVqe84i7peUOp7mk1mOi/qAtJu
         dM/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097496; x=1798702296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0Omo5MKTRgbcQudllRmNC20nqjyk5TQk9PgqMmkmogk=;
        b=dHsNP88HiA78BLVNyy7XA66uXikO8KLbXlJpL/4onNhtRVuARlLNLxjTAxYKt2phAu
         NXitLdze3uv4wixiGO2RgrZLEwp7daPSYQ3O0Et4n1zm9D36QOqWcSPPElu9aqeBAL+r
         Vx5CO1RQUCLlpTNmJDWvQ3Rhp2dK6Y/acCp3nS7z2kpIi7snnxpaOJfZsRWLfJUV0Pat
         X6pbSkgvpJPz37P4h+Cpmq0xxk4MGsHl/EfS2fuhdLyyyHG+MqtTugycqU650EQLNHlK
         M8b72NtTAiqQ4SBZG+x8/j0Fftx9gANVBQWsj1fHuZKOSyGQKodqENz6aq9OVGDI14Ao
         YSgg==
X-Gm-Message-State: AB4q+uEuk904gnGa9pktxvf6zVJGH24IXmcSgwj1+458go6llzpV1CoU
	SHCa0LGje94Buvvb4ZjoGfGTjR3wDhX34Hv2t5CyrL6OcuWfYsiNDUR0CrmUqNXFjnakXcQk
X-Gm-Gg: AZFdTZfkJI3PWesmKuozQVL2GPmV5yrTz+INBgepGfacOHOX5PiZqOC4FG1c8ezR7M9
	+jqqGbBVdzZ/qkwrzF1x6kUoq4t0PvE6oY6ceApbfZFqqUV7mW000A8GFOUVQanp0KuTFIuG8MF
	EzNq2WYk4RudRMTDOtn/gRv3wEldK5g4js9EuFN1Pb5ywqMgI/kyMnuWXqbpj6cR9QYLXlREJ3S
	uBv3ah3KA4qO7d3p/hmMdSvlmaRcuhEKPanj0lQ/BjMCted/QHhUOIfKJKLoOrOpsVpWm6chPqx
	CQX58BygLFzFKAS6QkKL/nv4JTK/YM0SitYq9ZE8N763lGdIUyXAVHvrjVOhtcK+4xdlk6kD2UH
	92ETEGoUwSVPw5i9IBm3w5o7AlCsL2VpYAJdsM9T5+tzZ5Mp0E0sVOUiaODZSW2tEygSCcYtaRH
	AYEr4UrPRAll3uazZ1rh0kDgCGhPwxw7PnYSscVxVhCaCMTZd83hCzN1bXUvOtXX9V2rs10XNzo
	Dp7MH3Zb0j1rGvyuXJ4AfzPYi4JEwz8RShpFsdXBHdb2/0VH7Qw8qym+jk8Vk9EMUJ0Hxfq4RKd
	lJWRQtkFqO5sBRboRku9yT2jSaYCjLOYwrIg692DayphxFXfUToydFpsf9UNaLEaFB8oMsyR2Il
	umm31fpFau4samxFYBzqRz+2hmWGyRKayJmzGqBzFBcBLKTIfiAOh8GqMIy2i0XSVSfj/4GpXDF
	1nBHxjBhYzUszOFJXzLWDHAANhLWeCDboFi+P1CBeYNu2uG3VqWcZGkUUgmzWtmP5eCU1QX7wva
	UuXxZzoIquHNl1EBuy2RdKtcTfRbrd71pysc5QYvTiQNn4a3gK9JKJLw5AFSb6DZkI+ZaJU2uth
	y79aK1MNlWnAor9fpO6PtVijRQ==
X-Received: by 2002:a05:7022:b147:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c9b96cc5e1mr6494344c88.29.1798097495897;
        Wed, 23 Dec 2026 23:31:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.34
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 06/17] zabbix: Upgrade 8.0.0 -> 8.0.1
Date: Wed, 23 Dec 2026 23:31:11 -0800
Message-ID: <20261224073122.706848-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135002
Content-Type: text/plain; charset="utf-8"

Bug fix release, notable changes:
- Fix server crash and hosts monitored by the wrong proxy after moving
  a host between proxy groups (ZBX-28376)
- Fix server/proxy hangs at shutdown when the database is unreachable
  (ZBX-28115)
- Fix Vault secrets on nested mounts with URL-encoded '/' (ZBX-28501)
- Fix building in a separate directory (ZBX-27178)
- New StartInternalPollers option; PostgreSQL 19, MariaDB 13.0 and
  TimescaleDB 2.32 supported

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../zabbix/{zabbix_8.0.0.bb => zabbix_8.0.1.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/zabbix/{zabbix_8.0.0.bb => zabbix_8.0.1.bb} (97%)

diff --git a/meta-oe/recipes-connectivity/zabbix/zabbix_8.0.0.bb b/meta-oe/recipes-connectivity/zabbix/zabbix_8.0.1.bb
similarity index 97%
rename from meta-oe/recipes-connectivity/zabbix/zabbix_8.0.0.bb
rename to meta-oe/recipes-connectivity/zabbix/zabbix_8.0.1.bb
index b66967b71d..0ac2ce0d73 100644
--- a/meta-oe/recipes-connectivity/zabbix/zabbix_8.0.0.bb
+++ b/meta-oe/recipes-connectivity/zabbix/zabbix_8.0.1.bb
@@ -27,7 +27,7 @@ SRC_URI = "https://cdn.zabbix.com/zabbix/sources/stable/${@oe.utils.trim_version
     file://0001-Fix-configure.ac.patch \
     file://zabbix-agent.service \
 "
-SRC_URI[sha256sum] = "55469ac599fd1443370ecf4288655d4d62109ad3a686711c4f3e0d428338ca77"
+SRC_URI[sha256sum] = "0e4f5255ea8b7a46898e066d4eb0b4b8c32709de6ac4d60584085b748e953d23"
 
 UPSTREAM_CHECK_URI = "https://github.com/zabbix/zabbix/tags"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"

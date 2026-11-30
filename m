Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.43049.1796073570422343418
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MF1RQ+Hg;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1741770b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073570; x=1796678370; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=054P8sGZoJB3AfkJzwWEni48DTw6w3b3wsIXUC5LPug=;
        b=MF1RQ+Hgyie/217qd1P4EUVo+7+bjmiN4IQq8LQ8vOv1vdcDM9I67GehOT8y9AkX/n
         CCCGcyelgwoqW+Q6EdcE5JhwrBCDCTN8O6Nhi3+VQF+jLIkw0xQaoKxk+F79UjVrA1hp
         6MGbcjTc5gzfJRW9qms41gb+ez5TwZazRQU7JM3xbyBG5zWqCv6cB1ih/ySLjThz0ba9
         2inAkQeo3nq16ea6E61jZu/oQ97UxQuDSEmPwLD71BkNEyoOGNINTV4VJc8WHS3Zt9Y6
         7Xutno+RV3Inon3qqvzNWlzR0pb+dzpRvlFEIRywbUqDZ6Nobb/sd28pwoMWRj6BAjZH
         H5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073570; x=1796678370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=054P8sGZoJB3AfkJzwWEni48DTw6w3b3wsIXUC5LPug=;
        b=VevNWRf4PG6RFXbxwij9sBDFUYEBlfCwe19w+QyPNmxfRiaGRBFQdeWbqq7l+thuj7
         MDfbIoTs693t459vcBVI18SYI59R0XmRW7UIL+tASc9i3gkeGvEo5AcMnoWU4/qYv4Hv
         ihw3fgUeY6BVJao7w01LwtJ1cu8GXbVsmwjTsIee4fJ0upTdvccTv9OqRG5IdNe8twno
         pzTwikwJG+rdeITu4B/849lkHmRd6VdoERRf1pKucUqb92NJz/A44tzI4YFn+qRCFiDp
         udmyXjPqOudR0KnVgGTAa5Cq8Qg9qJpqaANgtF177bNOq2xULpHnv0vwjSygI3YuuBdD
         FR+w==
X-Gm-Message-State: APuU4Z8u9e9IdSqmy8E5p8UWyk7iJFCA525yHi/joMhso5JzQgH7V3+J
	uGGwHHLk6B+jx3eH2Bl4V90SkC4RSAqGbUPGwuXo9Z+/+o3X0e1wNES9dCNSNPCe
X-Gm-Gg: AZFdTZdjmtNOtotJ+S9qz1KIENpKRp0l5c0u3H4sJ8kHu6thMY/Dqa6rrW3NoumqrQu
	cgU42fGaqgLYtaAzNNN/RyO6/PKho0b8xrK/SXGqAl7OZO0UyzwPzCdkBptnB+cPyXri0HokyJZ
	y4zF269kKC+EvYLGDFkyoB/7vhhWQI+rElaspPUQIuIe043Mn9qhZLpfMnAj8ED/oxr3bxbXBbK
	gDoD3LZikxQmtvujQiZU8H3SWAkYSKdPalVEFhWOY5YPGr5Dr0RWf/x5HG5LkQSgMUFLf1ov/Aj
	79omBlnnG3P3X6TFvdXLPgbChY7r7MQicEUJiPh6BwAJbHn30SWkjbMDeNvwCafnqjg/yHCZ9SH
	RySG2plLHUUICjW51smGNxUUDJ1AKv4NRxFXsgyOx9qXhfI1duCvCPRu240NvNzdvZS5tOL4gDl
	EpGLH1sM2dfv99kk1qOVhJjPtz1uFvU/qUsM54AWmnkDge5UC4paqyjUaxqOcy+cd7B6WItwbfc
	rIcGfEA9Qf0EkrBq6QvwSHfA8sW7cSxQ4cOml351tdBoNMcDy1ZYUxgYFA9lHngPfR8e8fsjIm/
	RvCUpBxkYFKn58MQeqqdlbC88WaE8pmGNRay2UaKd67tRJySX30uoG1GF6GqsgKvrXB0SQLfcKY
	9QFDcgX/6UrOFVhwO706xMGtTYMujwvnPjLcWJc0OZanPu/ZyQ6HLtAYxaWhw8dT2VfQySaGq1m
	A5+y2I6Wo2UzHxtUL2adOS9fHz04rJX/LT6Fo5VnYmegXiKeNLJJp1mUAR5vKL27Rz1d87JxCMr
	99UVScYuVZIo/Ue1GqFv6Cx04E8wLssNYJ9ZgNcH7rDqleqzxEVH6z86/mVMjIyCabEn0S0rkzP
	mcl8JlAwen+IOzi9t9/yUjanRA==
X-Received: by 2002:a05:6a00:4c8d:b0:89f:6989:cb9d with SMTP id d2e1a72fcca58-8c87ca503b8mr31940725b3a.35.1796073569691;
        Mon, 30 Nov 2026 13:19:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 8/9] spdm-emu: Update to latest tip on main
Date: Mon, 30 Nov 2026 13:19:15 -0800
Message-ID: <20261130211916.1887290-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133605
Content-Type: text/plain; charset="utf-8"

- spdm_responder_emu authenticates a provisioned key and reports the
  AliasCert for slot 0
- spdm_requester_emu sends SET_CERTIFICATE as an AliasCert
- spdm_emu picks slot 0xFF from the peer's flags

The libspdm and SPDM-Responder-Validator submodule pins are unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb b/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
index dfa1b95d45..74fbae0615 100644
--- a/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
+++ b/meta-oe/recipes-security/spdm-emu/spdm-emu_git.bb
@@ -10,7 +10,7 @@ SRC_URI = "gitsm://github.com/DMTF/spdm-emu;protocol=https;branch=main \
            file://0001-spdm_emu_mctp_kernel-provide-AF_MCTP-fallback-for-mu.patch \
            "
 
-SRCREV = "0ffa9e0d6b9c2104a865542c9b5054f966253fd9"
+SRCREV = "dd4b4343020312722f803006370ed4942485fe8e"
 UPSTREAM_CHECK_COMMITS = "1"
 inherit cmake pkgconfig systemd
 

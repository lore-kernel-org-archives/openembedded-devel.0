Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102463.1797348440077923795
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oJt4r50d;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1149307c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348439; x=1797953239; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0DgP0q6T/u8LDFE+Ij2tPr7Qmr/ezI74YPfq75DGWU=;
        b=oJt4r50dnVX+loE8AcBEWfKjnqwi02qdAeX6jFN8MHspyGBKW9A/lxuoH+h5P3/4j0
         Ua4m94YIEToO0M+zKTtPYw73FN8uF0Q/lEN6rizrkSH1picL5LGdXaGh4DvdY3swec9u
         vkJkQIN70AqRRQ7p6EMLFWyA+Xy5e7wBHkFXZRib/k1BEsHpX1S1rITw1PxgLvisD+Xi
         DWtzcELPJpBYbQPu+Bq36pqIYBbiMBvNxoBo6hPN6djErGAqrUEJ9U9S6OM/zOjJmdfh
         7AjeM5Qi4oQlnnP8uMyeb/glygmg4uhdiU5U/2/IF2NC+W+L5SWWwnTld7h1rSjWI4oL
         NUoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348439; x=1797953239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0DgP0q6T/u8LDFE+Ij2tPr7Qmr/ezI74YPfq75DGWU=;
        b=2Ofc5twLYFQuYqiT9/wrmf42v3UMhlfX78f4YDpvYwf0pveM33UOpFeXKw2goDOQlQ
         yIidM+S6yzdTMP0nYhMzzS+T7Ul8khdSjQcOa+z5Wrtg/IxsextLmZNbagowLUOrLU9N
         0w1GJMmUj6eq2nNIeAfUNIcdkLghDu3udLb5EqgVfuxp9H+NZl/W0U6zgqQ8oNxj5IB9
         MwYQ38hTOTJCmnSJGKs6mD1H3U1SDAE5uRgw+46Nem6N1bpFU5bgJhP0aazh6kGNjFOJ
         Avln+nfSz289D621KDEpN8dQIkkm7UiWuabRWd4HZVYitfl/ewhJNEgADhWB2pChT6/C
         KoRA==
X-Gm-Message-State: AB4q+uH/HpTK2e0UgjTb7YGzNmp+4PrVEYx4eddWzbMl8tWyf+77nsMk
	nrFSS4dSqyS0OebvvgkPlEikd//jxi77+KyxMVDT7Gv3I25KQOw4C050Zy57z/Drh2A=
X-Gm-Gg: AZFdTZcr4TCmpGY7iIWehWJJ2OQrOtmZIBKybqDctRHFIm5125yBGES29rATM2Kv4fY
	TFx4YDjpHsOyDE+ZsHtwNdjvTCbiYnsdo2t+EHLcRMJ07nR9iC0u9CreTpzpnYsvZyrOcb3qynQ
	PM5GCoAFgpJjjjWlf/Q9iKHMwGsb8gp8mCytp3X2vwJwPctmZWDbF7IzRIwaK0gH8rJRoaA/oql
	cwVqLFj/4AmqyLhOkbaePO7gg6bGyFfr8kt7k3vFbtSxRWuuSCLwTq1dyUXz+sH29JsDApFfW6/
	0cVqwCrKXIVXScXha/xoRa7oUmrC5ItmCcvEwboYWx4KY675vI9ywnvwUFkJj/xHnbDHfS7UuFC
	pHs0da/OXTjzBrkNKnoom9FV+ohljBFIrRgkyuZhJlZ8qMSkt+dToC9yxn0efhiFIcvxSPpJ5aV
	o2SwYRZIqPENAEExq8KuJI8kI+upVxTz523OI/w9v3Pa5NA5L53YfVV2C+6qLVPGprnQRyNbLis
	pttkK5mGuQ9KzHY5WrIoZ/HoVo+BXPJ4NfHLFTi5U9H/0zNFZDX5QxPL2DyLZP+q5qozraLBPV6
	g4h8t+84XS2PEkUb2f50nkF2uQv0LQeI6z4ogUrmNoBbVAQAT4Pzhy0dCk62GKB/Ys23q+1WasJ
	/9sqo/kSbtk8rHTwsEQvqq2vtJnqQSlgSEEZ4+55UBDmeZhKdMKIxGzyxW2m7gIf2J12LTGtnsQ
	EDRkRRkdc3qk3fHH0EqQYL2Sme9OiXxNphh7xrRy2jBy5M5u8BeL8cxHHwVefzGZmTJoqVJjgLR
	uk34wFjPRG+ZOlARllb8pgtZ3P6YI8TVkm4eCYNXIgevaIoaiN+xkQ2PTbtOopfN+in5/aypMLJ
	C9DWyNyTbw28IdLzbeybHtx9/NCH+wnN3mTgxMl94JfcF3w=
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id 5a478bee46e88-389fc968377mr12113898eec.25.1797348439195;
        Tue, 15 Dec 2026 07:27:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/6] libtreesitter: Upgrade 0.27.2 -> 0.27.3
Date: Tue, 15 Dec 2026 07:27:10 -0800
Message-ID: <20261215152713.3934603-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
References: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134476
Content-Type: text/plain; charset="utf-8"

Bug fix release: many incremental parsing fixes in the library (node
reuse with external scanner states, zero-width tokens, reserved words
and extras, changed-ranges matches), no integer wrap of repeat_depth on
long repetitions, no null memcpy in array_assign, and better loader
error messages.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libtreesitter_0.27.2.bb => libtreesitter_0.27.3.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/tree-sitter/{libtreesitter_0.27.2.bb => libtreesitter_0.27.3.bb} (92%)

diff --git a/meta-oe/recipes-devtools/tree-sitter/libtreesitter_0.27.2.bb b/meta-oe/recipes-devtools/tree-sitter/libtreesitter_0.27.3.bb
similarity index 92%
rename from meta-oe/recipes-devtools/tree-sitter/libtreesitter_0.27.2.bb
rename to meta-oe/recipes-devtools/tree-sitter/libtreesitter_0.27.3.bb
index 7a17cfae1e..9f8dfe1d60 100644
--- a/meta-oe/recipes-devtools/tree-sitter/libtreesitter_0.27.2.bb
+++ b/meta-oe/recipes-devtools/tree-sitter/libtreesitter_0.27.3.bb
@@ -7,7 +7,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b83e3e9ab94483903b3bc21d9a1d41ed"
 
 SRC_URI = "git://github.com/tree-sitter/tree-sitter.git;protocol=https;branch=release-0.27;tag=v${PV}"
-SRCREV = "3fb7be49145acfb07e33b61ed5689e2b6771b2e9"
+SRCREV = "a1e07467b9bcfffe154936c496450ef0f7c0e80a"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig

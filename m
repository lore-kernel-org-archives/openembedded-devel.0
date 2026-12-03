Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9283.1796284334621888513
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jtMORPs6;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so2566010a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284334; x=1796889134; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CFSXdR3nO3uQ7iD5hdmjCURfXFGRHM4zqJpzlcuUj1g=;
        b=jtMORPs6HqOEh5R0fLOWVyB3YqbndTognrDEpTgwCTH9NQB8mLWInSXPQAN3vaPSgG
         gERQwq2I6B/1AskN+0XXXGUK7nlxFAaoIXfa9Y02pOxH0LGIP82F3rwcXtIOOzTSKtCe
         SnJtlK5PcvVa6ZohfYFEVp/Wky7LJElaOf9U5xuR6HNNhuIkGhQfyH7SXj1yROwZdf33
         KNg6LyndHCrfMl3vqZVlFe4wGLa0PXvQLDURqzVe7a8xUakVsf4+oogi7yPK3Gas5JZN
         ZLIySvg+3IksxCMo9TXNw3W+m0Hvn7cqq7UJ5Ow2RsWCjAM0eQh7Y3g9m6YjOh/heKRP
         MjvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284334; x=1796889134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CFSXdR3nO3uQ7iD5hdmjCURfXFGRHM4zqJpzlcuUj1g=;
        b=OgDfAq9QIhL+jYQnoCs/5vnwVITXuDxe0nUctpfIQc825eIR43wtttBpLCRaDvbDB1
         uJrYj9PtjiC6E7AF9TQzZ/kR6dhapPGYShxYyznwXGHN3gcVy6GyPJG8gc7II27GX8gt
         yNf0XAtDxmSfyRYMdK1rLgZCKILRwtMOfcEb96I+9/oddeRgQMw2tVhgUAQ6ypg2H2z1
         l/y9ZXRJGXloWMibZC85hwmxuhH+LaBhuKZzulXG6h0YNfxPDTvZJKTdm+fK81pQycwr
         YIV+uFgn9I97vSl1JUrrdf4K9BwjZw4P/rfKPCYn6/STATWZWtheU+Sw86t3+uP8Sge2
         xVww==
X-Gm-Message-State: APuU4Z/k8tU5eLiCbCuqatFHU5/LEbLbbDdnz3zdBHNn5/SneNslNbsc
	9/SyW2cp/KR5GirDWz+2vGEBY/SwTSGTOg6ZUb1xB8q2anW07OQvmHcwYjoei7Jv
X-Gm-Gg: AZFdTZcw8SEzUMheF4dr/P1A6zQk7WN/McB6J4b3NlO3C3nxrzLTm/jv/IjJM2rKC6j
	Kk7zsHLRQh4GGvUq2criOZZ1DILf0SHUqWJk2xp7Q93iNNqsAM6s5bIt3CjCh/ZQvJUy0+D3TZE
	Tgz1Bsn0DlT37TzPiw3KvJelMvceMHtSk3PYHMvXwZzCc2+IZgEnSsmkv9G6Zla276HKje1dQR6
	kL+LT2vawz8RwZKinOwICBjVlN2yCxNKPvk1+po6rW+voihvGkhTwt788Wl2f1Gmlb0w7MDxGOT
	5uCw6teD+V3jdioll8CG48JKA8ZqyuDX9iSECZDtpdMpRClwK8ZtlHJcdU+NGaOQMxqGW/zkEll
	5MQNeziyBzHr/OFM2npjPyDIIN++3mrNiDp9X7CuvzFegesGsdfurtvbHhzg0hWRj97HBu9FaYF
	WnrF/WKgnjIiQZwn6qJ1UKDggbdKknWXaXJYhnh8kfPAw+qFoMzGLMR+3Ba9ySwhHw/GGGVAFGz
	yz+U2ELNACtgW8vO8DDv0INhbTnvICoFsznSAy8K5tEqUyHTXYBKGVH0KGILIKh3DE7V95vp/1F
	09g0mzRYQwS8Qi0TDGEpjYE2t/j1SCg8jkhbMd0YBvX9Tne/6OO02BWVuyO9PGfgBwLXU5inMOO
	BBa/ZjmugAAiXbv4cMeT1XcgZTRoHwsdrabxkROpAamEoqKSyten93jJuSBi9+Q9w6lM2LdB6Im
	jhM7oPnovKDm1Y8snZrwoHV21YH5uUN4T8XFIUSvR46o/4ZFT7AnvIBzBT8HkJMYBVmH/zF6NBy
	d1CF4IbSGOOX8Q2hF5Pq8obIZvnIrBjvjHIe8KfAK2aSd2s6qcKrmTnXncQK8q2xxz5guzLN39y
	DKxm
X-Received: by 2002:a17:90b:2e49:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b41c92d37amr39379928a91.32.1796284333962;
        Wed, 02 Dec 2026 23:52:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 09/13] neovim: Upgrade 0.12.6 -> 0.12.7
Date: Wed,  2 Dec 2026 23:51:57 -0800
Message-ID: <20261203075202.3404502-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133873
Content-Type: text/plain; charset="utf-8"

Bug fix and security release:

- secure: reject control characters in a trusted path and fix a path
  with a newline forging a trust record
- vim-patch 9.2.1178: code injection via the rmd syntax pattern
- runtime: fix a crash with anonymous script IDs in <script> and reject
  them in :scriptnames
- lsp: use root_dir as the command CWD and refresh document-pull buffers
  on workspace/diagnostic/refresh

Add UPSTREAM_CHECK_GITTAGREGEX matching only vX.Y.Z release tags (skips
the moving "stable"/"nightly" tags).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../neovim/{neovim_0.12.6.bb => neovim_0.12.7.bb}             | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/neovim/{neovim_0.12.6.bb => neovim_0.12.7.bb} (94%)

diff --git a/meta-oe/recipes-support/neovim/neovim_0.12.6.bb b/meta-oe/recipes-support/neovim/neovim_0.12.7.bb
similarity index 94%
rename from meta-oe/recipes-support/neovim/neovim_0.12.6.bb
rename to meta-oe/recipes-support/neovim/neovim_0.12.7.bb
index e8f7e22e08..cb6d0f25f9 100644
--- a/meta-oe/recipes-support/neovim/neovim_0.12.6.bb
+++ b/meta-oe/recipes-support/neovim/neovim_0.12.7.bb
@@ -18,7 +18,9 @@ SRC_URI = " \
     git://github.com/neovim/neovim.git;protocol=https;branch=release-0.12;tag=v${PV} \
     file://0001-cmake-allow-omitting-build-paths-from-the-binary.patch \
 "
-SRCREV = "779c36969e31080503be2dfccbcc3f999e289606"
+SRCREV = "96097f57c767ade032da024a1be55686e8c4badd"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig gettext mime-xdg update-alternatives
 

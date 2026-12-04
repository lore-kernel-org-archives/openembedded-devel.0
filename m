Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3881.1796409154583948517
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FEp2Wuls;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385d8a00598so1720302eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409154; x=1797013954; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YSohjFntRzSDpVK8o84Jq4WhZSwdKUsfT35aolcIDrE=;
        b=FEp2Wuls5yA7nxf4lb+RHCaDQ2zcjSt8VIMLjzZTOAuBz5xzgKXtKuZw5vkuHom4hV
         g+HWt33Az3I4oTsS/d+xAFo2bCc1aMvzqbTsupkfEu0Byf+NaAdP5fj4UYFTteBp047b
         1WfyroSSeIu6bqMqE8dEDGTvRj1LpfbqqXB8XfNDBg+nHMSqv5jFQIA3c5pqH1kXaOn0
         ixK9aIJTlBpZMeXquKN0M+C4FEH8KjvWmY6GYt0KzE1fDm30kBe4+Ht3Wd5B0tcPD91u
         wi8wtb3bXop23+7wQ6iHs5SLzvHUSw3PRFpLHxuu6nVLs4Uxs4AEoANjtufFKYymg39Y
         nukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409154; x=1797013954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSohjFntRzSDpVK8o84Jq4WhZSwdKUsfT35aolcIDrE=;
        b=YPawblVcQHSsbqz421nuP2JYxxybLi5kme9cKDsNU34QMqPM7bwtN06SUCo7yZHaFG
         BgUEmTxGmX6IzcNpY0R+Qd1/FYPzFGxkvhsn8dOSZ2vUA6nzaaCcCQ97Sml396k3X0SG
         KSIo9uv6cZEYvqw2dKCa2zoOXBeQV3Td+Jv7/Zj9h+GSAuzFxFsPv67Bw8AdQmGR9cXb
         xOYtaz4fQ+DfABORYIACsdjcbA7d/0tBsHNIyZd/2423YNr5g0nlcaV4RB+oiALziqlw
         +79+AQhccjVIovP94aVOMNsLKWpvJJOyLD1sJopuhxnM2eqHj0PxDWKqmZ5JXCq1q+ny
         C+ew==
X-Gm-Message-State: AB4q+uHSpbF1wNxnaIpETbIiqnymPOilm1DjIoXb35wSVXdjisIBNWDR
	/hdCUKjAxFj8TFi1aWo6TCHPq+alBpudT7KxoP3RrNNzQIy0Mk0+EQzL6qD21cyr
X-Gm-Gg: AZFdTZfIJj644HCM8It07PqIykJCP0XHFLZOO8AhvkI8mFZ67IHjV/5hhJqEgTrBq1I
	88pICYDVG3smkPgIngwgOrRvWfPDFR6qCAqGpLpcZt/tVd4VEKUuCFuYt0cF0ZlOZh7eTVpEwvo
	Nuw83oK823T2i/erGxCgf5pvgOZgv/5qdXdN0L4dPL2/WdNpoaWgw3RW41akwkogA/XrHIhUeDZ
	uxm9NHDIAqmcvSuXjflazVN9++4/traOKXvzJnJZ8cfeh2unNNgoHl/j5IYAFv6X9RUkrXA02S3
	+dWkJpp/sONn9KxA6Bbz14tUT5QBgdZU0r4ii4L2VXpvEQ/NCYhSIXM1cb9WroJgesdD+agSUC9
	3vhlNC7x9x+xpwXeVOy5F+rFj+GwcQ/zbhxpJ4ryDeC7Astm/nQSsSOJ+I1XklSybFv7wM1wdKR
	GBie+m+dfw3AKDTPqLEHsm/a/gJ+UJZsagoh9x05dIkHlnrda7WyJstPfzJM9skIHSgtIszdoNj
	g/gUMSAmjFbBSVbiRf/bmwTQPJafdfCh7L7jYm+EhNQlUfnElecCGUko4S0tXNO3qooHZmtq/7O
	GBEpeyaAmjRV0OAE6PsnDgTU4QFNU7PWepcwEatpChuaOb99IDJpuc61hlkjPLdUp9epWZxxPZw
	L7MscmxH7HM66uelb5v1ggxhCUUp4A1S+IPDE4yhSM9PpxzL8ZwRdnLmN5ivYzAz/ZBNnZJ0jcJ
	sbGSRgRQkHnX/QZnDs7AAPDWYXU32hQlmiEZP3pxro22evUYpvvdfBhUOVglnjifwxJdsRkihJS
	0IoOrvJzPG/BdT8yHvboXMZ066rVwOsK0WF6MWMRECjHbdlb/SXusLrR1ScM2COT1gXzq58Vlar
	Cjdt
X-Received: by 2002:a05:693c:884a:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-387521e63b8mr2396162eec.32.1796409153822;
        Fri, 04 Dec 2026 10:32:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10664135eec.19.2026.12.04.10.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 4/4] gnome-shell: Build against libpulse
Date: Fri,  4 Dec 2026 10:32:28 -0800
Message-ID: <20261204183228.546082-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
References: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134056
Content-Type: text/plain; charset="utf-8"

The bundled libgvc volume control needs libpulse and
libpulse-mainloop-glib, but gnome-shell did not list them in DEPENDS.
Depend on the client-only libpulse recipe.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb b/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb
index 149b575897..ab94775c6f 100644
--- a/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb
+++ b/meta-gnome/recipes-gnome/gnome-shell/gnome-shell_51.2.bb
@@ -14,6 +14,7 @@ DEPENDS = " \
     gnome-desktop \
     gsettings-desktop-schemas \
     gtk4 \
+    libpulse \
     libsoup-3.0 \
     libxml2 \
     mutter \

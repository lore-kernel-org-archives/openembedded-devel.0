Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25845.1798440306963899859
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BvItblMk;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so7812981eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440306; x=1799045106; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=euhFtkF1w6w/3DiNs11rHMIK5waNDjHZNVZuDd4ZVH0=;
        b=BvItblMkP8T2moasusQL0E1JVWkrlTO+kuKMeK+NRtHVGZUWplNAAP5fxeHhQc31OK
         J83F3yCWdoUBTcdWGPCYx+nTuPS22gb2in4/k5J0OTvuX+uBZ3V4m2eXOXtD9M8s44GM
         mmzTFLTpIVxDEuyyauUBddVJYOrwZ3OYqmunrgkLzbt4/0sxIrgXGutXEZUblY7dq+Rw
         ghRXZhdYRzktQzj7nxgwrrwuh56j2XbMbXhNMocg7ueZHBHavrZvUy+y+oC173ePMKby
         31hCWYGAVw08EediuDIegxdeWUvp50fs/rG2QU+0kGFJuHOtZAxcuqLYxNB9ha5kMNds
         2W2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440306; x=1799045106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=euhFtkF1w6w/3DiNs11rHMIK5waNDjHZNVZuDd4ZVH0=;
        b=AhfDHmooxHLN83MamNJFPuBgOxuZbnIRkOJaTrm50VhC89EC1cF9BcS+XwFVaUUX9q
         WD7yRK5uvEh2hg5FEU1UwqRGAqILgVEQec8C61yqGinvvcMTc3jGhumAQs0YK3DyuiZh
         CGvBDDZNs4F0A+H8wZVLDnPaTLeGdM252UgHXhwxP+gx5Mk9SnmJ9wagC0KvWYuwFngj
         IUC1O4YSlWnaZ0J6fJtaFMp7JhkORjcbgbhGE0gHrjlke0r4nrh9KeiRA2RY1pPbQaXK
         03Es5y3+xwU2MPx3eLBMTVYYo9bQb1VqSjgyztkDhDCnGJEPpcDyXLcsVzlWkErSzyYI
         Ly4A==
X-Gm-Message-State: AB4q+uFsqRQcE2M8VqwT4xepRmZIlNJOixu5FlzKt8SuOn0XBTi5FqvK
	nWUPJtCzndHCxnHWVi4YJ79w2wif4szgO8xrosScRseKCa4FXR1xZgebw8RGknKywNY=
X-Gm-Gg: AZFdTZd8i7XZ7yuoEA6mqOHIJFvQ6TjiLuSm5ftzeef3ysQrK449gH9fMBki273dOB4
	ZKR5x5iCqk6Qc4M13TYPRL8FX+0Ggf2ri8s2gXT+o3xrHjOX/vh+R9V8JfzWu4QUEwkSpKpBEV2
	w7F/K2NPn6xAuaVGIgDWbCF/mW7R1JcxxD/BoRO7sEkL3RzChfJmEshrLruteKUJvrsw0p5Y+js
	kPHbdaoFmsStOE1e4iM4jTmIi91upeGvNl+c6Tdq9fAaXOr9nmgqXWi1VkUo/ubyks9ikPZ2R7R
	WypbPFRoN5wLsE96hwH9lGwtHlp01s81DMUTUm5Ai/ZlIFXbaA21MBFXKc9CO6uLFhg3dKOkP5A
	ZgbnvQ3krP+m8DgaeuNtcxwfpg6btTWVtdax0zeFa6dy2opmhZgW3G4wquAC8JMMRNQ7igmrBWZ
	a9Eax1W7BBFvnb42etWal8FKyLJk9QhiWL9hBcFcsRtF2aYckhMmT/1ZvwUe3LyojC/yo/+XPpH
	Dv6/xkQ4FGyKMdYR01ZFZgYhM/uULkJbyIu8wxbUnty79JH0eTvi5RazJEyBN123WZOlHhFekjV
	K2z9vtQV/RXJvj/x+/Y7zfM2YtphllhPJrDrAKpASxOYhaPQIsWk6RMGRd0cf63Bt0OGK12IwIc
	+L6VCJfh6iFT/wNcO4b6W4OIXXdGGWbbp9PP/I7cDJzTg97KUdgTlqZlWhXqEyPdfF1LbP0CI5H
	qIkDt3zg9P6qZtQ2q75SbgRTwm3QEOkUFXKh/PN1vlYMJ9SAz6xZ2L9nSjCX08uCZmp4LNgQUi9
	5Orw8wsY8EuD6H5vPeIlHomYL5vZcZ3mioTZyljOd1QnFRg819KPcyr5e9kgUAmhQm+lxexVJ5h
	jhpyCuvTR3szAgEo7Q0nrm7h8aP4enuUUQs1+jnKLixBzRA=
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr17909871eec.29.1798440306319;
        Sun, 27 Dec 2026 22:45:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.45.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 17/19] inotify-tools: Upgrade 4.26.312 -> 4.26.318
Date: Sun, 27 Dec 2026 22:44:46 -0800
Message-ID: <20261228064448.1120267-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135108
Content-Type: text/plain; charset="utf-8"

With --fanotify, relative @<path> exclusions now also apply to
directories that are deleted and created again. The other changes are
tests. The crates are unchanged.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.312.bb => inotify-tools_4.26.318.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.312.bb => inotify-tools_4.26.318.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.312.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.318.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.312.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.318.bb
index aeccd86379..905272c4ef 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.312.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.318.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "7dce1e195348c0cd465c23e986ad314d87171db08e227efb37fa221842d9a150"
+SRC_URI[sha256sum] = "73d10616ed8c9a635d3d7fe7bab9bde81083d545c8a945157e7c3aa184c750de"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"

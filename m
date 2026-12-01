Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3063.1796092558488312208
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PN/8z4QT;
 spf=pass (domain: konsulko.com, ip: 209.85.210.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5575558b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092558; x=1796697358; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XP39ttfX9zyzGxtkCseolv/A9HwiYG5KFHL8qL7QwHE=;
        b=PN/8z4QT5CXhAFeaDgT1BXl/JIWbmo0b7VW4fbuI7iFKHNHlJ+gNvRnHCvRzfmX5ho
         x1WLSJT0vup4SOdJDy37eycLMkKVolhadQVhUeXoctuSxgF+PBuPUQnR+qfWYzUkSCzm
         HCU/Jrf5iTA5/+RI+xScHlAFeNsALmn28pXxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092558; x=1796697358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XP39ttfX9zyzGxtkCseolv/A9HwiYG5KFHL8qL7QwHE=;
        b=LPkln3a3J/sLrKeAce9/TrgCIpQjAyiEK/ShyGaQBm+KFuX3x1H/YTbFiwrAcfVzka
         MQzOWCFOlSQpeji62ug+wwZDRGp0VdYwgfUzZuNTrtktoSrpiEa1lhfQ2K9K+3AdPViy
         tGnFK+VBwfcbygYTNAtO60xj2EF5hCHvbyNHDt8jjMGU1dZiZaTIM9Z8LRu4cnUN4uI0
         vklzzsIpxwb3i8QM9YvdXLbKAqE5BpgC0W2hyHC/eLjqrxM+bgNpGvrF2GFJ/A8NIzhP
         p7z57Wlc2y7y202hDndYF2Ul5Qyz7ogeAyJrhZetgmr6OYJwzxFg8mGGySpGojSWETeT
         EuQA==
X-Gm-Message-State: APuU4Z949Sy2Vboqm9ntZ0zEF7h9azqaH9AMi5kary91V+hK0rs9x7zV
	BmILEJq8RZaZk1mtjI5WmAxKhkdRDf/avHLACShjHw5Rt45wFmZp394Hgy7UeI01Atog53k2ReH
	UJxuK
X-Gm-Gg: AZFdTZdpCR2/R2ahR6pAc6uLpgENZ7qyn+7lwkDKnSR2YUJx4sYseTHsv9CHpFDXhLP
	BUBBq3r7+fYV4iQmVMylRpPf5UuO1VCQJFIDEQm3Gri+P4fYUm6X1C1npPNa34RSjwplYGIcGv9
	ev6xUR2k1j4qO7yh7kyfiIL83WSbaIAGCqaZ2MGjPCVKY86Qgvq4sqPCgHJQVmPCVehapS/Gn2O
	pJ34XdwYvUbi8ywweKMsbKGqQ+OyPLygFwS2IlFbktVlq7shC+iodZUachJfs3/Bz93cznuyHSn
	7xUa5/vRIbXqXxvCNthdG6uRVChdv2iygpKvjRVmQF93336IQFG+Jn2AhjKEpTwXaBZl/FnC+CD
	vEPvzqJsn9dDm+qqkMfey0wzov2idIu1YD5oy9eaCIqHL4OxqroLtITeCcHVvEWQFABUclUGF+h
	w1+EmFga7Lpp6emYx+YvMEwEcBwQNFevhThcYJBB24j5h4YW2SRRVShBX66xqxbA5I2ujE5HEUN
	5ar9lfOL0S6BK4mzykDooQ2tVACHGYB2nVsPugnZuJAuGEL3uTcwLR/rACgJKFY1m9TNiB9Nlp4
	ng7ViwNsGmJkmQVwDiek5gnwqFRk6LiTnCIbKVfMOQiZ1MH4BP6xEoUKtcj1teoFqLSk0pLgNc0
	Pinl6ZD/w3lFD4c8IZ6iGoGOMWUF7
X-Received: by 2002:a05:6a00:28c3:b0:89e:fc56:a25e with SMTP id d2e1a72fcca58-8c87ce319ccmr33040673b3a.41.1796092557854;
        Mon, 30 Nov 2026 18:35:57 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:57 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH 12/31] libdev-checklib-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:12 -0800
Message-ID: <20261201023529.2821291-13-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133664
Content-Type: text/plain; charset="utf-8"

The modules in libdev-checklib-perl need perl-module-exporter,
perl-module-file-spec, perl-module-file-temp and
perl-module-text-parsewords, but nothing in RDEPENDS pulls them in, so
they fail to load unless something else installs them. This was the case
before "perl: generate perl-rdepends.txt with perl.req" in oe-core as
well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libdev-checklib-perl_1.16.bb | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta-oe/recipes-devtools/perl/libdev-checklib-perl_1.16.bb b/meta-oe/recipes-devtools/perl/libdev-checklib-perl_1.16.bb
index f312bb4dea..0167077d5b 100644
--- a/meta-oe/recipes-devtools/perl/libdev-checklib-perl_1.16.bb
+++ b/meta-oe/recipes-devtools/perl/libdev-checklib-perl_1.16.bb
@@ -25,4 +25,11 @@ do_install:append() {
            -e "/use strict;/ause warnings;" ${D}${bindir}/use-devel-checklib
 }
 
+RDEPENDS:${PN} += "\
+    perl-module-exporter \
+    perl-module-file-spec \
+    perl-module-file-temp \
+    perl-module-text-parsewords \
+"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3


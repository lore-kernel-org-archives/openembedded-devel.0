Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30250.1796191585726041226
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Kjm/11T7;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so19525513c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191585; x=1796796385; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ib8WgFt8HH6drRlhnB+c7rZwH7tx7W6jehJLAPlzlYQ=;
        b=Kjm/11T7P23VapHxvpg6A1r5tNAunVrH6p7LYSb6D/jxfUVbTjk7fuWkm6VzHmH4Hc
         Ez7ReUu01D/o2v4wCNsj5JnQ/7+YJ/rsBmDjv5YHUGyTcf7XAq3zCTw0yhx21d8K8w8/
         l3nR0t4ZQjgsMJr9S97GaDkX+YxUz7QSbSxIRNnkcKYaX2VyyNcFEEAe+pn9C9n7NNEO
         qCTCBAf7Jvi85gTOuzKwhwIE0okORtyyZ/gy9ytlmFr7YSMQuUo+t8MROLFZt3YA9f9x
         +thmq8ze/udqdiWOuEwEYYKPur8V+HbpE5i1zKGlQhs7m8K3I+ITt6ijQQBhd7S9gP7B
         NjxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191585; x=1796796385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ib8WgFt8HH6drRlhnB+c7rZwH7tx7W6jehJLAPlzlYQ=;
        b=FLfmwc3oYyb+l3bl580b5GlcZa95u4Ke0Fp3XtYO098VsY5KGqf7V1sNwVKqDHBUv5
         HgpT8r7zkyt+KaAsc2BSvSMoPJFjV1t981wqVgwwuxYmUHOlbteSoOTgbKOr27v9lULJ
         FFu8gQlANrI1rDktn0SWdC2DEgHCDt30k3PQTt258D/8itncDlQ+c8Kf/A48Et/XWqF3
         MYvJS2BFosxpWaJoNOyLFtwEphvfhIb2BdZ0GtXZ6L2bJBUsnq3LGdja6n/Q66cv3lf/
         TXApahoUZ0EvmrhW7U3/yDsZp5CKuYYRxfELt3TyZxWbDnFhVUL/8JozRicOmndJZ9uA
         kSoA==
X-Gm-Message-State: APuU4Z9ijA6FMThZfONJdnvlCJWvsglOa62igQd2nOxcuEJSFz6SASrP
	b/YuoEBhquAtJEYvaj52cRjxxHnZ5pgFfS8pJbMTgV/KyPKlgANmeiUjcLOoX34K
X-Gm-Gg: AZFdTZcqgkJCdoEjFZ6HIypTfWfUk+tA0s6YXJ2RHUGKWEsCMpsuuRFL1V+WTu5VMJK
	OOICvK49fZ4m5x2W51dqqZhkM3sTgUas/pwqlW/Usxg3TAA3kuN3Nc/FdSQVZxN9WXm2bHX6/TK
	Ecc7zpoYWR9sZdU+7/QExpJ2INmG+6UtZN2a62GbKsd6l2Qb0g5wBZ1E+VQAMW2A94w5pnPGDmL
	L+eiSIjTmlim2y1nPlOHH7KUSgxAQTd6GRQnGpHgPD4z2WRM8ZtoI7zr9PrKJIY6yfXJQc57Snt
	h4UDCZccG0sUuJ8gBg3hIsmcidqt3u0qxso2bZfNrUaX120FvlVUvh1AapmcmGF1zyz4LxND57P
	R3iekAkZzGZkscIx4d92z7KwegJ0KX7wzzwW7J4Gm1+OvHQGywuga+QG1QiyP2TVWt8GBie5Ffy
	sXIg4dNN/Bc90Te/QyutrqTdla6hRnsotR6uHtYnu2cichqkLKvxHud4auxr97Ypy5MpxgvyIN3
	ly/04wTb5tmWiltMsiQkzWuFiPh1rvDdxKw+7steQhCyj2EhNkqkdGxxfz45YX7PxXV3bKE2FDT
	NfZQV/mypw//4T0e4XvjskJveehpQd7ojV3qJoQ0EhMCN5q5wlgM6D5e/ntiez6yU2fEFm3tUgG
	HmjzUdLb0EtUrGvcYDIBVoa6KzZZnYR5yfl8xaRgMWkG1udqENCm5eh7biQKB5VidyS/vZB+wbk
	L5OdoPD5ONLbPvqU7Au9/y8nEhsLM5Wc/fOCRTxRX2bjE/TZxmGzR5F+KfldyWLQvVT8tHhEzfz
	7Z2HhiZKm7D81rdtX3aKQME9e4RylrHfQTm7g6aqQ0dvYkWMNg6SqBj4aqwUeSpVtK1g/Y8HiNW
	94oy0v0gZLGRfiO5uHYVy5UjJg==
X-Received: by 2002:a05:701b:2919:b0:1b2:32e1:3bb4 with SMTP id a92af1059eb24-1b55688d431mr33514514c88.18.1796191585051;
        Tue, 01 Dec 2026 22:06:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.24
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 12/12] libatasmart: Fetch the 0.19 release tarball
Date: Tue,  1 Dec 2026 22:06:12 -0800
Message-ID: <20261202060612.3378528-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133822
Content-Type: text/plain; charset="utf-8"

git.0pointer.net no longer serves the repository (every request
redirects to a placeholder page), so fresh fetches only worked from
source mirrors. SRCREV was the v0.19 tag; use upstream's 0.19 release
tarball from 0pointer.de instead, which is still served. The Makefile.am
patch applies unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/libatasmart/libatasmart_0.19.bb   | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb b/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb
index d669f505cb..c8d3b2fb74 100644
--- a/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb
+++ b/meta-oe/recipes-support/libatasmart/libatasmart_0.19.bb
@@ -4,17 +4,16 @@ LIC_FILES_CHKSUM = "file://LGPL;md5=2d5025d4aa3495befef8f17206a5b0a1"
 
 DEPENDS = "udev"
 
-SRCREV = "de6258940960443038b4c1651dfda3620075e870"
-SRC_URI = "git://git.0pointer.net/libatasmart.git;protocol=http;branch=master \
+SRC_URI = "http://0pointer.de/public/${BP}.tar.xz \
            file://0001-Makefile.am-add-CFLAGS-and-LDFLAGS-definiton.patch \
 "
+SRC_URI[sha256sum] = "61f0ea345f63d28ab2ff0dc352c22271661b66bf09642db3a4049ac9dbdb0f8d"
 
-# Upstream defunct: 0.19 (2012) is the last release and git.0pointer.net no
-# longer serves the repo (all requests redirect to a placeholder page), so
-# there is no listing or tag source to check.
+# Upstream defunct: 0.19 (2012) is the last release. git.0pointer.net no longer
+# serves the repo and the 0pointer.de/public/ listing returns 403, so there is
+# nothing to check against.
 UPSTREAM_VERSION_UNKNOWN = "1"
 
-
 inherit autotools lib_package pkgconfig
 
 do_install:append() {

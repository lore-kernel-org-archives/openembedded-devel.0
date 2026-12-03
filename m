Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11659.1796296677408611824
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oyYmCYDn;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded697ba49so3060062a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296677; x=1796901477; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCIUIjh4SUo2Rqx+Lc93wRnzP6v5pG+i05r6LTTf9Zg=;
        b=oyYmCYDnrzQSycoZPprrvoACvc3onodM9l8ialcQvzoT4xSTk6H9Y9IfvYoTBqSPbO
         OZAJN4BCieErlNy5q6VIVDjTY6NFZIUkeMNex/4Wo4h4K+Tnv0lDVa9mI1a365KjNWi9
         9m+yxvsOP0mGqCc+qls5fN8P1gp3O3ZqyoIkrT8uHwFK4qXbiKqkL8TOxeA0q79CISzT
         18bCWt+NEKB9R6uJ9tTzcuueZMeNXmqSVnTCafD/WxWcyFqLw2i7Yj1JmOsf685rdy57
         q98gqWIbczxp5h15yqOYoU25lZLDIiPUoLVqKRiUF616Nxq/N6/yqbxIvh8NlL/dpgSb
         qykA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296677; x=1796901477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCIUIjh4SUo2Rqx+Lc93wRnzP6v5pG+i05r6LTTf9Zg=;
        b=uZcXtAGXVPy84bbH6QTJFevoMxJbem6NBZ4f/+/6N5AsFLAcKtzX4ypRWBWMhi8lqK
         emohtqejJXwNnjfRHjXFggKkceOOUDsNFdWIYkOgGmVF0eAksaSFm8rDJcevXAPSbGrc
         DrLaP8W7BPVtaIyb1RcT2J4ILRi24emWDLhAVCMHjb+3ddW5c51bmIi0vv0BUNnmpplG
         NNrsy75Zq26vpOzBxYTorqiC4jA1UwNq+alfi1q5iO9HFdZQenyXs0TDVj1n0HbtVjaD
         GlSXrWRRcfwhDgBDqRgWppYuupKKm5aZh22HUasOXH9NYR9rqV4gokrViuWvrIH5jsE7
         pM/g==
X-Gm-Message-State: APuU4Z8kBL4gqQyOR6iymV9pq55YY3WgKtFDXwO8/JkvIGCT05TC417v
	nt4W6Gpu/4LoxiCrSSrovkIJuPeJoZpGXzxPwM2t41iEWrToXkLqxk7IdR4joC3/
X-Gm-Gg: AZFdTZePjR60aVVI6pqX0hCypDiEtYHGUCF7pu5G6UzO8Vb4qRbKl+Y6TVMTu92xO5Y
	ovVN1TPnEGH+7VJuvfqN9lPMNVfOhSMQlntTK6RU7DKz2JFfWZAlRjvP406usdbDdWny+gvyXTL
	q2IFcW6v9vYBomZ9KfhX2z/uvLts6EqFFk4mYgtgjMKk3NC3MeMO9OD1yjpKi2/LvXhoG7fPx3i
	PjMxiBqTcnHTZ/pSYQ+ViS7DpDa77y1fGIxwOMDfcuGqditzOjyed5HgyNEi9LODFFdwGeyJJkb
	70PaLwikH5Ra9AFeCUTV4aByEj81vWMt3/gzPGJebeRv4aNiZwATYe2DpWkx2tp1XHDXcjceCbh
	DruB4VMuJdhCIwJ7t5yOO4JScm7S79CIcywTHfO6D45pZdp0o2HB16ygA/OvpGVCot6RQY9sKus
	8IP2VqzuAC42XzbvdvTDugm+EYnDGGVaOyUhFOS8PZrXes/SiXDFMPjiknuTK74jwkV0HkO7Mw/
	OWoOJlymlpXxAG2jgLotXwBiBo0Wu9nyLMlPSpE5Q1zzMMz3Q0bhCZY8G1RJ1Zq/kIl3aZlQZD2
	CGyT+wh8qWAFxcxOA7y4nYJaDTkk1wu3GktQGajW5zvjEwzi4+xBollD73rh1YLnBdXcXInbjQ/
	QM3gvPmQCJtQVEkzo9jyQYw==
X-Received: by 2002:a17:90b:3f0f:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b41c9080e7mr52683249a91.29.1796296676790;
        Thu, 03 Dec 2026 03:17:56 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:56 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 68/95] nginx: upgrade 1.30.7 -> 1.30.8
Date: Fri,  4 Dec 2026 00:13:39 +1300
Message-ID: <20261203111406.4182597-68-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133958
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

2026-11-23 nginx-1.30.8 stable and nginx-1.31.10 mainline versions have
           been released, with a fix for excessive CPU usage
           vulnerability when using ssl_early_data (CVE-2026-132779).

Also add CVE_STATUS for fixed CVE, similar as for all other recent CVEs.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c495b496af05053010d349dabefe45e51f389954)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-httpd/nginx/{nginx_1.30.7.bb => nginx_1.30.8.bb}   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.7.bb => nginx_1.30.8.bb} (86%)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
similarity index 86%
rename from meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
rename to meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
index 93a1e00ed7..ef737edcf9 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
@@ -2,7 +2,7 @@ require nginx.inc
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=79da1c70d587d3a199af9255ad393f99"
 
-SRC_URI[sha256sum] = "2565b5c837050e958f70fb0f73c48e2bca4542ad349fd356f46fb0c72610bc6e"
+SRC_URI[sha256sum] = "f867314ada32e717b949930859656c48a72dc6657aec598db58af2f98a40e1c1"
 
 inherit upstream-version-is-even
 
@@ -20,3 +20,4 @@ CVE_STATUS[CVE-2026-123633] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-123634] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-123640] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-125283] = "fixed-version: Fixed since 1.30.7"
+CVE_STATUS[CVE-2026-132779] = "fixed-version: Fixed since 1.30.8"

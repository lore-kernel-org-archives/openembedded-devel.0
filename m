Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4601.1796934259433862698
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:24:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=gBlcJHMK;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-256628-20261210202415baf015eadc000207d2-rpnzzm@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261210202415baf015eadc000207d2
        for <openembedded-devel@lists.openembedded.org>;
        Thu, 10 Dec 2026 21:24:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=C7mSJXqKhZOpUEKYNJiOCGV0PKq3Jboh2nAUGMREESs=;
 b=gBlcJHMKXe3uaerBL+Ld6XqHUcLacAfLQ7tbbjN5Arslb2QInFdbRe8YWk0ss0f+eFt57O
 wqKuDwQc6PYS6GL1F1capqQ4EcdfWestbNf/N194gQZXGw4h8b1LNEEt8vNBi91PQ4AeH7vS
 3SqAhwFggNo4dY9A7quvgZnc5oSjBFrUHFPtnYPOHWxHZjbyayOKndul6drbSgnIfl8Xx6K2
 h6o6YPsxtcMVI0vddNtr8ph+eUVDNqJn/SRM/DCRcUnAXfN4tYNl6Ykpxnua7z04/FLfi/NL
 6IXlvoB0aeAwUO81/ImGObmorO0mtofds+sAHeTP/pNg6bec1zZAm1wg==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-devel@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [meta-webserver][PATCH] nginx: upgrade 1.30.8 -> 1.30.9
Date: Thu, 10 Dec 2026 21:24:07 +0100
Message-ID: <20261210202407.1147517-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 20:24:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134316
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

2026-12-09 nginx-1.30.9 stable and nginx-1.31.11 mainline versions have
           been released, with vulnerability fixes for use-after-free
           when discarding request body (CVE-2026-137663), segmentation
           fault in TLS 1.3 keepalive connections (CVE-2026-141128),
           buffer overflow when using underscores_in_headers
           (CVE-2026-141132), memory disclosure via $document_root
           (CVE-2026-141133), use-after-free in HTTP/3 with OCSP
           (CVE-2026-141135), and buffer overflow in the
           ngx_http_mp4_module (CVE-2026-141138).

Also add CVE_STATUS for fixed CVE, similar as for all other recent CVEs.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 .../nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb}            | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb} (68%)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
similarity index 68%
rename from meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
rename to meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
index ef737edcf9..07f90f59fb 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.8.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.9.bb
@@ -2,7 +2,7 @@ require nginx.inc
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=79da1c70d587d3a199af9255ad393f99"
 
-SRC_URI[sha256sum] = "f867314ada32e717b949930859656c48a72dc6657aec598db58af2f98a40e1c1"
+SRC_URI[sha256sum] = "ac9d2bdee6da1f98e12eedf25775048dab2ca2253a4979f54f0402eaaf414039"
 
 inherit upstream-version-is-even
 
@@ -21,3 +21,9 @@ CVE_STATUS[CVE-2026-123634] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-123640] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-125283] = "fixed-version: Fixed since 1.30.7"
 CVE_STATUS[CVE-2026-132779] = "fixed-version: Fixed since 1.30.8"
+CVE_STATUS[CVE-2026-137663] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141128] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141132] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141133] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141135] = "fixed-version: Fixed since 1.30.9"
+CVE_STATUS[CVE-2026-141138] = "fixed-version: Fixed since 1.30.9"

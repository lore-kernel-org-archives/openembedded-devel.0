Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.99088.1797338466401650414
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:41:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=GPDpm0k9;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a42b34e930so547023f8f.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338465; x=1797943265; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A7sP1aE0QF5aPl+6S+mhR6IbA6jNVh8a+BLVuzKoQ4o=;
        b=GPDpm0k9eLtFnpAKN1/Vwh+MZsVtGoLYlL4EqJFxUHgIBP/k2Qd3UGqnkOjz27t7M1
         iqk8OvFzPWucYgk1Ytue7MhOheWeW+Fh/bLIiSUBzIRuFxbtKLtsO18AHuXpprevszTP
         XM3NEy9eGuqakfferznMnNvSDdGdOCXUCMt+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338465; x=1797943265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A7sP1aE0QF5aPl+6S+mhR6IbA6jNVh8a+BLVuzKoQ4o=;
        b=0T6mwCvy0PWZLkTucHNTlyyVzHALVtg6Rc8xPReSz6RyVPWNBmHm42dThipPjNeE4g
         dhoiayjr64B6dxbBoz+pMgu5EbxX9MEROn8f7n/jyZN1No+81aOTQi5iy6E5Ov4bjfUh
         D4XPxBKiwW6mw1g5csTaF3vf0V4X1t59WOMYfWsEzAyjB07PhUTLDuMS7/DxzdPNhldx
         +FPFr/KzNL9MqZeWMnp7Ul+E5oNYrr3sVvES0fLZa1ooWskFTpYr+zXZOrrduAL4Dl4S
         vrt6IDCED2bMoqHOTL7YtrnRUDYct1YNBSSEZx5hMjNv1Iw6SFBZH1FkldVQmiBooEiq
         L0pg==
X-Gm-Message-State: AB4q+uF4NmubKysCo7F7CpTw1Cu+KBBYOl/FYOLom4S5Zj5yxqWgqul5
	VWMmIUTO0M33ChEsdTR94n9ltWB0tIcGhb8EH+32L7iY0598Xe5urfnpt6Gkn5EtC37Gbh6W9WK
	Ky7wqG+I=
X-Gm-Gg: AZFdTZfwx++ZBPv/X2albAdNOzKaIcWADcS1WptLSdp57DnT29bQMrlhUictWaIs9i1
	bpVKx8FVHdJWiPPJ251LPdbCJ58WuUe2rNzOY6ZtYYdZ/MqJPvz4v6jNRouW3h6BW2FNfPE9rE+
	SA5WCEQixI2H1BxgrIfxxQf04Xnge8N+yyY/h5bqhbZ0738KCbdjZAV0gNJSPsMhzpLEPlVJNK/
	4nKnSDm3TYpVY5ZpuMuzirfbO2Gt/mjpH6TjGSCxEa8F4LjAXPjsffV0JzSQGo81oT01VC0nKHG
	c3sGwMe9ZeVcLPVfxryVTkBuF5vkOkLvUHMht8MukwqqBYxcEJLkSjvjW1C4NzmI5bddrFA4MPs
	MTTZlJu4jsQ9Iq6wpwlVe9efOvoimVklVg+d7buL1Sso9w0h21igVNWJxuWrs8l36O9Wcksc3X/
	CO61eMgGrFMxiyfr6hOrGPr/N9a0OcouiNifbiB1RswL0AEnVxpIpJc2lNLhG5MHDNAiATzH3Be
	JQ8BSW5FMjKu1tVixbm7t7a+l4Nyyl/sD0EiRZrTKZU0kpukaIhCF0b9Zovb6Skf5fCZWIWVSGk
	Y/alDl/aIPhPG5R/3sULTYOoRLVFyF+Av5sJf4qVF90RE311sQd68NHj
X-Received: by 2002:a05:600c:620e:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd8c2ef6b1mr36947305e9.23.1797338464885;
        Tue, 15 Dec 2026 04:41:04 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.41.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:41:03 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 9/9] meta-webserver: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:50 +0000
Message-ID: <20261215124050.260560-9-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:41:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134465
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD, UPSTREAM_VERSION_UNKNOWN and UPSTREAM_CHECK_COMMITS to
boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-core/packagesgroups/packagegroup-meta-webserver.bb  | 2 +-
 meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb         | 2 +-
 meta-webserver/recipes-support/fcgiwrap/fcgiwrap_git.bb         | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-webserver/recipes-core/packagesgroups/packagegroup-meta-webserver.bb b/meta-webserver/recipes-core/packagesgroups/packagegroup-meta-webserver.bb
index fc97f6e58b..201f59e1ce 100644
--- a/meta-webserver/recipes-core/packagesgroups/packagegroup-meta-webserver.bb
+++ b/meta-webserver/recipes-core/packagesgroups/packagegroup-meta-webserver.bb
@@ -45,4 +45,4 @@ RDEPENDS:packagegroup-meta-webserver-webadmin = "\
     netdata \
 "
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
diff --git a/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb b/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb
index 8650e84e67..7a476362e3 100644
--- a/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb
+++ b/meta-webserver/recipes-php/xdebug/xdebug_3.6.0alpha1.bb
@@ -18,7 +18,7 @@ S = "${UNPACKDIR}/xdebug-${XDEBUG_VERSION}"
 UPSTREAM_CHECK_URI = "https://github.com/xdebug/xdebug/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)$"
 # The check skips pre-release tags and there is no 3.6.0 release yet
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 inherit autotools
 
diff --git a/meta-webserver/recipes-support/fcgiwrap/fcgiwrap_git.bb b/meta-webserver/recipes-support/fcgiwrap/fcgiwrap_git.bb
index d27d93037e..c04a74b4e7 100644
--- a/meta-webserver/recipes-support/fcgiwrap/fcgiwrap_git.bb
+++ b/meta-webserver/recipes-support/fcgiwrap/fcgiwrap_git.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/gnosek/fcgiwrap.git;protocol=https;branch=${BRANCH}
 BRANCH = "master"
 SRCREV = "99c942c90063c73734e56bacaa65f947772d9186"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 CFLAGS =+ "-I${B}"
 EXTRA_OEMAKE = "VPATH=${S}"

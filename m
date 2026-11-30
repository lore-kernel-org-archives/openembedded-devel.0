Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37454.1796059007928340469
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kUa29WMi;
 spf=pass (domain: konsulko.com, ip: 209.85.216.42, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso983106a91.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059007; x=1796663807; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cik0BAJr6kE5ij13txkeLtc6GhEnWs8DNGdIVh3Znr0=;
        b=kUa29WMiTuZkwCbBTmB3q0M7GapL5fIHgUm0+8zKjBAgT6PKyEZgl/smkfTLwc3G8u
         du6tEVKyA8OeOsVW0HlaDG3oROuI5pEKa37cPpIkDGNSdsmUOT3418EsUreykR6LGonO
         qH+yAmHVhPU080k/L2poUzRd3rymCJyYqeGRw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059007; x=1796663807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cik0BAJr6kE5ij13txkeLtc6GhEnWs8DNGdIVh3Znr0=;
        b=NSnkud8UnnORET/xWkq4BiWXMK/XvFt1XcBxQ1JrY8NkcOtg6+MS8vn1O2mjXFqsX/
         ZoNFjzmCgI0SB+MzWUQvwgt/NsfgkqAT5C0/XSPuCv+2mz1MCSlK025WCBxZLTSwUVPF
         X4veHauP9EebxQcl3xvcIeBRHpK2/TFWJouR4oCXjXI45WfI3m6YkvdE5Ds5SE7PIc0g
         uNWdNN3M3jR7pXRQc7ntIejdEwgNljzAH/nSbLPnTpqi8/OayN5KtcnGMMKcJJSMO40X
         PVfOHwgvK7vvsU4UIgn8W6BIVgYiN5W/qvd9F2UW7g+TY20+NxMCVdFPTCy8ik3j/HK8
         HXaw==
X-Gm-Message-State: APuU4Z84GSkiu62CaVUobTAQrvXR1th+n1qPNxjCAVXXRImMhAqWqYnw
	Mud+QQZageQxzW5YZJpTkATxc6sCwlNPBIoCaPXO2OGLDHwIHK74JQ0lOTp5JnDcO/JBATQcQh/
	uZrfE
X-Gm-Gg: AZFdTZe0QNWotsIvGftM6JKzwqrIRb2rfF7q36uEy9cQKe+k9hCgATr1f5blzR0s/9B
	M1te66JXOIMsdLvTr/fO/tDSENsTArIDkv2c6i5NFgsHczMgdK608u6vADQiPDhB+XlzdM2Uk/Z
	hyOdcCXQ/dUrrezHX4D9PJ05sSbXiDKmHJIKxII9DiKkfdDX3G8IjnR1zSnFqSCZOiGk85uxRLs
	DrV8ARzV6R/81hgEg8hwLutnvivh+rDODAN/8ewhxYJ0q1DIFpuvIG4uU1fsMxhmEJ3JKXZN1Dh
	9jGHYL4LlR640YW8VA1uALEt+x/lCn+xneDFyaKhsiHcOLxzTfUUaRHNHPT0MBKZJ3C6kbhmzj1
	Da4ouk2TWPZR6FRo5Fj9UtoOWcoe0B+HImkxpVsRAC8bKXFc3vOTFoaXWKfmGD2QyeglMc5FUZK
	sspndI5ygh7mbrL01Uc8ORwVf2c+A2EBHK7hI36T0AbkdNHkmYoegFFLlMZ9L+gQTE1AN66tI8l
	N/Ij1GfSM6fubXyUsAhJ4B089ghU5tYUV4nTUBRIjogZp+VbLvOjvjA+eIUUYIxvtsD95I7Uxuq
	m6U+vdimDNpdF/Fi68By9OdzZFaPqDeyt6PUugTx2eL2wlmgdpiRKreDpegX5r40AmzyywNWFaP
	KIbcOa+AEwS2fkGQbIUtrs5ry+s8=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b41c8fe33bmr35702402a91.22.1796059007086;
        Mon, 30 Nov 2026 09:16:47 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:46 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 08/10] liburi-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:36 -0800
Message-ID: <20261130171625.722642-9-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133583
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

URI::geo, URI::icap and URI::icaps use "use base". perl-module-base so
far only came in indirectly through the perl-module RDEPENDS that "perl:
generate perl-rdepends.txt with perl.req" in oe-core regenerates, so the
geo and icap ptests would fail.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb b/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb
index 8a628ca7b0..07637d51d7 100644
--- a/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb
+++ b/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb
@@ -32,6 +32,7 @@ do_install:prepend() {
 }
 
 RDEPENDS:${PN} += "\
+    perl-module-base \
     perl-module-integer \
     perl-module-mime-base64 \
     perl-module-unicode-normalize \
-- 
2.47.3


Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2381.1796090143727356793
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=R4xZluGn;
 spf=pass (domain: konsulko.com, ip: 209.85.214.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04ad2c46dso67383185ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090143; x=1796694943; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqQN4JHmZRyBeerXkZpovryAECYYwCaGtXGMw0yywWU=;
        b=R4xZluGntEF6v6hSG8hfQ762UAXIzSBE+BhB5RXGCMq2XQTos6ZkhcqZUnB15floU+
         P9wLXSPsXLztnNJUq62tyI+BHWKDkcKWxzYpTyfmHiGkvCx024pnKjFhTf3YWtzFPbyp
         1gCsHRXATceeza73iNlS49F9awkEH2ieM8B88=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090143; x=1796694943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqQN4JHmZRyBeerXkZpovryAECYYwCaGtXGMw0yywWU=;
        b=dMNbAHZYWiHA4TpP8Z2JZB8tHhejidMDmCEw1ObINHxeUFTyPyFzV3Mwt5iQdIllZS
         076c9Y06eV3R3AxT9jKMk84/CAJgMC5oQ84WgfJAIzcGz2Igpceqxu+eaeMZC9SMDLO6
         8oYyu+t5JqrfR/kK/lAwGDHNE7Upkw7tom4vSHgzIYBDl21Rb8pkLq7gFtJoEoDxEP4M
         yLmvFZKhS9vN3xdqJ6p9hxvgJ0lsai3dWiXhj4Uu5Gw71z6dTQnN1CoOgAKva1/RqYSs
         qRgs/Zalfxu12AMunXnglFJkPMNR9rvIevg6/zi2CFn+e4hY0jMK/MqKxs6wiC4PgEgm
         0sZA==
X-Gm-Message-State: APuU4Z9H1svoZqxk0sZIlYS564YMg8lFhTB+a1taIrLfUBrsZqL40YE9
	5wwCVPuvn9AtBXE4JAfZliiDPyD2B2wp9B4Fy5WLEjT/m4Hykt0Ht7HJiTG3trNg+Bv7QnEWuTI
	pRgF/
X-Gm-Gg: AZFdTZfbwtggw5xiwzvjgw6ORBy8WB/mIrr9UonKWS36myDGTEHBEhFSXgE+YTJ1AJ+
	hJaHpZZQlntk/AecxYrm9jJaESdJEMjxaHudQBGUUnKgXGkQymVsrBjKyNVRCvmkB3kYHLi5YF+
	bchAjM7ZkL10NNv2tLPdg8ZuHZE+fPdjh+Fp/7hZw4eq9VyfZKwewWAWpGIwuv4rH5elq6OqwlS
	+XBluHG6Q76+KxZVCf44QqUV3ey9diMzXlBYaKy/+yqR8VZ7vaDllMyvRm/yxK0Ma52AP0WnNaw
	yDF0e5/+Fm23HdTT3l5YoBlxS/egA2xx3yky7zaf57S/CQTSyNMzTlEXvKwbdDwr+4jbQFGeUvP
	i5rEnSplJya/G7PK5Kxz1i/YDSD1YMevDebeaik/r5JpYFBTZI9QzKD+qeyCvpSUQtm8bXmlZzj
	y8JDxkjP/ldH7oa0HByODSFc4enyTXQB6RmZafX6vLI07ehDGJiJsiNGoILZ/zTotdtqv3/IfLH
	m45Y3IDgIFyQZHtxfA2iE+rjr2LR7vHtEHOQXDtvzEdTrG06Q/v8B+yZV8VlL4frAw4nFOk5h3y
	KMiv6sIMHtgWTiJHWBie5UfwhLY4xdE/EvMLJBMC37J9Dpo+n0og46aDCeaujzs+Q2kXZADXheJ
	evyOVCjg1Y1sQ7xPZ++8kAaDeUj4=
X-Received: by 2002:a17:902:da4b:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f13886392dmr86484195ad.29.1796090143048;
        Mon, 30 Nov 2026 17:55:43 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:42 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 08/26] liburi-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:21 -0800
Message-ID: <20261201015526.1956497-9-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133627
Content-Type: text/plain; charset="utf-8"

URI::geo, URI::icap and URI::icaps use base, which so far only came in
indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates, so the geo and
icap ptests would fail. Most URI modules also use parent, constant,
overload and Scalar::Util, and URI::otpauth uses MIME::Base32, which
nothing in RDEPENDS pulls in either. Found by the perl-rdeps QA check
and by loading each module on qemux86-64 with only the package and its
RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb b/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb
index 8a628ca7b0..2fa87a08ee 100644
--- a/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb
+++ b/meta-perl/recipes-perl/liburi/liburi-perl_5.40.bb
@@ -32,8 +32,14 @@ do_install:prepend() {
 }
 
 RDEPENDS:${PN} += "\
+    libmime-base32-perl \
+    perl-module-base \
+    perl-module-constant \
     perl-module-integer \
     perl-module-mime-base64 \
+    perl-module-overload \
+    perl-module-parent \
+    perl-module-scalar-util \
     perl-module-unicode-normalize \
 "
 
-- 
2.47.3


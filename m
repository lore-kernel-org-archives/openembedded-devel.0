Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3079.1796092578640650659
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nfPXK7vd;
 spf=pass (domain: konsulko.com, ip: 209.85.210.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6642686b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092578; x=1796697378; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZRfvNGnAhk9ZQIfyFM5M8R4Gypgu13GBFh5nIpoWVc=;
        b=nfPXK7vdR5ftgcilXyFHzftgSsUuNLR+1N88eNMI8lm3vLDtGT3C62j4l1m62vzaoa
         AyiSwVzwGBYAQ+mhmyUSPQf/MGSrHT0cFAShEosa40at8S3wJdO1kdxmSiNWMnNWh/nG
         /XSHRuel7+LojuOszZp0Q9tjtpChFXgn7v0iY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092578; x=1796697378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BZRfvNGnAhk9ZQIfyFM5M8R4Gypgu13GBFh5nIpoWVc=;
        b=ac59h0enAxSYzjuqMIA4zZOgMpCX9au1q606oEDNerpB1YwyqZldR7QpHL4M7h1fW2
         cf3rlBBIvsQHg/idM7/WAK+3rkpvAhjrefvTteJzkbJDWdwjsJ+RGkKXy1Ee0xK6kZ+d
         +IMIo7gz19zmHGYSoJr9KWpBndxfFn8EoopbEsDD6q4sU9ogBM8ZNdSOm6Op0pT2ckvO
         stcrG5lLcxXtREnwk7uLXJI51lpjFcxFzl9NEMHWW2pKjV8MlRJXHKzviT6mznXv6Y0h
         +R3Zn6ZOPrqVe3PTgYfcFnNkWLrFYNtfBPAn93D7K8Lbvjo2n2rZdz6Ib/CLkIzVQbBF
         fRsw==
X-Gm-Message-State: APuU4Z/zevb/dNAwc3pboknaplW9rIQxj+adoCi11N2Cf3FiCHcFWumw
	YlIWNsgiNuK+uteCr5YtzGk6+BkCI7KViUBJ8oOUc6irEwmtuAn0Z6yR1owz5BVQriLRLJ5bmis
	N62H1
X-Gm-Gg: AZFdTZc0JBNtqYmw4109x2AiacMXkVUVtqHZ4ZdarWEntfspwcQHDOJk4dFHa3TMmtx
	GCNUnrLgB/YmGmlO+Wtp/ERjftwkGK5job0LN2QZZzcNHxQf+3fV/UlG9Nv1L6AJ18fL9fCxAXT
	1qFKxhk9kdvp845oQggK/iqfi01d8zYUdBRIiq+fO1gqwODASdOuc8RafLwsqzjWZDf7JxPupRp
	6U0OSCl4+g/F7i+cJWgBiyckFsBBV8+y0kug7ALjrU+mpuclQBvWVWEuylW+gsi7G6k8zJjcif0
	NWMRNit6qV8p/rv10eGtJ5B5Dk/bdEKWggur+McbBpar62tzvprNdWvZsId3he1psDMjluJ0T4S
	MzFNRpk1cKWmURG6bBuguYgiJ2ht3AOb06hudonYVsLVyoTx0TK8lJb7nYZzNE1zBXtSIWsfBCh
	qt5yoIERn4fRFXXhuEvuiGdPIXrx6JMWij63Yd3o+lPhwmZJZ9G2RkJAtVIob5rREk6bxFEdYYx
	gRhe6XLb4yKlBllY9YrAj+xFkG9+v8kCy0UmXU0e15gm8jl6xUEN+bsibPtE6xrgW72asFt5pHl
	9Z2AsQb8JG2wN5tqpQ+ze1bpqahk685OWXRkHAmFi0gMnZLmGCWV2rzegBHu/Loqd+CPlSUgvBv
	TVRllJWzh4VSQbbGjVeuolOW6Wq0=
X-Received: by 2002:a05:6a00:b4a:b0:8a0:67e7:1004 with SMTP id d2e1a72fcca58-8c7dd3073a0mr26314013b3a.11.1796092578065;
        Mon, 30 Nov 2026 18:36:18 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:17 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH 26/31] libparse-yapp-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:26 -0800
Message-ID: <20261201023529.2821291-27-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133678
Content-Type: text/plain; charset="utf-8"

The modules in libparse-yapp-perl need perl-module-carp,
perl-module-file-basename and perl-module-getopt-std, but nothing in
RDEPENDS pulls them in, so they fail to load unless something else
installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libparse-yapp-perl_1.21.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta-oe/recipes-devtools/perl/libparse-yapp-perl_1.21.bb b/meta-oe/recipes-devtools/perl/libparse-yapp-perl_1.21.bb
index 10ece12393..43e05c2975 100644
--- a/meta-oe/recipes-devtools/perl/libparse-yapp-perl_1.21.bb
+++ b/meta-oe/recipes-devtools/perl/libparse-yapp-perl_1.21.bb
@@ -21,4 +21,10 @@ do_install:append() {
     sed -i "s:^#!.*:#!/usr/bin/env perl:" ${D}${bindir}/yapp
 }
 
+RDEPENDS:${PN} += "\
+    perl-module-carp \
+    perl-module-file-basename \
+    perl-module-getopt-std \
+"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3


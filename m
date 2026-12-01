Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2996.1796092561308022199
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NNimWOj7;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a07078200fso5909885b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092561; x=1796697361; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDwiPXxs5zwY7lHJpSHeCQeOoxSLvA11pP0NqeGw1ws=;
        b=NNimWOj7mCiMRfuIq6jYdnWQbldCjWmhiqstLmcSXtl+cuPTWvka5Tys1b8uDl+drz
         nDFrV8WYhjTIo7ZoAFVyl+gSLZE4AEE+LUxvH6Q19O4Vto/8FAQPnUjOdBeLvfBxO+PG
         7o7ZR9t7rZ42gjwEmZdB6Dkq4jeywRkoGiiUA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092561; x=1796697361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDwiPXxs5zwY7lHJpSHeCQeOoxSLvA11pP0NqeGw1ws=;
        b=n9IYPZY0R7+gQOB0qHHbywXaX+b28HVWUjaRBo0lIJMfldoBzMCC1dSXRP5eANMtFP
         EuOx2dISS3OIQ5Z1WiF1LKK4284I1qfzZFucvypEbuv7B9Saqh2d9wM7LIovjO67RFUE
         445E/vPeeKKoUbeGFwrBPEQ5NpEcLiqgaEnhULjO4uqiqrJJ9M1dQ3P6FHSuzNAZDxIF
         WQuSllLcXdukYzmMdC2N+HDvNYDPYdBUvotu08Vm/LXSk1c/xW0ySR9wl50r7ZEqMRQC
         qo6BHAA28aqHddg61hU08c7jKamrVQMUpKbb9s91gr2oRL218fQOeW+qvCGiBGYudXTB
         EPgA==
X-Gm-Message-State: APuU4Z/Kzlk/oSnUr1YQjUpbZhFmh0bGCsZXW3zjIDUJZ4EM3WKa8qc6
	94Q/LfRqbiXU5HYRx52inDrvHeJ6zYLjOheGioq9IpW+GBZBJed1akAmmMPOO6dBiUITvl5VoIV
	1XgR5
X-Gm-Gg: AZFdTZfNl4xIEbZv7QjJiSs2XACr4I2Vi3yF0sA2oHWAfH6KYwn3CdLK8CiYyGQaL4c
	1w8Znpb+jYhG4tYWLYkhVGJU7cdiuYn/zXJoOG96n5AH2U3I9gndR8azSUBXfoKsFVGgpUfYe/X
	MAZcbz9eWhAYwvHV9iB2Lxh+pRF6sJkDrZAisX/OWcbP4OZJDGhoXyNT78/V6Chnn7zE+y2o2YU
	n8hSw0v2xbNBgXLmbfG0RLzyXL0vHLvVkpKS9RwN5Bq/nacjJZpa7yISzZJtg84sWLNk/Deadwe
	EGcdDB2H78p32JG13/rv51UfETqP3fEWEMrIcOYgzBAy6aSF85m/QY1KCG4KnoRdJtUQsb9J5qw
	e9dZU5u2gBCvWzjVazyBBb5l38nYkL8Wpl04gWCizGevFOM4GPDkKJNAwuCOwtWq+97PJZjC+hG
	h9bHh94wSyII2CHl02rrmZTaTWWrvaibekSna2KF8n9cU3MLJcCBWb5KrmUSIaUgN9FOFfWu94G
	iwy76KSiVUpKwsfSPn+dR3fBbvJuAxumw40LYuFPuTLZTODHmx51dbkUc+F55ENV+T4ljOJWcNT
	MunLnlIZoGl7JM30xOh78Z1VrPRF5rb4uO4xr9t6UFNZNN2N1Ir5qnJUr3lE/BaC3RtZp7PI24I
	H2BwwX7Dj9og+6sys/D+e/kgk2oo=
X-Received: by 2002:a05:6a20:c992:b0:3f9:9114:804f with SMTP id adf61e73a8af0-4014d15937dmr36249805637.27.1796092560644;
        Mon, 30 Nov 2026 18:36:00 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:00 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 14/31] libfile-slurp-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:14 -0800
Message-ID: <20261201023529.2821291-15-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133666
Content-Type: text/plain; charset="utf-8"

The modules in libfile-slurp-perl need perl-module-carp,
perl-module-errno, perl-module-exporter, perl-module-fcntl,
perl-module-file-basename, perl-module-file-spec, perl-module-file-temp,
perl-module-io-handle, perl-module-posix and perl-module-re, but nothing
in RDEPENDS pulls them in, so they fail to load unless something else
installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libfile/libfile-slurp-perl_9999.32.bb           | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/meta-perl/recipes-perl/libfile/libfile-slurp-perl_9999.32.bb b/meta-perl/recipes-perl/libfile/libfile-slurp-perl_9999.32.bb
index e12fc5b7e6..489b66cdb0 100644
--- a/meta-perl/recipes-perl/libfile/libfile-slurp-perl_9999.32.bb
+++ b/meta-perl/recipes-perl/libfile/libfile-slurp-perl_9999.32.bb
@@ -16,4 +16,17 @@ inherit cpan
 
 SRC_URI[sha256sum] = "4c3c21992a9d42be3a79dd74a3c83d27d38057269d65509a2f555ea0fb2bc5b0"
 
+RDEPENDS:${PN} += "\
+    perl-module-carp \
+    perl-module-errno \
+    perl-module-exporter \
+    perl-module-fcntl \
+    perl-module-file-basename \
+    perl-module-file-spec \
+    perl-module-file-temp \
+    perl-module-io-handle \
+    perl-module-posix \
+    perl-module-re \
+"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3


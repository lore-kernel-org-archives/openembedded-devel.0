Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2989.1796092549491126424
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Fgn7GBHj;
 spf=pass (domain: konsulko.com, ip: 209.85.210.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5174817b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092549; x=1796697349; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8/RThh/YJbu+x/R1RMCvmlW90Xs77Dfn7lkioWREYTs=;
        b=Fgn7GBHjVYGvqtHANQlpwQXJoiXShQMGE2u7OIRgPvME18/UbcqAIwUjCXIGI7wJDJ
         E8MGUYm9C50A9rMVG08klWAIcsYELVafStbcSf2p55nTcX3vfXVuS5zoUaRM3L3BksVL
         AvCA6Jlvx4fdKe4cLH3eoiIFZIhMfOS3r4E3g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092549; x=1796697349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8/RThh/YJbu+x/R1RMCvmlW90Xs77Dfn7lkioWREYTs=;
        b=b0tkEM1G5An96lpKPFt5KQSoaeoqSSCYls0NIrm/CcBSbrnd5EArPCPn64bMve+ewR
         9j2N1/wsKvfvLxnJQrnY0wbgQiA3meDaE12CdfxWIc81YPqQCWzJmVfzWiIIysk3cv1N
         3+c5FMssdeMIevQhGE8pmsmTZXEROrqC/mwj4j/g2+Rnq27MAwFGwACbOHaksaqkr/8G
         SD0qt6MY2/pwdClJEEVSKDFVfMnfWKEmjYuwDG6Lk0pp1V4EVXDq3xhQkX5uRLA+33bm
         x3jQFWkUxKcucBRc1l1y4j7lT6DqNoxJnWizgtaeWCisKSErfrR+KoaKYjmNz3b4FdSU
         F/dw==
X-Gm-Message-State: APuU4Z/lELmTpTUlCFmDIa5zl+pWP+7fh6/4/zYJazoLqkw0d66Vg6Ew
	v622ahGNwaX05Ck9u//owsfLWZG6t/CG7494I1dJq0yhgomIOX6fvMQDysyw/CvrWny/4tifnPl
	QKIWU
X-Gm-Gg: AZFdTZecqAmrAU3MoGOlreOrZlq//v5u2POamNP6SEgnCYBhznJddE521SSIa/I6lwN
	XBkvX1BItJtvS9KLTIeqw2gPU4a3NEvOYVBiiw3M7I1lAjuGWoiondljNjA348IQ/V7sYaovY2U
	TacH31WEllS2uFe6cOQ8Hez8uKtWIFC0S1dHEkjSX0WbD/P0VOE6JaD4wkcuihHT1cHC7THYgv6
	lkSkqd9uoHvPHXptbzY7110eZB2Q1WrT6yiC8c5GTDHx3lnzE4p5lMjj0+w2JdbEhIHXd+2/L2O
	Ej7lxSnXOFRwvIuBceTCKvipkD8vGgG+oAFuxFiCO4ACRBzBovnxrDHYQhEmrhKX5kjVAvM6rrB
	Hz3nWvpe+90XaTmhNX6uEospbe4wus18O2BTlyeQ18KfBq+DEu0IPTr/VWkphAIgTRjfQMfP72a
	2cBZnChpBKnjMSBmAPIVoqGyN+8yP/wJEyGZt4FriB7rCID66fYcMpP7J0rE0tJ8qESbPasjepy
	pWYyn99yIxmvP5zQY+AUAMfly1iNSRQQFCSurFeoDqkMVDsr+RXbkd2UEo7eu9wsW3db74/9JgO
	lut7AojnASGXyoXOL6spCwx9llP5sZt57A9Mu/2KUmBD2eSRG0hSkJVJZwcQG63MNDSTYS2kMkD
	5yYDr5KjZfjYRztVUEggmG+0kTh0=
X-Received: by 2002:a05:6a00:39a3:b0:8a0:22e0:a3ce with SMTP id d2e1a72fcca58-8c7db1eeaaamr25182741b3a.4.1796092548819;
        Mon, 30 Nov 2026 18:35:48 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:48 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 06/31] libcompress-raw-bzip2-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:06 -0800
Message-ID: <20261201023529.2821291-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133658
Content-Type: text/plain; charset="utf-8"

Compress::Raw::Bzip2 loads its XS code with XSLoader, and falls back to
DynaLoader when XSLoader is missing. The modules in
libcompress-raw-bzip2-perl need perl-module-bytes, perl-module-carp,
perl-module-constant, perl-module-exporter and perl-module-xsloader, but
nothing in RDEPENDS pulls them in, so they fail to load unless something
else installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libcompress/libcompress-raw-bzip2-perl_2.225.bb       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/meta-perl/recipes-perl/libcompress/libcompress-raw-bzip2-perl_2.225.bb b/meta-perl/recipes-perl/libcompress/libcompress-raw-bzip2-perl_2.225.bb
index dbcdf134e9..057e6ef36f 100644
--- a/meta-perl/recipes-perl/libcompress/libcompress-raw-bzip2-perl_2.225.bb
+++ b/meta-perl/recipes-perl/libcompress/libcompress-raw-bzip2-perl_2.225.bb
@@ -25,4 +25,12 @@ do_compile() {
 	cpan_do_compile
 }
 
+RDEPENDS:${PN} += "\
+    perl-module-bytes \
+    perl-module-carp \
+    perl-module-constant \
+    perl-module-exporter \
+    perl-module-xsloader \
+"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3


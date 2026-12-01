Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2613.1796091108540694881
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:11:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=hpvN9Jbv;
 spf=pass (domain: konsulko.com, ip: 209.85.214.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f07a960666so85791235ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796091108; x=1796695908; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IMkQ3s/lODjZw3aGt0z7dOWxLKxVcpYrsmiyh51su8=;
        b=hpvN9Jbvk48gtY9vWJ4u3TNgP3HMwzZGOW5AbrxCB+Yr/V2G27gSdTMFFX3SOR5Dyp
         hu5isR/yqH4HQmGc3QH0b5GVZGwjvHRySkx1ir8Td/H/PXjbyX9FF9EGuElgUpa+G+Pw
         u0z9093c2VcCjbeeZ6K3ILN2DOs1K0t4PN1m0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091108; x=1796695908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IMkQ3s/lODjZw3aGt0z7dOWxLKxVcpYrsmiyh51su8=;
        b=pOMSmBCFvzSzOSP1uRgwLgq079D53A1XZ7B0ul/Or4Ez4Dd5G8/8xG3C+NVtLRvJBw
         kTGKe8eA7wfUS5JFBohyC5GfVEqeEl/fCT96/veAEQ0UfwoguAiCxs2MTQH+8iCA3YyC
         uNiOhmI9iiIrCRStDy5j3BdwekFtgOunWBYsic8bpOeuotwReBFVvU5Gfi6dau6wn6bZ
         XH2403o/NlBQzbz+PwNABUwJYxQqGKtnA94AY7XlaN2sknyQ5IsoyDRjoSyCYyjZvn6x
         TewAu93pc1xTU/fC+09mHOaIGvYmnTwwDtpBMxlEKRzryZxHH1Bv3ZfL5NPP1N2WvTiT
         DUng==
X-Gm-Message-State: APuU4Z+UN7rXKqKhrii8XZtXeaf8CQ4IbUXGHO4iKJG7MFinNYdDqx8d
	8nat3bp5mNgLIbnN5ps0XaXLG+ZcpOqovK7rUAYox6umKBJb//DSnJbxL0riOSfCP1rTkLFmzxs
	9dZna
X-Gm-Gg: AZFdTZcn4dvdMteZb56y8WURLy4qBxQjA0vqThZwpwlPY3YO+xAIiwkqfo5K9KkiZLA
	ShQa8mdC2vSyRvWPi1QQLrSMVme8fwKXrv3mObpZZtf7Bc1hASWr1F44jz0fWWLaHizzEpD+Xf4
	VbEtJ6RP3ThEQZ4aXX4jkADcmVJNPPydDbJX8n+FzW4zF3MkSdIybzMw5m8Vtj0N3QQPD1TY2FB
	s6XBD7022dkdXcMU2Zs9e/8w14IBLvGcB21GAC8vavQBAg+kOkJM+fnczctEQvsFgdX7EK8jRlw
	NBVE3xp8FS9tmgkd6hJxamALVZbk5FAHPf87PR/gy0fh9sUdJRuThurtEFc7O7HEYTxCJkqWjJ0
	xYnpJHKzCKlroQ3BZXGSTrSrSFaDlprZYIpp/df3Z/vXdyW7/L3kfDOQ1NmiBDr40PdHJlAzxpM
	JsauqAF/+Ty6t+5RCtEJroK0Pq2g0oqzRXRaiOdrwrII7teqNScoYuo0e4Z2JvPXQQTc6KQsRTW
	Ee9gRNqGAgaP5r5haoO4eRLIEWEyY5lx0kJ8L+JF8hRKEtM2mhGms56nNvIh6AkBXEQPhLJ4POA
	vLPdTl/odxpvpECGDMahnCX6evBKkkGotBNbu3UTibHhadlUREEZ58Xfxkv+3tWcASnqQ5uvllc
	DLcG6G6XIjBByy+WxkUBfcZcxyYI=
X-Received: by 2002:a17:90b:39ab:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b535eb5f84mr14053721a91.59.1796091107895;
        Mon, 30 Nov 2026 18:11:47 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdea2aed207sm12556789a12.11.2026.11.30.18.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:11:47 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 3/5] libauthen-sasl-perl: add perl-module-tie-handle to RDEPENDS
Date: Mon, 30 Nov 2026 18:11:14 -0800
Message-ID: <20261201021139.2312947-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201021139.2312947-1-tim.orling@konsulko.com>
References: <20261201021139.2312947-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:11:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133649
Content-Type: text/plain; charset="utf-8"

Authen::SASL::Perl does "require Tie::Handle" when it is loaded, but
only the ptest package RDEPENDS on perl-module-tie-handle, so the module
fails to load with "Can't locate Tie/Handle.pm" unless something else
installs it.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb b/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb
index b9a7cedad7..d227d27ef2 100644
--- a/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb
+++ b/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb
@@ -9,7 +9,7 @@ LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://lib/Authen/SASL/Perl.pm;beginline=1;endline=3;md5=17123315bbcda19f484c07227594a609"
 
 DEPENDS = "perl"
-RDEPENDS:${PN} = "libcrypt-urandom-perl libdigest-hmac-perl"
+RDEPENDS:${PN} = "libcrypt-urandom-perl libdigest-hmac-perl perl-module-tie-handle"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/E/EH/EHUELS/Authen-SASL-${PV}.tar.gz \
            file://run-ptest \
-- 
2.47.3


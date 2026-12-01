Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3066.1796092564001286326
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=SHkW3sll;
 spf=pass (domain: konsulko.com, ip: 209.85.210.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a07078200fso5909905b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092563; x=1796697363; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7K912xUar3Yqja8EpZ/qdC+O4GJx3TlQELBo7RUIqSs=;
        b=SHkW3sllWG3/AYjvz9vgMzjUF1mrQ63mOTuTvJPILkZ1KhA5pEZc/WoJ3bVEu3rZfW
         Upt3OW4stlsvjz2Y5brM2Fo2HkKejiJAP5Gzx1LzXIWepsNvNzcVrxqDeCNqyOGA2257
         madUvlJjJa4mIBEysAFJQH4eGDym6pqNeksdc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092563; x=1796697363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7K912xUar3Yqja8EpZ/qdC+O4GJx3TlQELBo7RUIqSs=;
        b=WQwc/lEUFomVAvbXP5dK0J8uAAzjEoaxSh1D17tuib5PR131639kPeBi8K/UW2Tf19
         oEStprRavLqSrXOyF6wTYLaprtOkDqwg6Pda48L4XM+N50jPbtPNWLwEyyvGareDK0SI
         6LuKTbBrg7B8YICUSr12ePhrEOf/P8ebZ0TwINTYwLrFcLUec0TA90MQPmtUBsojupoo
         EDen9M9xg066bRpOEMK3n6nDQAebCecXDawabZVQH5GFy/tPEcqbczwttSygdW4U1z+T
         M4J9kaLoPzWfMyPXM7QLg7zCaZrXJKi+Vl+XZp7TXgpN5Ehroi1jBGINlhcRsCv7QWmN
         WHJQ==
X-Gm-Message-State: APuU4Z8sgGAgMRDaR9FDkTsLnBJ8btqcQCXBpkpDWJWdAlTCI3p6Ks07
	2wFyqtB32/sGTEOLMmvWNU7sL1jCKl0y67/W07X1CUGM9OMI/kFa1BFjxHVU9koVEGvQ6F4YFjS
	zlsRj
X-Gm-Gg: AZFdTZdh92oTVVwGPIOsIfmw+CtVFl8Z82uUpv1K03/1Vfjw4J+6hHQ7eEHB8dcwFLQ
	ffEC5i+ZCusoXMVepXv6oDVCoT3fSJiSjGlcKxBV20Rih1Dl2uzCu29z2aGCi14CtMULo0ElIeK
	0KoiMz5jg2bJ/Ql9yK9pdcZfFrHfFe7fkF6Ba/wUS09bmq5j9EeINxUKM2iL5Rr6mcB2CCQ7V4F
	R7L8Lld8A5qVJiYWgAcfynx+AF3SHK5maqEel6xRZJP0u328OCXFu4BwMDZjmBk1Zz9x5QguByH
	4gfk1x/vYtxrdTyg0Ccvm28qeHaaJb8TAboL2mNcR0VkGgEgv7PfXCePac8hJEff9lZwYzziGUu
	SKWxwYJdDsQEf2w0do5i+5cO2R5Ujx+LPc8RNDbuL/PgYbaU5qnGWlfSRVs5xOp0PhadqHj1evb
	tB2/C8Of82sYuMhbFJyl9d60RJ/rPNCGK8PeLTkSvYOoa+OCvcDDcuvRaexwqItqwbUzcxyt4KM
	9y2JOS1ToGK6V0C7QfnyzwTrKJmtMXr+hBpY/D8/MPTOrlK5Z1bttKiM9amQqsQ2xxlcI8sP1ZW
	UnnnOfW0TbTjcBm7UUDBA98C34oepsGlwLCqSK3oUBnYR46AfFS/Kwr6q7aTH+z8ReaPib6vOQz
	1lzzl4y50Hm+YbRsob0bPBhMG/d4=
X-Received: by 2002:a05:6a21:3a41:b0:3eb:99a9:d3a8 with SMTP id adf61e73a8af0-4014e64feb0mr41221687637.64.1796092563417;
        Mon, 30 Nov 2026 18:36:03 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:03 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 16/31] libio-stringy-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:16 -0800
Message-ID: <20261201023529.2821291-17-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133668
Content-Type: text/plain; charset="utf-8"

The modules in libio-stringy-perl need perl-module-carp,
perl-module-exporter, perl-module-filehandle, perl-module-io-file,
perl-module-io-handle, perl-module-overload, perl-module-parent and
perl-module-symbol, but nothing in RDEPENDS pulls them in, so they fail
to load unless something else installs them. This was the case before
"perl: generate perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libio/libio-stringy-perl_2.113.bb    | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/meta-perl/recipes-perl/libio/libio-stringy-perl_2.113.bb b/meta-perl/recipes-perl/libio/libio-stringy-perl_2.113.bb
index 8c2e7343a0..8710a1dbc2 100644
--- a/meta-perl/recipes-perl/libio/libio-stringy-perl_2.113.bb
+++ b/meta-perl/recipes-perl/libio/libio-stringy-perl_2.113.bb
@@ -16,6 +16,17 @@ S = "${UNPACKDIR}/IO-Stringy-${PV}"
 
 inherit cpan
 
+RDEPENDS:${PN} += "\
+    perl-module-carp \
+    perl-module-exporter \
+    perl-module-filehandle \
+    perl-module-io-file \
+    perl-module-io-handle \
+    perl-module-overload \
+    perl-module-parent \
+    perl-module-symbol \
+"
+
 RPROVIDES:${PN} += " libio-atomicfile-perl \
     libio-innerfile-perl \
     libio-lines-perl \
-- 
2.47.3


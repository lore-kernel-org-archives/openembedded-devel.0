Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2997.1796092562713578205
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=hl1bYlId;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b2f59de176so7906133b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092562; x=1796697362; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDxd6giFCks/dWirdcV3oCf6gJsc374ZT+62sHmkSIM=;
        b=hl1bYlIdwkXVGxcC0LGnFm9/nnFkqwWaDqRI1hBad6drQPpcad1xb5bIWPc2KsgSlR
         mvGcLVz3x3eQJtl+ym10nzfltQcm4xAqz2uAJsR5526RR75jibYb4Dy6WFw5BDO2An39
         i9i8us9fVA0XHfJeH21PcPeI9A+YfrwZ40Ojs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092562; x=1796697362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDxd6giFCks/dWirdcV3oCf6gJsc374ZT+62sHmkSIM=;
        b=AZF2bCsnQdzI8Gs+mzXtuwsxhWj7xrFCB9J/Rkhed+7ZETOLPePtKtulixWRgWMqAe
         gSOCL/LvZ2tlhkNxWCFplrZoOJWtEixjd34LNpT1cN9jAlhp8e29PCYFhklAHj/hRX+J
         1ocxCdbNSnvmCJZU4s0iBRvYqr7d6OoYUB3UkP+TEdfAJAMqE+v70YSTyWEzErefjxKn
         OF95VON7zXdurCFKCTkrrbKikFsBQyJ+DfCArE285G6PQ8gGJBNm2DN7XZfPI1o4qwwC
         kZMLhTJvLeJVKqTV1wOMdc/eposQmwEoZsnkm3ISMNBM0sm6qB+A4Cl0MCxNO3wRQ1yz
         XN1Q==
X-Gm-Message-State: APuU4Z+YeorNYE5RbWdT9pNrIE/7vEoliSClQ11ra7be+DL14zcajV5S
	2HROIVmtIbfX4bwWdqEmlzXjXmg8T7+YaAYUomjgzfjkVqgrTSxImMmaWPlH1HcBIXz2/Ux8ro7
	gWRgt
X-Gm-Gg: AZFdTZe3jMYP24xXXaXV4lmYIWFMLkGn+kcMcsoQT9tSZNF+mXrod9jeum69e4doiZb
	cS18k+TuE9ApMrv+uhIFI3w8UcLKaHMpN7HW5DWPfktHR46lXro/i7Rw+YgV3P7Oc3PmBGQmVWx
	7f1domMfNkkZlg8pgXdbwjMcI3k1u31TJaSwRSd9KrsY18+bqWdxbMR0rz3+nBvtbLaPuyvrHXs
	nd3US7p+d7QFJFgValaRwgA00xd7oVuKItQnPNR2IdVvNFFlpCTnZOf2PJIXZt+QoV3kk9suIks
	IqHF5FtpGFgWl06Cv6RzIJuriVXebHtECxkerRkUSScDOlBoQCwOVhI27pA3MTIYaxXiCa74MVu
	mjb3XvocOTEi+a2UPAcXGS83eGt+pkV2dK+brICCKYFTxbnDVDJvZnzfnS97H68egFhvODlv4H9
	z2ZHsg6hl5uOXDCd8j9wkqs9bF4Pol43GEq9jdThVx009STPWUACRRS+dP9RUezahhCaLaft/TP
	3svnkTfsta42X55ZszIVoVrlxtu4xrwRo8TnajJctyKOO0OICiohTf0W47MsS4Pj4UdiNDY6MmR
	+f7LK2WeYYMug/Tz6iI/UIhu+ar0l6lG2NGOzmFkMXuRFtNNO2jb6J+mGBFL3UbLnS8hkW6XKXJ
	O3HfCyDE535q6fHAR/e9PmBgl2yEibpGjamdTJM1LgRcAI9dP
X-Received: by 2002:a05:6a21:32a6:b0:3fb:3a56:e41b with SMTP id adf61e73a8af0-4014db62821mr46088203637.48.1796092562035;
        Mon, 30 Nov 2026 18:36:02 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:01 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 15/31] libhtml-tree-perl: add missing RDEPENDS
Date: Mon, 30 Nov 2026 18:34:15 -0800
Message-ID: <20261201023529.2821291-16-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133667
Content-Type: text/plain; charset="utf-8"

The modules in libhtml-tree-perl need libhtml-parser-perl,
libhtml-tagset-perl, perl-module-integer and perl-module-pod-usage, but
nothing in RDEPENDS pulls them in, so they fail to load unless something
else installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libhtml/libhtml-tree-perl_5.07.bb    | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/meta-perl/recipes-perl/libhtml/libhtml-tree-perl_5.07.bb b/meta-perl/recipes-perl/libhtml/libhtml-tree-perl_5.07.bb
index 7d224dcad9..df0964eba0 100644
--- a/meta-perl/recipes-perl/libhtml/libhtml-tree-perl_5.07.bb
+++ b/meta-perl/recipes-perl/libhtml/libhtml-tree-perl_5.07.bb
@@ -31,12 +31,17 @@ RPROVIDES:${PN} = " libhtml-element-perl \
     libhtml-treebuilder-perl \
 "
 
-RDEPENDS:${PN} = " perl-module-b \
+RDEPENDS:${PN} = "\
+    libhtml-parser-perl \
+    libhtml-tagset-perl \
+    perl-module-b \
     perl-module-base \
+    perl-module-carp \
+    perl-module-exporter \
+    perl-module-integer \
+    perl-module-pod-usage \
     perl-module-strict \
     perl-module-warnings \
-    perl-module-exporter \
-    perl-module-carp \
 "
 
 BBCLASSEXTEND = "native"
-- 
2.47.3


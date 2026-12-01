Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2603.1796091112387428411
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:11:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=M/YH6C3x;
 spf=pass (domain: konsulko.com, ip: 209.85.210.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so3896008b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796091112; x=1796695912; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwBnL6ROiALF+EqTpVBVOm5sBV6EQx31fHf1vhy6iyQ=;
        b=M/YH6C3x53hM7+rhas9EIszJ6HElwXgGL9qPMgLAY1Gwxhr0IaF4HU+c8228mEQXzY
         NduT9E1d85SCddBGEC2q9wiJGRSZMOLGovF22ymasVHMP27j96EUFvQ1wSogHyYZ/QnG
         ahRtkO2t5xzK6QglAthhtzr0E5abCeS2FE5+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091112; x=1796695912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwBnL6ROiALF+EqTpVBVOm5sBV6EQx31fHf1vhy6iyQ=;
        b=iDg6yn5FAMxN6nVSBfxCjhhkjnGJCjUyfRFvKBStjT+a9hCUv2+xBiUSmlXDCbrsG3
         cUhw1cnMXhu8E8iD5C03r9H+Xvd2Q+lOhbS1dwBA9wi2VZyFPHvKYwHrVRWRam4u8lTx
         6Hc4LErRRN+gaxVJhNM0l7xOuMO5fw4c/s4T6sXhwlzyXRq87264Gy8jFwcMUsmLvdJw
         N58EDQEmPxmq6KwlXiVxGaXu5gveip7o1zjtvNaOKka9VhI4b/teH1/CY+Evaxot+fNg
         ikquQMoz6A6hvDVMJCTb+TAir7Pu1VKJlbqhwsyZUeDfqhBkQSSqwNoHVZ5o5lBxlrtX
         HEyg==
X-Gm-Message-State: APuU4Z/nAwjIyk2zw0+UldHu96bg8MRFkLUbgdwk0PSeyi3ACr4XWl06
	t5tVx8Q2o0BbxTaV4OKMKe4+sPMqzX7Acv6xbvmU5ZeGRfTa5BAlS4z/VUgWK2LmR+lL8wWTzxr
	jddn7
X-Gm-Gg: AZFdTZco6MDTYXVcn9qIh++gczFl12zbkhHz4fjvSZqX/I1CmNDo6TGdPoWHw5FNGrm
	ElK7mdth+fdu/tdnahotkEGRBeXFa4DaKjVPmqt63vB9XgXDSwkP0bxZtWHQ4ngCQ3W+62wfytF
	v08RtV5uLCwnIyCERcDxHLIjBVyCIsDktHAs/mX+aepC/tBzzykTSRSIu4ubBC7h5DVIM/XhYEo
	YKPM9wD5cWV62sm9y0W1qYk3PRwIGXdUqilt13g3pLxTm/hFYn2AQ1qw7WHlJMq2J69eKJgTPZS
	WA6UQhrck8HdLNgKeOizM9rPMbmGRPZl58AwkKOTvcJwnaUZIg4Tdnl8hJb8HxhR4b9361+JyHJ
	yASrDMyGocnLGQJFtbv+nwoH2frJhEpaGXfiHrohSU7T6L+DPYLsRImiUgncCbFh9SavVZskbJ+
	TKNvN506bMeyoZcya0ZtddKmDJF23mcxaSvINQPY6mkvpnyoFJGSipnuVgV9/EkC4ytKorZROxq
	H8XcuWCu2E/HdPwZEMVuXWwNO2TNJsevgRCFIWEJ7FiFwlGzIC/nrLFZexFJojxEksbLhh9xelC
	OYxFtjlmKWKljMl97wKjuueTzj6VQs3QBr0lLcvrRFiMaLubKZCexbLYjNLPQ7MnlpLvrvUcrCT
	KsJRORVUyEcuVLBOqcP6WnTHFHdgkQc6+QeugscfopVP4vpgX
X-Received: by 2002:a05:6372:a709:b0:3eb:5240:b62 with SMTP id adf61e73a8af0-4014df58ae7mr29426928637.78.1796091111726;
        Mon, 30 Nov 2026 18:11:51 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdea2aed207sm12556789a12.11.2026.11.30.18.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:11:51 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 5/5] libunix-statgrab: fix ptest
Date: Mon, 30 Nov 2026 18:11:16 -0800
Message-ID: <20261201021139.2312947-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201021139.2312947-1-tim.orling@konsulko.com>
References: <20261201021139.2312947-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:11:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133651
Content-Type: text/plain; charset="utf-8"

The ptest fails on every test case:

- t/01-methods, t/02-hashlist and t/03-leak use Test::More, which is
  not in RDEPENDS:${PN}-ptest. Found by the perl-rdeps QA check.
- t/00-load has "#!perl -T", and run-ptest does not pass -T to perl.
  Drop the -T, so the test still checks that Unix::Statgrab loads.

With both fixed the ptest passes (3 pass, 1 skip), so move it from
PTESTS_PROBLEMS_META_PERL to PTESTS_FAST_META_PERL.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/conf/include/ptest-packagelists-meta-perl.inc    | 2 +-
 .../recipes-perl/libstatgrab/libunix-statgrab_0.112.bb     | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/meta-perl/conf/include/ptest-packagelists-meta-perl.inc b/meta-perl/conf/include/ptest-packagelists-meta-perl.inc
index 8a97fb2a4a..e815b1df37 100644
--- a/meta-perl/conf/include/ptest-packagelists-meta-perl.inc
+++ b/meta-perl/conf/include/ptest-packagelists-meta-perl.inc
@@ -40,6 +40,7 @@ PTESTS_FAST_META_PERL = "\
     libtest-warn-perl \
     libtext-diff-perl \
     libunicode-linebreak-perl \
+    libunix-statgrab \
     liburi-perl \
 "
 
@@ -49,5 +50,4 @@ PTESTS_SLOW_META_PERL = "\
 
 PTESTS_PROBLEMS_META_PERL = "\
     libhtml-parser-perl \
-    libunix-statgrab \
 "
diff --git a/meta-perl/recipes-perl/libstatgrab/libunix-statgrab_0.112.bb b/meta-perl/recipes-perl/libstatgrab/libunix-statgrab_0.112.bb
index 1e59f83dd0..e1100f2730 100644
--- a/meta-perl/recipes-perl/libstatgrab/libunix-statgrab_0.112.bb
+++ b/meta-perl/recipes-perl/libstatgrab/libunix-statgrab_0.112.bb
@@ -38,3 +38,10 @@ do_configure:prepend() {
     # Toolchains forcibly define LD, so override it in the task
     export LD="${CCLD}"
 }
+
+do_install:prepend() {
+    # run-ptest does not pass -T, so drop it from the #! line
+    sed -i '1s/^#!perl -T$/#!perl/' ${B}/t/00-load.t
+}
+
+RDEPENDS:${PN}-ptest += "perl-module-test-more"
-- 
2.47.3


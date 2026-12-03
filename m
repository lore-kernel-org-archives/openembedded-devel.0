Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11897.1796296757067995552
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fhSKap+y;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5824011a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296756; x=1796901556; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RrothkPNX1uvU2l61WCv7K3/6l1W1/7HUWX7GMMrIis=;
        b=fhSKap+ynwh5QGTBsL/kMi0PeOmet0aYBV5syqd9rD4RIBLPb/4KRlSNxawbSbmxF7
         jFGUTHCHdVuSITacV2pRzVdqjfH7FWx1ToDTtkd/zERWRdDgQc/z96dl+3f168bwpx0K
         XcQSCH+Xow7OqIcofyq00OTv7bTK7spFDuMarKAnOZP0Lba1yZaYNZXbwIjkUQqP/+WI
         qMXjtbC4TDDa/ccTL8taqzU5NvDk8/YL2vI6h1zHIX2EF9TkLE5fVYTXwhu3OWG4JRu4
         sQWBSYvWpbK7a29zsKC/ZU9gFTBFniXib7AgtMT6hA464EEClL7YYnoqEBPLiRY0qRKr
         5hWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296756; x=1796901556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RrothkPNX1uvU2l61WCv7K3/6l1W1/7HUWX7GMMrIis=;
        b=M8kLXAOIhHw9BAFWtt7SUGgInhybOhl2RGGKJ/sxWd4izyga2i97rJcMscf8EK1kIJ
         dABgLP1a9Jzfx+TNegLrx6PDFdS2eGi+zsI5Mn0eubvip3H6uLulgrlgsLHNlha6Gd6m
         r8+mHDamv1dt443RhKXhpeE8L51juM1E7WIKuvwOpqrrPhGz4EIV8nxMozHbxmDxfpNs
         EWHVOkQqQ1Zy6jEH09WDKpk3MvT1Jt8uJSyF/cvPyrBRVnuSPB5gbFdWoxFgoNBT0C/h
         Jrj290TaPCdxojHeUtrJtiY/y5BZMtVpVzdFx6GVGRGuc2i0mLTd4QdEvzInE/mgjuRG
         ohLA==
X-Gm-Message-State: APuU4Z/hGKghqztAl8938ol8XpbNL4XYoUzfEc4Lmre6rwg6gRSbxOIc
	tRRA45DcH2v0qeuEiY7FQOSi+j9XhQPuszrN8vB5CyPOvFXzjjZ6GgGYBNwpWGVI
X-Gm-Gg: AZFdTZeoUvgpo16huCG8EUO83gDmb+pup2MJOOwRm3seoZXqhSgtMWPXNp6B+5214YC
	k2DHq6zLMzt17L77vsjlMsxKBKJxCy9UTgC0l5meUQU8MXE35vToVK5twaWugKR1N8UpJorFZK8
	+F2wahLF5ZK8L6J/mQYNJISiSAH8NQLR5OCy/cN5kLnW5oBT7XSPy9OEZClDkX5Tp4SfH4/STDU
	DMhLrgdgWOnG31v0dx96qnhFnc5Tc0dlxzstT8RR4Iy26G/VxC9blaieyzQzmZvYggE0yd1q2Ml
	FV9z3W+z68W1lnGdAwFBbhFYgFi5ef2JubrNqQD4xTdSQdUsbNYUDMANFEp6FGW/4K4EVieIrLy
	X0bQaG9DYlpUK1zWhzyYgszv1F3wQveR1wrl/Z+Zlmh1kIk85lJV5HYLZMRG2Sxec1Q1IdFyLQF
	ISqGcHiovZ00KetaxEK9XQYXbeNF/CxZuwUssjiLbO2LJ1JKM46MQlDGxXW1kbM/LePob5Uyl/d
	iaXT67Kl64efJV2mvqE0+sWT5efelPBTRCoUDTFx3GGwvgOexeA059+wlBZCvQQ6QhC1Ak3C7n0
	R5Bz3qhuMqjto6XTjW3d7pg20WJyZtXjqWyXhoUz/bAjZ7ui3atUrJeFoVMTrt7+aDAZFbvfzF4
	NmGKBvuI1nJPb41qaIEqezg==
X-Received: by 2002:a17:90b:3b86:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b41c9c34b5mr42589299a91.54.1796296756372;
        Thu, 03 Dec 2026 03:19:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:19:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 94/95] imapfilter: upgrade 2.8.6 -> 2.8.7
Date: Fri,  4 Dec 2026 00:14:05 +1300
Message-ID: <20261203111406.4182597-94-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133984
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Fix buffer overflows and out-of-bounds reads when parsing malicious
  or malformed server responses
- Better handling of control characters in mailbox names in UTF-7
  and UTF-8 modes, plus other UTF-7/UTF-8 conversion fixes
- Fix truncation of long commands, NIL personal namespace handling
  and several memory leaks

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a8ca9178a2ea2a2195ec7797c926fcc331e1592d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../imapfilter/{imapfilter_2.8.6.bb => imapfilter_2.8.7.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.6.bb => imapfilter_2.8.7.bb} (91%)

diff --git a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.7.bb
similarity index 91%
rename from meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
rename to meta-oe/recipes-support/imapfilter/imapfilter_2.8.7.bb
index 6485316a23..2f533474c2 100644
--- a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
+++ b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.7.bb
@@ -2,7 +2,7 @@ SUMMARY = "IMAPFilter is a mail filtering utility that processes mailboxes based
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c9e8d74e78283c6319317d3cb15eded4"
 
-SRCREV = "e9a00548a6d56030b99ffde2985c4af32cb8aff7"
+SRCREV = "89be8b401fe41222d05fd8899a5103869a51e713"
 SRC_URI = "git://github.com/lefcha/imapfilter;protocol=https;branch=master;tag=v${PV} \
            file://ldflags.patch \
 "

Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102460.1797348437654266180
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PcfHP89O;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so1227526eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348437; x=1797953237; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2eolh3iZPSfckZD03LUhFq25KSVLzBwP9NvtFngTMSs=;
        b=PcfHP89OlPD1CkYsOG86cZz7C+g2jf0o0hME0YZUjzyVgV2ZA4/NcnKKWESQ7ittzg
         fu4GFSfSom5A7an4E2g18Ug05zzGbz8jlvo0GjIQ7VPGpDRCWwDZjK4+PJQ0Hn3Lr60x
         nfP+JW4KGwXnITvbyuWKz9/IcK5XzIUDz857G4eQK1DNlTaSV53fEF2CLEyvopuTi8Cr
         XhvF2hly08gNwTNwg2zW5/EAqRGrKBrvWpEzg/svfRvwUOa4xPIdfuHXjg5jCdRnYVSM
         REJiLkCAQ3DWRSuFH8GWT460zl1jKvwXuTDR/13PPucELaQBrbo9PsHiL5zwgTFEG4zL
         hn5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348437; x=1797953237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2eolh3iZPSfckZD03LUhFq25KSVLzBwP9NvtFngTMSs=;
        b=jBzncrABfvNZ26FrhAWD/QHj+W3FXWP22yGiur3z8btQYkxF7AhcndwqMNz2i6OFIK
         nX85MPjGCWy4L3rqG80cVMI9hqVtEl/j2w1uOHgl7LNaNhEOotXbGHTGQ+cuLNCPujBc
         9+0opVLVjacY9/7Pm6klHdutOKFVFgCaQIoeu5jgfjp/OphAkAwbyjW1SqDoHD0iTjLs
         pTQ6UsoO1IA40rEsOZiyslmuBDpEMBNEpSOvS4y9MwPjAAV7zY9Vtx5jxsHfxnjv0sUz
         727O4t+3bv5VXPe4BezyEJJXEWbtcwH5pklDRLKb0S7cntG+eJNZDdpoICtcKpdYvEz4
         rc+w==
X-Gm-Message-State: AB4q+uH+AkUc+0HCBLIlPFbOFC80nE/Ik4OmSvHQf4tKZ/2ZvvZXvHPg
	ZUgSEF0FVJOGs5jhldJaIwRmdhFVKpUlbeY3asuivA67gC9yfDSGcXQe1uRLdGNv1yE=
X-Gm-Gg: AZFdTZehOq1hw44tsLBKgiGB1Cb3330vO/KHnTndoJtE41wz33eJDad6K16HH37blqf
	1ph0TQC/ca0wLDuv2i+NwYQsqAI09kdC+mQtpt/WfLTDp6xEzZKxVtVoF+JlKUvE4HiaQUgiY09
	NqPBPzU5QahM05YXzHuJXyu/gI7eh33uTPYoxs7CnjoMfJuEI5vSc/TbyZwxZM+3SA/tXXeal/y
	zoY3LSmZFs/LChOgg1i829a/fiG/x171CsvR0XfXLJuRTaA9apnzs2opMIQLQZn0xEBaOov0Oq2
	NVesz1lOLx6AqQS1HtHfh+FCQMbJ6jLUPoB40E42Y6dDRxx3R11NEz6BFRc3rAmZYX6GCTkT3eU
	mtBJuKS7Vwy/Bl49Nuk7lrdEQlGw6oyKX5eNfyP9huVJPzNN3AkHC051ixghhEsL1qh9zGG26ix
	XwvOF0ytlGoYbEa0vonM3hv8PZlyuOkmWtbVR+Nz/yHzJjJVrIhLiI5pOFY2OOi/mdGF9bcggeF
	vO81kyQDPS7eSr031ELpAFnWsKGE8RxLXH1orCh5ed8UXfvQxKMySQE8JTfxZsBNaKUBbbyA2j3
	qaHagqOToHk4Ku05fkUJ07UgRD9eNDgtlO6kvH17rT1Yd1+sQs/EpNXYDujTrJyriNr4aVlAejr
	5FDmgp2ww/KYzBaDxMPhmmRyOr17HuI2lIlAkF7iaGMotQD6ZtDhVq7IJw33A8knLMCGL3lTBOe
	exxzG7jKEdrLx18jPMxsTz4xfUfGKqgE4tt8D38U2kDKtZFaByHi1KwOW3KbhqD63LZxN7+KB5V
	AFYFNC07V4Z/WyszCKoxrXofSqkGOwj3YdFu86KBxHKvdXE/J1+TXydLSBrL9bP6gHsDUu25evR
	lkOfsLbcciZ2IkeITDU263H6iA==
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr13322345eec.10.1797348436792;
        Tue, 15 Dec 2026 07:27:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm1829093eec.15.2026.12.15.07.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/6] imagemagick: Upgrade 7.1.2-37 -> 7.1.2-38
Date: Tue, 15 Dec 2026 07:27:08 -0800
Message-ID: <20261215152713.3934603-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
References: <20261215152713.3934603-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134474
Content-Type: text/plain; charset="utf-8"

Security and bug fix release: fixes for GHSA-46x2-79cw-652w,
GHSA-f3cg-97v8-wfg8, GHSA-9m33-v4q4-4q69, GHSA-2gxp-3jh9-jx92,
GHSA-rrg6-6h8x-q83f, GHSA-x4xh-p2vh-mrg3, GHSA-fcp7-h6cg-gm9g,
GHSA-97qw-mhgq-mqm5, GHSA-7r3f-5pgr-4jvh and GHSA-7895-9fv7-766p.
The security policy is stricter (a user policy cannot loosen the system
policy, delegates, backup files and fd:N are checked), readers and
writers check per-row byte counts for overflow, and several memory and
file leaks are fixed. Adds a guided image filter.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{imagemagick_7.1.2-37.bb => imagemagick_7.1.2-38.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/imagemagick/{imagemagick_7.1.2-37.bb => imagemagick_7.1.2-38.bb} (99%)

diff --git a/meta-oe/recipes-support/imagemagick/imagemagick_7.1.2-37.bb b/meta-oe/recipes-support/imagemagick/imagemagick_7.1.2-38.bb
similarity index 99%
rename from meta-oe/recipes-support/imagemagick/imagemagick_7.1.2-37.bb
rename to meta-oe/recipes-support/imagemagick/imagemagick_7.1.2-38.bb
index ff7310a090..4ff055df27 100644
--- a/meta-oe/recipes-support/imagemagick/imagemagick_7.1.2-37.bb
+++ b/meta-oe/recipes-support/imagemagick/imagemagick_7.1.2-38.bb
@@ -17,7 +17,7 @@ SRC_URI = "git://github.com/ImageMagick/ImageMagick.git;branch=main;protocol=htt
            file://imagemagick-ptest.sh \
 "
 
-SRCREV = "7f2697b5372ddd9ee47a8ee9ddedfa996090b07f"
+SRCREV = "66f4398441a0cdc08324962a98b0c472f7df0cee"
 
 inherit autotools pkgconfig update-alternatives ptest
 export ac_cv_sys_file_offset_bits = "64"

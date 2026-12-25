Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33405.1798233560808839229
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NydHDOOf;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7217557eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233560; x=1798838360; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=orhp7V36hTeTyK0TzfbJr9k3FY/4Xse2/qbGA5nZM14=;
        b=NydHDOOfXLoqQqta0rkZzJcJdrQVM9cBDEjMS8CP7PtUEGtivjZLFxOSPMVzKMospD
         8MybUNKra9FV+5u2imJMH1CvueyNXIk2DiJQTnjQFvzXNzuyckY1cuQwA/ySc86Z4x5x
         cZ3Ds2Of4R5kaQnLpp+o1gLvzqV2EWxFiuKjhvZAt3UbaIT/gnrCZryYvrkhQxEHvoXt
         k1GmUSRzjBMLwwemRsZcXiulyCGM7EPctNeYQ/17vNzYv4hw521E7Kh/wC0ZIUf2Z5i1
         Le7wAqs6/QnbQmkuI+Qi9xbJdVzpwH3Z+tLaLrmCNrWWzID195fwTxj/PlXQLHzEVsyc
         6qeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233560; x=1798838360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=orhp7V36hTeTyK0TzfbJr9k3FY/4Xse2/qbGA5nZM14=;
        b=0fSHcp2nFEsd0qweOk6uoyPRSMpN9d3kXwo1WV26bhf5AkSuypibwPfkjF2KbuYNgp
         mDLonKMLndZFypuuaTieVRHKpXWTBF80oLxCDM1JmSHJMsS1NmYCvvQ0YY5VVYddZC3G
         HyTTJL1be8m7WAYklg6du2mnoLxq4VbN9uOG3KsY9qOIzIKgf73rzKSSXuGn5wDvKAnE
         0fdnmfLg3LPb8PDSX2/cOwsfc3+M3Eo8iyiAkUQ4gX5ai8x0xqRg8MzOxXVtQfGL15w4
         8vM5IuC2kbbV1yl+q2TNc1rGum1f+O1uzyAQm+0lL1WbZR16sSwAetuzY0qpkT9o4t/5
         FSoA==
X-Gm-Message-State: AB4q+uFZRsHyc4ZdjnLoXX6JCPRWNXODVEciPvMIVdMl0dvyV14N+MDI
	0j0hUr4LFy/aLbUEaraz7PErqMeyoLUo1x0ofnwBiHDy7A8aw9MNB4eNu1u/Y0AMfUw=
X-Gm-Gg: AZFdTZebnjbrONrMU2uoifzRbzBTKNHFplVhBdOWv76Gu4mIsW0NhYTyNTbwr61AzWh
	oaU9XpkjMNkKLlVE36ulDjotAKdLG8d5bte/XZ1dUz94ZmqughYUJFzZVJrnODPrp5BCcEiOHe4
	+t4DlEPBdLxbNTlqq6HIGwv0vVVdSNYR8QL5vsC/qJnji1ODLkOtBdE5cK0fDeCQxwweCBbqJpr
	ENUHzLAsJS2noYR8iM3jEijhgIshJxFPMCgqBYn1N9T0i/p02BrgLtrL16vGTNuPGuVNS2XsJa/
	aDUtYx1pZ50o1XTbImOXO0pc9J4sDUDDjMEv/ox6/6ldxejemJWEOm7xYt4lE4OAy7YTU+lTXbK
	qM2itxg+bx6egjB6dWT9aHlo7ND9VHalJIn1e91uzTcPccWcBHmyv412I2f68yl+nGQrCO0swYD
	qiDxTkRMkZJh122QD45VDjN1I9R0KkyzhGnvyQmY/SXUnd/gZP9VSSaRZnCjbYzS+axgcCMf5Nx
	pZoLwJuYOymMpJbLqc5UwJE4Wfpvt1/CAXrw6p7PHsKUs59gi9nyVYykq/X8YnXG/XWvPPTCQsJ
	yE6UYZkdwpSrFXFVItEpoHTq8MIFt22gMnt0UAxf/z3LFzZtG6KeRFHIGiFToIvZEiy9EuC6bRa
	f4IGF17XVbSIxe65hwEK44MpqJaaB2AXCpFTf0gLdC7N//Vr3CFSEGz314HKwzEmOd9UvOBkRyk
	xyP8W13IP7qHVGatZ+nLKjzBSZJd2YW4LXGbzfvqOYv0QbxpZUCAIo8cqjNAYT/pJP69S2nfIur
	CCowCBNAb7/3KWBuox/KdJe58weQ7ZdlM4dRMD2QOxpl2GaC5oKIMTHVQLJrv4AIZ9Ayr0FCjMz
	SwGq9t+kosPOODH82PTxJ9gEiQ==
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr13616887eec.16.1798233560145;
        Fri, 25 Dec 2026 13:19:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm18896281eec.20.2026.12.25.13.19.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/7] python3-pikepdf: Upgrade 10.18.6 -> 10.19.0
Date: Fri, 25 Dec 2026 13:19:10 -0800
Message-ID: <20261225211914.3868265-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
References: <20261225211914.3868265-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135049
Content-Type: text/plain; charset="utf-8"

- security: PdfImage.as_pil_image() checks the size in a transcoded JPEG's
  header against MAX_IMAGE_PIXELS before decoding
- security: sanitize.remove_private_app_data() also removes /PieceInfo
  from form XObjects
- parse_content_stream() no longer raises IndexError on a malformed inline
  image, and warns about truncated streams
- the PDF/A checker reports malformed or unterminated inline images
- Canvas save_state() restores the graphics state after an exception

Add python3-packaging to RDEPENDS, pikepdf.jbig2 and pikepdf.pdfa import
it.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pikepdf_10.18.6.bb => python3-pikepdf_10.19.0.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.6.bb => python3-pikepdf_10.19.0.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.6.bb b/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-pikepdf_10.18.6.bb
rename to meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
index 0fb43dd826..97ab0b7ae5 100644
--- a/meta-python/recipes-devtools/python/python3-pikepdf_10.18.6.bb
+++ b/meta-python/recipes-devtools/python/python3-pikepdf_10.19.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pikepdf/pikepdf"
 LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=9741c346eef56131163e13b9db1241b3"
 
-SRC_URI[sha256sum] = "e7a26433b81d78918864da525d5fada8d53f3dc564cdfa0f39b3acafa42fd821"
+SRC_URI[sha256sum] = "9d280439b616c3044b5713c52c2fce2fed6ed7768a578348d62b2ac3829ed4e7"
 
 SRC_URI += "file://0001-pyproject.toml-Do-not-strip.patch"
 
@@ -28,6 +28,7 @@ DEPENDS += " \
 
 RDEPENDS:${PN} += " \
     qpdf \
+    python3-packaging \
     python3-pillow \
     python3-lxml \
     python3-jsonschema \

Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6900.1797372307759175300
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=roqNGXg9;
 spf=pass (domain: konsulko.com, ip: 209.85.221.53, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so810132f8f.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372306; x=1797977106; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5zzrUBCvBeawHaUFwkPxJjkw722R4tDsbaaSPvSoHI=;
        b=roqNGXg9QwrmwZozDaSPyiq5yky4ebvuYwkIeEzYQsp5WCBThVQnrS0o1HdO47uqTP
         /yKC0gVsVj/VRaAYInF6vngsnupVGY80GeewS54WH3CFqhzghqITA4lKCYZVZXavASX/
         nf65HtFdykp2J2UQ2z+s/511EjhcZ1jHFfTgo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372306; x=1797977106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l5zzrUBCvBeawHaUFwkPxJjkw722R4tDsbaaSPvSoHI=;
        b=jB8GE84q5xvXp+Jek9K2MA4UytH2TQa/8Ex3KXmGyCSxUOTHXpa+NiqNPbzhM1yt01
         mV2Q4rdvUE456Pc1g4PToP4ak/dvO4KsxafYeyaNsyDhIgl3NhaqMfxHpPBeuHG5sNx/
         yDuNcDTwmkNP9wDq2TVq9sAm+sUrFIN+Fty0ajKGC2YN08s9fVuChRCNyZVKRWfKXBEQ
         +cvvjWsQHxjBEvKokrz0Vx0SwWBr+DLFRSJCJNeaxTWh3SroLxXewSc+B8mG9H9jVlXz
         aQufHozm9pqaNff5G5fRzdf8v/9jsk1xin/TNM7pz9wrd6Ofiy1/jtIbmeI+nPjG+CDw
         IoEw==
X-Gm-Message-State: AB4q+uFsKhVlQ6nCUTzee47VUXq6uDLd+hyY5LCplkCAGjJIt8FadQeW
	zBWaFbs3iAq58JFr3DAZlwnmFD+rULcx1NNEtrZKDxO5b1Bz5N2nd/zEJ+rVE/bRBfLR9QYlxOg
	Nos4U
X-Gm-Gg: AZFdTZdZn11dt5FEQ2uM5XRuShPI2g23DKcsf4ifOoMmDSiEAF1eSYztVPz/NQoGJ7h
	cdxwWs3Wli3+Zn1rfslEhb5QhrSCCSgbC7T01iYZmnIrr/xH5U6YJacRdhfPM+5F94540C9Fcmi
	ulVXYT1y21w33bLOH2+FXLlnz2S9Cri6I9SKUIE6c+1WhlRx98mxCpY7mFIBd68tib9JiPtLtkN
	IsEYOt/E4EqBDKU+AclZSorWXtuzm5pZ+YnMNhZUw3rNmn+d63W6Y3+5vdfEf6JI/1c1Fcr77vD
	/HdslDAneV94benRshmvZhr4Zqibln2O8IwxsLb/EnhRXMISRIYS5OMGuADuXN1iLgQWM1Askfz
	0NPNVySDT3/QsGGiE/bddX0fCo76IPLpV7X6ICVWu04pB38RakbwVxR1ZEOzO3CXekgyRtCk6fA
	U6GdWsq5JfK+jTykcsZBNka/DWBEvqXxGTBhSM3PWbqIon3Wkuf+Q5BCj03apGGp00hMDKwhmvL
	FLjYUY8bGo9lgalhdSssqfRgjV4EgvSrrnZFwSs3xqGcjLNa7vNLIfgTp5Fpt0i8c/L5MjapwIu
	l3JhaYCswXRi7+jyN+LWjM8+lvUiMRVCgmC5V5FKRO9AuTULQkDzBvZHGHIjrXY7szvzGgSQWTH
	OoV9X0V7ttmznVgMSf3dkp+A01qxhWAtWJRg3dy09NxIph8tC7BPPgZxhqqVFfhYvCwOZPOvkt7
	o=
X-Received: by 2002:a05:6000:455a:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4ea5c8e725cmr707599f8f.42.1797372306221;
        Tue, 15 Dec 2026 14:05:06 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:05:05 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 21/21] python3-zeep: Upgrade 4.3.3 -> 5.0.0
Date: Wed, 16 Dec 2026 00:04:37 +0200
Message-ID: <20261215220437.827542-21-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134507
Content-Type: text/plain; charset="utf-8"

Upgrade to release 5.0.0:

Security:

- Fix XML Signature Wrapping in WS-Security signature verification
  (zeep.wsse.signature.Signature, MemorySignature, BinarySignature
  and verify_envelope()). Verification only checked that the
  signature was cryptographically valid for whatever elements it
  referenced, not that those elements were the ones the application
  processes. An attacker holding any message signed by the trusted
  party could move the signed Body into another part of the
  envelope and insert their own unsigned Body, which then passed
  verification. Reported by Harmjan Treep.

Verification now rejects a message (SignatureVerificationFailed) when:

  - the envelope does not contain exactly one SOAP Body, or that
    Body is not directly referenced by the signature;
  - a wsu:Id referenced by the signature occurs more than once in
    the document, or clashes with another ID such as xml:id;
  - a signature reference is missing or is not a same-document #id
    reference;
  - the wsse:Security header or ds:Signature element is missing.
    Previously this crashed with AttributeError/IndexError.

The wsu:Id lookup no longer interpolates the id into the XPath query.

Backwards incompatible changes:

- Signed responses whose SOAP Body is not covered by the signature
  are now rejected. Services that sign only headers (e.g. only the
  wsu:Timestamp) will fail verification. Correctly signed messages,
  including those produced by zeep itself, are not affected.
- Drop support for Python 3.10, which is end-of-life.

Features:

- Add a required_signed argument to Signature, MemorySignature,
  BinarySignature and verify_envelope(). It takes element names
  (lxml.etree.QName or "{namespace}localname") that must be present
  and signed in addition to the Body, e.g.
  required_signed=[QName(ns.WSU, "Timestamp")]. Every occurrence of
  a listed element must be signed. By default only the Body is
  required.

Other changes:

- Add support for Python 3.15.
- Parse 24:00:00 as midnight in xsd:time values.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../python/{python3-zeep_4.3.3.bb => python3-zeep_5.0.0.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-zeep_4.3.3.bb => python3-zeep_5.0.0.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-zeep_4.3.3.bb b/meta-python/recipes-devtools/python/python3-zeep_5.0.0.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-zeep_4.3.3.bb
rename to meta-python/recipes-devtools/python/python3-zeep_5.0.0.bb
index 771c98a154..b5c7f8c24a 100644
--- a/meta-python/recipes-devtools/python/python3-zeep_4.3.3.bb
+++ b/meta-python/recipes-devtools/python/python3-zeep_5.0.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/mvantellingen/python-zeep"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=23356a26b06086844496d9e634f58ae5"
 
-SRC_URI[sha256sum] = "99d5059f92f721020998695fd9c85289ccb03ec5a2398ad49c6dbe43f19cfb94"
+SRC_URI[sha256sum] = "d8b0a97861dd59b1dc31c58b82a500b07a584e82f7668d5955d995f2527bc5b3"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3


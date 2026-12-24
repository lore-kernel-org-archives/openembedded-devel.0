Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4810.1798097499278649894
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=V6ImZl+l;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1c00498b961so293881c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097499; x=1798702299; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cGetIJMKqHIx6+HGBVzRej8qE8NTBSI9XZAUa6rPGz4=;
        b=V6ImZl+l+C1gXRBIPvgOBauZ+hKZ3KLH7UG97KifiUarcdiRs4Ji0Cq/Gslu7eS7wS
         MMA5lZX9QKlk8TTGtYAoArez8giQZ8EKgts02xvW3fzK/1L5+uQfTmOTv68q9rMxYOmT
         I4TxHysRW1iJHZc/FsCcY+hijGguHk9OYfWCQ68nx1JkZxM4WzCgLTIiQZ+kgTcWCNso
         ma7ArWk8gykXrf7kCikabxA3Rv3PT+zz43I8ddLq7LYRRZkGw/YRXq9mTB9mCQ/a3uPV
         bxnvDRAYu9R5n0Q4V0DxZb+fh7T4zUOd4Eu6l5aWDJfGCYtRiSHy9mL8p4c/Nmp+ZGqR
         xM4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097499; x=1798702299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cGetIJMKqHIx6+HGBVzRej8qE8NTBSI9XZAUa6rPGz4=;
        b=xkeIkzSoYVM1z1VzxU6lVEBj2dQDNFCXwOCpsZCrk9upGTl1ZeIza8Jk5HogJwrZQF
         sebu1nHk1iRRTKqWzK4LoNTbfRmxwscbmfgqk2OdvYowTy/h/uV/O8JHfCuXtq8CkXvv
         I9zWyne+bfL6V0QcsXabrtb9f3gfO7WgTczZqP7mzbcHe5orP8mNumIGCq0p15i9Bn9f
         QKJzFAGOdaAWBKEkU7KeppUKepCR5pUQS+HhJf0eXz8lFDM/VFgxFe/BR1mKe+UJC4+7
         4Zqo2EPvF8JXnmA3MTANI9QIExWNWHx/ssvjKNKhpr3Z3tcQ47glXunmnyrxgR0Wq7hd
         xfUg==
X-Gm-Message-State: AB4q+uEXxDcGvduavAlmrdIQX2veousO52tSBpsOItbRvCFchjXG9yKi
	xgjL+SZvPM6DNvr74HX0iAhoyLV+zsV/sqQldfXuCKVm5HdxhFd4KipNbJ0dFd77dXm6AB5c
X-Gm-Gg: AZFdTZeELLOa/heu7But5V8IgQo1MLl5vIPv2teL7GLDU/xK7qIotpY4+JGHYB4v/dV
	+fmXrWA5FpkIBbYSH/GHFw0SOqgTbnLZgYPIy3Jpk75Z194LYeH0rpN2AJVpWHC8DWsZoOYqGtS
	FJjI0MhcHuhptSKnj6XACURpsI6tLnrNvg2Qc0pv0TRtbfQee+J43gR+V6aLXsalmsTEqxQskTd
	fcCzDnRNqfWk10wfEDfON61Mtls1M2kNQppgmqaCofG9XKdP4OyWR7BBHBGgfLHv8IFBCzqxeQ5
	tg8MtlbhivK2nToMqsNvAX2e1T5m5i5mZWh5aK3rzp3pTeQcrcK2CyIEoj/mrWTswvnA9x2FPoX
	F4yv0NUlBujpAvP1MwRFN2CFeO04CUiRdw+OYsWzoswhs+a/51uudOKM7AWaxRDlLc3re0+QQMn
	ECKfL+cucpJ0e8W/dat89TOmCJllw2mc6P+eQoitbY6I/jHDsjaEKRaX4l8vvo1KohcghUrXNnN
	3mufoEooNBjUGnAZ01MPMNI+y5eFvWNGFoEGcT/BND+HsX5/Ka8PU/hZWvaGABNnkPtNbP2sy3Q
	VDG8Kwk1OuJ3X+WgXMQCV9lAp/U3/LdLI67+3SiM0WfZMvXzFWDoQ/G9XLspJsLeDLfGsz5X+/B
	QTiMYrVts28xOu8O2uIMos7QpclaAo2b4wduto5oio9TV+AGVlyoNk4v0nRWQyFvECg77KLMXk1
	T3ph1csa9veje50zYHTEvZw/nc9USo6nFdXMGzzcMFyBBG6M0SulLk7gCZCrypWHm5QljqAgUa5
	XmWQM8Y599/2APZ0+ri9dKXkDBhFNQAE0C6tFEdnATPCQvvrbkCeFSnYQiI1PLOihH723P8fZAQ
	pDUOlaREEYTZz/WaQgAvLfQwkw==
X-Received: by 2002:a05:701a:cb94:20b0:1c4:cf99:8c41 with SMTP id a92af1059eb24-1c9b7db26a5mr8128932c88.12.1798097498617;
        Wed, 23 Dec 2026 23:31:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 08/17] castxml: Upgrade 0.8.0 -> 0.9.0
Date: Wed, 23 Dec 2026 23:31:13 -0800
Message-ID: <20261224073122.706848-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135006
Content-Type: text/plain; charset="utf-8"

- opt-in XML output for template declarations and instantiations, and
  for header dependencies
- the native XML output describes more of the interface: vector, _BitInt
  and _Complex types, thread-local, inline and aligned variables,
  constexpr, noexcept, explicit and ref-qualified functions, deleted
  overloads, record traits and vtable layout
- supports LLVM/Clang git main as of 2026-12-09

Add UPSTREAM_CHECK_GITTAGREGEX to match release tags only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../castxml/{castxml_0.8.0.bb => castxml_0.9.0.bb}             | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/castxml/{castxml_0.8.0.bb => castxml_0.9.0.bb} (75%)

diff --git a/meta-oe/recipes-devtools/castxml/castxml_0.8.0.bb b/meta-oe/recipes-devtools/castxml/castxml_0.9.0.bb
similarity index 75%
rename from meta-oe/recipes-devtools/castxml/castxml_0.8.0.bb
rename to meta-oe/recipes-devtools/castxml/castxml_0.9.0.bb
index 8fec771e7d..19a9cd32bd 100644
--- a/meta-oe/recipes-devtools/castxml/castxml_0.8.0.bb
+++ b/meta-oe/recipes-devtools/castxml/castxml_0.9.0.bb
@@ -2,8 +2,9 @@ SUMMARY = "C-family abstract syntax tree XML output tool."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRCREV = "6ebb3df6e88ae562ca54aa09c8eb5ef679b5f2cb"
+SRCREV = "ca6e65192e6cdc729b1614c872d454a213cb8652"
 SRC_URI = "git://github.com/CastXML/CastXML;protocol=https;branch=master;tag=v${PV}"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "clang"
 

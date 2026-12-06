Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.496.1796519041052099339
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VHh0dG/C;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so915212eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519040; x=1797123840; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/APYcGWnd/tW440ZjkAwSPdGS0ZG0Eda3mXxJVNdBY=;
        b=VHh0dG/C2SVu0HDAsHFvswijW74dvAI3yhbDWf50m37vfU5niBNqRhVYVyafJlDa4v
         CAnqwI6FvMna4hMquWGqMPOO/F+VerXqNFLPqjGMUPy2HAKNIWsev3ef2gZ05ynv9sef
         Lfqbn/8A6Hwu//cf8bqVjj2ODvqvN5Gxk+OiR+2TIch/YpAoPdWjK4QQX4ZklgNasfm2
         4BHL9QtHnF1VBRGqnfacK80aEi/U6gZ7rNluaU3JQjfiZGYVkeKhofBDcRgEqxndBAN6
         WUXeJCWhz44ozJNJiNAbaKXmdJwuCIcvNdY6O7bBSDx2tKR1k/QrTuzXRoWBOiEhnHoh
         TYqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519040; x=1797123840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/APYcGWnd/tW440ZjkAwSPdGS0ZG0Eda3mXxJVNdBY=;
        b=u7NdZJjQgkYre5ziH/zrPgWpQsddf6iawCgMDUSvnIvTagQy3/uKXWyDVmaTXUjXbY
         EHpYpDowZOk4zK4HuP30gQ/b4JR+yJIL7z6kWf9++cNlvozSSuTCF5vGE4WcRjD8jb7f
         KGDYkg7/12hYsexOStbTWBjJAq/4GqN4X/8P4+8yHJnLAlrMTZUS1WgB2K8nfY6SApo4
         nX8Mt+LT1HTH+Z4dngC6H0jC3WNOiQHjV34zCrsF/aMsbmYCZaxFP6oXLrWLRtZpgUos
         tZNBZgxWPvaW0jwv18Z/U7KwPB3CLadfZi0vVHSbmyhNz2PC0czThUEB2K6Ivq2cHejj
         S72w==
X-Gm-Message-State: APuU4Z/ieAq5o+Dy/++69rVW++YaUDcDd86Xi4oi1ZkRMnO5bGhKi65G
	KlvIQtripFZRI5r+hMx6iLZ5Aoq7c4FjTbC/S23xOu4wwz1r5y/k7KWqwmSrAr9Q7euU9g==
X-Gm-Gg: AZFdTZd7ODgBNIgROOJnlf0tx/4c/1JGDXa2QcXZRUpmPhNBar+5akCpJ8vChvHRn/Q
	l2wl6Ho9f/8Hk8TZKhzZQe3bT2bw1+Etr71g5i2POR3lAOmvtccyrvnv6r5ohxkAPPFl0jw3e7h
	j9MhWnc8A8tdfcJJ/JIhVBoPQaFVxDhY+bBzu6RQU3EsNj+GWWZfyQvdYlzdGINL8KnXCRaE5m5
	1F1DZ7PjrSrQzQzcucn8ftETPE8WxN3tvvAUqROHfVNorFabTy+Q/Z8IX/f+mcPgbnhfFPJRtDP
	ELRwjBanqXrkOSISgqueRxEvtIiyxh0NTravXcAHnAwtPJ3r+N8v7p4JiJT13gm8WnHLLBCuw9w
	gVrwJ0szOTKegy/nD90RD7/pO9fbvVs7O1o1cE05LRBcez2Wsk1bf+4g/1Z8SOj7yT4AJ4GOCLO
	rnSD5oqwMOhpA5rxpGnq8bpb6KZVWHXIc1ibdAxriHo/0216c5PneqBvPsV8oPHMOK2RYmjWv/4
	mrfnrADpM92mEJ9VmfJJ/bb2TlYujtCmWIAiio3lYMcjF8NjZpDttUoIx83DW8QcIXaaqWM802t
	IUtrKXuQEXhmifMH6uiPqbVjXGfmw/IN0WgAmM0C0tsEsmTyb2WG8bb+bDvFufdMYumVVnDk0w/
	mSdIy7AL07lDy6ULAEsXREGkjNBMPJT6Q2eOKsU2suyjJka0r7NXpQG2iWFUQJrfZNEkEn/rJrH
	P+bnWHXjU1QMkhJjxcGPyQsFTVsQ3OHsiZLSXrJ+lNHrH66fo2xJNdR3fPDVxPWV+eX6uVtQ2f9
	XLFfq2wxfKra4uszKfxPsCqbn2kx4sznnSCwOCrb96juwc1UyiJ4fPKYVcvTAKu4CmZa0ZFtTFe
	1+0mlv95J5PvA1bPuVyfiXicZQ==
X-Received: by 2002:a05:7022:b059:10b0:1b5:51b4:85aa with SMTP id a92af1059eb24-1b5ced8e429mr8495581c88.12.1796519040256;
        Sat, 05 Dec 2026 17:04:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm20716454c88.13.2026.12.05.17.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/4] qpdf: Upgrade 12.4.2 -> 12.4.3
Date: Sat,  5 Dec 2026 17:03:54 -0800
Message-ID: <20261206010356.1254269-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
References: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134129
Content-Type: text/plain; charset="utf-8"

- Security: bound shared object counts in linearization hint tables
  (memory exhaustion, GHSA-248r-xqc3-9538) and reject PNG predictor
  parameters with a maximum 32-bit row size (heap buffer overflow
  introduced in 12.4.0, GHSA-xx67-gh88-599v)
- Honor SOURCE_DATE_EPOCH: use it instead of the current time and
  generate a deterministic ID for unencrypted output
- Fix a 12.4.0 regression where duplicated dictionary keys could lose
  whole dictionaries
- JSON output fixes (real number normalization, valid UTF-8), locale
  independent parsing of reals, faster --pages with many pages
- Fix QPDF::replaceObject changes being lost for objects in unread
  object streams

Add an upstream check regex for the v<version> tags.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-printing/qpdf/{qpdf_12.4.2.bb => qpdf_12.4.3.bb}   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.2.bb => qpdf_12.4.3.bb} (89%)

diff --git a/meta-oe/recipes-printing/qpdf/qpdf_12.4.2.bb b/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
similarity index 89%
rename from meta-oe/recipes-printing/qpdf/qpdf_12.4.2.bb
rename to meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
index 713214ea7d..b1d07d8d5d 100644
--- a/meta-oe/recipes-printing/qpdf/qpdf_12.4.2.bb
+++ b/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
@@ -6,7 +6,8 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 DEPENDS = "zlib jpeg ${@bb.utils.contains('PACKAGECONFIG', 'gnutls', 'gnutls', 'openssl', d)}"
 
 SRC_URI = "git://github.com/qpdf/qpdf.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "4eba95899886e851cc41d76886483b347612f2a8"
+SRCREV = "ef1d5e746fff340928cbc8ee4dffe82074abbbc7"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig gettext
 

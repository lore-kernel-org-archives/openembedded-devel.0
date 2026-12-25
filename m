Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33076.1798233548552654812
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jhYAuxhI;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2426725eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233548; x=1798838348; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1bD+T/WZVV2gMqazZWcKeRulQAKJfd/EIPOq3uDQAvw=;
        b=jhYAuxhIFHeKFcDC/Cl6XpxLjoZ8pd4teCy2kBs0TdajGRGoiWZ9rZvo/cVQFHZHGQ
         CvcPjOgzL8K86Xzt4xp1ClqN0t1fiDwioGybAXZ2hOOi+DcwKMfVGQzvUM+RbV9RfaIF
         gY48c8lFujPqx2lFJX1KZDP/1qiBRkVnP4h/3hA285wMnQjI0iy0XOewSyQqzfuocYLn
         dzxch9Lf/iWsUL1ZRi3yNXCu78bO0rDmwXx/1CbboKM3Q715Ux1B/VCzkd87i0YR9CqT
         AFDVk4DtlOkJDpYBnWY1KLarHVPadaECUYCJ9T12rLOgIQd8ZxA2CjB0NBN1egNiOF7X
         4k9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233548; x=1798838348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1bD+T/WZVV2gMqazZWcKeRulQAKJfd/EIPOq3uDQAvw=;
        b=1NwFJadS6Qj+NJlLVJN6u4T1CXB43scmr5KY+RiZ/fNmTTU4SE5roMDsSvy6d24eJN
         CX/AzhxUvWf4Nzejs583XsukscapJeoLqbOTvi19QFUZDaFXIuInJ2vuqq2bZAHOKVo2
         LHR0V/BpuYx8SodGDqiqHYX5QXsD2eYP1D+LLq4poXawqme+hzHaawYNKpyej8li6HPu
         RYiH9JzZOpMWXMsBaZnUvtQOeFOpYBXDcpZ/+O+WztHW/NH5Cs0+WrKuQQ7AP0vyXlIu
         mTIPcTF6bBb2TDeIhCk/DvCnHKQQ+H/YiJHbKHfXHaVSqvjDmXFxkICKd91wqOZcXWQL
         tvLA==
X-Gm-Message-State: AB4q+uG9WjvVrgNVR0wMClUN3UasdcOL2tkanBrtyHrhcHa/DxFR2X9P
	FmyJGBbbRyLKUYxYLwau2UknZbZjG8r897mZm4svXTNLFL//zUpTnjESRXsbUsmt3oE=
X-Gm-Gg: AZFdTZf711h3SXrAt5ry/uBhYnWcQsO0A6bwKtNuorDsQjz9vB3ObGIict/BiBtlHVD
	N0t64eteboJzte8/UrKE9i7XIvKUD33jYabk6VNNW0inF4Xg2NROBWPaZhV8bDj/a2oc/xEPkhx
	6WEpXkiR3sxCLrvwzS9o0G0rwKSTRLskf5jCDkRAEVzCblQOPdL7HSdgTsr5Q24ttSxKN1FCdkz
	ld5zotMgw0XgHOxBI1/1wQ7M/Hm3/ota9al5A5YHmZrf4h0HD56dKsAxaCg4hkOyqxP1wIhZEOU
	Ju3B9i39/22Ao4n4rsNmaryCPLtSsU8WBICVDAwCBuN1At7Ipk2ZrGCc6KUoL+rOkoQeiSmATaN
	4SjgHRzFuxbcG8Po+Zk4URBUt65DVRPFv/24Gnc0A4vGfu8WlXMYCX/Ijm2Ly9QKwueTu1WBwfO
	obFHaLhftudxv4Qu2U0t9VaWhPTHCTvtTTOqkjvLz10awtJnTlmOEUg17IP530+17lOnIZhMzQ9
	KRbCNvIZ9CF97yMUey4cLUDDZWEVj0FvodTVQQ+JcFSGSt/XbW+rDTXQSpQ2cEerK5ykpLvLUqx
	VxK0jG5VdEXPOxeEiBosVrSVgD+Oebyd7a4f+8Ljbn88rZKeXowZEEjo3az3+yVAw7hOwI0fBcD
	7i3OSTmXcfd3ybA2TSyuQ/gj8QCyuOpk9kP0OuOyWLQe85sRIqIQobMTpf6UCefCrQs2HNbhzdZ
	od20qK/KIerEhbuC4n6bbOFYPwKL/kOjf+GjyurZM6MbgD9g0zGPTFp/1k3eqGFsITEln97eAZF
	nA4KWRqui2iqd+mjRk82amLHc7NJd6jwoUKTZkFqDhn2oS6CrNEuBG4YatZjrQKCPmSrfGeYZHg
	zwDhdhtrqZFGHOiwfww9iHb92w==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr21077890eec.10.1798233547784;
        Fri, 25 Dec 2026 13:19:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.07
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/9] exiftool: Upgrade 13.70 -> 13.71
Date: Fri, 25 Dec 2026 13:18:56 -0800
Message-ID: <20261225211904.3868210-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135038
Content-Type: text/plain; charset="utf-8"

- fix parsing of trailers in QuickTime files, broken in 13.69
- fix writing of Xiaomi HEIC files, which added junk to the Exif item on
  every write
- patch a few potential hangs
- warn when EXIF or XMP follows the main image in a jbrd-JXL file, and
  fix wrong Validate warnings for such files
- new Canon, FujiFilm, Hasselblad, Minolta and Panasonic tags and lenses

Add UPSTREAM_CHECK_GITTAGREGEX.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.70.bb => exiftool_13.71.bb}              | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.70.bb => exiftool_13.71.bb} (89%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.70.bb b/meta-oe/recipes-devtools/perl/exiftool_13.71.bb
similarity index 89%
rename from meta-oe/recipes-devtools/perl/exiftool_13.70.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.71.bb
index 4272bf10cc..908eb09810 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.70.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.71.bb
@@ -7,8 +7,9 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "a990b69be950be44677e70a216420584e1d13685"
+SRCREV = "e326221318b6a720bc2009e9594a32975968f3da"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 RDEPENDS:${PN} = " \
     perl \

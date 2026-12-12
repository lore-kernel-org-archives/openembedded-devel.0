Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32493.1797073468617453333
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TNVLHzlM;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso2229446eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073468; x=1797678268; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duLInk8zn2kaCANjUNDiZA4IuvKjvMz23SG3++bGsSs=;
        b=TNVLHzlMx12l2PboW7NUbGq8LFFUiwcDVGsRvkj+aivvvtWGY5mnvxIZsQxcu504yL
         HZLRwRd2zpcRYGDzK0KC1FbKALrVrqmFuskMC9zBnz+e3k9D2YOakIdpSvxLWkDEdgBG
         zyTDSz3Pa4iBmoB4YwKSPgRioRh3UZUmWD5Q2HLQp9V9AqTMoVpdCiDW+OyaWNH8h37T
         O1wnV/8p8NfMW1o84uBxhfOtTCn6Jkh1LxRp3fXDXieocCXofUI8q4xDxca28DxxzffG
         JlUS8ma2iTd5steJGwB+2QimtpqP6dVjiKA7HJzZz1TjDwZYWnWFfV78GsPQbHQ6MI4u
         yY2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073468; x=1797678268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=duLInk8zn2kaCANjUNDiZA4IuvKjvMz23SG3++bGsSs=;
        b=AHo4t1rklgC8GmuCcDU5AZjO0cHWtlPSAU3q5aht+AHE0BVpsq1XJ5QB8+odn9D02R
         RN9TeR/XMByoX5UUYQfw6S632KJtzeVaqEBLtCDYzp1BAUOmtWlw6R7h1SdHy+jCKziz
         5/a4JuNZT2L392qpGIvfgQNSfsnwyUL8EIbqotB0Aik+irTsA5mhUfIQUTDtPdSaKJzD
         NEvRQk3A/B1ab+58v+C5oRscYqdSdm0chGGWurfdCFVQ52FiU3UcOXiujwt05w4TayWI
         zhW+0WOeODZZXtny+82vCUbALcbPiOdSwquuQHDM+zF1ZjSPKCz2jHNn03lvcY9lj8sL
         j9jg==
X-Gm-Message-State: AB4q+uGfIeHYzf1iZl8ekMo1ThGyWbQPiIsOdTtHxy1ySsID0L5EtZ+H
	0ZhlACzKnsJdFeBik0aIu5NoAyqIabu+NeutZE9gS38PqI033M8HFjIoiAvy1j72Vgg=
X-Gm-Gg: AZFdTZfTAiFeqggTkVD9WVFCRPcLl8PkgFqgYN+GgrEXfWWVb09+YfxT3uHXOZb+PE1
	l6aopxAkOlQ+zKD7RDwshtKgEyikVLZjyVp/m07SxGDO366H46OUxNktFygwqORxyED6OPAt5jg
	lGgxEfdcdYx8DTOLeYp58BbEBS13sDQq8DI83+urtz7w7CUKED+X0KejsLnkNihQFtnxtu1EbcV
	WSXiNUaWSrj/WZKNvVB18Afyva+JeVYgT2fIw6AH6rmMeo26oezCc/YmDSLvrzzWV9p03bRfuJx
	f56qzrBfgQxJ/XgPP1ZVWC5TMXpJek19pW+XNYxgaMRe5+6P0YgWfkKpxXZCWe+fcbztJ/PqYHk
	U+NWtXE5QNe6iKRlb7yDnQ+6Ziqbd8nVvGNI39ExMGY5/cQ8zrWaAeGgc076dALGa2U9uZxwEkZ
	F+v+SBQbjdirx5UJj6aS8oYO8E6UZBa9i79rN9Xo7rOVwO9GvmMp6jWX/hueeQN6u3/VGBBdPPt
	LQ6x8yze8Ymsq4mWxJ8sAXs3+4qlSGxrZHy9UNNuPgyEP2XS+NozR4BEZz3YFJq1dUiA/YQX2mc
	2PYimWSMZLrxohvwddPtHXcdBciD6iJqib4ytxS/a/nFOSelkUUPS6ZF7GNMVq+FSCKXO2XxvhI
	VCFIoA9/5Z2+XqsxLKdZh3ZIbXG/4wjph+BmizfsjFpx8iSOTU1lLGJ5V6EgZXlZH6wRdqcrmrB
	4w/rnIeolggjJlOU9f7uIk7HBAGAvEmko9tONSJvgeqWC2S2jlhgPvJIfDxL9CTlSoFPg7IYhxJ
	gfbxg5Asg5UuE8UBYO0GBdGlo9nGO73jZO86FffIn1aFLllklpi9CyICAt31pVTlmiw0yLAdx8T
	jtaf6C2CJqlNDwOo9bwAlf5XNQ==
X-Received: by 2002:a05:7301:9c95:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-389f63d0b0dmr1669065eec.20.1797073467995;
        Sat, 12 Dec 2026 03:04:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm5814397eec.24.2026.12.12.03.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/5] exiftool: Upgrade 13.67 -> 13.68
Date: Sat, 12 Dec 2026 03:04:21 -0800
Message-ID: <20261212110424.3650877-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
References: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134361
Content-Type: text/plain; charset="utf-8"

Production release with a security update:

- add the ability to write Hasselblad 3FR files and XMP-dcterms:Provenance
- decode Photoshop Annotations
- fix breaking the HDR image shown by Safari when adding EXIF/XMP to an HDR
  AVIF image

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.67.bb => exiftool_13.68.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.67.bb => exiftool_13.68.bb} (94%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.67.bb b/meta-oe/recipes-devtools/perl/exiftool_13.68.bb
similarity index 94%
rename from meta-oe/recipes-devtools/perl/exiftool_13.67.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.68.bb
index 07d3604256..d590f948af 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.67.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.68.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "7bc31d0e8fd8054cc1879d037b0a6703d29c4711"
+SRCREV = "a0eb57a5eb9f043bd67530fec6efece88931bb64"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
 
 RDEPENDS:${PN} = " \

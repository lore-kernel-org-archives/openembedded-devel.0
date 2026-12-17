Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17758.1797503746306393307
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HL1qDL8r;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso943159eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503746; x=1798108546; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5q++gwEZOfiUk8ElcVP2jWtwLT8J6TBxl+rdnNjMAto=;
        b=HL1qDL8rBt9vMBGia+OavZ+j9DQAZcWQ/cnuWxVmEW8bCHFk93STIYjcZA+PMC8WL4
         9icEsXT8KIVUCgdP+lK2Sch5cVXnwJlDGrdeBTrKFi5YUZQp8nMFg9s1hqk8Ixc20emF
         Z9DV9Q+aGhEyuKqoNt/M0Ht2YcBQ8oOtfiYKSM2WZ2Jnah2G2wBplRZnX3e0mQx78fmg
         ScG9NNqaF3kFwWbHHzKSeOM8T0bVUvxMd0GAdmcv9u0OGdZhAYVPkHVMyyrp93J0WXfR
         xO2kgWo6snhdOVT+5m/WmLmdAybUh9P2n0FO9zMwvD+Jxmjr0mpoUqxEwcdyzFVivuIg
         lIGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503746; x=1798108546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5q++gwEZOfiUk8ElcVP2jWtwLT8J6TBxl+rdnNjMAto=;
        b=WxPtwqz9+Ot/vbBjmXh9sCK8ADVOxzMNpvxeMCR2auc0lh7/2AE/jAeuDLEzjYxe4O
         LJ2n5VbnQH8BC0zQr4MLxpSiDNo6IjT7MolYstCnZeRxNmjzEBQUozF914Geih89jrRm
         djT0YbYja8LBULk+1ersCJNRKKidWn26O7EGAUMQn4Xz5jLEr5hZahYMOzUuU2h16GYo
         yhrSBUPv1s8mQiCHtXHd9EHmrJRsG7IQathswvm9guBco7gTe3O2UEmxxZ3uXvVblyI4
         eco83sBjITJVh/oi6ClOdcavqiFTHFeprJFGb6WAHG2ML7JDLXjkYIncxV6vkgpyuETY
         j1eA==
X-Gm-Message-State: AB4q+uFenUGpKFw9ui9QAVbTQdCVPKhBvOvKF1HyvCcGB/wPK05Z/hl0
	A13sB70Q5mtBYWZ3EgEA1TnIYXdwxy03dshSBxaYSIbXLYcTwgnchOjAa/VqriWxcqo=
X-Gm-Gg: AZFdTZdLmWoSHnNesE2n6BSuXSHhtI7QiL0ADjhUsyySX68kneWFutw2UiyCcCUq6gb
	3Oy2BwJ46PRxj8CFjf8jnQgJIf4zzAV06MhTo9pBomWxxUm32arw3yJilCqtBgmrUGk8drACjHm
	9UvFJM4IziSxTdebGPoq56HWhzno4uffgygSw0G5B9qT0quQhjyv4zpFYE9RmmTPddpY3nQKE71
	Yk2ltXCaYBhMU6zJOzRy+s8udMRTksrsSveOOdfvGmHlrPZe3ozLNR5ILndfPMQpQtJR7D3MBDg
	QCrAftDOwsFikknme7VlCozGEYH3/vT53nKA4EuWFPS4HjM08WQdRZC4jvMu01VGxttK7LIZecu
	7ciREYeB2cbqK2Xj4zdAHGnGufruTWIBEjzvcstbjqo8f+X9FZG+BFRAfz148qoH6HKGDaRYrV0
	+q+mpXCqewrMa0kHFuNNsaDAwJMtjDSJYuiMxP0FLcTdmj13dny7Pra8pb2u/Ktbua6i69wtCrF
	9MalPH5sBglQ8fopLRC3Hylw0VBqDlVP1GPo506t9YACFC/gQhW8UY2Puyf8YiDPbdCIQh2+TVR
	XjIJJj618cPNqnBzQH8Qb1j8LGhWGj2EXJYVxEOhgPvog23sM0lwUvGAtjr6h4uL8VNHylnmjNR
	Z6xBq3Fch2LfpXXiT40JuOHACEAillC5Mq2ghslO5lbjgp/IbdG/y9TX2avtEgfRueYjuDfUnZM
	dipPjPpuulLZJ34bgXofupA3UOjYG7kOXVFMUlMR+ts7kGh9o4z0Qg/QP6KDgn5YcXOzynqA5tv
	aRw8lqz8QPLa5XjQD2dq6PLDzhktMj/NiE8suiJ8NzSud9/XMyTiFgJCqN2IpCJNXSaQsgPRcqd
	n8Zr3g7lOUEcPIJuQordz9V9QeUTQpnXam4hnRcNepUk1w4=
X-Received: by 2002:a05:7300:5408:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a725e3725mr1663322eec.17.1797503745544;
        Thu, 17 Dec 2026 02:35:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 03/21] exiftool: Upgrade 13.68 -> 13.69
Date: Thu, 17 Dec 2026 02:35:21 -0800
Message-ID: <20261217103539.603366-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134546
Content-Type: text/plain; charset="utf-8"

Adds Hasselblad maker notes and new XMP-crs AILook tags, decodes more
Canon, Nikon, Panasonic and Sony tags, and fixes writing XMP to RAF
files (a 13.67 regression) and Nikon Burst tag extraction.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.68.bb => exiftool_13.69.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.68.bb => exiftool_13.69.bb} (94%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.68.bb b/meta-oe/recipes-devtools/perl/exiftool_13.69.bb
similarity index 94%
rename from meta-oe/recipes-devtools/perl/exiftool_13.68.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.69.bb
index d590f948af..b95e899037 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.68.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.69.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "a0eb57a5eb9f043bd67530fec6efece88931bb64"
+SRCREV = "1d9781837a899e285f3ee4a44929e0bfda5d1abf"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
 
 RDEPENDS:${PN} = " \

Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20840.1796157134000566562
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kzvfEDUL;
 spf=pass (domain: konsulko.com, ip: 209.85.221.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8256334f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157132; x=1796761932; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFtf/vxTpP8h1krAFsr4rkiB0F5LtXAPkQRnwwf8SrE=;
        b=kzvfEDULR+sGEfsOM5VyUTMgv1hyhwlaiNl4l6bE4zg0H/Hl5+gFs5fG4RuSEDUHmf
         /+SvquIOPwiVpqrBvbovHwh6mZzw8Upr/BscVfmDn8yU6NA+Wmbz4c85fmUvIMNF4/W7
         tZVoCpulTob5JWd9g2/jHYkC+/5TGFWS8af60=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157132; x=1796761932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFtf/vxTpP8h1krAFsr4rkiB0F5LtXAPkQRnwwf8SrE=;
        b=1ALPUGX9zgGU29zv0yQSgYq38zPC6KF0O1aVohJ5rDg8bmkf0FpOJGp5IgMuyWKEKp
         z+cSOsZ3GKq4gGbPdhNn4blnGV5eQKcnd0lEvnRDrspw3ACKvWS3yQrkKi3LrwRpYVvH
         gKxeMAsTMiExrAqJFxzB9ilwJTSDMLSosOZvIaCtsLdwGT4eLMJJDtSOsSmQw5RRYi1V
         na8+sAW9aEhjEFp9OOip+Sx88zbt7H/2xCXsIwPaDltzwrx0WQXB5FOBfb3/mFzkq7fs
         oBoYc4SYtneMfIkUj8DcT9SHry6DpWpn5g4FcA7yY7lT9iQlfd+7yFBpVHpp1ihK/nJr
         fm+w==
X-Gm-Message-State: APuU4Z8hgLaw5DlGlZwctJeTvBJugV/dGAEsahODVBaELg+OnzbzRyjN
	p99OhcorGmaQ0XcAoRZLEAiidC6ri4dtLaqESlKizl6Ty4CU+yx8LnvbqSyJ2iIgyyzsv5xNH9k
	bZW/j
X-Gm-Gg: AZFdTZdz86Opc6CDtxEsc20yUbdJlCG+IF6G5qtxLJtCym1xJRWBJU3gAxBGe5UJgbU
	A6F8n4o+B9I4ECH6QvGJ/t0xewhnkiYICtfveLvzTHe5iIjlDoXRI0aFfZOR8KGYMDQX3cIABOS
	wF2kVV8knNxFsOXl4aboQfevhgqJqYyu2uifsxIuZE3fMa/fl1eNFWunV2gDJMh8FNdP7DhZpY5
	124fm3kAhOLERuunfWMJqrY0TRXyMUAVd/TAT/Ap6IN/vh9rXjC68x/d7gd5yzdWWImRyAdAaBw
	GchfPhrm8xMvL0ApT+OU4tuDkC7dx8TQRfA35TpQvV2fvHGmy7JtAM2/SF+JqXFYJviccIOxNU8
	Qfdowq7mR3uM7zu4BKN5TJcnULdNLL389OAH7rgwq3vBf4U2zPJxX0RZe/lKVhrH/8VQyptT8mN
	lPaY7knOE9Iv9gXRpU+aExTy9iGnNDRKrKvl95+r1StIOsd6Z99IHhWo3MLoLm7bjG9IV3DilFg
	Wakp0qCNNFb8zwXI9QfNWKRcIg0X7UACr5jGUl/349UEgNIUA/i1lFZxqRvehjZSLnmVI5GPvIW
	fpU4MPXQldt00P7F61eHlhSNdl22iDh2JD+aeaF/b5taSqY5pve974F4lOCT/Vu4o105gyxA4J5
	1OHZsOZQoy8OXqbVp0wNt2jv+Qs9NAupm0oClkI5+Ot3Th73S9cbpzA==
X-Received: by 2002:a05:6000:258a:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4abb44d3448mr76075239f8f.39.1796157132344;
        Tue, 01 Dec 2026 12:32:12 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:10 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 15/18] python3-reportlab: Upgrade 5.1.2 -> 5.1.3
Date: Tue,  1 Dec 2026 22:31:42 +0200
Message-ID: <20261201203145.3954930-15-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133778
Content-Type: text/plain; charset="utf-8"

Upgrade to release 5.1.3.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-reportlab_5.1.2.bb => python3-reportlab_5.1.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-reportlab_5.1.2.bb => python3-reportlab_5.1.3.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-reportlab_5.1.2.bb b/meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-reportlab_5.1.2.bb
rename to meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
index 1aac4c2b1d..efa4ad234b 100644
--- a/meta-python/recipes-devtools/python/python3-reportlab_5.1.2.bb
+++ b/meta-python/recipes-devtools/python/python3-reportlab_5.1.3.bb
@@ -4,7 +4,7 @@ DESCRIPTION = "An Open Source Python library for generating PDFs and graphics."
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=cf24392f451ff6710fca1e96cefa0424"
 
-SRC_URI[sha256sum] = "2d2785281fc435e39fb33eee7f8c10b10ffee626dad9de360310390aacaf2f38"
+SRC_URI[sha256sum] = "8e6a2d0fb4841072f214a147dcc4ea639e8e276f34e9742fbd1028495bd7aa6a"
 
 CVE_PRODUCT = "reportlab"
 CVE_STATUS[CVE-2020-28463] = "fixed-version: has been fixed since 3.5.55"
-- 
2.47.3


Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13703.1796875479306685041
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tlO328Ka;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so338779eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875479; x=1797480279; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbA4PXAZhrSJXVPhsHe2j/rKtAo78RnxctMKbWuuF5k=;
        b=tlO328KayimqnKzVWn+FK1Q/xUYGTGUBm2BlY10fvJPrLgG1VC0JpaCeLzGtxWq/UZ
         QOIm6rJBQie+8y80UTJzLLXitesSXscA4VyKWdGcQPq0izAnGqCkqLeptQJESt9vylS4
         i4TIUHafectYv362QPUYGWdtgBQLb5YOAa2qF2u9YG1EFdYFNzteWgda38U8gM1yK0QG
         6AE3mk0mUox07PFLSlE5fIIrZ7bfXAq6/TNtF0Pg6bkgjK21cQy06aTvwiNcvr1u012/
         yKv7OyTqObFmrJ18x2okulQVTkyJn4lxtHvpmVFpS5B6NYxVuEqreKXpinybHzFma9Ea
         w9rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875479; x=1797480279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HbA4PXAZhrSJXVPhsHe2j/rKtAo78RnxctMKbWuuF5k=;
        b=sdb7PRmNuc0t8VdW5gWI28oxf/bgVSVWwfQl4UW2xkgqa0yTFATfTEFo4tHkah/bW0
         3WHdMh8IDeQpku2STswPubCkiXP+0bMsA7CF8aOphKrAfZdvMN9Ly4hHMrhCQir2Edqr
         mmwBJqgWYAGjHsTIAk5cuErFyRf4N40+WOO2xBN5pclx7LDfgZgXAnGXf2WCeFWtoqW9
         +6hxRyD5xLlcOXOCUySNOVO+JUUS6PSLdEVrsya/AM/8P8SBtiQHJX0jaZikDwxEM2Xl
         6dqpZAeOETWwxI9kQuNnpYwaF/dV2ocwl/G6APgy/WRdawJ0jungdvm5kDdUm6pXF8Kj
         ofZg==
X-Gm-Message-State: AB4q+uEJ3VYpfwp8QKZnJFl8KO1khFw+rwWDnhI6qR0khoccNrWa+zYK
	FigoV1WtC4WjBdV5q8X5/TeMVQ4tNPuLsOmMsylQwd2C+eEZ/LY/U+2SwcineaEqXgwGAA==
X-Gm-Gg: AZFdTZeIaCoiw8GAjBdMkmV5VBkvMelyncjLqdU85fExhZWVdzf8oH1HHI0CUgfz87v
	vDHoVPMFFz16v9kO30byyPuAqOfYDB4SP7bgyNMad8PVNPXM7FuWMUdUImk3gUz5upm4txmV3qN
	B26beOwRJKWZREmRKHB8ajuCthvN/u5vZZBta1pXgSxBdLC3QEzaXipPvX7jSsqXLvN5bZKQRlv
	2Idu75jwUNN7aJ+k5THVBCfflq6txOqqDEOd0Iitf54JS2AtGnPT+xa4C5nyQNZEbrBSnGtQi7q
	kM/U4Gnpa0LBMbF8K6dbVclspcGLC/oiVpFjztaRCzfqcaxcjfmhjGMeNUc1nBUK9gxdZ1NUfBF
	kTwDfasofSFbEmk6JahQGZutFHQRvXdHa17EOK6mNgJ1F+TYARwKWxU6wqjXRO0Fusr3gwaTORp
	AW8FA8pbDlMPlUcymZ9E8+HAxdfhMh7EZRbFo57P1bh9KjZrCuA0qxS91wtJvXARcGv5XZaWtRL
	AjybSHzaH/0Nj78YLViS0IyF9+D7/vJJYNsbTw7Pfwwkbnxj2bHTvjtv7vuHUtPkZ2g4Fwh4lBB
	M14A8get9Kr3pn+9r7Fw/FJElk/90sKZdgX3NgTVlhSphRyhHK5ThsyjIBlxi4rnkDc3qXagM3A
	eIfVeBqi7W5h8PihshAcWLkOkedgnp9amjI6+9+gw+L0Ldgwg6CXM1roNgX29dpDlRh2VuDfPMa
	HSGMgtbNLcSd1tgJQpS7en6uWscEOD0UIgdyZwYQ9iua/iklCMRJqQZy1aS7R33fYc6LsJsCscZ
	B1l9fGowHLc+z0/8b6Ubb+Nb51xWlNyAhQcKMOjUgmTTPfZYbjVyVRRnsFyS0KXw9/EwQP+1lsf
	Y8TZ56SijK9qdcdETdtR0N9kaQ==
X-Received: by 2002:a05:7300:8806:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389bc3dc372mr4382972eec.30.1796875478619;
        Wed, 09 Dec 2026 20:04:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/9] exiftool: Upgrade 13.66 -> 13.67
Date: Wed,  9 Dec 2026 20:04:27 -0800
Message-ID: <20261210040434.1701628-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134273
Content-Type: text/plain; charset="utf-8"

- decode more DJI Action 6 protobuf tags
- avoid editing XMP in non-standard locations by default (new StrictXMP API
  option)
- fix deleting C2PA information from TIFF images when writing
- fix finding video information in some M2TS videos and extracting
  PreviewImage from DuDuBell videos
- stop extracting full-sized EmbeddedJXL from HEIC files

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../perl/{exiftool_13.66.bb => exiftool_13.67.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.66.bb => exiftool_13.67.bb} (94%)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.66.bb b/meta-oe/recipes-devtools/perl/exiftool_13.67.bb
similarity index 94%
rename from meta-oe/recipes-devtools/perl/exiftool_13.66.bb
rename to meta-oe/recipes-devtools/perl/exiftool_13.67.bb
index 3f5a27d1a9..07d3604256 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.66.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.67.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://perl-Image-ExifTool.spec;beginline=5;endline=5;md5=ff
 
 inherit cpan
 
-SRCREV = "6585aa948d4b757314e915ab942a3735130536da"
+SRCREV = "7bc31d0e8fd8054cc1879d037b0a6703d29c4711"
 SRC_URI = "git://github.com/exiftool/exiftool;protocol=https;branch=master;tag=${PV}"
 
 RDEPENDS:${PN} = " \

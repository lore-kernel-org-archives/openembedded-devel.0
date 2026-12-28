Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25728.1798440316119719997
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Zbbvd3la;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso1706316eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440315; x=1799045115; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QlEaH52ghds5MEdPEO3f1WndoCsglRX4FKFXxlg8qQI=;
        b=Zbbvd3lamfwUJTYYPvnNFgkK55A2jaJy/rlutjZ3NUJvYJPScoyIB0upwNrOHgqhur
         WYkH2bjQJ5kEmrmeIlXHN3MoCw2i6b8yLk06WsPaFw6h7nboyUvbcZE2bhTWsSUYWT5d
         QC1qgCR4cJ8rUJpfmvqGyUZKgvujdFppXnaZzL/kczxuPIUnLBeydEOYXszGwy6l8xOF
         0JEjVo8/3bFawY5B58ze76OmBVQxFWSeV8MHziPOlLD9aTjYgmSv57GBrC+9T+SGofrU
         XFKfkPJpSWUuo0b28IvPpge3TzN7hStoNi0RsjyRovAcePFoMqH/R3jodofv0wk5v/lD
         I4Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440315; x=1799045115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QlEaH52ghds5MEdPEO3f1WndoCsglRX4FKFXxlg8qQI=;
        b=BmUy8uOFEoPtsL1yNfBPvhQ1Qu3p4N5XwzzKFePbw1xjLBp4vEuEhO0Kmqaf8VpTbu
         /j3mtuD8Mk1QhHHGMOslVwx04+q3OsF7Y2b3UKLXyTgiO/CxZGtPp7rojUmghyfgbkJl
         /FmfyKAf7nIWv9brzP/VxjjhbhGM0pdu0lyRnZYMir53Roc+pBvP1Czk/WAWTB6alD4e
         Bi4AX9IVekkNQL0f4zD9DHCihwoxXKGoeGgZK7Kw+1UgnFsnhUrF0X+h4u8NoM3y28uU
         Q8bR+F2w5+1OwkpZPj+kaVZUvwkiUecq9/FfIGaaheP3spZUS0txgcEUf5p/X87BkN3z
         Nrrw==
X-Gm-Message-State: AB4q+uGYT+qiOBlUtEhpD4mR9ioteHJYMH9UW72zsI+KkIo2Lz67So/m
	ETYgoeunzi+fGAvDlIT0f1o7F2t+IQGpuK9AUiUM8nzY4L1D0SV7XB2+UCG6nQqxi+w=
X-Gm-Gg: AZFdTZcPVRdBcfRncvwITwEgFYywcjqXSM5BRAdB+uFPpmSCFjTWB03xvDLYx21X7tE
	4tm8e6m/ilaYSaZQd+qd55WoDV343uj9E9VONUwOtneWTU919IxFhvT8FF6Wy7skILZaB/HpfyW
	c4zbEP+PBkNrR0+FUlj9FWPTly+OHY8ngi0nh7t9ZVfITs4VkFXWSTYOrfHJbIV9VJd5Wb1cgNP
	m8PShSPElRYRia5tiYSBq5MiGV3dA+gMDGPkFMVWdJ1UTeLGDOmiIq/3rMNG6n/I5LbvwiKq/YQ
	rvdqLEry7mzMNcLMLWAMEoafgYiB0HSVLKiuv+EfEZ/8stKMfT4gZRLaKOIq0kvKIfcCCa0ktrO
	mXhVTwp1OMT+qxqwDZ5mvMMe+wx6CxShA4DxcyHhD1Eto9AXsIoIc6MzbHr3LYo8tcRsbMznNpP
	L7CHAezWWFTOY1mL/My9UTo0zqKSzxQPtWbNQ+mMZfEJ4vU7zZ9ZPaM+tcTmSAqP8veKq5f7nN1
	mkdhLjWimttuLy1ksq95ej3ZwOheGw2UTIAnq/VOeJBMuHFgxO183HeXeW9iZK40ZgWgh+AdHzP
	qija7SGATFZhAVebGzXxjiCTF2e0+vsDdCSI5tY09o263OIWLjmB3xYVqZ45FMEI4He202OiUdF
	1QOZheV/M0hjforIiabpGX9bn3XRZNoQqk07fyrSHFlKaXFQgT0WiuUs0GRhvGbBW/dmciBCs6m
	1q4ksk5D6EPD9LSpjHkPrkxaKTYzQ2vyRWwgsYOpAc43ernMXGz/Nu4ssPLCIRd7n+/jy10dLHC
	FHgkOCPxomEP9UBSy3CFIqyZH+IvRRA62dY4N7lgt0YshkRo6xyHQmY0nHw2vdI82qJ9jrovKrQ
	mOWN2MalNMP0Kth9wceaxRHC9BxdMRKae4efm0PzrumSMbg=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr27949440eec.21.1798440315575;
        Sun, 27 Dec 2026 22:45:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm27869186eec.26.2026.12.27.22.45.14
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/6] python3-matplotlib: add missing python3-contourpy dependency
Date: Sun, 27 Dec 2026 22:45:08 -0800
Message-ID: <20261228064511.1121146-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
References: <20261228064511.1121146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135115
Content-Type: text/plain; charset="utf-8"

contourpy is a required dependency upstream, the contour plot functions
do not work without it.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb b/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
index b3159a00e6..f38e3712c3 100644
--- a/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
+++ b/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
@@ -40,6 +40,7 @@ FILES:${PN} += "${PYTHON_SITEPACKAGES_DIR}/"
 RDEPENDS:${PN} = "\
     freetype \
     libpng \
+    python3-contourpy \
     python3-numpy \
     python3-pyparsing \
     python3-cycler \

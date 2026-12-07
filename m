Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12782.1796634893637936583
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zrMkHwja;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3375368c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634893; x=1797239693; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PzhO6of88uOTk5jeMUoPc4szPqH1a1Wmcp3tt6fo1Oc=;
        b=zrMkHwjaCawuJJAblBnsyflnjQoF2nBOSgXySrQ39UhYfEGL53GFcygkjeqJTPGltD
         5QF5QoGTwKrt6rbLMPJdi2Llig9VpbvdJfCkPrKMLtDCK497a1mFQfZqhzRg3jeHo/1T
         FpEP7PbRhemCAYskVLd7fYFhBzu/DBSKjooNOT3pjq5ekHQU4SrzEWsufnb9b7/sJUAw
         S5B6t35+U+cY7YzKfzpdMbVCZBTraeEmYVC+aQpfzWJ7Cslzw90BWwXPsCI4xmKebrNw
         cCCL6Iw+AGfmh08XBQiWmM1HW48KYaOK38de7A7sJz6D+aDtyIO593xhh8rrkfPxcbjw
         GISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634893; x=1797239693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PzhO6of88uOTk5jeMUoPc4szPqH1a1Wmcp3tt6fo1Oc=;
        b=Usb2NOy7ytg4vnpTQzm+tTX0gh1iOUZekLv7Ka3GqIh7GzDQT0INHC7FZ83/vNQcgO
         DweJnOu2lDqDN4opofQSGoW3LwprSyxhT5C185HQuCcrsmpn9ycwHlvnsUjoNju8OcMs
         fqGII6UbEyMXE/Zyj2g8+1tiUzQMBFz8sbr5BOOanIBhfvKP675YilVjRZAIM5y4rDP7
         ds9qHqQXqfkfRgcD3GeG/YQrFF42wuXXAG+tDaKEjXQoLZzWsmwypzgWl9DXi3/TZPCQ
         7t14Mem7K6XBz/gVe+Mp/x0KBiVpsxAvQi3YdeMPaeJGVqgazMxhHYoxnk/NRzIugK2t
         F+9Q==
X-Gm-Message-State: APuU4Z8BUWjKvY3A9wVADAuRTkSfddmayrZ0ZoEpNaqIZXSK/MdzF105
	WaGIflkiFtZYpJ3uLR6/FGETBqTiwTIDqDvvA78XoriUGbtnxzgCB7NQZqS6mAIoxoM=
X-Gm-Gg: AZFdTZcO+8kAn/NR5dutdWIg5ALXduqW/3IZX/MDwP1XFG4XBIxxJ9hAeFMxN3pm4ty
	4Rg1j1aq5bYv9D8XvVwSMbQqlWIa8Qa2wWDwGezMBZPjY9hzBnzgvYxaJRBlhNdZHxoYaJoeIr8
	9bQ9ocxNfC1g0I5aBN8w/jQbj2dCGUPIufRawvvlh2AADwe8Iz4TDNFb2Jx21Nzym0H9vaxCVHH
	cOcOuXyu5fVhceBEZX99sVP5lhibvsyhe/k7sNodxsrIcVmdGbI4h1rwpMiFblrLlC0mfkloF3s
	IKTpaUyISqSNlsPem1uYN8TbdtYh1hZTrnFkdhC1MpZVKrFm1jOxzmMKFG8WQWFfM7icMe+IYhS
	l5gKayQaFm+2rQESHqIkOm8WzYu7YDEcGOrSqPWfI93EDpE95VSbt0yYyuhx+RHPdYFmzuxeVTQ
	+OEPOQai+OCAfGAkfrjUFrrn+esen9dLOZSzB12R7QGcVmll7OH1IQP6tk9gvNGE2ZUjxGzpE3Q
	z0+574Hv5jdgl9zV9ij2FvRN9IPyj9yxBkD774oFp5fx1zk+YdiQIUH4EC36nsJQFie+25CIIHH
	dddH53PKVqiM2/0iKzEOkycY8M/vESOgQEV3bn4Kd4pmjFAdh8rRgIP0qdI7CNmugUf/20hxerS
	wQ0J4vsJ7dgR8nGqRFHNce/zZfiASpv3+JjyOo0IMU0nxy9oBxzIgGZk2Y6vQAToIC+K1WpFCyH
	iUG6vJpTDFk3xzasK87udTcANsaCGMXWrNBdXxeyNnWYeM7lfdwcd+Pphtb9Kdb4yKhG2DsyQ5G
	g9QwUHe+IiaSgNp8JOKwjmv6kwUlY4baYEMuc48VD34Lqbx0DC3ktprKFCddNpGzd39leTKUJcp
	+PNYZQ==
X-Received: by 2002:a05:7023:a4b:10b0:1b5:c8be:5dd8 with SMTP id a92af1059eb24-1b5d7248525mr9590478c88.38.1796634892869;
        Mon, 07 Dec 2026 01:14:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm34398664c88.4.2026.12.07.01.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH] openipmi: Upgrade 2.0.38 -> 2.0.39
Date: Mon,  7 Dec 2026 01:14:51 -0800
Message-ID: <20261207091451.3768226-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134182
Content-Type: text/plain; charset="utf-8"

Security hardening release:
- fru: check the destination data length of FRU fetches
- payload: validate the incoming message size
- sdr: check the data response size, consolidate error handling
The security contact moved to GitHub.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../openipmi/{openipmi_2.0.38.bb => openipmi_2.0.39.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/openipmi/{openipmi_2.0.38.bb => openipmi_2.0.39.bb} (98%)

diff --git a/meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb b/meta-networking/recipes-support/openipmi/openipmi_2.0.39.bb
similarity index 98%
rename from meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb
rename to meta-networking/recipes-support/openipmi/openipmi_2.0.39.bb
index a637b19d20..6d11022529 100644
--- a/meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb
+++ b/meta-networking/recipes-support/openipmi/openipmi_2.0.39.bb
@@ -36,7 +36,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/openipmi/OpenIPMI-${PV}.tar.gz \
 
 S = "${UNPACKDIR}/OpenIPMI-${PV}"
 
-SRC_URI[sha256sum] = "614097444340519eeeacb1d5d052103b1e6dd353e1141d7da524e09068442f5a"
+SRC_URI[sha256sum] = "ad4565af2cf9e00601e405e867a15335c912e31d6ccbd3b6df041016456a9c8b"
 
 inherit autotools-brokensep pkgconfig perlnative update-rc.d systemd cpan-base python3targetconfig sourceforge-releases
 

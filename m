Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13813.1796875470338265155
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VwU9dW4l;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3578645eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875470; x=1797480270; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQQHjLjMDq4X2yOgRMqi6+B9dZ4zmvhKfzMKDzr0nDo=;
        b=VwU9dW4l2Z8thv3NziKcIpI7RrHo3cR+pVH7pB+oUm9kI908lhow9JJ+5fvMm3vO+v
         lIQSUEB7sNCeQiB8IhdOcsGBloXdkxXbX6O20+OkyEYCX5sJ+Jg/KGwI8JMzZYPWm5bg
         VMNH8Mpv41KDVL8SW5dPVDpI+enGT3TuC7i/cCnLC3cb+Jz1lOUZxzka5ZEXcVjOBTsz
         KZhwKuQITBqHcIzTETkIGKjMwAlgG2ARO7vbdFkWMV0dcwxEVH/mjkLOnTm4zMP+87K4
         NSdkEyGJ935puD3zccmRU88abwXaHXTqO92oevHdf7+MWc9OG5doB81E0m4bW6bMdNM3
         HpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875470; x=1797480270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQQHjLjMDq4X2yOgRMqi6+B9dZ4zmvhKfzMKDzr0nDo=;
        b=qeUHdxo8gXPVh8CHJp39aFzPN8SVpHEek1GMAEMxZN4EE0KpO3gJ2yDBkfG/VQrz6f
         w/EvIcWjgd9U11Lx+2k1sZVWF3zCcv1U5lhvuz7Fxo1lUWiZJQ3j44/cVZHwjSIFIYjP
         qPSiB1hDXw6i+1kDOe2R9FspPYVcNYpLVDhj6Erc3vRXYH5IGQlh1J6VLXrz9d0LasdK
         a08Wt+GOGVTG6lYr0fg5tlqouj6oPCJIK5jrIondZsHQvy+FNzgWclX+r+nnJTcnTexY
         bPhTiGY8zZyRHnyDYCwxoYnghpTQ4H/oeANx803h/c3pjc2oYemmmLEJq1c270eEY0YD
         Sakg==
X-Gm-Message-State: AB4q+uHWn9IPsdp/Gi68bRCU3ceS/wJsWF9pa04SP3jEEmSk/77B5X+h
	nYqB9Mf39ZNLNOc6hGDgusxvUhOhrZZlzhdke2xgEPvo5Z6HolYFvLtnDGJ9AeKD41lg4A==
X-Gm-Gg: AZFdTZeWOwCY3YouFqt2Is1uGvjnZPWJeDNx0LnsU1wP8YUaLEEJ3bVykBX/4fQoGw5
	vqfRmHJvrz9M7sffg2LsjVbADIdc9DUPUF4Af9k80PwPleutz0Xy3xHmH49tKcoQB7PWhoKN11C
	B99d3JtPEe8Bx5K/vMKixfoyNJ9gZVCgp6Sa3Nx4KsvHeaHP5mApNVsS8iX2BhBCbFVFpQLO4gO
	qdF/KZ9F09j+lQyk7gHRTCqxFZ/zO06/KpuboBPUjvczXYHMo8/hlHJTz+3n+Pt7oezHbnR/fF0
	dw+hCSWokuDNNm1/04B1+1zkaj6X9ZWjDwubtcjN47skHzo+aZIvZN0HwdTYNjB26QZVZOud2jM
	gC4QxFNe6kcPjwvonB1rPywZ92lx/5Ez8ZdeO4IRpYylDY1YLoO3o+ebka6h9lZo4BOwKqq4jXK
	NR4neNdUuSWe0eY58ECJN1BvxHxwmPnrK643WtcLrexUokx2fZ9mEoIr727pnfMz9jS91Ucs2i3
	d0i9mqSCpEeNq5cqfi9gGMCfOSD3CDdwP/7aU4En4PeazSJunwiu3wBJv9oCPgc3k/p1EXPO3p9
	a9VyJkKaRWrEkCYvQNjl0AjVeb+PSU7FCo0ISUNz3zJ3wmeChFl5zZgrxsJrxIBwgByJdjQh0Bb
	ayXhl+CsHE7+BEdP+nqlDejDJO7IuJfZp7vBCNOKaO2hkowxUNHNuZxREARPLAcNOANYoiFVIvN
	cY3n6EJPxZcDLaPkCCjC3eFECNEDGbweKmb6RzUsyj2bLdhbKH06ChGx9Ri+/bIKjYyOnoe8kE1
	MEl2tRu2pu6E+jPrclScWcPXV2d6dkreFOSVQUyxeYG3xVDYJsfwRMyhsitCMDPsoG4BAS/3tFu
	menH
X-Received: by 2002:a05:7300:dc0d:b0:387:4409:ad1 with SMTP id 5a478bee46e88-389bc5c343fmr5923307eec.32.1796875469487;
        Wed, 09 Dec 2026 20:04:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm12780318eec.8.2026.12.09.20.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 1/2] libre: Upgrade 4.13.0 -> 4.14.0
Date: Wed,  9 Dec 2026 20:04:25 -0800
Message-ID: <20261210040426.1701565-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040426.1701565-1-khem.raj@oss.qualcomm.com>
References: <20261210040426.1701565-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134266
Content-Type: text/plain; charset="utf-8"

Security release, fixes GHSA-mx42-5mhg-xqhv, GHSA-mwj2-vwrx-5qvm,
GHSA-rhf8-6q7v-jwgc, GHSA-84rg-qrg9-xc4c, GHSA-8453-rw9w-vjqc and
GHSA-5c2h-vmpx-gjjc.

- sip/transp: fix use-after-free in connection queue loops
- sip: bound start-line parsing to avoid quadratic CPU cost
- srtp: harden the receive path against forged and replayed packets
- sip: fail a request when its TCP connection closes, do not send a request
  canceled during DNS resolution
- sip/auth: fix servers with broken stale nonces
- ice: send a connectivity check every Ta
- sipreg: Contact rewrite from Via received/rport

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/libre/{libre_4.13.0.bb => libre_4.14.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-support/libre/{libre_4.13.0.bb => libre_4.14.0.bb} (96%)

diff --git a/meta-multimedia/recipes-support/libre/libre_4.13.0.bb b/meta-multimedia/recipes-support/libre/libre_4.14.0.bb
similarity index 96%
rename from meta-multimedia/recipes-support/libre/libre_4.13.0.bb
rename to meta-multimedia/recipes-support/libre/libre_4.14.0.bb
index 45d2341263..e03d00ebbe 100644
--- a/meta-multimedia/recipes-support/libre/libre_4.13.0.bb
+++ b/meta-multimedia/recipes-support/libre/libre_4.14.0.bb
@@ -9,7 +9,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=577f3759f01bb22ff222a93e90a20c6d"
 
 SRC_URI = "git://github.com/baresip/re.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "b827bcaf55a18be141ca7bcee1e22872a3a29656"
+SRCREV = "7e18b65d09696a1b0418888d82be2e44e2917af6"
 
 inherit cmake pkgconfig
 

Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51517.1797864957780860082
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=la8ssx8y;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso7797559eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864957; x=1798469757; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5GMXiusgVhiVX7a15hRG2DIcfFAXxtnPrLM6f++2NJY=;
        b=la8ssx8ynlMfP4Wx0RiAllPr+s71sxi47Qw8jifkxAncvoAppfYz0tGoaBcg8w74eX
         4IWMK1vvhbpInrbd5+yIuPeSc0qu7bK+jJjQ5dexbM8Xn8w8lzxJ/uqkBwzzbh0p8Ion
         g0SsV8I0piYwn2zPChP1BO+ZbivVSShWQG49O7X107+YnEGdiYfQqZj6I7D3+Tn1/l0K
         HLtBEPfh9RtlK8jcFXsuPpx0v/9Ka3tdUDkYTX3ec0H5LL3Sc26ZAbzoRo3FWOSFMBmm
         df6fRhIi1E68sIjcaTEcaUCQqnlNElX+lhzeXB7AvYUbAmlwD8YiWTqO5YrFEYMDjW7d
         8uMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864957; x=1798469757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5GMXiusgVhiVX7a15hRG2DIcfFAXxtnPrLM6f++2NJY=;
        b=saOLnwRkZP7TKmV3weypffMaCxt3vnSSznvJiNthu8ahmYOTN5cElV4LyxQGeco/YU
         /Bjm+ZPxn4AofcvqwpgAadp0D8ZGSRvaJjKbzc8P1SJh2kBxLym+587eiEmbSiEw//9i
         jNYiPEDeOXbi64d1iWKfw7QSRO8/dR+5jbTU93lvK/MWTqyGnBagS9/ADYZO76cfRLV1
         cdhT0jo3nbQFPxtBPxaJ4iZwhdH5OWv5rwdNxNXgRQkhx4mXiXIVh1QEt6JjZldqD7uZ
         9N/5bCtv9v7/hDsB2W0HgarRajg46nS84Swru+R1xBpYQyK0EO2gpcCHgPpxDlEXkpYk
         3oiQ==
X-Gm-Message-State: AB4q+uFKM3d0KiOaO4NCH6qQz4RrKWpAJQJsA1lDWAEXoXdaWGSRyqat
	X+y7oncbAZi7Bkyiv0DmV3coufwIrOjuLJ9d/naHbDy+m5ywpC9lHgXgSc3HABvwcgzKukVS
X-Gm-Gg: AZFdTZdcigxRWGrcbe100tEnk+G4yLm2RDpv1PgEn2eSehEZBebIJQIQREO/J4EqC3T
	/PpBfhiR0pimP27qFTYqvPuqpyCi6hUrrpych9D9S9cpB79Gp4rYaI2UcBh+0KhkQi8VBBX2bqK
	nTar5GjJAoWo84eAoY4ecKoqmR3sUxuKENy9AlpnLTY47zRj3ROcd7Kj0M5nO5Zdon0JD3AAtoq
	s9l+IPqKl7tOOukoTA1oImiI2x7S1Njtn//OjdD8cZj2X5QLERYMmx6dM1l+LcYRXZthOs/2y+E
	/gSHpyYfJwGZ11fxuMxiO+YlEpXpti9sm8eGPpHaHZHMtmQ6nYiIA/yKJNtisdV9owAsGl+TBeQ
	QUqZCrJaYE0+ElXny9C5x6gBef2Bqp2Hx+1dqd5ZiiSZzi2nRrxBaTkdrcTrlTRrlx/mDcAwmRA
	xnTG2XR3CRHFmm9Bo/Vn58m6Z8efKbbm/EqyL/wVAcxnG1AtQGuEDJT2lp8Sgm5xYwFIiDSUADG
	kO3WaP9BFIKkiBiGdK+o5DmdMNLXVPLA5izB4xU1/hyofMlugEJRUxCrK819ftdnvkUOHPaO8so
	19qt5RpRzAxB5qMLfzLM819JT2MiWM2GGj8u6CTRpgP0tm0Jowib30i3dOUw4zxYfNZ6ww5Rafs
	t0XvuV0Un0G8mf1ggQVwk1sN9rmhCUGnfpscgkVMVuFrbpOcoXOA/tYPbt+yIqE+XjzPKNtPlIN
	mKCEzN4zU0lN8rB890RvDaZVRS8YehqsIALyxJBQS7e3+zDtFRW/7sFbzxEtbyECM4QkI19yTBf
	Jgiqi7F88/n1xrFDfH8T6doOtoKLLl6uerYKTyFDslUTvZONDTkbJtZ1q2P54b2Q5KAY9cVkYVE
	6XTrBry+eiJiakB8NfRhaFXYLAZWn7PEa3Zq0FTyK+5JQ+A=
X-Received: by 2002:a05:7022:b054:10b0:15b:7f7a:730d with SMTP id a92af1059eb24-1c1502dbfccmr7447038c88.28.1797864956972;
        Mon, 21 Dec 2026 06:55:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.55.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/8] xorg-docs: Upgrade 1.7.3 -> 1.7.4
Date: Mon, 21 Dec 2026 06:55:47 -0800
Message-ID: <20261221145554.4042684-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134764
Content-Type: text/plain; charset="utf-8"

Documentation-only release:
- MAINTAINERS: add quartz-wm, xfwp, xinput_calibrator and xvidtune,
  update the libdrm GitLab URL and xkb and amdgpu maintainers
- Xsecurity man page: SUN-DES-1 is dropped in X server 26.1, not 25.1

Add UPSTREAM_CHECK_URI/REGEX for the x.org doc directory to
xorg-doc-common.inc (also used by xorg-sgml-doctools).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/xorg-doc/xorg-doc-common.inc          | 3 ++-
 .../xorg-doc/{xorg-docs_1.7.3.bb => xorg-docs_1.7.4.bb}        | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/xorg-doc/{xorg-docs_1.7.3.bb => xorg-docs_1.7.4.bb} (67%)

diff --git a/meta-oe/recipes-graphics/xorg-doc/xorg-doc-common.inc b/meta-oe/recipes-graphics/xorg-doc/xorg-doc-common.inc
index 042db48acb..8f82ffd803 100644
--- a/meta-oe/recipes-graphics/xorg-doc/xorg-doc-common.inc
+++ b/meta-oe/recipes-graphics/xorg-doc/xorg-doc-common.inc
@@ -10,4 +10,5 @@ SRC_URI = "${XORG_MIRROR}/individual/doc/${BPN}-${PV}.tar.${SRC_URI_EXT}"
 
 inherit autotools pkgconfig
 
-
+UPSTREAM_CHECK_URI = "${XORG_MIRROR}/individual/doc/"
+UPSTREAM_CHECK_REGEX = "${BPN}-(?P<pver>\d+(\.\d+)+)\.tar"
diff --git a/meta-oe/recipes-graphics/xorg-doc/xorg-docs_1.7.3.bb b/meta-oe/recipes-graphics/xorg-doc/xorg-docs_1.7.4.bb
similarity index 67%
rename from meta-oe/recipes-graphics/xorg-doc/xorg-docs_1.7.3.bb
rename to meta-oe/recipes-graphics/xorg-doc/xorg-docs_1.7.4.bb
index 0bd399795e..d7e6635319 100644
--- a/meta-oe/recipes-graphics/xorg-doc/xorg-docs_1.7.3.bb
+++ b/meta-oe/recipes-graphics/xorg-doc/xorg-docs_1.7.4.bb
@@ -6,4 +6,4 @@ LIC_FILES_CHKSUM = "file://general/License.xml;md5=f2677c20a4066714e233e9bbd8659
 
 SRC_URI_EXT = "xz"
 
-SRC_URI[sha256sum] = "28a2f2eeb5d9ff58b85961ff3ed7baaaf1ffa132e2a81f8b2bb97cb499bcddef"
+SRC_URI[sha256sum] = "c1eac4c3e26b0a784af2d9fe2fe52b4f8393f50002f6d190bc4c326c7e897e81"

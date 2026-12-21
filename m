Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51521.1797864960576224887
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H2xVderg;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso3115155eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864960; x=1798469760; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dei44liImNkx8J6p9/+Z1kIfxtd51TvgJcQc0YMj4FQ=;
        b=H2xVdergS7YabDFk/YlBD+VdTGajYg+syweHqy+jw0kPZRdNgKYrtXYtYWnW2BYO3R
         McPZqn+vA6BS7DH+3Ib4Ka7vxdsRgYpMzfww0PEHEceWPXU4M5/U4IOPdttgBFCo0Sk6
         cXHs4AVhrFqRXmxRx2lq0us/HSyX9NbVHhD91th/ts6/IFV9Me+0XIiovd6LhOY+Pm+S
         4+KG03MR+nSLJLDTHJ/Sxm3+ho5djh0yBGisjKZXDP9MpuXjEIropRie5gF6LTfmV9KQ
         DVoEXo6uIqCShH25NmxaAUj7lA3N+ndDTifEFR3H8vZO7sWjsXMzi8QbjsZfGdH7tnr+
         9tQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864960; x=1798469760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dei44liImNkx8J6p9/+Z1kIfxtd51TvgJcQc0YMj4FQ=;
        b=oUGLtL0ZJmZkg+Xfgj7ax63vJR4+AgmI5ZXxW8SULt4eAOl1cvhuA6HWfymEi7loe2
         jrzfwUdz+D4V4PHIzmAMwfXpP/IJJSsyd6HSGLpuk00+cvNKFM/Hx5Ie3IzXPxhkg3xm
         BgWnTe6xPDgl8+omfnC3492EgVjKBYW5Us0qbKXDROPjSt/epJCmOGcpbCfFrdBc+e6D
         Bv/b2p6KqsW+VkxHOtJYHS+wijQ79ahdpfN7G9Y0bqmlH7BBFGXhdZAbRZloyHfch4mW
         ErYgo/Hj9WMA3UKD7m4+y2bf7tIZh8ZSySsGtRsyM0hR+Sr0NtzTf2+dmnMd79w+fnHa
         tmEA==
X-Gm-Message-State: AB4q+uFBmV1TVjo6vU0HfEK01vEcWW7Z5BpEBpcQKEp5eahMZgz3vKQd
	Daxx0x7JbSXvE+A7xemAkin6U6z5rZ1BscGDATtTgnORXogNUZ/JHVLlMXT5K6nym7gGKOsG
X-Gm-Gg: AZFdTZdcsxSvaNKUlRRVopnaTfCo45QkxX7lmrsWgEbrCheqCkh3okMk1cDc1o4deIC
	FrqPlKYipoTKuWZupdwSH0nPb5rCY/A0bIknsNGq5Oxrb5GYWFW1HnSn6NSvf6QF2luvZU5srCz
	NvklwGoOuQqSaiGBgsL8BDFVBi5qdw42H6kGqy0XUbe+ujmb7H+FnF/IrID+ol/Hd7l8OB5PWzq
	dT3szbq/RTLl0B2/qR2AHzseu2BFic825l62TMj87clR1k5DXjiZ6o4uN0OVi18TZqb0oxQP6W2
	g6t31tlmGRfBtK2fZjCykDSo9wFm5XSBvrdbWlF6WU2kAXqytFVouVtOEeSIIwXo8OO4jN2Alpg
	DZhOP1LY4f4kDJvgxGvy2B6OrysOkvcsb7z05ysBSucQBsCYzQVnhX9kbw9pPgdKL530gQWFYmo
	oBoUMz4DsOiE2AtlUbo2Ts9m8QJXahUs/bHbdohh+pTJYz29ZtSutr9l2cZv9SGqKA05kbPZ5Cj
	DmgXHF5Yd6XXDybglF4ib8UX9hCnSwbTc5Ny+tVLlgXz/ESXjOFWYJDoqfupEki9X+mQ1WjLOuC
	NJEQwCeclSEN3646jLYnWWnauivaG6q9SNDsQq9kF3ylrpPj75wJYDyiPC99uMEYaXX7+f67DYy
	LpcwS+UXqivog944I0EGRlNrvqg8RlzHFQwIVxdNkUzgfM82EC4flJoOJudxnsUdJ5oQs30T2/c
	EOPpV/aJ/iAb0kCL2RUFuLiCIXTXu9A0rehOCrvAQKGC65MyXGry2YXzp1N+A2Mne390UgNW+ve
	VgKD4Fahf8UfcDLvUYtCs4Nc6J7o9vMzLflII9bqyUG/UqQvheJx4GJ8+BIYHSgngXgK7VPhZ6U
	lUfgyHRz16PYWed3XhRY60zFnA==
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr5113810eec.3.1797864959645;
        Mon, 21 Dec 2026 06:55:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.55.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:59 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 4/8] mpich: Upgrade 5.0.2 -> 5.0.3
Date: Mon, 21 Dec 2026 06:55:50 -0800
Message-ID: <20261221145554.4042684-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134767
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Fortran 2008 array sections with gaps or more than INT_MAX elements
  produced wrong data
- MPI_Isendrecv(_replace) status and noncontiguous datatypes,
  MPI_Get_elements with pair/mixed types (division by zero), MPI_PACKED
  messages split between segments
- RMA hangs and timeouts with multiple VCIs and after freeing the
  creating communicator; MPI_Comm_idup deadlock with multiple VCIs
- UCX and OFI fixes (flush ordering, double frees, address exchange
  overreads); dynamic windows no longer register the whole address
  space with OFI
- Integer overflows in address exchange and shared memory sizing,
  Hydra spawn and singleton connect/accept fixes, malformed PMI
  commands are rejected instead of crashing

Add UPSTREAM_CHECK_URI/REGEX for the release directory listing,
skipping the rc directories.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-devtools/mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb} | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb} (91%)

diff --git a/meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb b/meta-oe/recipes-devtools/mpich/mpich_5.0.3.bb
similarity index 91%
rename from meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb
rename to meta-oe/recipes-devtools/mpich/mpich_5.0.3.bb
index 6e939a0085..5b1d9ea9e8 100644
--- a/meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb
+++ b/meta-oe/recipes-devtools/mpich/mpich_5.0.3.bb
@@ -6,7 +6,9 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=3a296dfb961b957b0e8adf67d8478d3d"
 
 SRC_URI = "https://www.mpich.org/static/downloads/${PV}/mpich-${PV}.tar.gz"
-SRC_URI[sha256sum] = "928c2f18d350a91443fe8024ad01ce2c6009e9c551e0a73e797fc567f119137d"
+SRC_URI[sha256sum] = "918238f0f68360f4b101138fe83f458a2b10851403de45f330b384acdfc6630d"
+UPSTREAM_CHECK_URI = "https://www.mpich.org/static/downloads/"
+UPSTREAM_CHECK_REGEX = "href=\"(?P<pver>\d+(\.\d+)+)/\""
 
 RDEPENDS:${PN} += "bash perl libxml2"
 

Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3915.1797998934770051236
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gaTv86Zh;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f72cbf9d45so11164275ad.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998934; x=1798603734; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5m94l8wDAobbbHUbddbP6ao2/GYHHJUFYk0ME9aGLg=;
        b=gaTv86ZhP+h/DEqmBlKD18wFNRcEotkBJu2TDoHwqvy2I0UVuUEA9hWejutMIWDit4
         RwKCiKWtpyys9O1pJkzmZwUkX0ZkLr1ih0t1FJMAaX0oDaIODB1RW+lkl0S0c3fIbOpb
         fbNmg+ufmDawrnkIkESTVuhuAw+OwGXQlNXDffcHHOLIVO8ZeMzKYbQhARD3yc8235M5
         kYhxCImwf4GXpGdFUW1KTPPPqRJ9zgZuKH+nOGYk2LGmDR6w++LKnkxQt8M1dfvuvfFr
         B3HXmGRXBoGzQPLkkJGmM0mINDKoMx34eLiPx+IMX6jjnu3gqi2KJiqBM7ChbJtwQeik
         ijgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998934; x=1798603734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5m94l8wDAobbbHUbddbP6ao2/GYHHJUFYk0ME9aGLg=;
        b=YNDLtCCCFXHgGaRP06Ky2mKS1BVUrrHzzyDZL4d63u48S8ljUfshSQOlll7qJVxND/
         oTfLHhHFIySpEKsE/nAbjem8l3xRJNm30zxqk11bW+NAyTgc93eOXGUac90hcmqh2Vvc
         sePj6F19NJxRvGzxIU3Xrsnx7vzrL8sgtcY10MOpsrkqvslAMh61dW9SPa58ynAb2BA2
         D3kuNuil1Os7LjBciOMX8ioPBLbwJtnhSQEGHWGyOxgYxkZYIays/wHGFU0OKVWutCnU
         Ps2tDTE5S8wtU3yytWS5ZroHwPQC5s8Fh1gkTz4ghLRo3j2VQK4sFEsWD/nBJ753Q0ei
         OWzA==
X-Gm-Message-State: AB4q+uFTtKCo151dimAzJw603Hab4hw67qeqoer9f2/dkoO4M9Ts5y0X
	9prv4Wyb+JFAzRxdFOsx34pW3uDCaywNUiJXe3qZjC+Y7xbVfbsJXMrjaXfzgA==
X-Gm-Gg: AZFdTZdwdqNSOwqQAKZmbDE84+/h8+XA3Tr3i3CH9Dp5f3W7esULuuNKhORsAW1hyKX
	vAu8k42nzsCxMDRYL1xfu0HEJET28gqTYIfQedF19t/9ijG6m4GfCr+tk3xAthUbJW1Rr/pQeHE
	KKIEqpur+5O3OFLGLx0rc6o/XTetk0E+tD30ZPqf3bcy3VSI3P5P3IXg1BInmO5pjcgVP/aoy9A
	8FAKiyneo7vA0apf/HKJOYiMREYDPDEaEFT6hiYwd7zOgfDBoBYUn9/2+cW2EBoM2Gz5oE/kntc
	0D2yTtWQjeuMBWa6M7ilIpyaIxlVRMcBfsODfvel5fYFHI9LfFSd6K9S57bgjwFongrkUErx+Qu
	rehbZgxiC4aNJsw4b7K+RngDjyAsq/70360PLDJLWMax7HaDC+M9qj54j+knaRsPphChU5Nq5zF
	CrVXk4QGdWtu2jXsIYAx5uzSMe/4CoTa9FD18oQPzbdT+1UAgFWxWzYaM5RXrlVk1NtSg8l1vfz
	j0h8LubxA/0GKau4bAFboZ8eRdRqC2CtMOP4J4BlWo7IhFI0p3QnlH55HdmnqgU4P4hkVzv8anb
	BnI0hbR60y60NH9q5qzZowd/+fTbar7jlLpJAzrLUBbp8dN9WMil0T81vIAFvAEL65gkVa8gwSE
	48/aWikwy1T0QOu8Gt0eCaLPypXZOGoSqbRvGgLX36B6qyA==
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f7722705e8mr36591945ad.68.1797998933960;
        Tue, 22 Dec 2026 20:08:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 25/39] mpich: Upgrade 5.0.2 -> 5.0.3
Date: Wed, 23 Dec 2026 17:07:19 +1300
Message-ID: <20261223040733.814184-25-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134918
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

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
(cherry picked from commit 54448a3ebaddba264927d65f00d8c9990c98ea35)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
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
 

Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1961.1796453669224425342
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Vay3okBV;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so2362830eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453669; x=1797058469; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nefsxSpT2RpjOycRj73Z6liWXLjTxhWzcuH1ao1FKs=;
        b=Vay3okBVEYhmjgeGGIVzNv/TwvfKGjBaxwPY3IjqwGRNP0X5Si2yNLAyH8FsgLer0q
         QNwPTDsWf3i/9I7MJl3Jz1Fnt45aVZgxjDwhTNwxA8KLZmPPkWCQn2VlaXGjZTPrtHSA
         Mrv57Z0+MIwu6vF50vCp4zpWwK3UU3sMzDtiFrP3XYfP7zEswceHiaKZInykZqlO3fLW
         Htb+sa3k57CYnmFygj6Q77SY13kauUaSjWF2OgzFpeQRTcQiCNTOv9v3Io9fxCflKvH6
         ZfL3lGV2PwSH4kkw58dIZvBeE4ZyFkmoTqOhf3rNpbgMQA3Jqk+Uh6PvQCuh2jo0C4Xv
         PuYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453669; x=1797058469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nefsxSpT2RpjOycRj73Z6liWXLjTxhWzcuH1ao1FKs=;
        b=setqS87gfqAu+qu4t6E4TyJB3n0DT6pYZKT3NAmzGK98A5QpTm76IPIjDuv/ZPpQqe
         I+cqftZPpeAzl8/HZL9mj4Vje0m6mSAcPUhMeE1uva52OhNzd9j0VMYbnymOyqMdS6vP
         AYuaz98sc7S7uQv31vr9MOuGUZscqUZ5BopjYnDrcGHCUORvER/VLH46PnDcauqq0CxJ
         9PybbpVCznZWhFNQ8GWo7GF2zreSpCNkEo26+D8DbrtTL1ojTL0yOuXCJCuaNf3LwYND
         ByVPG2DqRcNPqFb+1KM1MP4Pok6snrjRgax4WtqWKkIeV4Ge5B+Dr0DGziEOOUrXtzs1
         Cptw==
X-Gm-Message-State: AB4q+uGouZtkl7GoAeeynGrw67KEH0gX73Wec+M/zFGYdvGURjtaMUeR
	u5zKJqljUCE2DmxApx3ZRPHZ9AJDHFZB1NYqs0M8EXHYfphVENT6mV9dAhFFdZIOU4I=
X-Gm-Gg: AZFdTZd0NToTnmPvMFd0/R+WWoYRmDTCLPdgd1xAPpzRuku6lTLBbL/4oscqQIIOKHX
	cqHf4NyECSHWWSOhBhFrfv6oCdaDdOEnYYuvfA1/zRkdQH6OPpgtXGLxndpJ5wSrtWmqBM/loJ6
	NoYgJJ/cQ1cj9iyKY59ORXdxgiSd/V57qAKtB+qp6TVN07Rd1mAwCJZ+W1VqcgxP59X1njoIga1
	e5/Z/Tshj3dq1buHYq5UuoRhLsEyAPRw9ohW2VmJa1aoI1evUKzAqbrSk9Gxl+H21Cl+O0S7NeD
	ViSJhYQ5TcMKnBsPE7d1+uZlM2vLI9vwKpt9IO5YQTrXYfBinW0EMGocIvM1h3+AX9ZdvsVnzG4
	OO8Jm6B42sU8ngC464s+EagRY9p1kSkrDoU6ZdiTWt1H41e6zNc1/bLVbsAfMPYypwlb9/1ZGkj
	kEYr5u9tYh7QUq2eaT73V9gjx+SIg4GsxmqC2XekFvD865UPIZh9XDJGNiySGJwNK6s4k+nRFSZ
	kb9codn8UakrDr++kQow9PC+uBDy6MjzZjvvZi4a5uMD+zNO9RL5aImbsGV27tR2ky+G5FUfqx0
	Uz+x1EIlNiY9/uTGW+VMkUsp7rBZNsu+HpX8w5SmdagaFL8/nWWyeQwp47jBSUPKvaWUiTHBEXD
	oplolTGvTnf8p9n8ZIR9wyUtklENjw15uTQsIFVRWT/fAko/3L5brmBk82/EX7y69+L1UaXQctl
	fDaVDWQ22Zo8SMuBzOx8oOE/5WPpVYweryi7N3oF3G2niqrckqLv+sMYRUI0fFeHJmoaTqJ93W6
	oFqXPWUNHLVUIT3ucwoFx73NE8jBS+Ledq3YYzCYzaj41UHArnodFA52xHjYLdpdtxYJ5n7Ml2E
	iGFX
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr3410391eec.37.1796453668571;
        Fri, 04 Dec 2026 22:54:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm15681528eec.8.2026.12.04.22.54.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/5] python3-tox: Upgrade 4.67.19 -> 4.67.20
Date: Fri,  4 Dec 2026 22:54:22 -0800
Message-ID: <20261205065422.1022757-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
References: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134102
Content-Type: text/plain; charset="utf-8"

Bug fixes: refuse env names with a stray dash, accept a --root that
does not exist when the work dir lives outside it, ignore invalid
skip_missing_interpreters values with a warning, refuse to run
quickstart over an existing tox configuration, and reject booleans and
fractions where TOML settings expect integers.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.67.19.bb => python3-tox_4.67.20.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.19.bb => python3-tox_4.67.20.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.67.19.bb b/meta-python/recipes-devtools/python/python3-tox_4.67.20.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.67.19.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.67.20.bb
index ab8599f402..c490c5fbfd 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.67.19.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.67.20.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "b9e57faab4f49219f65551ceb13e8c2df827b0bd4069e9f9ed6d21b899674106"
+SRC_URI[sha256sum] = "9c2eb19b0957fda391cdb9c6c16de1795387613745f34bf6cdb89fdd1ae1e3b9"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling

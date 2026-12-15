Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102472.1797348451898072745
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=P5MMndyt;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so1095921c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348451; x=1797953251; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW6pwJ9CsCtRMYhmxoZfbAo4oQ4KE94rUQ3UbrrnmVE=;
        b=P5MMndytbt1gEyWjpKXQn0Of788xJwUhYH6+fZXZrQpTY7y00moLARU4MBO06ZyD01
         lBwWrt6g2kY2JtBTXWHVxqV6pacG7StpwI7qAz4p9l1etVWvG2w9VJI+q2c/L/6SJqnu
         +YNyCMz63sCCGKQsYl9XpZy/47CCXZuuy9U9/3s01Y6ClSIGEmi/SXawHLMAKqoN+1h+
         OYFBV6rBdPeNom8s65r9qD1iGaGWDSczYSpowJwV05IJifP2ONu7j2EFYFMlmDg52ak9
         DBUJUTv6jOfVdAODY5W6t5yCFAd7qfz/joijL/NqPAC716BcA+NhfuIYx+V/rKy1rFN7
         HozA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348451; x=1797953251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW6pwJ9CsCtRMYhmxoZfbAo4oQ4KE94rUQ3UbrrnmVE=;
        b=UJyuewbVVAbkUYZMG5Fc2AdFguZtEEgDf9Y2cWJTp0d6Drdy7OT5PIFr75niGCc3DX
         dxgbNzdgmE1Cc12NT8B2t/iOUwCQO1lFnc9aRUZ9J7NuF+gil2Yv4DxOFNOj0jxGPzBs
         fgu3vJ4VohUet98gJQ7W8QgjM/uMIro75DXQ37NZLEBB/HFO7QIrDv5HvPVQvZylJ6rR
         epkZPPD3bfLJSyPxQahwEDAEFUURZKAW1N14KFYVujZWj7Nm3ISVLa4yygUKLrH+hg7U
         2MzUBuLsp+h/9faJWfsAwTt0lC4Bf5M1vwE6npBHUetDchQHP2KOSHQPnGmxY1XRnrD0
         nkUA==
X-Gm-Message-State: AB4q+uEtxM7X5vt0pe5+zHp2XCniZZTH6vDS/DCJBO6fYD+JaNrikATD
	J3Dfr+KSuu48tucWzYgPhWT3TXRIzuGbcW3DwsOY1THHOxHlutsL+MF30jhKT+Nwk84=
X-Gm-Gg: AZFdTZeiAC5MWeSpkfC/O1E7EqwO6J2CRhPaeUtTrtwOl8est/+gRE+FDEPrRpWFduT
	8lnCYe4d3hyyUmTP8wGm1cydkEV5ZkqS9PLFnTbAk+ol6Mf+0s7RAt6fnd5ZY+wLAXdIved4dIr
	u2HXtE2cee2I9xJEoNLi2ydJGzK66YLVtHjBkcf+cJCe375sbv+ysvIbW/pLl7ZbPtquUQAPLuU
	h3JPoNRv3SmK4uWrZW4s5OWxFmiUktmNZxU9n5+foNTJSTbQNAesu/dOX+uINrrMxkaP6+Xpddk
	WRkVniEWBfF2m5fPBvxjo7RYBOw2Z3vfvmms1aotQcsllvlE5XF0yEHdDZjOiS8sAEjEKLw35W4
	R1QwQ+DzOBsTuu8REm45ZWBw982VcYjUQJ1fuKHHaofLDV5+H56ehLGluhtCF8Y3sidROHk/g7U
	HBTz9i+CDi3eQzzLOkCMX6D8xbijHq5vVOEV5ha5Ko7pT4sVxKHh8x6zOgEGXKpAo7bAGMrFS9i
	Zt1KadFr1dhhUUwIvAtnXRKt5opgQWn0iwdP27o1Q5QrPFmbiFQgLXdLmCJ9+pHK62mohzHGdvM
	mOYLKAqC5xZ6N7v9f8jMc88KvmGttK928YFsDYSuNw53hp8CasJ/4tXK5Mv0E4K381nN6ul1rRm
	dsCd272qypZIPPvPgyoloAiNfj1kqFMXRDcK6Gp70Fh2C/XsyBAY4M6b5FlAdCODT2hs2wn1/At
	sjTmAZcisfW1sWdyO8um+QDp3yAfvNcLcuq1APKuXz7MhZjFyFZ65qjq1ocI2SxIHLY2xKGN4ns
	Y/K1gcSZDCucqmB4VLvZX9+chCOxopluSU0vhhVRrMtk2xdMxwhVilPaoSFijY5gKSoFRBsBjcs
	iXYZqwl+j3RpoubX3jM2p0N+Kg==
X-Received: by 2002:a05:7300:2145:b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389fc98375amr11855066eec.30.1797348451162;
        Tue, 15 Dec 2026 07:27:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:30 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/6] python3-uvicorn: Upgrade 0.56.0 -> 0.57.0
Date: Tue, 15 Dec 2026 07:27:22 -0800
Message-ID: <20261215152723.3934674-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
References: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134485
Content-Type: text/plain; charset="utf-8"

Add --timeout-lame-duck: before the graceful shutdown, keep listening
and serving for the given number of seconds while asking clients to
reconnect elsewhere (Connection: close on HTTP/1.1, GOAWAY on HTTP/2).
It defaults to 0 (off).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-uvicorn_0.56.0.bb => python3-uvicorn_0.57.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-uvicorn_0.56.0.bb => python3-uvicorn_0.57.0.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-uvicorn_0.56.0.bb b/meta-python/recipes-devtools/python/python3-uvicorn_0.57.0.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-uvicorn_0.56.0.bb
rename to meta-python/recipes-devtools/python/python3-uvicorn_0.57.0.bb
index c6d409dd73..49b69e8c1b 100644
--- a/meta-python/recipes-devtools/python/python3-uvicorn_0.56.0.bb
+++ b/meta-python/recipes-devtools/python/python3-uvicorn_0.57.0.bb
@@ -4,7 +4,7 @@ LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=5c778842f66a649636561c423c0eec2e"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
-SRC_URI[sha256sum] = "060a22a20146effda0dc29a84b500504a5645f357b796f2e53c075b39c3ca440"
+SRC_URI[sha256sum] = "f5e31b22f98a13f276241bfc971f639e6fc97b7e34019d9056f99e9eeac3f276"
 
 SRC_URI += "file://0001-ptest-disable-failing-tests.patch \
             file://0002-ptest-skip-test_headers.patch \

Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17141.1797695870680964996
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nCrAgzQB;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso1836931eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695870; x=1798300670; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6QDbspqYK3EtAkbyQwyRrh3dKY0FjyqX7wDHRQI5WM=;
        b=nCrAgzQBvQIwlILy+gd6EMSQH6xENuNawmQ5Qwtczj4t1Dpvvry24QUX1D4u5m6w8z
         oUTgBx4VtjUvRxkj86qxd4SSVNpuB4OVJzgcJQdac5WI5VJ9OlwLM6HJg3W2iFDzlgav
         aZnpoCi3BOpXdxHrSkXbZ94f+c7SBMHcnv9/nVCF/rwW/CzNzxvQ5JNdQJzmbhbIzJrc
         83PtPyJeanC3yu9v10dHushdl/k5W1VOg5kTbSBBUmg2ZkfGTYU3ZlZKbnoqwp/PesK2
         +YoWFVRoTMsSeu+bYJxDDwOu6NTkLOyf91jAygqwPPPhX4mDY8CGNCHSxLHL3bjKHJDR
         wsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695870; x=1798300670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6QDbspqYK3EtAkbyQwyRrh3dKY0FjyqX7wDHRQI5WM=;
        b=MitKbR6SfaDMzAR5PCO3hizEsKBdN/4Mw3W9wHhk1jMOJG6g3PQqdukk3PsLLjfpGI
         Md4ZPGuESiNrhZ4VQWilFTNP6eMeMN55kIt3080KLAGw58r++Za7GXw+FurER7jIx9tJ
         PV+4ij9izR54wOgT3VniLp5y6EOzSEAmGdLRnZmiACrzPTPm3navxM/LfenaF6iTmRMv
         mbLnlQ9/w8zHBdDIFXCjhwZvJAmSC/6jVDGcYKySRANCsaBF6s1KVl4BWJzvbCY8Rvs6
         OA7hTBfJCtqIj+9ePInGKVP6UOsNZbTOfhh6h09dYCXW6V/L4sLNZfY7Auu18XZIZu0P
         137Q==
X-Gm-Message-State: AB4q+uGqHsyTlYwLrr2Cj+nW2qqQxLUPX9hmoR96eSbWobphoenH5vpn
	uKXBwXgeMCrN3R34mLHpfEZ18laaY/OHphK6ay6tUeFvCDhARIv2VW2HdeCPAPQww+U=
X-Gm-Gg: AZFdTZfyoaXpLYEd3rN/tABX6o0gZJED4c0gQIEtw1tvdUES0wpR0hmwIOjCt1GHEJQ
	SRUxPMUR0a8JwYEUSt4Exg1WnSQBh/SbCUqxhHGLqwMoIayQ3m0E7U2DMddc8Nffmp2LqDAL4YK
	XxTftB/gu68KB7NY2w3GQ4Tp3DOj0flUE/YiAYAIeNTB/V7ryqzrNZk5tS9m9+1ACxvRKw0Jurc
	w0LTFjyQ6FkhEE+J7bd1clH+tb5pg5uDFCwfsskZog4wDB7ikdGpsLSR0YblshfhvWb3Nu9pg8d
	Kva0mkYtRRC6Qluv08AAuPJL2FGQXmgG4zhlpGFywAupkCXgd37K9iCLmULcyWPoLOE2izikoK6
	toWOElaEJAykng4etUkmvaWOu6KJ2tbR4LzCMDA8PHh78j/fq3DWBSgP2uGQMjE/o41aOMuCtNe
	5VIe9t4tLEV2u+nu8/0L+7vvRowkAGcuz773i50OYRmAeNFYjkpOh6E1PCNg8/i05DEBb9oMIw7
	eOMMfiwzNTpj1Dgfcomi3uUz2v2laK5lEdxLK4iiOuBSRTtjAZRtRsIZe0MVgjq/0GHA/x/zUVt
	LEjlNUTqiFl1lyehEOcSIqeIWEEZ6CssohY8Qk6XzSERnTKxMML4oLfjoUN7FpARH++VQMQ8ZaB
	8F9uo3aiSuIx/fKkX1VUFMELYMuJFIm+WXDwtpEdlRrRGqa16YfuSC0agJAAVmLuUhfgQHiOB6n
	qwDVdhhnwsW+yYNmhQeDrEI2RoHHvWLUXxAca4ifECoskz/BGEgJGyQRQWsKKG9VViB6C5ColpN
	6pfrftHhEuuV7lPlh+G7M0ep237Tj900I2Vw6EanjrXl30SL3v0bOI78Nt6JHBPlD++QHX5UKi+
	R95rdYxlzy6/EKVkopqigvbkfnDhN6kPIcnwe7XU79AS+3Q=
X-Received: by 2002:a05:7301:ea3:b0:381:761b:f335 with SMTP id 5a478bee46e88-38a9a0a6d05mr3306714eec.6.1797695869960;
        Sat, 19 Dec 2026 07:57:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 1/7] bpftool-native: Upgrade 7.3.9 -> 7.3.10
Date: Sat, 19 Dec 2026 07:57:40 -0800
Message-ID: <20261219155746.422953-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:57:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134705
Content-Type: text/plain; charset="utf-8"

Follow the 7.3.10 stable kernel release, which bpftool-native is built
from.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{bpftool-native_7.3.9.bb => bpftool-native_7.3.10.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.9.bb => bpftool-native_7.3.10.bb} (92%)

diff --git a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.9.bb b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.10.bb
similarity index 92%
rename from meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.9.bb
rename to meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.10.bb
index cdcadf4356..b3f80ef72c 100644
--- a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.9.bb
+++ b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.10.bb
@@ -11,7 +11,7 @@ DEPENDS = "binutils-native elfutils-native"
 inherit native bash-completion
 
 SRC_URI = "${KERNELORG_MIRROR}/linux/kernel/v${@d.getVar('PV').split('.')[0]}.x/linux-${PV}.tar.xz"
-SRC_URI[sha256sum] = "0b4e36affa68dcfe85fee4575e1760060fbf5d47b1794d63f9509c1a5dcc34ae"
+SRC_URI[sha256sum] = "42d0e97a7573f377b98f372b69a71c4e7551c9694937917134f076d4961030a1"
 
 S = "${UNPACKDIR}/linux-${PV}"
 

Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1962.1796453668258744532
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SkvYmLH9;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso1646015eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453668; x=1797058468; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7kr3+FeUYviUtRNUhrShuveyWtYvpuhUGZWQKT9dI8E=;
        b=SkvYmLH92Tq/2f8MBb8XBJS6K4kEMJ4V8tO3aAyMgfsBwWRuFqKrX6g54CdQ4oF29D
         UV1/H88wkBzXQVZrkcHihNBMpSomkBJzxxmK7KAr2AGS/hvyQ2HxmwUPanvT8oz5BYIo
         H6CteTypeSKCa056OVPeSBUuMuFtMDhuTHHDJmyWLFyw/tOq9kfGwzbywEYmVNNd3xu1
         39cvOgqgXK9p432hOH3JHASblMSctu2Uvk2K6SIklVJCpecXS6VJKQ9UE+Lz9qjAkELq
         gbEQs6CHyI7lh++H+UvixIpHcXPVT9EcnbPOzLo3zAN7kRil3D15LlJgK6RenkNxuxva
         wtmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453668; x=1797058468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7kr3+FeUYviUtRNUhrShuveyWtYvpuhUGZWQKT9dI8E=;
        b=J6ZYmMCLJu37rW5ezcz43bC8S5of0E15MWzGrgvs5SX4gcn43ozgAO3QIiX9H5EyyJ
         gO2kHTZihoEKNz6f/+S+nVWvyRq745jfnYvA4Wg2qYWwWiMc8Fb6E6MHK3zDgKdRKgP6
         +jNt+RsjYBGOs8U2Z7MyLFQoJBFULZ2uGNNSMKZjCyMfiIuAJOz/QbVl5vY9My6rWh0U
         avapJ3hmI9H148Km+Y0AoexZ9rLCMeEAegApWO1K7P4t5Ukx3YOHKU26cq7ZnjgHnOJ2
         Gx/TLowRYp/i0SPZ/Sv1ZmkUR/kXFubhGdAg4n6qlo+VmiYO7+3/lUgncfJ2e1gaetpi
         O2Tg==
X-Gm-Message-State: AB4q+uFN69FNGoNQfpQxWO0PNToFhdeRFDRX5bVj47isi2OJ6moBopvz
	e+D4fz4R2GNtbhGlYsCvDMDC6igMjISpQQoURAlSkrITM5GwvG7GnDpFH+rqe66afXM=
X-Gm-Gg: AZFdTZfBC/H0Y6wX4fCk73hgubVEJ2ahfvNUqEozxTibxV8bl9S1R/G3E4Q1BGNLanM
	3DKHIh2YWwPRIn7j9xgbPetqLmF/iGgsE/Z1DJ2qMqVzzwMKrdUBWc3MzSfRBweDZqcxnlPPxFX
	jEUakaBbLVC9S2YL+X97MLRQvoBzKDh3hgp3BNSLBICqQmTWqkPTVlbxP33nq+Dfw0aqoxriRtA
	o3ilDgdnyagAIR9LiI8QluGTsEYmPWXIiR6dYWjLdtxQTYSOQz+Cf/ylOWuITrlLwgbZMVQaJ95
	JR/OLev3LAqf/STbjtl1inwS2mHOD39ZQkxEh8y8sBmxSk3FII6pmkEpWV0Ef3hxtPk2oK1v87x
	Xx3MFo52APbUKx3ppqB87cW+XH6Q2uGU40VqYPitWftifSve+jVO6uMAaSQLInlCWmwLRL3AGX5
	1Ml0R2EpuSQs1gr04KOC1gTVu1KSi4syKbDKAjkNDjsVTe2sNvsXDLMoAUeYD+pOY+H55kd5k0S
	0ddjclT4mkYDnn2e9QfCs4EsE0dFw8ZGMhdUEiVTpbHFd7oPcHd5B79s+eB2gGtSMDzVFvGhDZY
	ITMqvNzthUh0mIjgGa8lriJ1aGvjS9sgcT4Wvqqge1uIAwj0aQXpgi1GdULdu7RkRBZSUUoBo79
	dyM5puMzTaZHNvQvnojRJ1EmV79LpUbB1hk44dQvpuHh+DrXEkJ9dl+eeJdq88+qObL95BVMnCe
	bPztFBN4GSGYzZnKLF5Vv45WPzTsQbc5mE2pCv64S9I/wiJBb04y0M3m7wCraMNsy4q+/XbZj3C
	dSLHDjhraRVt3eCDW6MDCF4l85vNLx8R9mMjUx13PoZaBgsBebZPxSF38oL9BNUT8b6gSRIEIGt
	cryj
X-Received: by 2002:a05:7300:a2c5:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-38751e4f8bamr5506246eec.0.1796453667606;
        Fri, 04 Dec 2026 22:54:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm15681528eec.8.2026.12.04.22.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/5] python3-pytest-env: Upgrade 1.8.8 -> 1.9.0
Date: Fri,  4 Dec 2026 22:54:21 -0800
Message-ID: <20261205065422.1022757-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
References: <20261205065422.1022757-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134101
Content-Type: text/plain; charset="utf-8"

Merge pytest_env tables of subprojects into the root one when the root
table sets merge_nested = true, and keep a test passing when the
plugin is only on PYTHONPATH.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-pytest-env_1.8.8.bb => python3-pytest-env_1.9.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.8.8.bb => python3-pytest-env_1.9.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.8.8.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.9.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.8.8.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.9.0.bb
index 9ea0feac6a..746c3ef0f5 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.8.8.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.9.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "5ff0688eb64b43edc4e0a3b2c3e7931f76a5f2859d755ae9ddfe10851e41ceef"
+SRC_URI[sha256sum] = "bac832a14b567ea025be79bd982c64785156b2475a5e416b7f6f561576a6d2e7"
 
 inherit pypi python_hatchling ptest-python-pytest
 

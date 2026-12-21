Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47240.1797848320082503721
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DY4h3n53;
 spf=pass (domain: gmail.com, ip: 209.85.215.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso3283263a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848319; x=1798453119; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCGHh3F8zJKCiJdD7L+76YZJAJxwd8MqS0LySqHSse0=;
        b=DY4h3n53VxaZbNB0zJljXXpv2P9qzkNXebIjHUg6r0XiVhb/00jDtKdHrPDRb5KWkY
         Jlrd2VTWhPKF6Z0XvnJRat8dLdZ0azO+h6MWl+kRUtRAycphaFoy6Msxct/rHmEVMoFu
         hvR1ays1+sDn9YN8CoVMnaePUhMM/p0hG38qX4AFoCw9VvakCq1Uizv2GiCJW7c8jZL7
         M3g/xg6N3KIa1dw8Wqp2CJPa+TEHa52lvTi7+LEZotWqv6EM+rv3BhkwXXocQvsPM+LH
         w1S4A3YisOcz/H62nFxBnhlD3K+h+SeUwnRU/E5J7UGOtvRTJ86dwqa+RgLISYKznDE/
         fbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848319; x=1798453119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCGHh3F8zJKCiJdD7L+76YZJAJxwd8MqS0LySqHSse0=;
        b=hL65I39VnHzXic/Yc7daj7BAD0fe7gIbFW+R5yk1UVC3BTAaRZoDEjzhalSwZluGU8
         vWTwyuj2kL3IvneSZVoRQTIUsxXeXC5WunTd8vlXJlE7x6E0rztc+1AbnBFNw25b9QLa
         +0hQpx3XnX6hKDGszSo0qcgY9Yw/stKzqZ7dQYrpK1z4yk06L8gzrwoSmixMy5+AYOa3
         lm3KZ9U5EBhoNr5Y4G/RXKJb+JJhMdvnsiMzo+4DWvTLKwMKk0swZsI7LkYOGPTfPF7v
         lEdRW3ARCR8wod1Y5IVJYap5+y6eQW4QtlWUxhzo19gPssxFHTG2shuaR+uRlUBl9rxN
         EP0A==
X-Gm-Message-State: AB4q+uEsyItwQzzkPPep1DidZOPDft/83SOWTCfLuWCYEpYZ5SOjjNz9
	b7eqgRnqdrZ5CGpywbyIKPSUZE/8Wy6cGiV1suseHkQ2Sfcnrx9dPpXZC4FwpQ==
X-Gm-Gg: AZFdTZesfw1ruOdw4BoE7ZjwsNaBkaxLM2VgRE9o247s/0FcVmquACvK0ekE2dYeaou
	MkTu4gw0SmAbq+zARl/SD7n5H1fLgFmILZWqxMdtYyb7wwsuSF9gXqjHdsuDQAbzu+2l6CQInpR
	SJ/bl4CZS6/9LpWjhk8YHi1IdUOLDB4RycyQDauw7RCsLwA8HvozRGYFViNC6psHzMZ1F+dh0LY
	2Nc7DOb5u0mnCsHoDzSlDJr4YjY95ZsSBiZUQrZ8C1GFt+7fyW5mE2juqehhgDm52AJqo52fZPy
	sRUcqdR94jxlDwnCUc1xO42y3usnYG1GYn1CfxHBTi+DzbEQw14l+ZSNLlNCxbd+5vaOEh334Tu
	w/yF6Eo/SWtBLa8J+afkuSYbC60r5OlLIYmY8MdupGKnxKWNDTunXf6m977RnxCjIyX6tTqIEzD
	tiylGU8gLUbti7/XU71twmMU2O4NF9Y02uSZ9rolD7DgZtqBj13K/gGW6+iL9I6O3Kmg0GQDx3c
	G8HjrJXGdmmWHFauALk+G0XkwdN02dHrZUr0qZV8ciH6eocueFjxQ6s+MDlbOANttS2MKTAuwJd
	WF+/rtK/YEK37ZV7hXgt4Uw6Kv2swfxJaVNkoqX5EtJbtFyt8Ab/8f1Arpq3qCboN9QBdruMno+
	dbii9PrEedGM0vUqy/DoF3qr1+L0FLR9wAWXSYF17kM08
X-Received: by 2002:a05:6a20:258a:b0:414:2f28:b381 with SMTP id adf61e73a8af0-42cb61b1253mr6866234637.12.1797848319436;
        Mon, 21 Dec 2026 02:18:39 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:39 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 21/25] assimp: patch CVE-2026-19969
Date: Mon, 21 Dec 2026 23:17:31 +1300
Message-ID: <20261221101736.2032361-21-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134752
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Backport commit from PR[1] which resolved issue[2] associated with CVE in
NVD[3]

[1]https://github.com/assimp/assimp/pull/6870
[2]https://github.com/assimp/assimp/issues/6631
[3]https://nvd.nist.gov/vuln/detail/cve-2026-19969

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../assimp/assimp/CVE-2026-19969.patch        | 74 +++++++++++++++++++
 meta-oe/recipes-graphics/assimp/assimp_git.bb |  1 +
 2 files changed, 75 insertions(+)
 create mode 100644 meta-oe/recipes-graphics/assimp/assimp/CVE-2026-19969.patch

diff --git a/meta-oe/recipes-graphics/assimp/assimp/CVE-2026-19969.patch b/meta-oe/recipes-graphics/assimp/assimp/CVE-2026-19969.patch
new file mode 100644
index 0000000000..f8e0e3d6ed
--- /dev/null
+++ b/meta-oe/recipes-graphics/assimp/assimp/CVE-2026-19969.patch
@@ -0,0 +1,74 @@
+From bc617cb697bc24834d3a1e3a7e5769aa8d1e5b6d Mon Sep 17 00:00:00 2001
+From: Ilias <iliasaberkane6@gmail.com>
+Date: Mon, 21 Sep 2026 21:16:17 +0200
+Subject: [PATCH] MDL7: fix OOB write indexing mBones by weight-list position
+ (#6870)
+
+* MDL7: index mBones with output slot, not weight-list position
+
+mBones is allocated with mNumBones entries (non-empty weight lists
+only) but was indexed by iCurrent, the position within
+aaiVWeightList (iNumOutBones entries). When a bone earlier in the
+list has no weights, any later non-empty slot writes past the end
+of the array -> heap-buffer-overflow write.
+
+Track the output slot separately.
+
+Refs #6631.
+
+Generated with [Devin](https://devin.ai)
+
+Co-Authored-By: Devin <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+
+* MDL7: satisfy SonarCloud quality gate
+
+Build the bone under a unique_ptr and release it into mBones only once
+fully populated; also splits the embedded assignment the analyzer
+flagged (cpp:S5025, cpp:S1121). Ownership semantics unchanged.
+
+* Fix unique_ptr initialization for aiBone
+
+* Fix unique_ptr creation for aiBone
+
+---------
+
+Co-authored-by: Ilias Aberkane <ilias.abkne@gmail.com>
+Co-authored-by: Devin <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+Co-authored-by: Kim Kulling <kimkulling@users.noreply.github.com>
+(cherry picked from commit 698207dcc913f968c3db444ae04e8331c5cf9512)
+
+CVE: CVE-2026-19969
+Upstream-Status: Backport [https://github.com/assimp/assimp/commit/698207dcc913f968c3db444ae04e8331c5cf9512]
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ code/AssetLib/MDL/MDLLoader.cpp | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/code/AssetLib/MDL/MDLLoader.cpp b/code/AssetLib/MDL/MDLLoader.cpp
+index 48bd51da3..098fe1fd5 100644
+--- a/code/AssetLib/MDL/MDLLoader.cpp
++++ b/code/AssetLib/MDL/MDLLoader.cpp
+@@ -2065,12 +2065,13 @@ void MDLImporter::GenerateOutputMeshes_3DGS_MDL7(
+                 }
+                 pcMesh->mBones = new aiBone *[pcMesh->mNumBones];
+                 iCurrent = 0;
++                unsigned int iOutBone = 0;
+                 for (std::vector<std::vector<unsigned int>>::const_iterator k = aaiVWeightList.begin(); k != aaiVWeightList.end(); ++k, ++iCurrent) {
+                     if ((*k).empty())
+                         continue;
+ 
+                     // seems we'll need this node
+-                    aiBone *pcBone = pcMesh->mBones[iCurrent] = new aiBone();
++                    std::unique_ptr<aiBone> pcBone = std::make_unique<aiBone>();
+                     pcBone->mName = aiString(shared.apcOutBones[iCurrent]->mName);
+                     pcBone->mOffsetMatrix = shared.apcOutBones[iCurrent]->mOffsetMatrix;
+ 
+@@ -2082,6 +2083,7 @@ void MDLImporter::GenerateOutputMeshes_3DGS_MDL7(
+                         pcBone->mWeights[weight].mVertexId = (*k)[weight];
+                         pcBone->mWeights[weight].mWeight = 1.0f;
+                     }
++                    pcMesh->mBones[iOutBone++] = pcBone.release();
+                 }
+             }
+             // add the mesh to the list of output meshes
diff --git a/meta-oe/recipes-graphics/assimp/assimp_git.bb b/meta-oe/recipes-graphics/assimp/assimp_git.bb
index e0657cda3a..77122fd103 100644
--- a/meta-oe/recipes-graphics/assimp/assimp_git.bb
+++ b/meta-oe/recipes-graphics/assimp/assimp_git.bb
@@ -11,6 +11,7 @@ DEPENDS = "zlib"
 
 SRC_URI = "git://github.com/assimp/assimp.git;protocol=https;branch=master \
            file://CVE-2026-117608.patch \
+           file://CVE-2026-19969.patch \
 "
 
 SRCREV = "fe1965b3e73f7c241265e8e5b3015764936a6ce5"

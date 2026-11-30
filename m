Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28539.1796028426405816000
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hBJ/xVE8;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso3862272a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028426; x=1796633226; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSrP7aVnXCC6bs1uNnTr8U1h5PZHkyuEemYwJMiiC+0=;
        b=hBJ/xVE8ZzsCKUFrTs5xrbSpjDUASQG/AAUbHg0Kds21n2SPsiO8TqIoosrHbOGNBa
         p7j35q4GeeOU098mD1A04fanzdMMtKfQMcICf7ZgXlZixLP4gZiD4FHJRqzEXqCbfgQy
         BfKLLbWc40CaDTLyRF2LQUfFAki/6zuOqo4mMEs26LaXXnw9hOWxA2gsniB6bo2StJ04
         H2k2dLk5s06sbNBWwPBy5PUR0P80o3TGwDIAUHt++NMd3moqkW2X/DiHIC/TvPR5QwkE
         cq1mRABf8TsTWuOAjVR0ziF95Oh8YXbgvghj9nezMDrooETZ2NFZHSk3ST59PScBmnTU
         kCDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028426; x=1796633226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSrP7aVnXCC6bs1uNnTr8U1h5PZHkyuEemYwJMiiC+0=;
        b=RG7NSCBsEGRPsPrKBJr4Z07sqmYf4SgPMSfSx7RfFXDBe6qgZgkj8IA2IJdQ7kRhQf
         AIaBRaCOWJsRd2VnHPX9+z8RaAV7Tr5M43yyFxCy1duk1NEPFyVX4L7drhdWoD1L4eG6
         JSK83+3DJMBtqu8K8l1ksO5sypoIStxQ9iTyP3gTfiSJ4pA+tXq6ZgUZs+v1S7siD374
         baeNtpRXLjJIYB+ksr27rZClgzEdBSl52r7GE/RkZnmEu9dbt1c57NTa0a6jMecagw0L
         EW80jv8T2hCJ+tEnl6CSvWXr4UxA1hFufwFQUNmxsrdAWkV9rVhmX8dY74AhjBHjTvTW
         z6+Q==
X-Gm-Message-State: APuU4Z+XpYBae8bIC02/pHVMV1XMwktARarp1hu2uFcuX4i3+Y1Mi76e
	ZHkcXyOl+p1NpRd0Q49Eexm3Jp6TSNPdFGUYGhxOhYt0Rp/OBNR86DvxEsSGdRkP
X-Gm-Gg: AZFdTZfIDsZoqdRtVx4TJmTjch6bArQjynF7aLc3BEDukOKb46cRC0ualWeKAGG512Q
	lqmUpsdVtWnF4F7rx2iMp4EM/2Nnp0828U0CUvayJRgdVmOO0E+qeLuUuz3513yL3lh01dHw3O4
	z6k4G/QZr1nrC8Ho9GHGQ/oGm5SOMXK5hOZkAy/3MChVI0B8/vgaXOthWjiueUVcGJ6Iy7bNlK5
	I9LqCs7MNveQ+BVCbhaC41AbgptN8H2YX2GjfGNmkCBSeCn3VGMi8Swri73KjShSKEMqUQrVJvO
	gkhwqE3kLL+pHS1P3iG38dVrMy2evnDNc1ibjQjawqCcEdrk9BAu6ayWrjHI/43+j/Nv4dbkqpn
	WRAZucBjqghpB/m2jTKHCCCuBSFuU/IY2DW7y20TwFBGMccbDeQf2EfQysrTOD+S1dJWrh5zlS4
	cTHI4FSgFjlDygzh5IKGHF6n1pXRli05HnElhLI77AsEA/hm6A2hGfyTfj/uR93QUdA0NzpuW4d
	KawxxGlhtlMCnAEwcCnbPG+DbMQjT2DuauEXrKMJ19X45XI8gZJyON6ZEUWsjYgFUwl5n+ZyFpy
	HtxpK07DbEOwinE2CjzA0LAExj4qJyAho2rMtE1ykq0ZnHOnLGKrbgRFwegXy3XcAlUMakoDvG7
	unVDJNZ8sfvKSN/z4ZDYKgIhCLzkS1gC5AJAJlG9F21tybBDhE+RJti1gOQrQ0AHYbRavylo+ot
	90WMtvpMHHpuEJGZZ/fhhVE8fchPReOMdHNNMYNu1zVlImbMes5DNpttelikYPeRGRSk7ZCttwZ
	NmXTUJYrrRxPLdDmpHiZjFLgGsQxkNzqCbcKvlPxpEaErYPS+KA2s7qA6EKZovqBnMnAh7BdohH
	qZ04OU4iDgfnyKqqChOQH+efUg==
X-Received: by 2002:a05:6a20:7f8e:b0:3f8:c7b1:6899 with SMTP id adf61e73a8af0-4014bc49db2mr36523098637.42.1796028425682;
        Mon, 30 Nov 2026 00:47:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 19/72] spirv-shader-generator: upgrade 1.4.328.1 -> 1.4.363.0
Date: Mon, 30 Nov 2026 00:45:50 -0800
Message-ID: <20261130084643.1500716-20-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133456
Content-Type: text/plain; charset="utf-8"

Update to the SPIRV-Cross release for Vulkan SDK 1.4.363.0, the SDK
version in oe-core. Notable changes:
- GLSL: basic EXT_long_vector support and fixes for long vectors.
- MSL: depth clip enable emulation and a struct array layout fix.
- HLSL and GLSL code generation fixes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...nerator_1.4.328.1.bb =3D> spirv-shader-generator_1.4.363.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/spir/{spirv-shader-generator_1.4.328.1.bb =
=3D> spirv-shader-generator_1.4.363.0.bb} (90%)

diff --git a/meta-oe/recipes-graphics/spir/spirv-shader-generator_1.4.328.1=
.bb b/meta-oe/recipes-graphics/spir/spirv-shader-generator_1.4.363.0.bb
similarity index 90%
rename from meta-oe/recipes-graphics/spir/spirv-shader-generator_1.4.328.1.=
bb
rename to meta-oe/recipes-graphics/spir/spirv-shader-generator_1.4.363.0.bb
index 8147b6e408..e50927df00 100644
--- a/meta-oe/recipes-graphics/spir/spirv-shader-generator_1.4.328.1.bb
+++ b/meta-oe/recipes-graphics/spir/spirv-shader-generator_1.4.363.0.bb
@@ -4,7 +4,7 @@ LICENSE  =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D3b83ef96387f14655fc854ddc3c6bd5=
7"
 SECTION =3D "graphics"
=20
-SRCREV =3D "7affe74d77f93a622bb5002789d5332d32e512ee"
+SRCREV =3D "f11ba9f0b21ba8fc15153d50a2a1ae31ab1cf8f7"
 SRC_URI =3D "git://github.com/KhronosGroup/SPIRV-Cross.git;branch=3Dmain;p=
rotocol=3Dhttps;tag=3Dvulkan-sdk-${PV}"
 UPSTREAM_CHECK_GITTAGREGEX =3D "^vulkan-sdk-(?P<pver>\d+(\.\d+)+)$"
=20

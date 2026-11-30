Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28573.1796028474804936199
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LS2wulk6;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso5314512b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028474; x=1796633274; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+ZiqXmhR6cwM7ZK1kCu23/Yyz49lRGouEtLj1TsoCo=;
        b=LS2wulk60rdAyi98eg7qXRcP6/1h4uHmXgzgEp2KtLr9P4ylV9Cr/fQJVZGjezrluw
         HwC6I9Il1A3Q1/xnjT2/IUTxHndA9+IoC4x5Tpo+8VU23JzJUwQT53n0ojAqtV3fP2dA
         w56y0iC8qEpY5qmaAm4h+jVS+N/aBcie15tomppc1oEEjbYEKCKSx1UXFClNTnPWwEUE
         JbhsLvYlQqz0nrS+PiD3QJuXrBYdj6LtfyTQbRx/V37gwxaS0N3vFk6+4JCeAiboikMW
         AR6xfVdJ81c0O6j5IILm5G4uJcKgqoMvUbzyzrk8XZk1xMLmUocgYC3wNOVc5CjAQ/PI
         e0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028474; x=1796633274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+ZiqXmhR6cwM7ZK1kCu23/Yyz49lRGouEtLj1TsoCo=;
        b=E1LONa8oaAwzO5hnKZ8Z2wUVwG5fft0HfULqMU0rZ66guOFP1nLRWgYbRjbc7hqulD
         ihFfu1Fnx/KyGFiQ9Y+9vEtT2PL3avRka8PudqR4Hy0hLkemH8hEBdqZOf+PQl+asHNm
         NQzaUliqMCnPTB2DfqmD5WMT9ZS6lvrZOXpvl4W3xMs1md+3f8OH/jwSYc8U4ERmv9lg
         SeMwnvmltMR84s1sURhipM5C1BmMQMBjwFcZu2HtBWxSxm3lDQXWJA6Lzo5OpYIWcwm9
         efazx2+AN3+Sz9tEwcOkMzcYTn5izJIBNdIgjbPXjTjfeSLnoQOy2tc1q3s4Dppq75VU
         wjyQ==
X-Gm-Message-State: APuU4Z8SAXhY5Q7a+juPgY8rDxFjfSuUHz8GC6R2pAxQPAaJILO0yyR8
	gqbamB/BNpX2I2hZtHy8eUWy+rXXszQGFMP1f86C1xVxTjgH78Z6VcHWB9/lbFtP
X-Gm-Gg: AZFdTZdTwwcdjuS+S8sTyL5k2gi5TtN96dcaw/IpHPoaTQZUVyMBQAX/gYe9GXnoBKT
	WqmyR4SvyQWFnUR590qUqWoN2QY00/IgjHhrMeQTftCGzkT/qJT5K3/L2N7un4FFHS99j/0htZl
	1hTcap7LP0WlFPegH8sttNPL8kUImnmAIk8tz8v6xxUTOgoZSGrMEg2O5PX84A+kKg57Ovzbc3t
	NqrKjZm62mqkpgs9eB5WTVaCXtfVBg67QKdTZ4OnhwuwBvZeCbjGcyM8cMRBej7kqd7oVKEJhdb
	/uV6KPJtf+NDRM1MdXY2Y5umvs/0Am+4NBelq+2ic1aFBWgIcLpQ/JXB14V4+aoZSvBWQZvapjF
	MM3qqqTcesvfQ0ogE/FIeSgLYL2cSzHZdXJ1zgXGbsWM7RvrhN+OPku/ZTw9YnRjNleJBdYNzJ1
	TcPRDl5EOzET15AwiOKYI18mjBi479LOwUp7QDo2kHfxpR1feaIjH8fkruifAbnmD3YKt5UdbZz
	N9J6QQxFcEKT0mP089Yete6Xh+dMJ6Im6vgMknMD5aLR8W/wYLW8d2+1zPIClF9qBhoPMJzXHUg
	R+LWyvI7gy5Ku4lwbcgHjozpVzFlpf9eLb0VyTgAN12C+A4fM3vvjB1ZzNCVb2sjQvq8bDw8xCL
	FR4vX4iCT6gjCU1+aDEqG5kQ0OpzlQpwsFmcbTpwlYYze2l0TeHqMFH5VyZJHp/XvZusuwi3gHq
	fDYgcu+qfgsbfklTPNBfhuYfIqRNgVIA+JLUBANXP+qUbekdKqNFS0sASM8F7nr2siaDABdc2AT
	hIj2JD9DzUejQ/IrQGMdFNqIIzmbMZLmT55+qa2rDPXmRREGj9yM2gnez83yEryLiRYx/8o2gea
	ktdQ
X-Received: by 2002:a05:6a00:140f:b0:8a0:76ea:36d5 with SMTP id d2e1a72fcca58-8c876736fe0mr22371612b3a.0.1796028474152;
        Mon, 30 Nov 2026 00:47:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 67/72] vulkan-cts: upgrade 1.4.5.2 -> 1.4.7.1
Date: Mon, 30 Nov 2026 00:46:38 -0800
Message-ID: <20261130084643.1500716-68-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133504
Content-Type: text/plain; charset="utf-8"

1.4.6.0 adds tests for VK_EXT_shader_long_vector,
VK_EXT_ray_tracing_invocation_reorder, VK_EXT_texture_compression_astc_3d,
VK_EXT_shader_subgroup_partitioned, VK_KHR_internally_synchronized_queues,
VK_EXT_map_memory_placed, VK_KHR_device_address_commands,
VK_EXT_descriptor_heap, VK_KHR_device_fault and Roadmap 2026.

1.4.7.0 adds tests for VK_KHR_maintenance11, VK_KHR_shader_abort,
VK_KHR_shader_constant_data, VK_KHR_opacity_micromap,
VK_KHR_extended_flags, VK_KHR_video_encode_feedback2,
VK_EXT_primitive_restart_index, VK_EXT_shader_split_barrier,
VK_EXT_multisampled_render_to_swapchain and
VK_EXT_shader_ocp_microscaling_types.

1.4.7.1 fixes mesh shader, stencil write, R64 vertex buffer,
memory decompression, protected memory and cooperative matrix tests.

Refresh vulkan-cts-sources.inc with generate-srcuri.py; it now includes
VulkanSC-pcutil.

Vulkan-Video-Samples now builds shaderc from source with FetchContent,
which is not in fetch_sources.py. Fetch shaderc v2026.1 (the
SHADERC_VERSION of FindShaderc.cmake) and point
FETCHCONTENT_SOURCE_DIR_SHADERC at it.

Build only deqp-vk. deqp-vksc (Vulkan SC) now needs VulkanSC-pcutil,
whose update_deps.py clones and fetches six more repositories at build
time and builds them without the cross toolchain file.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../vk-gl-cts/vulkan-cts-sources.inc          | 21 ++++++++++---------
 ...n-cts_1.4.5.2.bb =3D> vulkan-cts_1.4.7.1.bb} |  9 ++++++--
 2 files changed, 18 insertions(+), 12 deletions(-)
 rename meta-oe/recipes-graphics/vk-gl-cts/{vulkan-cts_1.4.5.2.bb =3D> vulk=
an-cts_1.4.7.1.bb} (54%)

diff --git a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc b/me=
ta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc
index 6ebb9c18db..9be5f4a3ed 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc
+++ b/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc
@@ -6,19 +6,20 @@
 RECIPE_UPGRADE_EXTRA_TASKS +=3D "do_refresh_srcuri"
=20
 python __anonymous() {
-    if d.getVar("PV") !=3D "1.4.5.2":
+    if d.getVar("PV") !=3D "1.4.7.1":
         bb.warn("-sources.inc out of date, run refresh_srcuri task")
 }
=20
 SRC_URI +=3D " \
     https://raw.githubusercontent.com/baldurk/renderdoc/v1.1/renderdoc/api=
/app/renderdoc_app.h;subdir=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/renderd=
oc/src;sha256sum=3De7b5f0aa5b1b0eadc63a1c624c0ca7f5af133aa857d6a4271b0ef3d0=
bdb6868e \
-    git://github.com/KhronosGroup/SPIRV-Tools.git;protocol=3Dhttps;nobranc=
h=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/spirv-tools/src;re=
v=3D8a67272ca6c266b21dd0a9548471756a237ebbef \
-    git://github.com/KhronosGroup/glslang.git;protocol=3Dhttps;nobranch=3D=
1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/glslang/src;rev=3D7a47=
e2531cb334982b2a2dd8513dca0a3de4373d \
-    git://github.com/KhronosGroup/SPIRV-Headers.git;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/spirv-headers/sr=
c;rev=3Db824a462d4256d720bebb40e78b9eb8f78bbb305 \
-    git://github.com/KhronosGroup/Vulkan-Docs.git;protocol=3Dhttps;nobranc=
h=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkan-docs/src;re=
v=3D60a4ad187cf3be4ede658f0fae7dd392192a314b \
-    git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;protocol=3Dh=
ttps;nobranch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkan=
-validationlayers/src;rev=3D0a11cf1257471c22b9e7d620ab48057fb2f53cf9 \
-    git://github.com/google/amber.git;protocol=3Dhttps;nobranch=3D1;destsu=
ffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/amber/src;rev=3D9482448393f3f1=
f75067cc6ba8ad77fda48691c6 \
-    git://github.com/open-source-parsers/jsoncpp.git;protocol=3Dhttps;nobr=
anch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/jsoncpp/src;rev=
=3D9059f5cad030ba11d37818847443a53918c327b1 \
-    git://github.com/KhronosGroup/Vulkan-Video-Samples.git;protocol=3Dhttp=
s;nobranch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkan-vi=
deo-samples/src;rev=3Daaf915a0e08d679d1e8b835c30e6a346ab0c7ad2 \
-    git://github.com/Igalia/video_generator.git;protocol=3Dhttps;nobranch=
=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/video_generator/src=
;rev=3D426300e12a5cc5d4676807039a1be237a2b68187 \
+    git://github.com/KhronosGroup/SPIRV-Tools.git;protocol=3Dhttps;nobranc=
h=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/spirv-tools/src;re=
v=3D1d0401cd2b68ae34cda9ff625bedd1be4ed6214a \
+    git://github.com/KhronosGroup/glslang.git;protocol=3Dhttps;nobranch=3D=
1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/glslang/src;rev=3D2ff6=
f609379ce43c4291c732cf6a19dd2461a680 \
+    git://github.com/KhronosGroup/SPIRV-Headers.git;protocol=3Dhttps;nobra=
nch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/spirv-headers/sr=
c;rev=3Dcb42dec3830d3ac67fa449ecdc0c0f73d5e74498 \
+    git://github.com/KhronosGroup/Vulkan-Docs.git;protocol=3Dhttps;nobranc=
h=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkan-docs/src;re=
v=3D01aaacd99480487bf63830959513c5ca8ceb996d \
+    git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;protocol=3Dh=
ttps;nobranch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkan=
-validationlayers/src;rev=3D1a06355117c974d9d8034e27e08e45f96b80b24f \
+    git://github.com/google/amber.git;protocol=3Dhttps;nobranch=3D1;destsu=
ffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/amber/src;rev=3Dc9f1e2871ccbb0=
b0564c4a33e359801144f6b7c1 \
+    git://github.com/open-source-parsers/jsoncpp.git;protocol=3Dhttps;nobr=
anch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/jsoncpp/src;rev=
=3D89e2973c754a9c02a49974d839779b151e95afd6 \
+    git://github.com/KhronosGroup/VulkanSC-pcutil.git;protocol=3Dhttps;nob=
ranch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkansc-pcuti=
l/src;rev=3Df67d9e8e1c04f179ebeb837d21ab06192ad43fa0 \
+    git://github.com/KhronosGroup/Vulkan-Video-Samples.git;protocol=3Dhttp=
s;nobranch=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/vulkan-vi=
deo-samples/src;rev=3Da193f6496760d69afcd39eab4ae63bf32ec8b5e1 \
+    git://github.com/Igalia/video_generator.git;protocol=3Dhttps;nobranch=
=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/video_generator/src=
;rev=3Dfc9c40136a8ca36706f138b9e3d67a0cbac25767 \
 "
diff --git a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.5.2.bb b/met=
a-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.1.bb
similarity index 54%
rename from meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.5.2.bb
rename to meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.1.bb
index 0dd78620fb..63827ac6a1 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.5.2.bb
+++ b/meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts_1.4.7.1.bb
@@ -2,10 +2,14 @@ DESCRIPTION =3D "Vulkan CTS"
=20
 require khronos-cts.inc
=20
-SRCREV_vk-gl-cts =3D "a02761593aedeb1d3941ddd344ca35d7a2f9de46"
+SRCREV_vk-gl-cts =3D "0d18b347943e5e843529a05c95220e27fe30c538"
=20
 require vulkan-cts-sources.inc
=20
+# shaderc for Vulkan-Video-Samples' FetchContent (FindShaderc.cmake SHADER=
C_VERSION, not in fetch_sources.py)
+SRC_URI +=3D "git://github.com/google/shaderc.git;protocol=3Dhttps;nobranc=
h=3D1;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/external/shaderc/src;rev=3D=
301b4ede53d59b68bf55f95bb26412d9233c8187"
+EXTRA_OECMAKE +=3D "-DFETCHCONTENT_SOURCE_DIR_SHADERC=3D${S}/external/shad=
erc/src"
+
 # Workaround an optimization bug that breaks createMeshShaderMiscTestsEXT
 OECMAKE_CXX_FLAGS:remove:toolchain-gcc =3D "-O2"
=20
@@ -14,7 +18,8 @@ inherit features_check
=20
 DEPENDS +=3D " vulkan-loader"
=20
-EXTRA_OECMAKE +=3D "-DSELECTED_BUILD_TARGETS=3D"deqp-vk deqp-vksc""
+# deqp-vksc (Vulkan SC) needs VulkanSC-pcutil, whose update_deps.py fetche=
s at build time
+EXTRA_OECMAKE +=3D "-DSELECTED_BUILD_TARGETS=3Ddeqp-vk"
=20
 do_install() {
 	install -d ${D}/${CTSDIR}/mustpass

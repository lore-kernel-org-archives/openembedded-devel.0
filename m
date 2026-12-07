Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7023.1796682710363510208
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 14:31:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=Ao3jOBdl;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 13B9D205BBA;
	Mon, 07 Dec 2026 23:31:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796682704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CWie0k7Wp9Hw/7emD1F488nYy/lcgcqHwIqxFCx+3bA=;
	b=Ao3jOBdlGoxypTd23DveM1xtgI6GKn2bdsDs42NYcTKjUwhfTSeAQ+RE2wKuLQeyR4/KeD
	/NAitYVaWr9dKv84i6dNtQOek8EdjuZpE17kUcxZDgPEEk4iZCyUMkSJ/3/TUYyyH6uLKN
	m4/ul2hxegtezdRnzFCV8TiQtBHmmYAaA0Zgc15V/oagWb9LOLUaVYynCdxGc6ZU6sNzqF
	ivAICa5wciE5gpBJIVzvRP5S4weo4TvxMi0JwfQp9gs0e23++LS9eVmZoLuNc12agCEmGw
	ps4QY8Qav90kRrn5kuq4vpleZAdsuWMyvoBx4+YwAtoUDoeAeqjesOidU7yyeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796682704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CWie0k7Wp9Hw/7emD1F488nYy/lcgcqHwIqxFCx+3bA=;
	b=LZ1qfLngHvY2a2spd8Uzw3msRV9qAqrhPMnT7q6In+mMxbSHtSUpEBtwcGkNNTfXgQZWCW
	qzUz83IL6CMvjtHVD2apUSh7y/wYrWI77WNTvJszl/Gy8b6fr0AtFnSDUOpM1s8ljyrDP+
	2DnV8dOF+THIPXh8UDeSd+nX4xZCtdk4X+v0pJ6jK0JZkfZJjSvfE5yK5Lw6Px+/AOKOwr
	OSZEs5pCs3Hs659y//Yu6927rkQV0uQfq2yaT290uka7cT6oqHRKEIMiOUfAcGX2ejjhkU
	UQyhO/Ix4QRPqdF7hIlFi61lrMDDv2T6JPYK99adT/AxDdfxeAJ29FoQwdfbXQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796682704; a=rsa-sha256;
	cv=none;
	b=aUMCjqWJkJCbF8qZ/9AI977KK7BD0PkIm7dKIHf8fj1z3nshBZNzZZReJ5Q/xj9xuR1blF
	Od8tiaqFcMJK9NBEKAJLcY1vtXsvpyLb3KZlX+QjQTzkR5MwB+E8NJpOlovB+nF2humj4L
	GoLYo600HTDXFvJcUqS4bJFAy+fKANTy9443VIR/ldGqG6ITx48uhjJZfWFuCxPzyq2riz
	HRqdki3AdFUNxbmkMeAqXkjtF7iVyfy/p7Vlm74tRNsMNVSDFUltt/YdjdRGuP3I7GEQwR
	kk5sk4j+dqky+o3kYhUQrcK1+xM+hyl22dMjbinJhaUv2GfLKC2t9+5TEkM9DQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 01657640232;
	Mon, 07 Dec 2026 23:31:43 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Mon, 07 Dec 2026 23:31:36 +0100
Subject: [PATCH] fitimage.bbclass: allow configuration nodes without FDT
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mfe-fitimage-qemu-support-v1-1-f55be6f20372@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIAMczF2sC/x2Myw5AMBAAf0X2bBNd8YhfEYfSLXso1SIS8e8ax
 8lk5oHIQThClz0Q+JIo25pA5RlMi15nRjGJgQqqFRUNOsto5RCnk9vZnRhP77dwoKlUaUirhto
 RUu8DW7n/dz+87wdIqZ3wawAAAA==
X-Change-ID: 20261207-mfe-fitimage-qemu-support-d513d2a1728b
To: raj.khem@gmail.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:32:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134205

Some targets, e.g. QEMU virt machines, get their devicetree from the
firmware or emulator, so the FIT image must not carry one. Up to now the
class failed with an empty 'configurations' node in that case. Instead,
emit a single '${FITIMAGE_CONFIG_PREFIX}1' configuration node without the
'fdt' property if neither 'fdt', 'fdto' nor 'fdtapply' images are given.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
Hi,

with this patch it's possible to construct fit images able to boot a
Qemu virt machine via FIT. This is useful to test the bootloader FIT
parsing and of course to keep the virt machine as close as possible to
the real hardware.

Regards,
  Marco
---
 meta-oe/classes/fitimage.bbclass | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/meta-oe/classes/fitimage.bbclass b/meta-oe/classes/fitimage.bbclass
index 99b74939aae9dd15ee1dca3d51a67737478fd887..703ae4d6d55c372b2ffcf0720fc6f65f09b6dc6f 100644
--- a/meta-oe/classes/fitimage.bbclass
+++ b/meta-oe/classes/fitimage.bbclass
@@ -42,6 +42,11 @@
 #
 # Valid options for the [type] varflag are: "kernel", "fdt", "fdto", "fdtapply", "ramdisk", "bootscript".
 #
+# If no "fdt", "fdto" or "fdtapply" image is given, a single configuration
+# node "${FITIMAGE_CONFIG_PREFIX}1" without a "fdt" property is generated.
+# This is useful e.g. for QEMU virt machines, where the devicetree is provided
+# by QEMU itself.
+#
 # To enable signing, set
 #
 #    FITIMAGE_SIGN = "1"
@@ -299,8 +304,10 @@ def fitimage_emit_section_config(d, fd, dtb, kernelcount, ramdiskcount, setupcou
     cmdline = d.getVar("FITIMAGE_CMDLINE")
     conf_default = None
     conf_prefix = d.getVar('FITIMAGE_CONFIG_PREFIX') or ""
+    # Configurations without FDT are named after their index
+    conf_node = f'{conf_prefix}{dtb or dtbcount}'
 
-    bb.note(f"Adding {conf_prefix}{dtb} section to ITS file")
+    bb.note(f"Adding {conf_node} section to ITS file")
 
     conf_desc="Linux kernel"
     if dtb:
@@ -314,15 +321,16 @@ def fitimage_emit_section_config(d, fd, dtb, kernelcount, ramdiskcount, setupcou
     if cmdline:
          conf_desc += ", command line"
     if dtbcount == 1:
-        conf_default = d.getVar('FITIMAGE_DEFAULT_CONFIG') or f'{conf_prefix}{dtb}'
+        conf_default = d.getVar('FITIMAGE_DEFAULT_CONFIG') or conf_node
 
     if conf_default:
         fd.write(f'\t\tdefault = "{conf_default}";\n')
-    fd.write(f'\t\t{conf_prefix}{dtb} {{\n')
+    fd.write(f'\t\t{conf_node} {{\n')
     fd.write(f'\t\t\tdescription = "{dtbcount} {conf_desc}";\n')
     if kernelcount:
         fd.write('\t\t\tkernel = "kernel-1";\n')
-    fd.write(f'\t\t\tfdt = "fdt-{dtb}";\n')
+    if dtb:
+        fd.write(f'\t\t\tfdt = "fdt-{dtb}";\n')
     if ramdiskcount:
         fd.write(f'\t\t\tramdisk = "ramdisk-{ramdiskcount}";\n')
     if bootscriptid:
@@ -506,12 +514,14 @@ python write_manifest() {
             dtb_path, dtb_file = os.path.split(dtb)
             fitimage_emit_section_config_fdto(d, fd, dtb_file, compatible)
             confcount += 1
+        if confcount == 0:
+            # No devicetree given, e.g. because it is provided by the
+            # firmware or emulator (QEMU virt), so emit a FDT-less config
+            bb.note("No 'fdt' or 'fdto' image given, adding configuration without FDT")
+            fitimage_emit_section_config(d, fd, None, kernelcount, ramdiskcount, setupcount, bootscriptid, None, dtbcount)
 
         fitimage_emit_section_end(d, fd)
 
-        if confcount == 0:
-            bb.fatal("Empty 'configurations' node generated! At least one 'fdt' or 'fdto' type is required.")
-
         fitimage_emit_fit_footer(d, fd)
 }
 

---
base-commit: 5b384f451619c842d8028debc4e1fad432bfa746
change-id: 20261207-mfe-fitimage-qemu-support-d513d2a1728b

Best regards,
-- 
Marco Felsch <m.felsch@pengutronix.de>


Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16033.1796888954580220935
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 23:49:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=h4BdvAZW;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A2DE60CC4;
	Thu, 10 Dec 2026 07:49:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796888953;
	b=wy+nHSfrfwAMs4e40xpul7u8ZsKp6I82jIwai9pSjoySUfeFZqT0qlJMkLpzkRel0w77
	 8XVBudNZZDIwm1nLrmS360hewigOkQrSEJj2cwN+df4zyWIaL/eIa5g58aATy9cLuWynR
	 ebF3X8jlIFE2bDQmlFlkUujAH1K6EbKXbIlG7uqLLkLSPPONxgOQ0L4vrwkxcey8Zs6RQ
	 Tab3JKNV+jQizKyK4j/ybwkIUQGlctK/PeXsVEgzcR7wMf9PrednJj1nAqAZa6QMES64v
	 ULRtQ825vBaJGWYLOwfUU5TP/BhnGSUCQFC1RIeJ1yJuz5y21/w7wHrZbd61LqbJqpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888953;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5oV8svvQsMhMB3lH1shSAvK5gyMZCZsd5YlHoQHK3yA=;
	b=noegqhFKFJIiXEHy9Fk8bu5E+K+8g3kkC04vh9PFGzeTRBc1sjmiIWXedJeRUIJiqM4+
	 W/j3fAQtnyd4WcwideHHd8RXtLTRyH+2kkBXa/EcHYFIZHg42OBcpWFixED+9ytEd0yEC
	 HOGg94tzYxP2tCfJfZ75rJu6LDsYf7mAzN/kKz0JvRvTzoqCenRbI1Vuxg2dDykXpFgJk
	 lXsTyXVF/QO7k28nilLSsFCWRO48e3aByS4Nvl4XOv2X0IKkdHtwrvwxga2LeseAwGA5b
	 iEmy97Bgzh8SxBsrmB/UbMSEAJZWb9rdQ+bMVDkLHK/tqG+dFhsj7qC/wZQMwCHysyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53DD01F0092B;
	Thu, 10 Dec 2026 07:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888953;
	bh=5oV8svvQsMhMB3lH1shSAvK5gyMZCZsd5YlHoQHK3yA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=h4BdvAZW+MYC5YkY5oGOhnMgyYmVOeDaKuNJp7yEcPckf17taOzY5YDPbeT0WtH+6
	 CDf/cJeKpyBT/0YJygV6KjPlwXDFXNq61tSSTNduqadlSCA+/74hS49oxe8gpnWZdL
	 yBeD2tXewz9mmeHuDYXam2N9bihX8eR/MAdVKbmAW4BX8h9J0FH6ycz1EPwRnH/Ial
	 3GZBpfXF5fcZ2sQXXi5esNwLhbub1qQ71G4g42r7DpLd6JnvLTjr32tzoTYDZJpBu7
	 fEmBKRHimK1q4SD275LMXfSWMsr4uAR1K0sejxKkAqcKQqEN1x1rJI5sEIAir3kVEs
	 LIGKCOrVJcU3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A590551E74;
	Thu, 10 Dec 2026 07:49:11 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [meta-oe][PATCH 0/3] recipes: use https instead of git:// and
 http:// in SRC_URI
Date: Thu, 10 Dec 2026 07:49:01 +0000
Message-Id: <20261210-srcuri_changes-v1-0-3cb1fb2c740d@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAG5ZGmsC/yXMWwqEMAyF4a1Ini3YOgjOVkQktlEjeCFREcS92
 xkfPw7nv0BJmBS+yQVCBysvc4RNE/ADzj0ZDtHgMldYl5VGxe/CzTuqCTla/OTY2uAgnlahjs9
 /sKpf696O5LdfpZpoQ7NQDff9AE1hTqJ7AAAA
X-Change-ID: 20261209-srcuri_changes-d3a1a43ab1d2
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796888950; l=10970;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=GF2BcUza3B6bIRIRbgKCMLl1/m8LZN6iZfM9MRbv96s=;
 b=2FPVojVcHOvFBrrrhq9Gz4e38omjcPqOPIjFFNc8wRABmBWrcO5Ej3tFF7cSHbkTisPl17U+k
 xHHMswExAq/DQggJsK4CUEOFmst5Od/YjHkJhWA3JN0C+eH02n6P5HX
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 07:49:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134295

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Fetch from https instead where the
upstream host serves it. Each recipe was verified with 'bitbake -c
fetch' from an empty DL_DIR. Recipes whose hosts do not serve https
are left unchanged.

The git:// protocol is unauthenticated and often times out or is
blocked. Fetch from https instead, using protocol=https. Each recipe
was verified with 'bitbake -c fetch' from an empty DL_DIR.

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Daniel Turull (3):
      recipes: use https for SRC_URI
      fio,libc-bench: use https for SRC_URI
      asyncmqtt: drop duplicate protocol from SRC_URI

 .../meta-oe-python/recipes-connectivity/lirc/lirc_0.10.2.bb         | 2 +-
 meta-oe/recipes-benchmark/bonnie/bonnie++_1.04.bb                   | 2 +-
 meta-oe/recipes-benchmark/bonnie/bonnie++_2.00a.bb                  | 2 +-
 meta-oe/recipes-benchmark/dbench/dbench_4.0.bb                      | 2 +-
 meta-oe/recipes-benchmark/dhrystone/dhrystone_2.1.bb                | 2 +-
 meta-oe/recipes-benchmark/fio/fio_3.43.bb                           | 2 +-
 meta-oe/recipes-benchmark/iozone3/iozone3_510.bb                    | 2 +-
 meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb              | 2 +-
 meta-oe/recipes-benchmark/linpack/linpack_1.0.bb                    | 2 +-
 meta-oe/recipes-benchmark/memtester/memtester_4.7.1.bb              | 2 +-
 meta-oe/recipes-benchmark/whetstone/whetstone_1.2.bb                | 2 +-
 meta-oe/recipes-connectivity/asyncmqtt/asyncmqtt_10.3.1.bb          | 2 +-
 meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb              | 2 +-
 meta-oe/recipes-connectivity/ifplugd/ifplugd_0.28.bb                | 2 +-
 meta-oe/recipes-connectivity/krb5/krb5_1.22.3.bb                    | 2 +-
 meta-oe/recipes-connectivity/libev/libev_4.33.bb                    | 2 +-
 meta-oe/recipes-connectivity/obexftp/obexftp_0.24.2.bb              | 2 +-
 meta-oe/recipes-connectivity/rfkill/rfkill_1.0.bb                   | 2 +-
 meta-oe/recipes-connectivity/smstools3/smstools3_3.1.21.bb          | 2 +-
 meta-oe/recipes-connectivity/telepathy/telepathy-glib_0.24.2.bb     | 2 +-
 meta-oe/recipes-connectivity/zeromq/zeromq_4.3.5.bb                 | 2 +-
 meta-oe/recipes-core/plymouth/plymouth_26.134.222.bb                | 2 +-
 meta-oe/recipes-crypto/fsverity-utils/fsverity-utils_1.7.bb         | 2 +-
 meta-oe/recipes-devtools/cgdb/cgdb_0.8.0.bb                         | 2 +-
 meta-oe/recipes-devtools/cpuid/cpuid_20260503.bb                    | 2 +-
 meta-oe/recipes-devtools/cscope/cscope_15.9.bb                      | 2 +-
 meta-oe/recipes-devtools/dmalloc/dmalloc_5.6.5.bb                   | 2 +-
 .../gst-editing-services/gst-editing-services_1.28.9.bb             | 2 +-
 meta-oe/recipes-devtools/icon-slicer/icon-slicer_0.3.bb             | 2 +-
 meta-oe/recipes-devtools/lapack/lapack_3.12.1.bb                    | 2 +-
 meta-oe/recipes-devtools/libabigail/libabigail_3.0.bb               | 2 +-
 meta-oe/recipes-devtools/luajit/luajit_git.bb                       | 2 +-
 meta-oe/recipes-devtools/memstat/memstat_1.0.bb                     | 2 +-
 meta-oe/recipes-devtools/memtool/memtool_2018.03.0.bb               | 2 +-
 meta-oe/recipes-devtools/mpich/mpich_5.0.2.bb                       | 2 +-
 meta-oe/recipes-devtools/openocd/openocd_git.bb                     | 6 +++---
 meta-oe/recipes-devtools/pahole/pahole_1.32.bb                      | 2 +-
 meta-oe/recipes-devtools/perl/libconfig-general-perl_2.69.bb        | 2 +-
 meta-oe/recipes-devtools/xerces-c/xerces-c_3.3.0.bb                 | 2 +-
 meta-oe/recipes-extended/liblogging/liblogging_1.0.8.bb             | 2 +-
 meta-oe/recipes-extended/libserialport/libserialport_0.1.2.bb       | 2 +-
 meta-oe/recipes-extended/pam/pam-ssh-agent-auth_0.10.3.bb           | 2 +-
 meta-oe/recipes-extended/rarpd/rarpd_ss981107.bb                    | 2 +-
 meta-oe/recipes-extended/redis/redis_8.12.2.bb                      | 2 +-
 meta-oe/recipes-extended/sblim-sfc-common/sblim-sfc-common_1.0.1.bb | 2 +-
 meta-oe/recipes-extended/sblim-sfcb/sblim-sfcb_1.4.9.bb             | 2 +-
 meta-oe/recipes-extended/scsirastools/scsirastools_1.6.6.bb         | 2 +-
 meta-oe/recipes-extended/sgpio/sgpio_1.2.1.bb                       | 2 +-
 meta-oe/recipes-extended/sigrok/libsigrok_0.5.2.bb                  | 2 +-
 meta-oe/recipes-extended/sigrok/libsigrokdecode_0.5.3.bb            | 2 +-
 meta-oe/recipes-extended/sigrok/sigrok-cli_0.7.2.bb                 | 2 +-
 meta-oe/recipes-extended/tipcutils/tipcutils_3.0.7.bb               | 2 +-
 meta-oe/recipes-extended/tiptop/tiptop_2.3.2.bb                     | 2 +-
 meta-oe/recipes-graphics/directfb/directfb-examples_1.7.0.bb        | 2 +-
 meta-oe/recipes-graphics/directfb/directfb.inc                      | 2 +-
 meta-oe/recipes-graphics/gtkperf/gtkperf_0.40.bb                    | 2 +-
 meta-oe/recipes-graphics/gtkwave/gtkwave_3.3.128.bb                 | 2 +-
 meta-oe/recipes-graphics/libforms/libforms_1.2.5pre1.bb             | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl-gfx_2.0.27.bb                | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl-image_1.2.12.bb              | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl-mixer_1.2.12.bb              | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl-ttf_2.0.11.bb                | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl2-image_2.8.12.bb             | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl2-mixer_2.8.2.bb              | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl2-ttf_2.24.0.bb               | 2 +-
 meta-oe/recipes-graphics/libsdl/libsdl_1.2.15.bb                    | 2 +-
 meta-oe/recipes-graphics/libsdl3/libsdl2-compat_2.32.70.bb          | 2 +-
 meta-oe/recipes-graphics/libsdl3/libsdl3-ttf_3.2.2.bb               | 2 +-
 meta-oe/recipes-graphics/libsdl3/libsdl3_3.4.22.bb                  | 2 +-
 meta-oe/recipes-graphics/numlockx/numlockx_1.2.bb                   | 2 +-
 meta-oe/recipes-graphics/openbox/obconf_git.bb                      | 2 +-
 meta-oe/recipes-graphics/openbox/openbox_3.6.1.bb                   | 2 +-
 meta-oe/recipes-graphics/suckless/st_0.9.3.bb                       | 2 +-
 meta-oe/recipes-graphics/surf/surf_2.1.bb                           | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-abyssinica_2.300.bb          | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-inconsolata_20100526.bb      | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-pt-sans_1.1.bb               | 2 +-
 meta-oe/recipes-graphics/ttf-fonts/ttf-tlwg_0.7.4.bb                | 4 ++--
 meta-oe/recipes-graphics/xbindkeys/xbindkeys_1.8.7.bb               | 2 +-
 meta-oe/recipes-graphics/xcursorgen/xcursorgen_1.0.9.bb             | 2 +-
 meta-oe/recipes-graphics/xorg-app/xterm_414.bb                      | 2 +-
 meta-oe/recipes-graphics/xorg-lib/libxpresent_1.0.2.bb              | 2 +-
 meta-oe/recipes-kernel/agent-proxy/agent-proxy_1.97.bb              | 2 +-
 meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb                 | 2 +-
 meta-oe/recipes-navigation/libspatialite/libspatialite_5.1.0.bb     | 2 +-
 meta-oe/recipes-security/nmap/nmap_7.993.bb                         | 2 +-
 meta-oe/recipes-support/atop/atop_2.13.0.bb                         | 2 +-
 meta-oe/recipes-support/augeas/augeas_1.12.0.bb                     | 2 +-
 meta-oe/recipes-support/ckermit/ckermit_302.bb                      | 2 +-
 meta-oe/recipes-support/daemontools/daemontools_0.76.bb             | 2 +-
 meta-oe/recipes-support/dfu-util/dfu-util_0.11.bb                   | 2 +-
 meta-oe/recipes-support/dhex/dhex_0.69.bb                           | 2 +-
 meta-oe/recipes-support/espeak/espeak_1.48.04.bb                    | 2 +-
 meta-oe/recipes-support/fftw/fftw_3.3.11.bb                         | 2 +-
 meta-oe/recipes-support/gradm/gradm_3.1-202111052217.bb             | 2 +-
 meta-oe/recipes-support/libestr/libestr_0.1.11.bb                   | 2 +-
 meta-oe/recipes-support/libftdi/libftdi_1.5.bb                      | 2 +-
 meta-oe/recipes-support/libjs/libjs-jquery_3.3.1.bb                 | 2 +-
 meta-oe/recipes-support/libjs/libjs-sizzle_1.10.18.bb               | 2 +-
 meta-oe/recipes-support/libnice/libnice_0.1.24.bb                   | 2 +-
 meta-oe/recipes-support/liboop/liboop_1.0.1.bb                      | 2 +-
 meta-oe/recipes-support/libutempter/libutempter_1.2.3-alt1.bb       | 2 +-
 meta-oe/recipes-support/links/links.inc                             | 2 +-
 meta-oe/recipes-support/lockdev/lockdev_1.0.3.bb                    | 2 +-
 meta-oe/recipes-support/log4cpp/log4cpp_1.1.6.bb                    | 2 +-
 meta-oe/recipes-support/lvm2/lvm2.inc                               | 2 +-
 meta-oe/recipes-support/mbuffer/mbuffer_20261024.bb                 | 2 +-
 meta-oe/recipes-support/mcelog/mce-inject_git.bb                    | 2 +-
 meta-oe/recipes-support/mcelog/mce-test_git.bb                      | 2 +-
 meta-oe/recipes-support/mcelog/mcelog_213.bb                        | 2 +-
 meta-oe/recipes-support/mscgen/mscgen_0.20.bb                       | 2 +-
 meta-oe/recipes-support/nspr/nspr_4.41.bb                           | 2 +-
 meta-oe/recipes-support/openldap/openldap_2.7.2.bb                  | 2 +-
 meta-oe/recipes-support/pidgin/libotr_4.1.1.bb                      | 2 +-
 meta-oe/recipes-support/pngcheck/pngcheck_3.0.3.bb                  | 2 +-
 meta-oe/recipes-support/poppler/poppler-data_0.4.12.bb              | 2 +-
 meta-oe/recipes-support/poppler/poppler_26.12.0.bb                  | 2 +-
 meta-oe/recipes-support/raptor2/raptor2_2.0.16.bb                   | 2 +-
 meta-oe/recipes-support/reboot-mode/reboot-mode_git.bb              | 2 +-
 meta-oe/recipes-support/ssiapi/ssiapi_1.3.0.bb                      | 2 +-
 .../recipes-support/usb-modeswitch/usb-modeswitch-data_20261111.bb  | 2 +-
 meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb      | 2 +-
 meta-oe/recipes-support/utouch/utouch-evemu_git.bb                  | 2 +-
 meta-oe/recipes-support/utouch/utouch-frame_git.bb                  | 2 +-
 meta-oe/recipes-support/utouch/utouch-mtview_git.bb                 | 2 +-
 meta-oe/recipes-support/vboxguestdrivers/vboxguestdrivers_7.2.22.bb | 2 +-
 meta-oe/recipes-support/xdg-user-dirs/xdg-user-dirs_0.20.bb         | 2 +-
 meta-oe/recipes-test/cppunit/cppunit_1.15.1.bb                      | 2 +-
 meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb                         | 2 +-
 meta-oe/recipes-test/testfloat/testfloat_3e.bb                      | 4 ++--
 130 files changed, 134 insertions(+), 134 deletions(-)
---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-srcuri_changes-d3a1a43ab1d2

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>



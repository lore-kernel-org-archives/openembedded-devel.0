Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17284.1796895316722666731
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:35:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=T5V4iFxr;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE791624A4;
	Thu, 10 Dec 2026 09:35:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796895315;
	b=GLvQRrj7svSWy62+S52Uzxpt5XY64ozMe+87wpG2rEyIjvO6AwxjErFEtpbNesgr1uJr
	 qmYQxnmAOwbFRo+jJIISp57gHhbrFaGzku927JPt2BLZHKcLL7Y0wOoeqspsqRXFYnkMb
	 R/iLVLb9/XZBynDtUvRpsId5S6bkUIrUZ8u8LbHacxtFtb0q8HmK0gU6I9O4BUsfQnhOL
	 i+mlftmaAQ1HT/U8/ANvn3Wk+h/TP4ZXOHF222Mf2qdqoJQB6q3qV49ssz70bEqX5+FaX
	 djCSv7BH9ttYEDEfRbFTAjNC7WU+LaxTlLtiQcWd+TGoqpWbTDcIu3f1EBAlNJqMumQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895315;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fepjJDRvsyldVJPNPMS/f6lT/0PCB3m3RZJ84csdjwM=;
	b=ZRi72IzHXSf9olfN5QRRi7g8Ugc0Y1EINFPTp608Z8zS+moeE68nHm7yh+wg1Ph61y8s
	 PZzwXzokHaQWjPqj+6p5fqbJxDGokxmS3HUZurAgmY9jxhO9ITEYap5bhqBBLGiGMtIDG
	 MKXT9Zf2rt/OfvearytR3bCXwdPza9DwdLB3C+ibTGcKLbzLplqa3c4c36ZZqknPbIpx+
	 lHNhxqhu4HXWvOLL1HlgH3Mq6lLT0Zx7wXXtuZylCo7k44nrNstAdoSLQ22Shxw8Vosf9
	 ssiZOy0OwClH76TyLIOa+gxLFuir7q9T7HQzWyZ6Tb7j3SfiOXbfYwbymXzVlQm1lyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB8C01F0092B;
	Thu, 10 Dec 2026 09:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895315;
	bh=fepjJDRvsyldVJPNPMS/f6lT/0PCB3m3RZJ84csdjwM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T5V4iFxrnQtMZqqHpepYTMNUkgA6F/dDvJVurapeA3bUjm8xVzLJE2qiHKqHoZK9p
	 Nv7Ew5CAVVAZkTqS84A3KfvRaN9YEEaNVsM1PXqaWC4uSZOYETa7yatg4DkHfLz5Ne
	 xiVOe8/G7IAil+tWuJTtffxRljh/Z92vN97HYA9+Ql+O6v4De6VdWn37zHPflKAtTF
	 /PREYNisDp1rKpJkS19PpYp1JZf4B7chU1SMN7HFQnQzFwdfl6dLltAYgv1o1Gdw7P
	 hDiLdZDPlM2VwY5UK5SHTd3ysNWrmnh2h5IcTtRmGaF95y9tZMs/2vydvVxkIiPRRK
	 Ef8RDUq9bcxUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15EF351EE7;
	Thu, 10 Dec 2026 09:35:14 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [meta-networking][PATCH 0/2] recipes: use https instead of git://
 and http:// in SRC_URI
Date: Thu, 10 Dec 2026 09:35:03 +0000
Message-Id: <20261210-https_meta-networking-v1-0-6c4dfb7129b9@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEdyGmsC/13MywrCMBBG4VcpszaQBKmNr1KK9PLbjmJaMuMFS
 t/dqDuX3+KclQSJIXQsVkp4sPAcM9yuoH5q4wjDQzZ560vnbTCT6iKnG7Q1Efqc05XjaMo9qiq
 Eg3XdQLldEs78+n7r5me5dxf0+pnVf3lD2/YGty88cYoAAAA=
X-Change-ID: 20261209-https_meta-networking-64e8899701bd
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895313; l=3467;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=FNLFJJDxL2sWdWfMMwzWDzpGrY0Nmuh2yRoku0CknBY=;
 b=hvGyMz7bb1bn9j0FeQHFXJ0JlzxdIlEYmhGDVBQnNUWqxHGThn+Gn/mEMaSY4pUnSQkQ5DyuR
 yT8R+s7cY4GDOW/6g2TmaSAuCVe+PDV+bhrW7x6y20z6920k6imFCAM
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:35:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134304

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Fetch from https instead where the
upstream host serves it. Each recipe was verified with 'bitbake -c
fetch' from an empty DL_DIR. Recipes whose hosts do not serve https
are left unchanged.

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Daniel Turull (2):
      recipes: use https for SRC_URI
      openconnect: use https for SRC_URI

 meta-networking/recipes-connectivity/lftp/lftp_4.9.3.bb               | 2 +-
 meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.4.bb     | 2 +-
 meta-networking/recipes-connectivity/openconnect/openconnect_9.21.bb  | 2 +-
 meta-networking/recipes-connectivity/samba/samba_4.25.2.bb            | 2 +-
 meta-networking/recipes-daemons/keepalived/keepalived_2.4.3.bb        | 2 +-
 meta-networking/recipes-daemons/ptpd/ptpd_2.3.1.bb                    | 2 +-
 meta-networking/recipes-daemons/pure-ftpd/pure-ftpd_1.0.54.bb         | 2 +-
 .../recipes-filter/conntrack-tools/conntrack-tools_1.4.9.bb           | 2 +-
 meta-networking/recipes-filter/ebtables/ebtables_2.0.11.bb            | 2 +-
 .../recipes-filter/libnetfilter/libnetfilter-acct_1.0.3.bb            | 2 +-
 meta-networking/recipes-filter/nftables/nftables_1.1.7.bb             | 2 +-
 meta-networking/recipes-protocols/nopoll/nopoll_0.4.9.b462.bb         | 2 +-
 .../recipes-protocols/radiusclient-ng/radiusclient-ng_0.5.6.bb        | 2 +-
 meta-networking/recipes-protocols/tsocks/tsocks_1.8beta5.bb           | 2 +-
 meta-networking/recipes-protocols/zeroconf/zeroconf_0.9.bb            | 2 +-
 meta-networking/recipes-support/aoetools/aoetools_36.bb               | 2 +-
 meta-networking/recipes-support/arptables/arptables_git.bb            | 2 +-
 meta-networking/recipes-support/bridge-utils/bridge-utils_1.7.1.bb    | 2 +-
 meta-networking/recipes-support/cifs/cifs-utils_7.9.bb                | 2 +-
 meta-networking/recipes-support/cim-schema/cim-schema-docs_2.56.0.bb  | 2 +-
 meta-networking/recipes-support/cim-schema/cim-schema-exper_2.56.0.bb | 2 +-
 meta-networking/recipes-support/cim-schema/cim-schema-final_2.56.0.bb | 2 +-
 meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb               | 2 +-
 meta-networking/recipes-support/fwknop/fwknop_2.6.11.bb               | 2 +-
 meta-networking/recipes-support/ifmetric/ifmetric_0.3.bb              | 2 +-
 meta-networking/recipes-support/iftop/iftop_1.0pre4.bb                | 2 +-
 meta-networking/recipes-support/memcached/memcached_1.6.46.bb         | 2 +-
 meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb                | 2 +-
 meta-networking/recipes-support/netcat/netcat-openbsd_1.238.bb        | 4 ++--
 meta-networking/recipes-support/nis/yp-tools_2.14.bb                  | 2 +-
 meta-networking/recipes-support/ntp/ntp_4.2.8p18.bb                   | 2 +-
 meta-networking/recipes-support/ruli/ruli_0.36.bb                     | 2 +-
 meta-networking/recipes-support/tcpdump/tcpdump_4.99.7.bb             | 2 +-
 meta-networking/recipes-support/tcpdump/tcpslice_1.9.bb               | 2 +-
 meta-networking/recipes-support/udpcast/udpcast_20250223.bb           | 2 +-
 35 files changed, 36 insertions(+), 36 deletions(-)
---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-networking-64e8899701bd

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>



Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88505.1797289544205897354
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=FH3Qqhg2;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso75865f8f.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289542; x=1797894342; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjQUcawgybpTqz07JjF+niytY5phW0DWdQqvp58aejc=;
        b=FH3Qqhg2g7xNS3/S0v3krpBFcc5QjTq+K5VQ/ZKSbtsR7N/k0WfetxYPfwgQb1tl8j
         3w1k8RiHtFo7Hw4ASMvHTSoFjm2yo7her/V4EKkL0ewk49Fhy56Lr/sXDVsMtBn5hqIE
         ylnWqQYiD4gaaBqMxsZ/WnA4725JyZalxn5rs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289542; x=1797894342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UjQUcawgybpTqz07JjF+niytY5phW0DWdQqvp58aejc=;
        b=b04HP9C3C93QbQ+hI7Bgzx+RCFPjZyq4w+OPTbfnvBygUbckl71txiux1qOcwM2caw
         pGZX+dhlzdY+rT1C2LpZn4giuBQseFFvwUGKP1nDTIKVAIjM8xHVl7KJ5Kz7qcDnVcz4
         ex/yaOO+zuPF+pMuoNlTYoj1j/jqo5ZGsluPClyRp3S5wkL4+3O8Ya4jfl6S2lDBfyJD
         6BszpW82UgjlVhGGT2tSWaLckD/jpLlGCXTgnhgnrJ4DbM2Khnjbv9Yi2apMZQHzekkR
         PKMVU/mocVhl2NiW3b7ynMWMTWESqiKhUzjXDujLCWFH/GyfzDCaBJ7EjZ1i8x+RJoaG
         kIkA==
X-Gm-Message-State: AB4q+uHKQOasbtlj3Mc/TgW6vuBxjHuQJo21w4Z2RvnbHrQ44rSeczbD
	3V3EuSF/69xvUz5k5Hb9s7nojSvjFRd6vFNwFJCZkDxEqq+4yV4gFEneY78AuxqLen9Z0yoOSVY
	kBS83JeI=
X-Gm-Gg: AZFdTZcuTHjOrkkuLQEcSMKm/8HBgmKexJqDk8/0yYNYpuHe2UlBRCUidYrWf04HGCe
	ecZeyRsM1+aUUlHq+jt9mAaEMl1dc6SwU7ry/yOHFgooD8MbTXcbdWfgs46hEjsUFGClPwkFbf/
	g5ybPdkMqQd+72pXYKABwYme/ZsybSGbQUZaDvwGtfACMtLMdM2kTTRaFUQFgmoOE/CpYdcH1G6
	WJFXJvys3r40E2E4oAs5YdFVfoOYQpqXXD/EGC1eBxCBswVsN896+a/h9jG0bUVqqBxDYBmUIL+
	ZfceNlqxtUOpdzrP30zWdYYMrlzfAZHN0Jkw+ws0A7NInTBi1SgAOQCKHnP1qydcnhV8XV/itoi
	k5Z7zQuAsoM2gQJ3MsBQoufA9QSYpGmuurCGRAv9+jumFgMn15OO1hROVJfrrauIjrdF9xN/FT2
	q1J/WKWciZ0SSp0MKDeZsRa2X3RYYTyjyBy63jQWfC1DwRdIOITBFw0XPV6adNW/gN/g0SjoJsT
	eReKDcWZDgydhkG+mbUse7h+OMqq+RIOcCHoB2K9ZwpNYpZkh/veLrmb07PQC012wgOzpMX3KC8
	22RcCYI1xHZ2JBqeQFYvxDxqbFfjysHfrfbqw2JV83frv6+4ERSJYX9ukg==
X-Received: by 2002:a05:6000:2482:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e55823f432mr12525374f8f.27.1797289542436;
        Mon, 14 Dec 2026 15:05:42 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.41
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:41 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 01/21] meta-filesystems: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:20 +0000
Message-ID: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:05:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134435
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../images/meta-filesystems-image-ptest-all.bb                | 2 +-
 .../recipes-utils/btrfsmaintenance/btrfsmaintenance_0.5.2.bb  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb b/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb
index ffbfa1a3f6..63ea4a4fca 100644
--- a/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb
+++ b/meta-filesystems/recipes-filesystems/images/meta-filesystems-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/include/ptest-packagelists-meta-filesystems.inc
 # Include the full set of ptests
 PTESTS_META_FILESYSTEMS = "${PTESTS_FAST_META_FILESYSTEMS} ${PTESTS_SLOW_META_FILESYSTEMS} ${PTESTS_PROBLEMS_META_FILESYSTEMS}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['meta-filesystems-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS_META_FILESYSTEMS').split()])}"
 
 do_build[depends] = "${@' '.join(['meta-filesystems-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_FILESYSTEMS').split()])}"
diff --git a/meta-filesystems/recipes-utils/btrfsmaintenance/btrfsmaintenance_0.5.2.bb b/meta-filesystems/recipes-utils/btrfsmaintenance/btrfsmaintenance_0.5.2.bb
index 6722b63c10..69dbdabe57 100644
--- a/meta-filesystems/recipes-utils/btrfsmaintenance/btrfsmaintenance_0.5.2.bb
+++ b/meta-filesystems/recipes-utils/btrfsmaintenance/btrfsmaintenance_0.5.2.bb
@@ -21,8 +21,8 @@ UPSTREAM_CHECK_REGEX = "${BPN}/releases/tag/v(?P<pver>\d+(?:\.\d+)*)"
 RDEPENDS:${PN} = "bash btrfs-tools"
 
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -Dm0644 ${S}/btrfsmaintenance-refresh.path \

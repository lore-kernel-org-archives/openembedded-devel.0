Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3510.1796537449134631317
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 22:10:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cDTcfQ/g;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e07f81c279so310438b3a.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 22:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537448; x=1797142248; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tR1sZheX4Z8woEqoxnL2NvMaNf790X2kMGc6m/FSCLU=;
        b=cDTcfQ/ggLN719TuuHvPLFfIme05M4rot60uoRKY1od2VFcH64PirSh73FVz4B2J97
         FBQn1IQNv/FrmoZjuMCS8eg1rNMXND6kjrUTmaJvT8/OogG5IEZJ6XJcRFMdq/f4DPQ9
         ZHBHG1oA5V2A29pFWlJ6wbte2Whd0i9aK6bkcqI2hxIYC0VQwldEg57j9nJz7L6epXJo
         H3FzeaIjHZ+AMm5GTEgXat4f23giUPNM4EBQOHFj5Lst3aOw7vATD5pvjfEHS3yrwTB9
         ms4zm1ncH0tghnfx+NQ7jUkerA42S+suySnP2AFCRvAkPXe1eyvZo/5Lm7uTnEsr492h
         Vkrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537448; x=1797142248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tR1sZheX4Z8woEqoxnL2NvMaNf790X2kMGc6m/FSCLU=;
        b=sYyWmD4M+RCLoYW2BRLWSWEt/aMc1d5DPzT1PpEiwDUKix1gHjPOhrGwhe0WKyoWTa
         o6RSNpquut8V/EQJxq/+bLHadbOfHRwJfpk7t+r2o4kmNREV494ZiFV+/PFr2OSugh36
         nZVX2OXI47cvTkee/YIXxlnbWYBl3sgWCQfnBxI7YdM8ie/EJZgStvXmUv1AmzMsyKSz
         O4jlayfdRDLACLheCTPqbYEcqGMGy5Ly8PVeIeQURIL3d9acHSxrgeVm3Z0lbbQJLFK1
         DDrI7FDSdlG2Wfi1DYuG0oXox8y725eSP+ZXMR/aAE6Q/SbI2w7pat437IuRJWy32AuB
         VDGQ==
X-Gm-Message-State: AB4q+uFi+iag41QHM/mffKPaam2ELAAQHDAwdR3S5sqKu7VdEjzNhKqb
	/qNyawZCiU0n5hbdyMxXNX/YMTEB13pE2jBNgUPWo04/U50rnOcx9gef+8K90g==
X-Gm-Gg: AZFdTZeS4Yf0YCJzXWgJMfVHZFP3pWfFFIjkzPeD0upaKyc1+pSDi2zciLMotbIfxb+
	7AHAx9BUd0U91RaT6mFRBBjeDv3I+As5Ov64U+B4ua+lujdTAuTNjEbyP0taFwrzcEY1Do0OMiD
	xZiAWKZstIFsKiEzcv6yVcTS4oTLkn+TWibzJv/SpjOVXt0qNNwhLnk833xx2o5fQ8YrmkzxzZU
	GpevpDJhftRK52mzV1fwVwGhN/zasjRyziqGwMEo7jjtc4U5vZsCpJ+e4ClqbDN3XC7oKm2Fh99
	TwPPX9hOFfI9V0pNbByGR3KvIhn2KX3JBzEdeRwMGI2XdusGzpqiXO2HVNKXRapGRPv1JgB6cwc
	F0tQz2daxTJ5pGlY5FXZTcO0zd2b1hUenpRTK4BwuJ8KcepFSIXfgqyhLG8/q5YSlzFm3Mb72Pk
	QpsPDiOg+wC68+uQxJMMk7ktJBlSzJ04KSyotnrGrPviMvcO1lx7uJ8nZIlk+YLxr+eQ0SNG0Ma
	G4EyGnSLNyU27pr39WDm8lkRhNDHJ9VbXzw64wEF60Xd/Ree7NxHr1zdWhOde2Hj/+5NQfal8YN
	NvMu6p6LXwpSvacGSJRWhI5HE3RRwve3SfPy1qTy8NFdcgqXvmagHu9EESzITebh+cfnyKMb7Nl
	sqED6kHs2
X-Received: by 2002:a17:90b:2787:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b5e065397bmr6783558a91.10.1796537448514;
        Sat, 05 Dec 2026 22:10:48 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f0101fcsm4117685b3a.1.2026.12.05.22.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:10:47 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 1/3] ptest-pgxs.bbclass: accept options written with a space
Date: Sun,  6 Dec 2026 06:10:43 +0000
Message-ID: <20261206061045.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206061045.7-1-bbnpreetsingh@gmail.com>
References: <20261206061045.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 06:10:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134141
Content-Type: text/plain; charset="utf-8"

Options such as --temp-config were only recognised as "--opt=value".
Written as "--opt value", the server config was not installed and the
tests failed with:

  could not open "./regress.conf" to read extra config: No such file or directory

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index 4c18ea84f5..173f22fff3 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -35,8 +35,16 @@ EOF
 	schedules=""
 	# REGRESS_OPTS is split on whitespace, so an option whose value
 	# contains spaces or quotes is not supported
+	prev=""
 	for o in $(echo "$vars" | sed -n 's/^REGRESS_OPTS=//p'); do
+		if [ -n "$prev" ]; then
+			o="$prev=$o"
+			prev=""
+		fi
 		case "$o" in
+		--temp-config|--temp-instance|--dbname|--inputdir|--expecteddir|--schedule)
+			prev="$o"
+			;;
 		--temp-config=*) conf=$(basename "${o#--temp-config=}") ;;
 		--temp-instance=*|--dbname=*) ;;
 		--inputdir=*) inputdir="${o#--inputdir=}"; opts="$opts $o" ;;
-- 
2.43.0


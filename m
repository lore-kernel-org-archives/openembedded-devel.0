Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10334.1797657100930766418
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p5gVYpkE;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so4054809c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657100; x=1798261900; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEfZa4LYvNC1IKz2yftXi1h0D4S+mUCNGM5Hzu9O9VQ=;
        b=p5gVYpkETOss4NNJ+mMejfW3oFARI2LJqsouD2eUYr/XcjZoeFhM8dG+tcC8L0pzyc
         iYDu4/NFGpwzC5dE2eTfb3X6MTkOGq+M7On/cz9qAPR9Rw5tW3LzDVJBDjQ2YJRnJwYh
         K95nxqqSW54d12gv/n9C6lKVCm84oAzszmQCt3EfWyoR2vrpOnA6jSLP09UG8xjAjCZJ
         C0G5eMcLThWCv3mlVnif1EibEwHDk/poikyEm6r+Vz+ppyFL5OLiDzrGzJS6refOtlM7
         Ay+Otvp7RmdiRU3KfYNTgPpe1rqTXDNvOZcvpNasCgd0Nz98/vAWzO5uSgpV5G7805r2
         fIfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657100; x=1798261900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qEfZa4LYvNC1IKz2yftXi1h0D4S+mUCNGM5Hzu9O9VQ=;
        b=o7tN7bSzkc9g7eR6RaD9BUyrVeP/pr403ISuFWBTPamQ3AOqAEFXmHncTXvu4Bbl52
         VYnC6JmOeT8De76wIf6d/kqAYXKptv/PT/9KI62ggK4PxEj0ZhhBfXgbnc58LunObAgT
         9grsYiG9uegGWgEFMsglLqwqk6osS9O9vS9Lk20fNZT9qRPkwxtcFHH9ygdWBRi68Ms+
         K2iirdzUbqYdb92tkGOeDiS1qaCOAQ9wN3VXIyf1OOxzC7Z7MaqgEjsRyIpHT85sPY2S
         dCGiumXoith6eer+ARA7+CgyXIrhwolF9l2h8p07Dq7jnyUPo92rE0fpL8ZPMoULplQE
         EBLw==
X-Gm-Message-State: AB4q+uFzhg7RTErd4SazI2ZUOQyqaoLPuIDvl841wqGsTcHxUqISRkqH
	pQ5DGy52NuAU4aafGDVQz0W3wgQWLkWzqhbvddnhn16ZsGpiwJQRLJvzJSd50hLyDpM=
X-Gm-Gg: AZFdTZfLmX/csCOF+pGmv5qL1S5PaRCosfs37NLHEE8gpEMHRZYtYb1WNwYEHWQ2T87
	ylNsmWsgD04SfwxIcC2iYWnxhQdz7md+m2zIomylosepIAP1YIu3CCCAZUF0JTKpT1DQv3suhb7
	HeGOMakpyxRPAOkxRDuIOPMiEI2nvUfacLX7m9wKz3XRftQfWaLAW4ID69kP76Ykk17gWxYsH2w
	yvq0ltPF5l5vU9z/Ouz4QR0oSx/S8/ATQQCK6yjpokH2A+t8R3L8suOVNaQcIpNsSlh3HxtXLGo
	KinkpgWjWHJLBf8yfEVp54g3FfhBZfiOfS/mQz2Ewd04zbE70VDTUgqhx2rb5+KhdWe8vuB9+Vi
	rnXQ0xSs2PfH82i24qS4DWwRHyHb7ZH3QVM/iKtqxl9jGdgL7SmTgtRLtCHtI34gKfJJT3J4Bfk
	oZh7oKF8BHcSgUviLxybGOEz4a9IX9wt21rFMsHQjws81/4foOSghwQExUa/PwL+wU9byi+n4R/
	efWKUm8J2RwFajA96s5jzuWsG6SJZWcaVnsXz5mbftUu+rm4gT484h0ezKqfJBiId0j4xSEdND7
	tvxtERlq/kx68hWO7vb/fPbQzZKxXA76q/LxRDqQZ1KIqn7iDU5Zz/G9N18czZ+PH282gdcUuYf
	LcwYJfat6Tvu4z0cbOZJHZYZVqxLNxZ/PZgE8yQ2Qm7QguN3UA8uYsuGx0ioD2BRzBusVIAspmE
	8rmcF6SeyNzGRTkvSXc2KyZ3aZBptqzhr2DZrJ8Mu/3rJlQLFfljio8LKjIWxf5UKlnvbjfoRD2
	w2wROKuYhtG8egpBEOCO7zpaUHRV0lAioy2Jc/NxuyJ7MqsMwQEMWV2aL4SMliS4Uif7oSKvdYA
	yUg+5ZE07PsmBhwYHiU9YfNGJw==
X-Received: by 2002:a05:7022:e88a:b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1c14f186b1emr1115616c88.8.1797657100251;
        Fri, 18 Dec 2026 21:11:40 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 09/12] rtorrent: Upgrade 0.16.29 -> 0.16.30
Date: Fri, 18 Dec 2026 21:11:26 -0800
Message-ID: <20261219051129.75099-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134663
Content-Type: text/plain; charset="utf-8"

Stable bug fix release for libtorrent 0.16.30:
- Protect download directories from unsafe paths.
- Keep tracker errors out of the download message while a tracker
  works; log failing inserted_new handlers.
- Session save commands fail with input_error when the session manager
  is inactive.
- Use the libtorrent download lifetime/handle and lifecycle callbacks.

Add UPSTREAM_CHECK_GITTAGREGEX for the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rtorrent/{rtorrent_0.16.29.bb => rtorrent_0.16.30.bb}     | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.29.bb => rtorrent_0.16.30.bb} (80%)

diff --git a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.29.bb b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.30.bb
similarity index 80%
rename from meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.29.bb
rename to meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.30.bb
index b6455278d2..e2a96f5952 100644
--- a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.29.bb
+++ b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.30.bb
@@ -8,7 +8,9 @@ DEPENDS = "autoconf-archive libsigc++-2.0 curl cppunit libtool libtorrent ncurse
 SRC_URI = "git://github.com/rakshasa/rtorrent;branch=master;protocol=https;tag=v${PV} \
            "
 
-SRCREV = "d6161bc56fab64dd2a6e4e0a39bf9fa2741c9227"
+SRCREV = "b0f804576fbcebeae9c90dbf69a1a8becd80aa07"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools pkgconfig
 

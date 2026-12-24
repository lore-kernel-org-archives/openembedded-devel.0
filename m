Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4833.1798097500604370590
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dTqDt8u1;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2786548eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097500; x=1798702300; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9b35Hd0eAJdAADY/mbfspN4cY9K0SLjYFCXiKqANB2k=;
        b=dTqDt8u1SLgiQDdRji6dFI+qIdG+bSw06f12JWhzypkN8o8qcMAv0fJ72KxNTSXvMS
         TpkiB4lz4L0GBxbGNr2AEs5GZKANO9Q1HTYySbA5HT474ah5d/2UT/B4qx6VnX+y8Oo6
         DYDLs2A3/i/ii3UyTVqVWQ76wlEwacYc+xt0Z26+SBPwo+Oy3p3nsDiWs7o5jjkgL1G3
         LFsc0yCPOMx3WKxikWw+ovY1MgunOUnXUloHh6LNmMCqBMW4zBo8hSBexWWV/Viz50Ks
         YO+lKYwX70/T4C03vmgHTH80fbzxt0E5/woCicGpvkL/ER1g8XAaoX5NyO2RZKV6ie5g
         eAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097500; x=1798702300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9b35Hd0eAJdAADY/mbfspN4cY9K0SLjYFCXiKqANB2k=;
        b=kXteY9Rln1A3nT/FXtE2DsjkvpuGOv3GCT9HRxeeMTlZ9CdZuRFwEpJy3NCRZLmSeb
         r8UcreGSUDnZKmVd3F7LJsSP2u87DaFdQTpcSSUtHZuBGsGu67eYZAiAgAzhXN/C6YH1
         0SwR1to27+6R+gMGzESH83qi6oRB+tSWF9I6c9d+wtERmiISPAHupQ1Onmk4gEf4SoHM
         ARdp9BcXekxaSZGTfGY3Fz415qd3hT1crW7zMyPZQlJUWiByxyMWYL2vfEOsHJb88wjW
         jZ3GC0MN0I4xp/qI9v10qnWnCktwVGS7ygDxD6jV89H4ndU4AVldbeAJX9qYMHW9vc7H
         NRZw==
X-Gm-Message-State: AB4q+uED/cUqGZwdyn2zTPi+wwTzjtXKRBJxmQdbdEBnys6vcYkq4nSA
	7jUiqWBJNOAy5Lmw1ylAwZ3ahGp2UJIY/zamx/zk6kTvNEh6OOxNathVaGhZcKGQ7G8duNQ2
X-Gm-Gg: AZFdTZdV3O7y7ges8rFVZY3J0OBy14DAAD/fqQyETx+JEM8BoO8GehvJ0I7WHqOI7a9
	pJHYFF+dHQJr+5F24CdVc+Fp4hOK7Zs2jF7ElTKnMjJ7XH2DpFpWWua32XbK+poLjF01qkrqtub
	nwl7BH+ZI/JkM4oaC5u2bP5zbFIzYFDvPGhTEVHULQu+DDbCt99UJaxCoR+XqcJFD6ob/3jp0kl
	5mZZUuMgZRs5fQN+xmGvU7gtF8OvYn7WR9gqcW/jd8N15/P/EqoOmdGOIWxVhnbVm/H2EV+vvyj
	GZJYOU8j7BoblGmbDSORGl1n1CKpVn1XFeT6oi+XPMgCXuZSXXZXwdkEuAyXs0l7E+748BY9EPp
	OfPAM+kK31Cpslzy7eUyuogD991s9OFKBzADSUOJmhZMnfcH0ZA06E4aseAHrlEZ3tTn/AZ/Yts
	IRQI3gt50RjOgGdq44Z/mMaFnoUF1ELXhJF8s1VMESFpAK8FkUGESHG4qZlLJ+vs4vbcWIpA+Vm
	djCdJoPaj5xYhYN3xDHtT61FoPUHX7ofWSJ0PDVXTFQm8vlzXd88ZATlVfoTXZQsTxEBvWP+1kr
	ksiB1kP8i4FWAqH10XLB+jo8Sh7lUQlR+RUkSqKM1BjtEKCG2ZDCHZNDA09maj0hkUevDMQAtRX
	4e22dp4U3anpK19ASrsoC7VdnkOWtcSN7AyU80yn95aZqPGv13b8e9UdxA9h9GvSlui4edRzYXB
	nbLfh+C1jF1J9yb8bg9CTVsG88E6fWR/BeLCM0InyXqhD80S8eyYZ5j8YaZAfhPwX0i82PlxrTj
	Nv4MaFFYrRWBltqEY6j/RZaZzPNfREEMsKnAcrbNiw4O4gUm6mBdM5PLAFkAqZ1uWToJXzs4GER
	2u49hacYBVafbrjvdCrLEYzIsxfXeQnH94Sk7NqOvB5XfJo=
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr11575658eec.1.1798097499877;
        Wed, 23 Dec 2026 23:31:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.38
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 09/17] inotify-tools: Upgrade 4.26.298 -> 4.26.302
Date: Wed, 23 Dec 2026 23:31:14 -0800
Message-ID: <20261224073122.706848-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135008
Content-Type: text/plain; charset="utf-8"

Documents a mount caveat of inotifywait --exists and adds tests; no code
changes. Cargo.lock is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.298.bb => inotify-tools_4.26.302.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.298.bb => inotify-tools_4.26.302.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.298.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.302.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.298.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.302.bb
index 260fb707eb..b799fdfb0c 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.298.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.302.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "f3864ecb73ebb95cec034bd1257d2c268f75ba4b25c93a7e59147fbc17eb4fdc"
+SRC_URI[sha256sum] = "4c254f155b8787284443eb9ed3c648ad915d7052a1a908aad127613e2c91aef3"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"

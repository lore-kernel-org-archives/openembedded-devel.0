Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3886.1796409162072163672
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aS7kGtBn;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c336eab8so3023321eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409161; x=1797013961; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+nh3MvJkZpIQ+wMHkt7sADoHVixjKdqqb457VG4LIY=;
        b=aS7kGtBnRGonTjCg1G9tznZ6hnVntr2gQM21neWjadz56PTocondnzupxlYfdQlMQT
         9tcusdqUvjsFf9vVjFCwrtHb/JFucnx/Iw8MNZVfQBLorjTlpmZNAWoMzWY7qVYfyWvf
         y/ErmZ1JZhJh0Wa6STu5ESXqPv3X2Uh8aa4DnwnbLVeZ7jkXzZOfR/Q0hxU+NYVaWj7D
         ZpqtuJQ/K8ptXlS6z1dYAS6H3Pt9EOfj9a7J6CJRkEysBa9+D45ymE1vnFe4V9QCSAnt
         94nmFWn4hpIJfqxmseKzFRtgRTGic3YsucaWkbp6vvdiRH3W/YFthEwQwGn5o1h/+f5v
         6b0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409161; x=1797013961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+nh3MvJkZpIQ+wMHkt7sADoHVixjKdqqb457VG4LIY=;
        b=ZwE9CMMvghqZczWXL3785kceE0FHheyzeq1LtPWI277XYHYy1jpKx3W3egTZdGkeqm
         IbW4cKy3+5+MeBlJQo2vLJvwkEwIHohEUV2oTSeEo4N4BqL3531BB2chZByQhjmk1+C/
         XQx5ljQAMwwTg4mpSkUIWUoR66sE/C6OTwAEQjbD+f3b1XNk12HHlnybyWNacELiXU4y
         Y3QhTgtVioB1LAkL7KJ63c+v2RbTov9PAnuek0rK63ZDa+kCP4Y6asFBPMPAwqBy15q4
         OtAe+9BbcYVrQEdEdKdAKmY4YrmVVwGR2COn95jy6Bpf8nh+UIl8xlXMd0WCklGI9Rx3
         ItpA==
X-Gm-Message-State: AB4q+uFlIm2HXCMwnitTbZ5tQuAsclSEkVyqE7f94P2Uv4eLCtIHJeFI
	eIrnYKQnN3Sod+j7CCxnTu7BRZdbaJcq/XO6LShQj99DORhqUs3aKJmaZZKk6Pvc
X-Gm-Gg: AZFdTZeeQH+PcQVBVZUwnyOp7X8Uf8G05Hurl8mZIo0o8HZeNn0XdLaIP6HtraV4YRz
	mD5DofiK2j31pzMHFNW6zvzRE3q4wObZqz8dr3NyE61cUZsdZkdWJC9xQcUtPtMxxZcGZEjUbtq
	W8xcvDQQqWqfMe3TeWG4SpTMAj9mgdRbx8bnh5C9daYdNTjAoa6OlaZZdwmqtPPVULOA9pVcGV1
	ykc29DrNviurgFM5cgZoxchrO7CV3ttinmmjr9Q5vgo1g0+b6UZCHDqDwWTrAlpPttxWYZ7GHs1
	G2hcFrs8odWP7Xq/ptHNvUS2qxSiiz4MlU3SVSzootQchCqF4wE+rLdwcs/2hLoG3oQaMxWEfId
	rOYyZMCmiLJVa0VVTncPotb+U6EGyHJM0kq4MLV8I15TsipqixtT/x8czLLhTh2ZAC4oZhZHwHg
	fWs6dhizU2LOvLA16q1lGSny6g/2xNkw5Z48lSAlN20LiRwhtMk+QRt6VMn0/qPlyHjo3RMXA12
	VZb56x55fGicdTQ8STxQj8ayYcKjTHAQ5C9Kag9swUhoxTVNaIDWiW0/8haueDvhLEOcNJ98lmR
	kubT4L2asIvB3OJoOd+EvUFOrbtwzjENEi6ozn9G4Q9GY/Eb2Dtd5I7ajNO4gd0E2exjT3+iCKW
	c52wzTHvn2AGXNSR04yyPC4q34DYxokM/PYS6VUPFK49ME3OxGFivqiv42ZCy7JpgtB4Dk0nC+u
	Fr5xzFcLHCSNHCjXW3IbyMT5W+ETwUwuatTQ0B/1uK7Ma7xlQ9BnZetk6vJg0dD7NJ1cuLcFA33
	Nb4XxpUKHjmXthdcDz1i7GoBZZn725PXev2qyo9a9yz8FmA0sBBOuid6rvkcmTsXTgl6GL7BqcE
	edvh
X-Received: by 2002:a05:7301:923:b0:383:9f52:e54d with SMTP id 5a478bee46e88-387520ed6aemr2704611eec.8.1796409161406;
        Fri, 04 Dec 2026 10:32:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9535553eec.1.2026.12.04.10.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/5] libdnet: Upgrade 1.18.2 -> 1.18.3
Date: Fri,  4 Dec 2026 10:32:34 -0800
Message-ID: <20261204183238.546150-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
References: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134062
Content-Type: text/plain; charset="utf-8"

Solaris build fixes and correct netmasks for IPv4 aliases on FreeBSD.
No functional changes on Linux.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libdnet/{libdnet_1.18.2.bb => libdnet_1.18.3.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/libdnet/{libdnet_1.18.2.bb => libdnet_1.18.3.bb} (91%)

diff --git a/meta-networking/recipes-connectivity/libdnet/libdnet_1.18.2.bb b/meta-networking/recipes-connectivity/libdnet/libdnet_1.18.3.bb
similarity index 91%
rename from meta-networking/recipes-connectivity/libdnet/libdnet_1.18.2.bb
rename to meta-networking/recipes-connectivity/libdnet/libdnet_1.18.3.bb
index 41745adbde..2af6262f23 100644
--- a/meta-networking/recipes-connectivity/libdnet/libdnet_1.18.2.bb
+++ b/meta-networking/recipes-connectivity/libdnet/libdnet_1.18.3.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=0036c1b155f4e999f3e0a373490b5db9"
 
 SRC_URI = "git://github.com/ofalk/libdnet.git;nobranch=1;protocol=https;tag=${BPN}-${PV}"
 
-SRCREV = "024ab07d88a2f70ab161cfc0a41f460cb046133f"
+SRCREV = "e67465739ad321a1d9445804aaf3afc81d0d5a2f"
 
 UPSTREAM_CHECK_GITTAGREGEX = "libdnet-(?P<pver>\d+(\.\d+)+)"
 

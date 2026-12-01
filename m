Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2994.1796092557092907500
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Ki8W8BUC;
 spf=pass (domain: konsulko.com, ip: 209.85.215.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde84cb8803so3257197a12.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092556; x=1796697356; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yx2pStCKtSqt6VrfcEk4nqMZKQdXkoPFe9BAenFg8lA=;
        b=Ki8W8BUCBjGenb0pxeAbRXkLYe+mhRRL6lm7eVFDdbGhnsBagRYwrXRKOUIegIN/CP
         T3SXZCCcFSO7YU3MJOA+g8GN/k+OgVYAtxpLv+juvcQz4dHcEICcc3hLgWr/ISqLTbo7
         TAK23bXxHSowWcRi6xK7smaqNPYcCATXCl6/8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092556; x=1796697356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yx2pStCKtSqt6VrfcEk4nqMZKQdXkoPFe9BAenFg8lA=;
        b=iGwmdVmjtIEieL68XL+n70CjSd63iPfiTssVihuR+Kbj3b34YTTL76419EBvLlxuhH
         hQyjCxBBxtjghE7kZHvev0fi90w4cRRoBkH3roy+QAGFq2JvjDPb2vsuAy4j/wFK42lY
         ff4DSIhR/QCwF89dG6cs0eY/BkulNKsJRuxZ8PCLDmShPyHCh5XTx/ycmgBbDAlpmHZp
         Fja4vdeM62b5VRsRCXARuz5Z6o7xXWf4CNQHP1rqsCD1XLS1d01Er9Uc7wEKrDRWySzP
         g4/HVdyzH5iMehRhNU+YBEskixO/6gygY09EbYSlcfraxhSETDSk0/IbP/9VOxtogGZ9
         j+Bw==
X-Gm-Message-State: APuU4Z+oLeJZKjyzlb7OoPiedhm6E71ja3MaU/8YJl5QaXXer09V6h43
	rVUaiM72Vg7Ek5ejZs8QIyVTeLeljw2QC45nWQcpUsonMh6qcZBB5RIHPbHB+etnGxLh8EZ7oah
	DhXcF
X-Gm-Gg: AZFdTZc86NrkV0P9ypg0p1CF0l6yFB0SO3Z967LcDK12lZyaGGpPpw2ItorZm3o6u6T
	6yMKVWvMuOrJNC8VB8OTrkOfrnlh9LyG0Zr+OZY+4xNO51pb0oZx+Ed8l8Tz4uXSpd+srFlI/6e
	Aing6IT5aZPiN2P95M3tbfVHl9dmvcjPjW3F0Xwawnv7ZUDI1hkk1LYuskYolt01lWoAFwxh+gL
	FFXeB/wFInqe0Y5cMR8p+6XOwvp/qf7SCjw7RvLDJ9sMcfSgbMIUAG1wm26hY7WABJO7ibUrlSW
	hzzppdm5s8gubiUNk91C8AVCg1uH9bVSOMN3zaKnwWIO1PFXTP4HL263RzC62PP1EGFM7aGxtCI
	qYwzpf5YZ79XbQWbS5iiiIRiV7PBgYAbtq6JzdBF8Xng7XiI1j0+yLC/IJobT3NifwqOfDMSDTx
	e8ml9LI59CDQQUXbv1CKKUZw8onaWFWiwzg47JKYuMh8BPWVkPFZCnr6Wmku76TaXxCFvVk/Op/
	gY9VNmEs/kaEw4g4Aj+2fSFsM4cdCGdFHI/bVIvdgUbrhkRrNg7aKp6eQJrFT/1bJMqbSEjCDbd
	f9mckA/KsKHXC7WB0sigZarQwNGMKMOYa1VrOvqSgX+kU3DpDETFd3snac1ICB3WhfEljWFii4X
	ueMh7hNQtj3lJz72plCrjoamvn9E=
X-Received: by 2002:a05:6a21:798c:b0:3e2:117a:62ff with SMTP id adf61e73a8af0-4014c2573d3mr33021684637.61.1796092556403;
        Mon, 30 Nov 2026 18:35:56 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:56 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 11/31] libdata-hexdump-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:11 -0800
Message-ID: <20261201023529.2821291-12-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133663
Content-Type: text/plain; charset="utf-8"

The modules in libdata-hexdump-perl need perl-module-carp,
perl-module-exporter and perl-module-filehandle, but nothing in RDEPENDS
pulls them in, so they fail to load unless something else installs them.
This was the case before "perl: generate perl-rdepends.txt with
perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libdata/libdata-hexdump-perl_0.04.bb    | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/meta-perl/recipes-perl/libdata/libdata-hexdump-perl_0.04.bb b/meta-perl/recipes-perl/libdata/libdata-hexdump-perl_0.04.bb
index b817d2cc33..0bbd24f7f2 100644
--- a/meta-perl/recipes-perl/libdata/libdata-hexdump-perl_0.04.bb
+++ b/meta-perl/recipes-perl/libdata/libdata-hexdump-perl_0.04.bb
@@ -14,7 +14,12 @@ LICENSE = "Artistic-1.0"
 LIC_FILES_CHKSUM = "file://lib/Data/HexDump.pm;beginline=277;endline=279;md5=bf1cd9373f8d1f85fe091ee069a480e9"
 
 DEPENDS = "perl"
-RDEPENDS:${PN} += "perl-module-parent"
+RDEPENDS:${PN} += "\
+    perl-module-carp \
+    perl-module-exporter \
+    perl-module-filehandle \
+    perl-module-parent \
+"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/N/NE/NEILB/Data-HexDump-${PV}.tar.gz \
            file://run-ptest \
@@ -30,6 +35,6 @@ do_install_ptest () {
     install -m 0755 ${B}/t/* ${D}${PTEST_PATH}/t
 }
 
-RDEPENDS:${PN}-ptest += "perl-module-exporter perl-module-carp perl-module-filehandle"
+RDEPENDS:${PN}-ptest += "perl-module-carp perl-module-exporter perl-module-filehandle"
 
 BBCLASSEXTEND = "native"
-- 
2.47.3


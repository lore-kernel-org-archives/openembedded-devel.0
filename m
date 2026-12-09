Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3832.1796794226531710729
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dWRPDr7a;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso178986a12.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794226; x=1797399026; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NabIh59bZhQ3KbTQG8CtM6QmhfYbobQSjBSw6pP+v88=;
        b=dWRPDr7a6dD8frmXBhoZJoeayj792auAaEqBj9NrslOIFUTLkeU1l5LgOzdHsNAKUh
         lA/X5pwQ46XhDfPM38XdhNwp0UmawKuaaJdbWyYqBNA4E05qvCxxC6qsltT7J2AIiy9M
         IIwubLzWY9bRoCq1bfUECKBihFV/iCaa067p9WGd0V7GO2Hdk0Suc8wSPb6hgsNbNU6p
         8TBNw6iZlpnncMRryY6oMbEBhVZcLu+a2CCV8ZWL2fasz2+B4i21esQOR6D1jqtR8D0A
         Phb1wqYrxbKksGRh3tXyS9pUqB+HL8XnxdoyCOKsW5hECDJF96AacXRFOraMfqpORH72
         LRqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794226; x=1797399026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NabIh59bZhQ3KbTQG8CtM6QmhfYbobQSjBSw6pP+v88=;
        b=sYbpAxQKfXjvs2vd8UaxSn9METY3FRb5BWvqNfavLyHjRRl+EJDMdqsjxaU5PcRXlp
         PXRJWqfZDmGMK5YMm8fA+3DGx82wy644nID9N1OC+ah9IzWNLRWtojyQED7lQROWaRi1
         3Y0PcdCcLk//NF20Ck87Sn+WD6f3OIFjas45FtAVsXetLrCaibh7O3dDQ0k7bNI4ONBf
         d94FINIUZhbl1NQ6DHwl/AO8ZDCao822T5Z14aT25RPghvuHsHiVA1sb7wMffnyWlRcH
         lNR9Yz90KnZpFPdASBOSy54ZR2exIx8uhlQviAtJ5qIuMpEBgDg6lMgiwg75W6PGsqT2
         z5xg==
X-Gm-Message-State: APuU4Z+jjgBOwqwbk6PwOppVreNSqF3PUBCyGqC00urWOc1Kvmu3IMKM
	t6jL5xtJS98YIF5C52+DZG9X0EAcu2q5F2a6KSHiHSDqciIegw93wWCuHJErWQxa
X-Gm-Gg: AZFdTZe5kpowXah+HbKvBo/ZCb4WEGL9WvUcBpVl8BGfTWRwKambIPzVzU6TZHK8v9x
	ZTKk6kpLTgpIZdwhfw/tHdlrwa3A7QZ+dy+SRHNl7XtJTE3VMVRb+knTqY0g1Q0KUPlGmkM9KZl
	gTt+gzf/96A5Y3S/A/dJrUfdrxeq+/ndlfx+TFRJ3Oy+qULk1xxy+MOKJunNcl27wNj2GbaU18m
	hYQ0AzLspHeqgZU3gLskUtnO3i5El6t0EjQxRPiJ9QdbdfvB53prO8ipvk3Me5A1GooSi3HhXQ9
	LqTBUePZV0Z1v5PhPOXEuyQ2TWoSCTzObmxYaHdTWsdujS3rXZ/UZSZGbV3sViE46/tL5slgRUv
	spHRIO/rklvcTuF9gyja0ezS8Fs4s4tsFZ+EtZFm6Pu7GlyzzkTunwkXMj2Pc88Ud6ufOXtrxBX
	1AhztimI81iJl4uvITdGwbt/h1O21pDCP8WeWYEZmg0iFrn2kUNwr45FHxgR82pSDfFtyziISkb
	kc9ZmB3Bchw0ciQQIecYjx0zEAeXp211zkSfKvhbo/NzFspHN4uOKoZUrIF7MmLE8KYQglAjTMO
	hrwmHC62siicNbKTIjRwjrRLA2AZhzad6ncRhLhcxolJ0QWKUVGmhoz12SrMtvs=
X-Received: by 2002:a05:6a21:111:b0:3fb:91b5:2e2c with SMTP id adf61e73a8af0-41c5cfa5f21mr1914019637.66.1796794225716;
        Tue, 08 Dec 2026 21:30:25 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:25 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 3/8] ip4r: add recipe
Date: Wed,  9 Dec 2026 05:30:16 +0000
Message-ID: <20261209053022.7-4-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134239
Content-Type: text/plain; charset="utf-8"

ip4r adds IPv4 and IPv6 address and range types to PostgreSQL.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc |  1 +
 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb              | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a52334e6e7..a8a66eb92b 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -27,6 +27,7 @@ PTESTS_FAST_META_OE = "\
     hunspell \
     hypopg \
     imagemagick \
+    ip4r \
     jemalloc \
     jq \
     lcms \
diff --git a/meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb b/meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb
new file mode 100644
index 0000000000..363324e90e
--- /dev/null
+++ b/meta-oe/recipes-dbs/ip4r/ip4r_2.4.3.bb
@@ -0,0 +1,13 @@
+SUMMARY = "IPv4 and IPv6 address and range types for PostgreSQL"
+DESCRIPTION = "ip4r adds the data types ip4, ip4r, ip6, ip6r, ipaddress \
+and iprange to PostgreSQL for single addresses and address ranges, with \
+GiST index support for containment and overlap searches."
+HOMEPAGE = "https://github.com/RhodiumToad/ip4r"
+BUGTRACKER = "https://github.com/RhodiumToad/ip4r/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=8ddb8314ff6553bc394f4a394c3bb935"
+
+SRC_URI = "git://github.com/RhodiumToad/ip4r.git;protocol=https;branch=master;tag=${PV}"
+SRCREV = "261341b1a4119226d22c2758f38bf63ac9e3a446"
+
+inherit ptest-pgxs
-- 
2.43.0


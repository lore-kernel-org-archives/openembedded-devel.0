Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6988.1796114756637110712
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 00:45:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QEJd6m2r;
 spf=pass (domain: gmail.com, ip: 209.85.214.174, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f052ae3c86so62731715ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 00:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114756; x=1796719556; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bFvuLwy6ze/iqcNy7B6U1Vivx4io17Y81/rWoKajLk=;
        b=QEJd6m2ruwXH5od7sJqUgRr30laH6hb9TFefYOr3YY7QJnPcw2HDndeoST0OyiCp78
         U/W9sPKu4xzn9nmKa4muVERHR4h/JCXUehZVM0KwNS7yIXtHQDvyhRTYg8U+rRftRYP3
         cpJ2aaEbxlNWwfSVu5vgxUORCXH+edx2IHyutSjHWwqsR29km6wgwGcmIwtauME2Qld6
         qjqmPQCM5tt3yVOZnqiOErPLcP3qL/BSsK35lxTGT/UOXZn5QR7pNAmvvW1CT4F+PKhA
         A1Kn5XpJoY7Ks4Fo+t9ZLGAwvWhxwcNwYeE9p3EFFxqFaidkLLB0MBuDPCc9C2LkKwvJ
         MYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114756; x=1796719556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6bFvuLwy6ze/iqcNy7B6U1Vivx4io17Y81/rWoKajLk=;
        b=tRbx0lzrKnImTmxNf6G8dS295Ui4hD/ybiDhoDKpkD8lehjCcH4fRMHfN6AMQlVZIe
         hSLJyKlWiCpalovczVFmBX2FnodKDjc2X+Kj9VZAzLciRnMWASOOBYRlsvwQLvXekDRw
         CZGHkofnvxFzu5uiGpcgOgHb2jnisH0U5kPJalhUZw5u05JzCYuJj3Cwzi9zYUDGml2Y
         im3pYpWlRaKZ7gJ/9UY7cXuBaN9WWXhDOUp7UOrFv6KhP/xXc2L5ihFVjurAgFAlnv3h
         6plh7uB7KB+BB/ptjiaW6JVpZJVeUANlYjPxWSAjP8twnE4rvqruA/2ozpSU+hAHXr6G
         XfpA==
X-Gm-Message-State: APuU4Z8K2YpDgF0bvELAhoiUNzL+/dNAaGJN7K5zg6t12D2rvNWS3cUq
	kUt7e+IP9x4QyxOEY/EVQxMo8LH7un5H1fWYyLV21hQU7ocsPo1eRjg+tysR1w==
X-Gm-Gg: AZFdTZeQJNZcbDDWD/rdnV4z+EqpWs9vMOKtZnt2i8Kml8xo6THCSYpmmeNM69ydDVe
	cJPEUFFHGYQMOtIQCfsxPWaqk9Zk0nKYZ7zszeF1CnAEh7LQYg8Ca16AkmwXV3LA/1mvmmGCy8a
	iGGtBfiDawjIaV1kISdURoS+YX5nfR1hV0gQa/tInRuuqBNPdz1BKtzpJPs5XN8GU8+WUHhqqb5
	qbDN7ffeO8qqzPtbHhVyDD9GwqOhiMzDtu8YZeZCRW4a1aEJkayvp7r9dTpRxaAPqk9c94mwZEw
	XSXReziOUmlXlj0mPa9ClZ/GCy8R3eSk7AUAbBNEWLFvRclz2rCl1ZXOCTTEONr5ZTzMMinW+U0
	uZfkFi4kjoOwp748ltRRi/5FhLDVNNhuqiSify12+lKHwK/1Tr5XnYmGB8yIkB8C2QGJAlanbFv
	yTKkOckVLqy7W8mw5dsYltivx+OCZ9GGxUI9hLhcevsB6+oIVyxxxXRaq5riEYJUCxanNc+FKvB
	RZLmjChi8sWjLCLhVhATxjOhSDzuJWiTSoHhsP0N0dlIFIlsxJK46SOminm/188uSXgkPKYLuAS
	lyx+tTELOSRMJtcx96lZKZJpxAj94fd/5Gcl+WwDpuZfRoKZrcpyF9wi6aZKW+5XY3HXWEROtWS
	HkR9SugsXQeTMmMWNmp4iU+GGMPITXHqg1IKc6B5lZoQSzmrkgXDOs20K4kV1h8lyCWloizkvtM
	M+R0P4gQe2lpxlcnj/CRDWNSqNktypkb6Xmf+mo0c77XWLCOZQb8qO4JZvG10Lgv+UoL2Iy3QXO
	0afCVkRxk3c2FCNskL7z+1gm/7UOj+1ISH9RbyFS9XzDV2/Pogiakxu1Xe+irJToumQ/lss+hyA
	H/qH
X-Received: by 2002:a17:902:d542:b0:2e9:6790:212c with SMTP id d9443c01a7336-2f03f190776mr382690895ad.30.1796114755823;
        Tue, 01 Dec 2026 00:45:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm80452775ad.54.2026.12.01.00.45.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:45:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH] open-vm-tools: Add rpcsvc-proto-native to DEPENDS
Date: Tue,  1 Dec 2026 00:45:53 -0800
Message-ID: <20261201084553.2107379-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 08:45:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133745
Content-Type: text/plain; charset="utf-8"

configure needs rpcgen, which used to come from the host. oe-core
dropped rpcgen from HOSTTOOLS, so configure now fails with:

  checking for rpcgen... not_found
  configure: error: rpcgen not found.

Use rpcgen from rpcsvc-proto-native.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb
index 49135d4f7e..54316575bb 100644
--- a/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb
+++ b/meta-networking/recipes-support/open-vm-tools/open-vm-tools_13.1.0.bb
@@ -56,7 +56,7 @@ SRCREV = "50cede15e10a21ab919f5ad2961ae0a1840a1911"
 
 S = "${UNPACKDIR}/${BP}/open-vm-tools"
 
-DEPENDS = "glib-2.0 glib-2.0-native util-linux libdnet procps libtirpc"
+DEPENDS = "glib-2.0 glib-2.0-native util-linux libdnet procps libtirpc rpcsvc-proto-native"
 
 # open-vm-tools is supported only on x86.
 COMPATIBLE_HOST = '(x86_64.*|i.86.*)-linux'

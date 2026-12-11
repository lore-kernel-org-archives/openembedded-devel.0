Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7029.1796974406565297760
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G7Nk+pYe;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38692f62b22so325806eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974406; x=1797579206; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OywhGgCAnosTtXEIGbOgxy1bGpPnpX8ewJxmLaNsXGY=;
        b=G7Nk+pYeQ25hOxQHFhSeUETyNukh2oRa7DpwxIdPIkpoi7VWU0ZdlKrruZUjFDre1k
         jqOE0KQoEuybKtxTWr5G0J0rVPHjk4aqIBPPgM4ozzbdwmXFvjvGjhImTO2YJedgk+M8
         N6T634E8ZizaNR70NHHZPBBnhK2w/Uv6Bx5yOwU/Rp6zVNmBMv8CvREoYC1czA5HVqa/
         HPHxIvjyjOs/0khWx65IkYF5byEZ8ETr+m6YTtuCdSLiFqKDgvLwvyoc3Gil8+VuU72x
         +DNZjIFI5HKVII6alUulEaVmAx40SFPx7pJGkITPecx+ZGArcvNzXN634H//MW9YrbF4
         /mJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974406; x=1797579206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OywhGgCAnosTtXEIGbOgxy1bGpPnpX8ewJxmLaNsXGY=;
        b=On/SjKCVdJmA1kSkrOHWRyW+ZUcqkU4qxhRB6VSkS+tbp2wJq1PjZqzQoDhykiF7Sd
         B33xJ9IhrYIhZyIsrw8WqGuhv3Br7vlVNM7WbB0iykQbOpU2eIcassGwMeKApXVDP/Mp
         CnY4Vmx9M+4Q/eg9LhyFUThVXXox3k1WeKGjsHN4CDKtVJq4aPk8YVuCm2J4QEzv4UDr
         UqrrXygCyJsIB3JzsfjvmwIQE5dg0ariITOHleO2qshpNUG8TYM7Gix5cKEdApIfo0+p
         TiPLDIlCn0XXFSt5qasCEKoWTcI058PVqngbnaqft9TrwSDmsdQjnhPdFn2D0zRJ8uKP
         Kn1g==
X-Gm-Message-State: AB4q+uGNgT1MztGByRQZ65XFrlhSFpPePyp9hL6q0fTW+ymgsDTM+JUG
	srtfonVgc1J4dmt5xaYulHNyGszYOIK59KETr88IyY1BnittM2Laws9et5/p/vS3CZ/m2w==
X-Gm-Gg: AZFdTZeB7tSrHrZi6HfKqYWCxQJU0pFqHdVxd7N1sNAURPho31U2ZzDWW/XO5hKGZla
	kwHXVW24XzYVwwnlJSNIGwv8AOl5Vl1uKZS1z46TRGqhR6Xe3v5f4aUfkbo8sT+DXjP3EYZ9BX+
	fZYLCQ2RN8kezTIRlXljiZRquehuK6IpwghJk8QDXdu05c9ZjmNgpI88lEDGSQOkIXEa6p245Ty
	xd/SOITYcs+CNF2GBeZMywcFvoFf54LAV/a6ODomg4oCNJ1+ussOBazKIgdzHtsfzcHcDLt2jBT
	a/qTHVUQ0+UUfPlCHpxOBDKFlbC/o43YslVyavFbNs5dNVUltXun/GCC8ms3BiUyjWYfqb4mlpu
	9sXqRbpGg6daNRZOn4eEnCkl0NrWfK9DCymM5gLP61Atitx8bNLggPBh3jjKRAIvU7cZUaK83Kp
	xmVtkUUxjFtdH6MbkJceSe1cpBNcKi5cMOK4beXBqzSJb2zWhJ96PqP/Z5O8kI4sIBaHntFZFm3
	bZ1Jiob0M6eyMU+y0lL8+Gu1o+dmmsmWa5uJtlWcVAyHrvThrH0IAK87dHGTrorTuYsL7IXcEd1
	wF6hBCSD9yu8fHvt/Dc6gqnToXQQQvYLyg1CKWo05PkQxz16VzG/X7B9sEtTyYW6vL07mqqUCNc
	GI1IxnJQL56hYlt1+sF7ryH7IOXg3BgNLorsvin/NcWjDVd/jmWLnrslPve8GqDO19UN3izZQO7
	U+4Tu8R5xyhjv/+yP5jPN6LWzOjX4j+7ure6P8NmQC+NaJFwoVkKeVl4NSd4U7Z0FsW7Iq0Tl7Q
	f2r0tNzMXZkkYmYdoePjNNsU9BE4mbQYesCYoP1AphemBom2w6WOqbfBJyFuRH5Ga/NlFlxgemr
	bDMO1MW6qTHeX3QAgGXXHMG5KA==
X-Received: by 2002:a05:7300:3082:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-389e361d7bbmr2257025eec.17.1796974405817;
        Thu, 10 Dec 2026 23:33:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm2933267eec.27.2026.12.10.23.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/3] pgpool2: Upgrade 4.7.3 -> 4.7.4
Date: Thu, 10 Dec 2026 23:33:20 -0800
Message-ID: <20261211073321.2955987-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
References: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134320
Content-Type: text/plain; charset="utf-8"

Bug fix release:

- fix a heap overflow when a Unix-domain socket path is skipped as too long
- fix out-of-bounds heap reads in the Describe, Close and Execute
  extended-protocol handlers with short or unterminated bodies
- fix a possible use-after-free crash caused by parse_before_bind()
- PGPOOL SET and pgpool.conf reject invalid boolean values instead of
  silently turning the parameter on
- fix pgpool_regclass compilation with PostgreSQL 19

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pgpool2/{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/pgpool2/{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb} (96%)

diff --git a/meta-networking/recipes-support/pgpool2/pgpool2_4.7.3.bb b/meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
similarity index 96%
rename from meta-networking/recipes-support/pgpool2/pgpool2_4.7.3.bb
rename to meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
index 4fb9a18db7..3b5d6ebfa4 100644
--- a/meta-networking/recipes-support/pgpool2/pgpool2_4.7.3.bb
+++ b/meta-networking/recipes-support/pgpool2/pgpool2_4.7.4.bb
@@ -17,7 +17,7 @@ SRC_URI = "https://www.pgpool.net/source/pgpool-II-${PV}.tar.gz \
 	   file://pgpool.sysconfig \
 	   file://pgpool.service \
            "
-SRC_URI[sha256sum] = "4bf9df3e13feb8e64bee486b4ea54c9076296c2d9406165b0b68d32086fce250"
+SRC_URI[sha256sum] = "72de1c034332c70de29a10c43100031798864c418f5a33160919cb65e2695d9e"
 
 S = "${UNPACKDIR}/pgpool-II-${PV}"
 

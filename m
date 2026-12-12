Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34608.1797079357332559214
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:42:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=n7rSjkWQ;
 spf=pass (domain: gmail.com, ip: 209.85.210.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso965386b3a.3
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 04:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079356; x=1797684156; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIRUW3BgAFthq1Lx4yyKS5LLsi0Uic7mZr3Cnc6UTZE=;
        b=n7rSjkWQl31IFZZ4wvD0MJhAXKhmf0/2Qb9uJ5jlmuQE/PAV6jy4tMkiVzBUFRJ6Zo
         g4JrRO1J65M8sPbWhkFAUoGBS3WjdK+0V4mq7/TA9dHyB30NmUPaHvjzK4yyUi8utwbJ
         inWYdC3KQS7/zX5mqjnfTwaYnCJc65M5XWfrfyV9v+CfaH5kjPUzUciAxhJvnadQETnR
         mF9oDr2l5JkILVjJE/erQNsBy6lqqQpW+lGomMptBLf2TLIf78QMD0c4NR5PEXnkffdo
         2impHOgUhv3qdSe1UbUxq7UIi7q6YqpM9xzokJe3O/rcTDrFxxm8b9O9f0UKdQ4Ou0x5
         n6iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079356; x=1797684156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OIRUW3BgAFthq1Lx4yyKS5LLsi0Uic7mZr3Cnc6UTZE=;
        b=0VLUfRUZ/HjadFWIDD5pXJtQNAIhyBezTQgdI6dLYmb4e3aSPmZq96K/vxts/dEqNt
         BrJ7g9PTkFoK7dqogU9FV5xJHWxiy6ezxZS+g4hsuoQPlZwgxwYqVF1DBrzNbtNoxskL
         FzCnovcwShoYuNzuMD8IMFTu4x1KHTjCZUhTXYv4+Nx5VhtJH+xViMDaGOPSERA+wVpE
         7RKoim3RawUV+4qe2QsYc9qeOnqOXeSrxX9/yIfFQA26SBkRO6IvMZFF4miUaLw3Rxot
         9kPIpeDDQKlTMbic2OQarvf/ElGvkzIVhDVGJs1xFFOJjWvVZJzEE+fctVix/Vq/+t+n
         whHw==
X-Gm-Message-State: AB4q+uGxE1Ql5q+r2QQJf63kYflIV/0RjZl62CBTat2jsaoZUYbBlm9p
	DLZ2dWyaNYlbTb9QgS2tcbTUEW+rzSR/RTI1pWOQX339Wbq6MB9MBXdFSWGpbw==
X-Gm-Gg: AZFdTZf6VH7mUOHmAFCT1yUdOjKUieEEW2ajSDhYQKSnEWgQqaAhXIVrD2wa4cqJ0m4
	wqLESga7RBd8Bi3oTariaqJeRCPVlwhUQa7XzULEwCss7ik/zBb54PSx4wLiWz1C8ZMWDqqnLnw
	eBvopDEYt87eYgjsHWtF2cN2r/ia1OEyH0OWddqviaKhufH6f3fJCZWwQh9C80NlLjCn72Da8Bb
	xH4Dn/cOeuNqfxBnlGoOMbj4bFVxGeAfnrzo32/poVvDxASjSOeOjxAyAQn4nk75wM6gKFvU8J3
	hK8OVQySkp8USTbZ+B4cJ7NNrQaEe1m017K5tIY3QkFneJQkg7e/ogUF3szXNnDUESDd54QJji1
	pU17ItsggOh33DngN889WhkoBs07tD8134oYV+zNA2bupMW66QRfE6j2xYcFraO84z5pInFeVrd
	RGzmFrYDr+1jaOdSu1IsgP2ENbDiBJWDiSn+gFtyQ45bayqKy9RmIyLEMMMnVUCxGbjbm/gBM9F
	ibEeApYoTYJ/YawxGWHcziVHoYPOOJYG4SQ+HaoBLQE8mg+UL0eWOVcJ5yQgLW2Sv7BEqKVdIVN
	ULE4D6xxorr2+vJNu11iQ4n6w2JxhfP4aQ+TSjYJY96ndETn5qi+Q2DxHm3fFMWm32bN8jNNAsK
	C5PJbVfn+L9MireaK7heimmTh6exA/L//n6MaOsQUv8qiHQ==
X-Received: by 2002:a17:90b:2f86:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8e06f6f70mr1289940a91.51.1797079356573;
        Sat, 12 Dec 2026 04:42:36 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm173051b3a.57.2026.12.12.04.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:42:36 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][PATCH 2/3] uftp: upgrade 5.0.4 -> 5.0.5
Date: Sun, 13 Dec 2026 01:42:25 +1300
Message-ID: <20261212124226.542234-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212124226.542234-1-ankur.tyagi85@gmail.com>
References: <20261212124226.542234-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 12:42:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134387
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
* Identified bug where clients would send an extra byte in a STATUS (reading
  past allocated memory) when the number of blocks in a section is a multiple
  of 8 and servers would always expect that extra byte.  For backward
  compatibility, updated client and proxy to allocate the extra byte and
  updated server to allow the extra byte to be optional
* Fixed boundary issues in client disk cache
* Fixed NAK reading in proxy when a STATUS has an extension
* Improved filename validation checking
* Numerous field validation checks on incoming packets added
  - Includes a missing check on the section field of a FILEINFO which
    had resulted in a heap out-of-bounds write
* Fixed several memory leaks

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/uftp/{uftp_5.0.4.bb => uftp_5.0.5.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/uftp/{uftp_5.0.4.bb => uftp_5.0.5.bb} (84%)

diff --git a/meta-networking/recipes-support/uftp/uftp_5.0.4.bb b/meta-networking/recipes-support/uftp/uftp_5.0.5.bb
similarity index 84%
rename from meta-networking/recipes-support/uftp/uftp_5.0.4.bb
rename to meta-networking/recipes-support/uftp/uftp_5.0.5.bb
index ef792ce616..5d730daf4c 100644
--- a/meta-networking/recipes-support/uftp/uftp_5.0.4.bb
+++ b/meta-networking/recipes-support/uftp/uftp_5.0.5.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=d32239bcb673463ab874e80d47fae504"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/uftp-multicast/files/source-tar/"
 
 SRC_URI = "${SOURCEFORGE_MIRROR}/uftp-multicast/source-tar/uftp-${PV}.tar.gz"
-SRC_URI[sha256sum] = "50df3f0e59ebd59ed1b9bc8af991a0187df14d928188ff5f62c3d65adcd113ab"
+SRC_URI[sha256sum] = "0f3cd3d7f10ad230ba3335c8a10406bd25bf187abfc519720aecd6c8d5666144"
 
 DEPENDS = "openssl"
 

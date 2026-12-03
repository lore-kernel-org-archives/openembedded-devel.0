Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11802.1796296513684028492
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ihfmWPA0;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso7716800a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296513; x=1796901313; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6dBO3AOamPJatG5j4kKbCTS0WLAIfVLwK1E7Q9e3Rg=;
        b=ihfmWPA06j+XeuqOqSdt0XpVAtjqSXvhB7L/azi6LLZrZILn/Md1ZSyiHZCejkZHFz
         IPCWq/D2cVlxK1gqcnHlaw4i5WtJGrFIJxSMZzoVvACh1XdpQhdDFQyjfTcJgTreSLcE
         y8R3atvW7l42h5a1ySURmjmTTJj5Iy0Rxr43mOedZtt3oWWZCLvtZEUVdNd6Uaag9gUq
         uKx5lUn8M5Sd2u/A2CUBP9AFZrx9mvnzJUljxK9UVqP6rVcNPIJfu3MGGa8kgEhbUAMH
         NXdXcoo/v29hjUhKU/pfliapaXgj5f0nCkMikPrwBV1vJCKNw0UbDf2tm0f7I6e8fvdP
         c+4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296513; x=1796901313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6dBO3AOamPJatG5j4kKbCTS0WLAIfVLwK1E7Q9e3Rg=;
        b=jDLv9S89bcQ0DkwSlvxCWc3WyXe/B5LRJbeap1fImhdqzGsfyRJ1YDvvyN830jjqD0
         jHj2ZzpieGKiyV73pbG2RdyljboeaBDrZmvDSjlr3PiSaEDjX/DJ59eVtpCfd5Xe6Hwc
         97m49ew0wFCOx/Lfbomy4vXuHbX3f35TtF0WqCuMUfW9/VVHo4KaWBapM1JSWmez4oy+
         viQsCMO5DgV9rsecg5b0yqBm+1S5HJg6lqww1QU6Z6jHlqs3FGyc852JGv2D5U6tNf1l
         ot9zPRWbwX6AKZQyggLqXbYpaOhIxfoh/7RhGo+N3VCt9SrCiu3nDpxl4p8mYzuTSNhP
         DhBQ==
X-Gm-Message-State: APuU4Z8HtpxkXvVje4aiT0rSxooGg/GmFqH3xXW4edp73295jQj3N/9t
	L8eSbpoh4cvUTn26viGFz15Z601MRO3Eu3ljnFStF8v9EjCx0Gtwub/nHHGThx+l
X-Gm-Gg: AZFdTZfdPWlkoO+hpvBauEq4PCS3r8dPJK/HtvqzmQPWGuzX5Z+NdRD7L/f/tXdB+++
	q9pBAy0SzXljXUUVjLoNdHsb0pcTuWU1LiWAmJzblR9eCrzZnrgbg2kazDIRmwmbLRfLIKT9PSM
	lU07vu8AyaPlanBXnoiqGrEbzAjWUsLt6YuYtqjDMjsEAlZV/KK3DpgQJbXwQ/XnTPdEGwjo/FJ
	ffxEj19X+zI5WkED5T97V2ZDpXuT256IKjhK5nHw6FZNPdnVQ73tktkZVtcQOUJxyzljraCuOCr
	vEMV6RX4SWlTh1z3penMP0RGqVOuph2d5fNiQTxz597gHf7gmYpEJ9pIvnKUIKSUKa4pSvxuB48
	2SI08+1ERTx99R5OozCS2LUqeY1l0kqPkutnZ6efmbKMHdaGDOTOY5aawogPITBZ+wpMz4jMmz4
	3S2V9fTgWnaaT8SD893Rx+6qHd501Ci3j+gBLOClsWIFzhauwsBD4jwsRzP2ZZleh0diFwNVSDM
	azDQh1Dj0PMxCzzu9IHY06IQauNKF6yZXsMimFfTxynwGI/bPuch+NvrRZBCYttGtdzhJ78PYRz
	+UqIGBepk8AzY/rGzT10qgwmyAjJUymuGSEZcpCfW0VCYFNIEyBnlb1QZ3gfqnCJ9e4nhps58Qm
	buGeuiiSTBlIn638E8BDN8Q==
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr39352249a91.18.1796296512838;
        Thu, 03 Dec 2026 03:15:12 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:12 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 18/95] uftp: Upgrade 5.0.3 -> 5.0.4
Date: Fri,  4 Dec 2026 00:12:49 +1300
Message-ID: <20261203111406.4182597-18-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133908
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 5.0.4:

- Fixed crash with large jumbo block sizes with encryption enabled
- Fixed NAK counting when checking for excess NAKs
- Fixed invalid read of server -a option
- Fixed fragmentation for block sizes close to 1500 and 9000 byte
  MTUs
- Removed unnecessary PROXY_KEY messages during unencrypted
  sessions
- Disabled deprecation warnings for OpenSSL
- Cache name lookups for incoming packets to decrease load
- Minor fixes for Apple builds
- Fixed Windows header file inclusions

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 737b3fae98f0ac49a1c4d6e983c049bbb3835c55)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/uftp/{uftp_5.0.3.bb => uftp_5.0.4.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/uftp/{uftp_5.0.3.bb => uftp_5.0.4.bb} (84%)

diff --git a/meta-networking/recipes-support/uftp/uftp_5.0.3.bb b/meta-networking/recipes-support/uftp/uftp_5.0.4.bb
similarity index 84%
rename from meta-networking/recipes-support/uftp/uftp_5.0.3.bb
rename to meta-networking/recipes-support/uftp/uftp_5.0.4.bb
index 6f0858cc95..ef792ce616 100644
--- a/meta-networking/recipes-support/uftp/uftp_5.0.3.bb
+++ b/meta-networking/recipes-support/uftp/uftp_5.0.4.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=d32239bcb673463ab874e80d47fae504"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/uftp-multicast/files/source-tar/"
 
 SRC_URI = "${SOURCEFORGE_MIRROR}/uftp-multicast/source-tar/uftp-${PV}.tar.gz"
-SRC_URI[sha256sum] = "cb8668c19b1f10bc63a16ffa893e205dc3ec86361037d477d8003260ebc40080"
+SRC_URI[sha256sum] = "50df3f0e59ebd59ed1b9bc8af991a0187df14d928188ff5f62c3d65adcd113ab"
 
 DEPENDS = "openssl"
 

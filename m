Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3739.1796409158528437049
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CW5UlR1J;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c336eab8so3023247eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409158; x=1797013958; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+pkVAkHmZHlqCc/PXwO98F2Io6cVx9XBCK3HKY4ym4=;
        b=CW5UlR1JNgV+yzp6vbm1oX2XsHPyUuvn0OPP2UWs3SZZfhKVTqpHFcbzX7Qm/9z/r9
         vKiS3SFaSChO1J7aQMwJte/flHYPaAjoajMznlBrZ0/weuHflSt09nIV7tKvD15yNlVk
         w/0eJVx+ZTY9QJmNPAv0L8wE0Pe41bYx2io33UKwwBEq/nxKIDbon0TyjfG8csQgXBNQ
         UnOwxYVoCrVW+cgk47rvDOGW/N+QXu723x4HkFptirKMDAmEhPhUhQfJYFaogLbk32pe
         aN4YI3fWT6PjiIj/ocJDGfqEkH+/Dori2g0vg+lyUFOIz7u9wH8+EbI9rEoL0eYJ1LZ8
         RVcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409158; x=1797013958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+pkVAkHmZHlqCc/PXwO98F2Io6cVx9XBCK3HKY4ym4=;
        b=HhxHtuFtPz1lU7kJdng2IVwhiZM/YoK00deHqLiUWSK54GmdPa5mkIerZS0f8pbvWc
         wqXvnxTIsxL0h195XHWEt0bgPGoLhVvbeqgCEdO0UVNh7iYk8xPRjaTo+NO9OPsjRrat
         iv6URCyoTtmcnAXMXKhV1CJ1cQka7bw9Diza5LvudxnnKjtDLNYHiSM/AJxmrlZnMkO6
         Vt3NGgiChP3VcZo2Gw8DpbYaq85OL8zw1b/LBQ2sSyACoWaFzlIyAsS/ROZAozsOiDBE
         7l1b4+0qP+mjQhG1VkLD88W5dl1KFfQdtcIQrw6eUdH4cA9pVI5G8GAd4crdnQORcE1N
         9OMw==
X-Gm-Message-State: AB4q+uFJalV5xWjweUEU94gTcWMLg1MLZiuW8hkAUW9UtmGGoSlDfl+o
	mfsYRPIgi/O5SXrIeXUbBsri1PsZw1ECEt/wPXtTMy1BRrtBPbRV+p2N/ti5ueP3
X-Gm-Gg: AZFdTZezSwrq3pp//wSmHCIwLxwwHHHyoqjuVYSZhjW2ezL8pd+QE9zuloYqyapryY+
	H91lzZqw0kfFtJb2KeMe5wJ7T6FUxoJtStq/Fuk5NL/1IclWA01yY9Ocpn7w7TIBZ5SfkVKx7Ps
	PGDsD3UKxTNkEj9cgdzbZVW9aphbiP3luBFSKScoln6fRhmHbHACIusVvIkNttom9/kr3FsD6Kf
	Del9SEe8muyHAaNJyXYp/nTGgAZlrUCYBBKtcSgPYUvOleKrxwNVFPkjQl0q0RgtgaGKafYd52r
	5qnWnP+PXihwJpWLgwWuivv0VLegJxJxKixCEj/KtwNeOAycNXF0yfsRfgGBLGCcIamLK02wL0X
	+M4MzLJ/UhUXurcXwbQlTP1kndyIqWUXdD1vetw7cTWBKUg57BOPqKoGNh9tiLm+2S84DPCGLeU
	xpMQmsetBx86TTbxlCNX1QeZhtLm7IFbL0l98DQvmI7JgPkQWfC0gUbgftDXGzyu3TbvIozDe/Q
	gnCodd2PwT2D2NgbL1MSVQllsy6COM+byx2uck7b/3EaSzYCJwuh0fV9KesKx2FrdFQs0BFB6Qj
	vkmhlFFFqeZ32BbcZgHaTeuVnvpPywCj9D2xcgEaWBmphB55jOZKr2z2H8GtWx9D6PaxlbmGTUU
	8Iey3li/SXeLngbW9F33XmbnKFa+6lWTnQfQK999SuOt2XX81vmjr8W4LD6n1+q02M4+Uw+Xvsw
	fj4RYwgF29tmSgCyjrxV9TkqyTtRpPXjelV78F1jtGzQsfa+ymV477Or3sQum/njtKK3xElUV+g
	mRsUFk0OVOpBCIbxI29UZNBWo2vb2Hsckp8OKabsa8PiALNP2Lc9t8LpDq+2CCKCLgW3lj/4/zW
	GIxPdYJkSVvelsnrLj+F5ocZlg==
X-Received: by 2002:a05:7300:7c13:b0:386:9618:309c with SMTP id 5a478bee46e88-38742dc6dc8mr7580862eec.22.1796409157709;
        Fri, 04 Dec 2026 10:32:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm10064456eec.26.2026.12.04.10.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 2/2] spandsp: Upgrade 3.1.1 -> 3.1.2
Date: Fri,  4 Dec 2026 10:32:34 -0800
Message-ID: <20261204183234.546122-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183234.546122-1-khem.raj@oss.qualcomm.com>
References: <20261204183234.546122-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134059
Content-Type: text/plain; charset="utf-8"

The network byte order helpers in unaligned.h now build values byte
by byte and no longer depend on host byte order detection; adds
unaligned_tests. No release notes; the rest is CI changes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../spandsp/{spandsp_3.1.1.bb => spandsp_3.1.2.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/spandsp/{spandsp_3.1.1.bb => spandsp_3.1.2.bb} (96%)

diff --git a/meta-multimedia/recipes-multimedia/spandsp/spandsp_3.1.1.bb b/meta-multimedia/recipes-multimedia/spandsp/spandsp_3.1.2.bb
similarity index 96%
rename from meta-multimedia/recipes-multimedia/spandsp/spandsp_3.1.1.bb
rename to meta-multimedia/recipes-multimedia/spandsp/spandsp_3.1.2.bb
index 425ba9fac6..ddb4d78c66 100644
--- a/meta-multimedia/recipes-multimedia/spandsp/spandsp_3.1.1.bb
+++ b/meta-multimedia/recipes-multimedia/spandsp/spandsp_3.1.2.bb
@@ -21,7 +21,7 @@ SRC_URI = "\
     file://0001-configure-Replace-manual-search-for-libxml-by-AC_CHE.patch \
     file://0002-configure-Use-AX_PROG_CC_FOR_BUILD-for-cross-compili.patch \
 "
-SRCREV = "8f1e1646bdec99eac5fd2cd92c35563f736b9b89"
+SRCREV = "8a1ca58291c9d8bd2f5adf1f86f1e2d56f7b3b0d"
 
 inherit autotools
 

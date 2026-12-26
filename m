Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39009.1798270090778682399
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fjwGdJ/o;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4115924eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270090; x=1798874890; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t3OlpluYYoxMJJH3CzpJvDDnubkOH9dfkzBaKXNMDr8=;
        b=fjwGdJ/oHJjp+1Z0PAEj+rQ2JRp5Sl9nhfZsNJz0E/kcbPJKpaaqc0yttfaJm7To1I
         UAKsNpdr+Dpx0deQ/FkwQp65XLpGsSwWzlM08POT87lq5pnf9pC/BldWnBeshq/NSuai
         zK79bP4WFbuUyYPkmno4OSJixkdEldW3ikN0nO39WFlvqK1QCYp1KaMQUbzouUfeMW/5
         qGVEDAzesprw7Q5uoLpEB5L90pOvguEigCtnvBuxWxpF5g43GA0/QtPHD1mhEsLk7leM
         XLgf7oFcD6nKFKurgZDJx9T6GuMzS+NH0tE5NEAXPAWTVar6KoRjIUCEZTHgv9Lt/3NV
         6wzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270090; x=1798874890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t3OlpluYYoxMJJH3CzpJvDDnubkOH9dfkzBaKXNMDr8=;
        b=0qC4dWl7LALpXE4RrGmbXIWymttj6nwPt5hNMnHad+sAPFz6UXhyL1xtg9+Ddrt0pH
         K2GPGFzbtqADGii03OlHj5J3prdmTqlisSNPZac1GQX063lu19n1uxQ9wfVSqQ9nsSqM
         M0ysD3VFdLA85nZmLyVrcOCWWBatikIBr7TWGujL/XCrI6DA8FHDkvMHZe67PjG8BsZ+
         fuy/Hjs8+TAVKswk3zwH97AmPnZsVDsHHxxQmHPaKXjX/NsNoeiHk4btcBJM2z0KKD8O
         rUam0PcchxdnWtrNZ3usOiUrnfBUYrWESyzhgfkTAQPuS+C8m60Nig/yp6/ZQoep4dO0
         aKdQ==
X-Gm-Message-State: AB4q+uEkUmBSpr2b2T1pMfw6D1WHmLkGcGBOvikEgvk+NooVWsogTFRJ
	Z0ujOZn0v1fPWfC0sGModcigGI8cJdAEQALIwVZx5cZ+C7phhcrgDo3nY5DdQxCEaUk=
X-Gm-Gg: AZFdTZdbsQKecROrcj8U0aMVqVpcQWIy0rQjIsbQp7Z2cvJjIPMlUh9peXYvKHBM2sn
	LsYenCYT3RnPne13OqteQtWHPU4Jyl8d751XBfm25/EFcSyf2+m4S65HYQwW4JwFtNEejFb0uCR
	S8Vm/pe3A2dxgg0bRquaNq5zYAY2y22T4Un4tpuTCjrkmC8+uAGuuU1SvrssrFX8WIuebA9dj4w
	joSZZwc0z8BZD1bpcjukH2ySpdU42z0pFH9Z/30klp4p/rrutXcqQUdxJnka/lh3BSsEAN1oHaX
	XzBeATdxou+OW8i0c3x6LPjCd5fgF99B7XnuGzNRhtF7GRl9ooEYuKI3F5zU0JxIWmhPrU8zItP
	6Oz1WjeFdZN8I7Iuj6LQwSdM9byKO8ybo/OCw1fAvrouQcsyv6e8IPgTpGPV73V/m9/+UQ+PXzy
	l66qCnsXJDuF3dWTEhDTQyLmxS7kLfgVx9j9zeyaanhMQa3yNuKlXQw3jlhn6ziSWAsLzx5GVYJ
	14aTe/KXwRcLZdRpGzYethomRfXENCkjALetLL/PiNE+RKkEqDyfMuUD6M7L6/yk0WGD0tVCmfT
	rgHYqnM0ACP2jl2sSHdnNmqvwjpKczSv3EeMixWiKLPLMMfFAmlMRN9sVvZN9Rpg/di678x3k1E
	UHsZw4rjrRvI8cMoNEoK5Ds0Yf1ZbSSaXK/WhgFsmynqdjQDAR+Qn2NEoWQ7VXGXnCDdkZw6NA0
	FFmuA8Zm9svsThMpJBIFvJlatAcnmsSTTuqbSn3HxoPvc8htimlPq2U+LSeMFWPQbl9lDutQcwK
	PKGoH1coBEoCOw+TAWpeve7UZ9dKm07p6e6E669qCr33T3bMRtucLSloenwB49OA7IuDiUDZOQY
	4cG+MNR8morKU9TvlJXgFkxEuw==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr18163290eec.2.1798270090097;
        Fri, 25 Dec 2026 23:28:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 09/22] python3-matplotlib: Add missing python3-fonttools dependency
Date: Fri, 25 Dec 2026 23:27:46 -0800
Message-ID: <20261226072759.648047-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135066
Content-Type: text/plain; charset="utf-8"

matplotlib imports fontTools at run time.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb b/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
index 80f2853fbd..d6f92ddf08 100644
--- a/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
+++ b/meta-python/recipes-devtools/python/python3-matplotlib_3.11.2.bb
@@ -45,6 +45,7 @@ RDEPENDS:${PN} = "\
     python3-pytz \
     python3-pillow \
     python3-packaging \
+    python3-fonttools \
 "
 
 TARGET_LDFLAGS:append = " ${DEBUG_PREFIX_MAP}"

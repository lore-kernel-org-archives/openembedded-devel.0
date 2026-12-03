Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11685.1796296742641135154
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=x36CMY8Z;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05bc71e01so61986535ad.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296742; x=1796901542; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W+lCy4K+WEHtqLvlSrasghfoYxLuaeFkPe1ePXE/yk=;
        b=x36CMY8ZwS5YzOkNgTtW72Xz7T6pt1S4eS5rOVPqDZmVufs6Y7A7bMqlBdnC5xNC2u
         aOsNCImafhgx+dXibAHeLdzcW8KuqvX70luPXXXnCuhlj3D5fQh7Lefr8SRSZvHni/8V
         lp78L4bm23BvdzHYjpDGOoGr+osOpVR3bnkfOGvlH96J9I/LEMCRAIV6TvFqCfHFr9iB
         IgPM/gvCiw4aAn9GjNzclz46lpiV5BEv+HsVPWeCv2XmHmulugXXb+hEAJOiGekzX4/g
         LNR/5qpxSzoEhJ/xf9PHF+QYYtCbF0DlCNQAUdm6gz3HlhLLQo0ZOboX0sbX8y6Bio7m
         cRCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296742; x=1796901542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W+lCy4K+WEHtqLvlSrasghfoYxLuaeFkPe1ePXE/yk=;
        b=wbz5abVcOQPcyF59wspbdz15dWpy/o95Vzmm4+nfdN3esKmofsEBUpAJ1H/Aj6RQ4P
         3KRQz87Zq3eR40cubW5qpC7eCmW7mptTisYHbahVn3NJJR7nNxNeNoJzl/yhTUIDj2q/
         Zpiz8eShYk/4h8jVSOPHJQoTL4cooAS0RRUSRs3GQKFbmZD2MG1AQn+79iog/GTrooqu
         Zsvfiz3MgcROCbIpj2ylx11W2cuDTIGJeDTRULYM4GavA7KAl2QrQo8sqhPbvP6/NVth
         o3Xt8ZHXYULRcjOkmDx03xm/Kse/D8MR6Foetu2MdxKs352L4oKhucCNdxV0XlSEYTqd
         h3Cw==
X-Gm-Message-State: APuU4Z9Ydzd/WGCADTQ+Z1W/jLArceMlg2JlhejrkLtfjYG5kCGBPtOu
	hPrVEsHHYlvh1G+16Cokbd4O7SiRn8c2jPR9vYdhMB9qEx8iJD4TJRjAh4khwNjp
X-Gm-Gg: AZFdTZfaGBzT1HEVH/IQ0utZpx/ak71J4dCHUuPR6YC3I67qwnVINbZ1MvePq0qVGEd
	f4zIfQ/vj6dLL++/SGRsyNefK802jWBbwraO5rpU8LIh6KfoAwd4+5vn0BE1eg5uNc7FYHG3Kq8
	EsEjuygVGINX5n3bRKjpl/rujb/cPWm5San6AhIB8IqaYjWVHzeDX0xj4sjRsLK3gJoQjrTzIuz
	DyCcJfij17ns8RGj9egW5tPM87PA63Ev7Ys28mMJcQpePifCRAeCpvl9Uo6Ol+weAO4o4rA1hOZ
	R2hAgmetyWRiv8hQYxOGKezNwbOO+xKaP0di10hmNDRKy/kW1jG899ISzWXbwsfq2MJaOiu3PSM
	IdHhhJ9BVWxz4TE3XcT9j8BgsXp2EHmkRCRi3mOYoQW5UrrO8D746ujhBFnH/UAvL/VY4d+ijJH
	+W99+Opa/7RL7E99mS5bfn+IogbDbetkFAo6LJCrg0EfVM4aeO6d7sg4pRlPbMRPKEZBvaKtXRM
	aUQQb3Kvoyf2SJm0MzhzEMNm3I8fShcXDXJowwlSozYA0Lr9gDVhpvg7qzqJCliqKoBIcIreqtS
	AK4k7VXLTmDg+/AnF/mNNZh7TAyt+ehLNAS7GJ8DXtasoU35Bz/lZprDivOgR3MgOqkc6A77A9L
	Xu+TvWufgaSnOsJEz06TJ1Q==
X-Received: by 2002:a17:90b:2cce:b0:3b0:a7b5:c046 with SMTP id 98e67ed59e1d1-3b41c9759cbmr44642789a91.54.1796296742034;
        Thu, 03 Dec 2026 03:19:02 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:19:01 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 89/95] nng: upgrade 1.12.3 -> 1.12.5
Date: Fri,  4 Dec 2026 00:14:00 +1300
Message-ID: <20261203111406.4182597-89-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133979
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/nanomsg/nng/compare/v1.12.3...v1.12.5

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../nanomsg/{nng_1.12.3.bb => nng_1.12.5.bb}                  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-connectivity/nanomsg/{nng_1.12.3.bb => nng_1.12.5.bb} (93%)

diff --git a/meta-networking/recipes-connectivity/nanomsg/nng_1.12.3.bb b/meta-networking/recipes-connectivity/nanomsg/nng_1.12.5.bb
similarity index 93%
rename from meta-networking/recipes-connectivity/nanomsg/nng_1.12.3.bb
rename to meta-networking/recipes-connectivity/nanomsg/nng_1.12.5.bb
index f10cf51c57..36a1fe1b0b 100644
--- a/meta-networking/recipes-connectivity/nanomsg/nng_1.12.3.bb
+++ b/meta-networking/recipes-connectivity/nanomsg/nng_1.12.5.bb
@@ -5,11 +5,11 @@ SECTION = "libs/networking"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=a41e579bb4326c21c774f8e51e41d8a3"
 
-SRC_URI = "git://github.com/nanomsg/nng.git;branch=nng1;protocol=https \
+SRC_URI = "git://github.com/nanomsg/nng.git;branch=nng1;protocol=https;tag=v${PV} \
            file://run-ptest \
           "
 
-SRCREV = "73f715235967afc783e0b99c52d015dc10897fda"
+SRCREV = "437a5f746722dee04020dc8869894c1f1f02b177"
 
 inherit cmake pkgconfig ptest
 

Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12338.1798908061921489022
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:41:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eRfwTTyT;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d6231bbce7so1726712c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908061; x=1799512861; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CGk1gn6Z1x6xNsjki+H/vRZoSPCohA9p/lbTNcgcytU=;
        b=eRfwTTyTKaFtvOSbDqxlHEUox9rvVRrwrLml+eEKgALclh+OSXF7/hfTtEmFB2mIfv
         p7kfhlA8U/uvMLX3WtcSkMveVqwsPoBQU812Pcx5Xh4O0BzurMNtzXz6EDPUSkj5vf/4
         TraRrmNTDX/JN5pJu3EqnfDgXUYSiiL4MVQ/mReU6/QkB2mU89e3RHNCq7i8sS478ApN
         C02TVF03b7yLfNv8b/tkuFnMcCMc3bCAP4Bvlkljpo4dlUWevHsj4+ff/V4v0dD0QOss
         nWrKxhdlrxzg5gNRhQD8RRY/9Dabz8oB4BfbOP3fgW2sfsjSvTxt5UiFB4VZfYwCTRjU
         oBFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908061; x=1799512861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CGk1gn6Z1x6xNsjki+H/vRZoSPCohA9p/lbTNcgcytU=;
        b=djqNQPB96ZqnkVqCdYrGE57YR9mkVkh+6iGrA8LWWrGM2kFg9M/Q8n8Q0E15nXPnNO
         7FybchZXq/covGS5ZZwzxVvMPIPBhXwLlUAbdmSzkh406+sNJygdeGV6Qt+ZDm/iG7FB
         PnqZ0TrTH52dya+1ynMDZWh9wrcmHUOQxUl1qo2IpAybpdvMQiluaz1U/zOAaOwum22P
         hoamFLTgxjF0S+7V2mEUrsEpAM5zMoKjRyKackhHfgXuuVQHZ7aWrCmOO5o3uEj69Umw
         HidkxzU3ni4p/JhMxutKJvZiaPTHUFqMtUPlXWUJrmo9uC6WJ+b6mB1vsTCMV/Rd8JGa
         NgAw==
X-Gm-Message-State: AB4q+uHdWsIhVWxuA+2YVPvNIJ6MhJHFAaZqQ0fMIOIBEGZadIgeA3EI
	4udEETQmzh9EoN8S6TmAhVpSIcF50+/CzQpDyTbZzRTyUIv2vf6reYVTEWLIDEuAUkM=
X-Gm-Gg: AZFdTZecwKAKOPD3MzDxjgj19dEVqrfS669hoTVOrqgKZiSx+ZGiS9IpL5rVqZ+r72z
	ePYPnyORn1jC4TcOAXGYjhlKclP1yCNLmmG0gStSPlZGhuVHp4NRAtm8JIDFWjzz0rhgxabQC22
	BjjnJJffU9W0hZMlIRi9p6tUe4b9UtqDzdQg5hPnt1jBaYSrYvi4bD7fq221jtK79f6frSv/pyG
	BxsfwpKhIzNStQBQp/mob0CbyxNjxuqcVmB4pDp3Bmt8jHjSQwA33pv/xZs7zdPL2IKof6yKi9i
	5H3H2ngL6/dxcKW635tFzfn3Y8ba+m9nRdPgwpiHnTcsVRn5S448Al23kysPfckpp7nxEQpJ7MU
	OUJipmcxGGd83Ovuu1v+vDWcxpS7TBectU2RDhMbIFm9AzDvYEZudv7R7Jxc5fNYG2exdBXXjBT
	+p80l3gM1w2F8/Zy4/PQ+GQ7coAlTPeifj9L3rw2NmvfgBdat7PoA+n8E6wNnLFIRyRM9WHAoSe
	qnmk3HlpjphS+M04iqTj9wR+uPrB/ATwSjecBrE92yv0ZE9dSo5Zuk21xIeVYIKbCuP75xrNjRm
	l2m/Z95+5IBLHCHoIlxsVYzgqz8/2WE9KEKZa7yDN5h2HkTN+6aigGesRAn6q2TkTpYZoBPL2e9
	CfN5tJ+noVXEJgX/s2cINQ4NKZgjhOW+fQlBxB094Iia+FGwoD+9uml2/KhYnh12SfoGyzBCX2v
	iUN5qU0iwVvLWhCCtFb2zPJbfplIfaUzZpBZdrPPwOzDGm0k5SKeT94pP7RHmwXRUFbcOzECaUZ
	+EULcD/9lTQVtVJQUNEQjaXbD8qXwPCnKza9gVyk2KB21rtZHQYQ1fF0WHnpb4UAsK7iRdCeYyo
	xK18YWcCu2wECn1lkPUIg39MaA==
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr34788735c88.27.1798908061163;
        Sat, 02 Jan 2027 08:41:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm131995207c88.0.2027.01.02.08.41.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:41:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 1/5] python3-fastapi: Upgrade 0.170.8 -> 0.170.9
Date: Sat,  2 Jan 2027 08:40:54 -0800
Message-ID: <20270102164058.3684578-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
References: <20270102164058.3684578-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135271
Content-Type: text/plain; charset="utf-8"

The dependency caches no longer keep dependency overrides and
applications alive.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.170.8.bb => python3-fastapi_0.170.9.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.170.8.bb => python3-fastapi_0.170.9.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.170.8.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.170.9.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.170.8.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.170.9.bb
index 20294415d0..dcfd1d5daf 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.170.8.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.170.9.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "f73dcb3d193a2ad9bdeb811e12498bf874ca686e38443d6c674a69f423abd677"
+SRC_URI[sha256sum] = "c1297aecff12d940a4aa9f0ca5225718f728dc5dea6302b6e2a9b09d72ea7ad7"
 
 SRC_URI += "file://run-ptest"
 

Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.494.1796519030300871714
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nEhUW6kh;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so3916824eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519030; x=1797123830; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PN3g3GkRYAUPZXpLubyy/6qumv/Y84WShB7MzNY+gto=;
        b=nEhUW6khZOnPg7oBl3geOqQRFkEaeQjnJqeGUL66lK2Z0S6Thd6Kwn9/INMu5vG+Qm
         BKMBo9KVrsl6O9jyVogEtlf3UVtigTS4O+PYI+rEZtHdPyDHQjWy/eREza8+fQg/0t67
         8nETUxv5olGPnOQSnkGvZY56CeIlv609kj88L9N5XiFztYfCGgM4OmNoAllhNNAdF9NX
         bSVUboajvOtzxTVCXp3xLQmeoBXfujHlpu+Jxy45mMII3p0/7pWp56gNybCXESJDllcf
         UB/03yYK9JZRiob/6fb7pVu/Tz4/rct9oHVtkB9ZNDxVlhgN78dbf5VYMh4n+OXAVqEl
         ZQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519030; x=1797123830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PN3g3GkRYAUPZXpLubyy/6qumv/Y84WShB7MzNY+gto=;
        b=B2Jase/5KnTUBYuhTP6pYiIXffs9Dy7ij/PXh/nxSFQusBWv8SKCXYFLRXmx1JF+yk
         f9ibuqyIYfM74PTn1uw2EvrHcDqONJwRj74nYPDqKziJFmjMKGXzbwn8Hhk2zw9rLkjP
         hqkPicnrujit3iRkSD3XfcL/KLCZw1lRpBr9lxZ5ebi2iAjuLT6wD9tAWfsdB2rUc3Zn
         6KZrraHq7o99/HNYR7ssLdbdfw3x48bsx5MdswYeZGtpu/leI1EtOKe3Rc1JBvwHWveZ
         9uohy1Vi/Ug8VopBPsdNRFqMV8A53w3BJs/sGqqRo2KsBtWeaRqBRnOPZJMPIgCKz1vG
         cdOg==
X-Gm-Message-State: APuU4Z/XzNLUsKevXANfXMb8B1ZeRWGD7qdkRqmMJl2tBhYEEqbS6wba
	DzGT8E17gJkEN5QZcXG4GO+HADXlhMQgWr0tBKRbWddgC5G0TTxtzdHSAuoNv7zfZPD0VA==
X-Gm-Gg: AZFdTZfjuLafZ0p2Wv7no0tcalzmh/q61HiaQmRpaJMmIW02FnU+/zjiRqxIEnKblBA
	jGxQ1vxk40KNIFqNpQ8xX5oI2htDaSXNrMdtnEQf3t8inuUA2OYdSC50FJIMNhFKa9rTExExbSH
	aOZeBKOfShMo518UJBAXN8gGI97BqhEWvgCFCU4w8zxRANKvnqluR7ejJ3fRqjzoUTQcZnYroZ9
	4xy6Msbw8f0g4bH6iMD+7b5OEJxbFEuprvKxk/5KI18oC9OCTfBVHJlDi4FupVc/OPZOBmwB165
	4Vsux8kqncIxPEdS7TSI5eSjZvk31qPoBXWM3QH9mutEnGuOIxJnTq4OBxPIpZE3wBV8BGUGH5i
	39a0/uTChd+1vJiZIuGHC7X2tETIdejmL3mgJnotby1n1e9tBy0YLEfU0UzPj83Y/tzRMPlXU5Y
	kVhm5utZXd3eIkon8yVptS8xro96fZM6qm+N9MQDQK1wprl/OlD7CXfXjWYGUdSaA9pFl4wfPON
	zUBZfmUosvUbSyaSOtTKJFUmQz3ZiMFVWfPfDdN4D0MVSukPOyDfRlDDLRutRQGKw7NtrKa6sIx
	QKwEiIcFuvYkHdPtZrMWXCOVXrLr+CmDxyAlU2wMr3DvbFh37XWR1k6orHPjxNQxLh1EKDzu4wY
	qVUOJ0hAToSb4dqRCFRl+rbm37P9uf3ZcZgNTgwkzuwIP+BC/8Em1xGeG2S4oUiQBrZZ17leF91
	tpXAVEQYodMPOJr9jbnWjmWHb/pus0+wS+/iqKXxmFrDQbooYsS0l7537dnCzId8SUeQTsVMeiJ
	O1CdEib3i8BvQZtb5ISOKXAM3eb0Z3qOGxulh1Ke269yIurwebh6gGKG/Sh/d51YN/wLJKmSKPM
	SNSN
X-Received: by 2002:a05:7301:2a16:b0:386:2184:42a7 with SMTP id 5a478bee46e88-387520d0570mr7096234eec.10.1796519029660;
        Sat, 05 Dec 2026 17:03:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/9] python3-fastapi: Upgrade 0.165.1 -> 0.165.2
Date: Sat,  5 Dec 2026 17:03:38 -0800
Message-ID: <20261206010345.1254213-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134119
Content-Type: text/plain; charset="utf-8"

- Fix logging compatibility with OpenTelemetry 1.46
- Document CSRF risks of Pydantic's Json type

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-fastapi_0.165.1.bb => python3-fastapi_0.165.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.165.1.bb => python3-fastapi_0.165.2.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-fastapi_0.165.1.bb b/meta-python/recipes-devtools/python/python3-fastapi_0.165.2.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-fastapi_0.165.1.bb
rename to meta-python/recipes-devtools/python/python3-fastapi_0.165.2.bb
index 3094e36b13..468256394d 100644
--- a/meta-python/recipes-devtools/python/python3-fastapi_0.165.1.bb
+++ b/meta-python/recipes-devtools/python/python3-fastapi_0.165.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://fastapi.tiangolo.com/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=95792ff3fe8e11aa49ceb247e66e4810"
 
-SRC_URI[sha256sum] = "d8c10e536963d61a40379cc9e7e3dc677b4be27061aa4c8b5332dea7ec30c4a8"
+SRC_URI[sha256sum] = "ffafd88c235d7b710f37f4192ad1cb66ec893ca58dc4af7df7d40914ea703f16"
 
 SRC_URI += "file://run-ptest"
 

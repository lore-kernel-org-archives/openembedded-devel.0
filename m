Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3751.1796409176291241395
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cFzRiq3z;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b59dfe466bso1886913c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409176; x=1797013976; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwP4apZ2JPZAJEa22emlxDFUWkawuGxCKetM+hAHz40=;
        b=cFzRiq3zioYxu8Q+3LDclZmfGbBN+Z3iP2fdJ2MZ9sDACe8DVIz1FQwWP0ezRp4s18
         n6m5qF0YyvKzDrF6PHg+FnrSc7mwgh4LLAyRttPIaguAvuGfRGgQItlrXLhvke+acgbY
         aS5yWjMhHlPejYS2qAFTYJKHAKZ5bAInVbqG2J/Zs+8+SppyqwJUjIlorTbuFaySuSgq
         izD7g0SQHQklqHQEJXA92aAirW5D09WUbbVmU5YekvDWydqoRogJWuWZkiNnqaLk6zjs
         pUoiJ0JJA4PecSGI0qJZdp0EOcOzJUCYzCnIBQH87T0sy3QMUfSxpRvqbYdnXHY9rk6d
         5PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409176; x=1797013976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EwP4apZ2JPZAJEa22emlxDFUWkawuGxCKetM+hAHz40=;
        b=NbpFF9jzYZ0a/s4Nl/Fm0yCSbUpW913abx50zA91Vjc6r3ytIxnLp8UIMwLb3ERoYQ
         p8Jeg3HIW2va5zEUeQ3hLAV8jyQkjG4NWyzhfMoAXT+ihrUKqJJCwcPw1bi7PZhidJBx
         CYbI4E/CWec2kOFMNrd0eo28Gyyl3dMaFCZsVhzLzGjVR0GkQcSDXRIk3xGOXIN2XA7t
         d0jUjRwkrqe2nN0NLskfRjqh+hwkqT6SQGhZ0PDNRfglivOKZHG7DZOhWFIFgO8QOl28
         RGTaVrFLiwBHf2bpx5lQbp5KUHqfpJ35oD0f9TUyJAEgDxCOGO3MeFSQLC2cn57vdPBJ
         SYeA==
X-Gm-Message-State: APuU4Z/0i5KRRs8+7hIfMkIedG+JX2aFUP2e9JG21gcWyNHHANqI565O
	iEtERiQAakN60YTjSdJ7IAgiu6H9v8iFe6C0QUXNqoWIXWnU8i2/01HuJO4Mi1u5
X-Gm-Gg: AZFdTZc/+DB3dIJxWVQkaLGSDtSuAw+K9RkhJXeucN5/ibXVrQhDK+l8M3fsJ7Mb7OY
	4HgsCZX0vI+y5bVT1d8g9GjBPJ4aFTip63QfsBy901bPMTFWXn8cXAJcnqvJ7ZXvBBAJ+CZOgRE
	abeliUfN1z4Xrf6CyfpacIxN2BRutWSV1f+DiGrub1Xp4fe0IR8PBdIpSyURQTtxw6m2J16bgcf
	lc11h5acE2zemBTOSzPFcabV6CTXfFRnHzpa1WpW9aQGxEzSOd9brB2h9BOsvLeB91/Efvp8jNj
	X1/bgEqMatD8g3kLLDjdSjYiToFfLbEYnIqL0d1jk8qPF56h/64mI/IbFF5eCr8igBVbTPX/ZMp
	mogIo/Z8ctZXt1tkgube6uRa9q6hA2twsCTec9BIitlKUKwepM/7+VwUiMXB5aMkexJskke3NIg
	HZK3yqrYoeekryrr4A5hwTP7gB4Z2sIbbLvG0teTIg43eo6u/Tl8NZisx9X6T56mmBvT7qxqnsQ
	7gI5hUbsscyy+7MM+8mXpFiMC/ALckt7j79y9U6gZ5zED5mSa2bKgEkVG8zZRGQZqJGjWQmaqkZ
	65j0kHrihDRWEV5YD1V4FQr06QAzScQn6wX9nb2hYyx0ZKxxKSw9UaEL4qH40SK8muVLja2zlgF
	jQRqpjGi6gqQuWwya1KBI+WUkotxy7uNQ4hdOWJCyXTm56hNjHoVhkXFepAR0jmUCkkHhoxRVwr
	Kbj4SMehzk+BM1EWK7cqbAtv+miHKanqJ/XbqLhuXw0ML4dx8a2LVfleM2QBgtj0MZwcaJcTw0Q
	p40mXOVerXQKoPmPHvXbNOW4d7EkMifLy4QNcvQ5ZDh6XZucWleXBrZ4eFzocN+6VWLDTYkHEvQ
	EMXm
X-Received: by 2002:a05:701b:4651:10b0:1a4:c892:b14f with SMTP id a92af1059eb24-1b5d710754bmr2349245c88.29.1796409175504;
        Fri, 04 Dec 2026 10:32:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/18] python3-google-api-python-client: Upgrade 2.202.0 -> 2.203.0
Date: Fri,  4 Dec 2026 10:32:37 -0800
Message-ID: <20261204183246.546189-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134075
Content-Type: text/plain; charset="utf-8"

Regenerated discovery documents; new_batch_http_request() honors
api_endpoint, universe and mTLS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...t_2.202.0.bb => python3-google-api-python-client_2.203.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-python-client_2.202.0.bb => python3-google-api-python-client_2.203.0.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-python-client_2.202.0.bb b/meta-python/recipes-devtools/python/python3-google-api-python-client_2.203.0.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-google-api-python-client_2.202.0.bb
rename to meta-python/recipes-devtools/python/python3-google-api-python-client_2.203.0.bb
index b105d29783..eb0bd05310 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-python-client_2.202.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-python-client_2.203.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/googleapis/google-api-python-client"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "ae126c8e91f43c331e23dbd83bc4a8075699dd48089cebc7295f6ab2f5850fc5"
+SRC_URI[sha256sum] = "1ab7d533e189950ba7d1650949cf024363c259ff471d48f4d6c9420140977092"
 
 inherit pypi setuptools3
 

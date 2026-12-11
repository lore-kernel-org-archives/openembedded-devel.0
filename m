Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8153.1796981071662663825
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 01:24:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amarulasolutions.com header.s=google header.b=SShSboeq;
 spf=pass (domain: amarulasolutions.com, ip: 209.85.128.42, mailfrom: andrea.ricchi@amarulasolutions.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5061065e9.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 01:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796981070; x=1797585870; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=epig87y3SHvy9R30/BzcVD2zJ6VOJxNZkEs3XvTeYqo=;
        b=SShSboeq8rY9li26p9uqrCW56OfyA2Y3FvXcDjNrYKFPz+ssNF7O7j12P0XCrAcnlB
         qKaSqC0Yp8/V/nDB4fMl7SthZ6obVWK+HfJKzJfNJrGvLLBzC3bfInyoT2hSWGBqyITV
         CHvErrMQd5k+8V+iERX+de0dfQ+poTx6rjZ7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981070; x=1797585870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=epig87y3SHvy9R30/BzcVD2zJ6VOJxNZkEs3XvTeYqo=;
        b=SAg27lsil7i/lnGuqQ0KsaE1KlqxzsK6aM/bdIKG3PhqfEb45BVLoJoYFFCWgE9YA+
         K+A6ZMXV+veKHqxW8Hai9rBqvvKJVWir5EZFo9fPLT8mbwMe/qH/9mnIK+AWfKjIoBvL
         b6pLXk3kizsNuDKIwiFxBe5bp4RuEfVr9hr/HJQTdX0+9SfOv77KXNWYZ0n3WzRJw3Ui
         60dIBqDaLbhS/WJJGPvN4iqagD39b3IhHQoLla+9anuxm/W6095o4RxPhdI/HFrI6z5j
         tJ9uSASio6SIbCc7hdoIY5d64qkZWbKHB0EDhypISoX2zpBZV+HVGh98ii2S2FLMjTBv
         9s7A==
X-Gm-Message-State: APuU4Z+2YkLeDYpCJ5IPAwMxL3iWjg3IgDdwpJyj6DgH11y+ougGoFvE
	/cNCTQ3Kt+EstwmRMZ/zFjwhhnPh5q02uSl4aPmSDTCA36nlcIc0sd5teZxQ+f4DZnWXUDHhuVm
	kjErQCI4=
X-Gm-Gg: AZFdTZcz7HHm8ivehjdrLdw9B1MUydyLcjyWUZAHkmZC80WN/LyjmE8qrA+Ma2ZS1Vf
	8pJR8PljPGJvZEF77qxM9BKW8vkl/22g6iiNmX8SW9X1nODb3XolZc33j/yOknJNh8fsfpyeJsU
	e9py9ljnCwaY54BfELLP6jCHlxowRhzj+spFyw5oZGMNeCEoqNzEDrQ/+Pa9CuM1/p60F18NzIo
	2OrvKmA7cECZcC9uNzh5tEpjPQJTaz5ZYCa9e7ZmGPYOtUuhfIcjUklhwfG7jKK9V0bIzrf9mdN
	YxnvhDsu+vh46AOYs8GhgMjU7uJu/nGV874fBBN7Q0VwXhGfiCU3wfDapYrPywvm+KnleX0zQdg
	wo0WNamKiQV9Wg/JMd5yPKb9djKwK2W4ziyC2SCpW7PcmaShKy5gply5Rs+vZHGyQRC4hVmBRtu
	zu4/MY+AQGrQpaVmcVkVCpc1CzSjgDRRkhYlPveyhEWNqQ2UYDIj/Q4/ytgeci35wI1yXLb1aHi
	glbYSwmDgqzaBooeJPCQ111bffk/tNSSxF8u627R4LYXBfPrv07xjk48KAP6uRQ3HfqJRsR+SjI
	5xL2GMeFHkcU9JImlg2xDuDDgnB9VXe93BPy3ANHefCYA09xruJZmHN6Q/I7YZSJ0UrMlV0dd3O
	rcxcTuFUAWtt9bTE3yLi6AjIynSSTmdw49aGX3JuzL5D9CRuYe6vwC80pxBFOs0Umoe+YPEfa+h
	KQws/6M/fCzmibdV6GtXrJn47109fVi2r92ciaRrWKqCyRKF49hTL96TQsToAuCDi/Qo9AyTh9k
	mbxaNC60FVuDjH4WgAKbRG+G5f1
X-Received: by 2002:a05:600c:6995:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc27a54132mr36582255e9.34.1796981070065;
        Fri, 11 Dec 2026 01:24:30 -0800 (PST)
Return-Path: <andrea.ricchi@amarulasolutions.com>
Received: from rcc-ThinkPad-P14s-Gen-5.amarulasolutions.com (host-79-43-46-128.retail.telecomitalia.it. [79.43.46.128])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm34475285e9.3.2026.12.11.01.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:24:29 -0800 (PST)
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
To: openembedded-devel@lists.openembedded.org
Cc: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
Subject: [meta-oe][PATCH] libcppconnman: upgrade 2.0.0 -> 2.1.0
Date: Fri, 11 Dec 2026 10:24:18 +0100
Message-ID: <20261211092418.523545-1-andrea.ricchi@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 09:24:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134342
Content-Type: text/plain; charset="utf-8"

Changelog:
===========
* Expose the service IPv4, IPv6, Nameservers, Timeservers, Domains,
  Proxy and mDNS .Configuration properties
* Add the manager onReportError callback and answer the agent
  ReportError, with connman retry support
* Always complete the agent Cancel and Release invocations
* Fix the Proxy URL key
* Use a thread-safe std::tm in the clock
* Add agent, service configuration and valgrind tests

Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
---
 .../{libcppconnman_2.0.0.bb => libcppconnman_2.1.0.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/libcppconnman/{libcppconnman_2.0.0.bb => libcppconnman_2.1.0.bb} (88%)

diff --git a/meta-oe/recipes-connectivity/libcppconnman/libcppconnman_2.0.0.bb b/meta-oe/recipes-connectivity/libcppconnman/libcppconnman_2.1.0.bb
similarity index 88%
rename from meta-oe/recipes-connectivity/libcppconnman/libcppconnman_2.0.0.bb
rename to meta-oe/recipes-connectivity/libcppconnman/libcppconnman_2.1.0.bb
index 7aa7e465ef..a8a5007cb0 100644
--- a/meta-oe/recipes-connectivity/libcppconnman/libcppconnman_2.0.0.bb
+++ b/meta-oe/recipes-connectivity/libcppconnman/libcppconnman_2.1.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=a87a7059d580c45495c1218f53e3610d"
 SECTION = "libs"
 
 SRC_URI = "git://github.com/amarula/libcppconnman.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "7452cf8859a4eee59da1fd8f8b1aa6177073c009"
+SRCREV = "2abe9b758c7ec5ff9396259dfa5520aef0656e6f"
 
 inherit cmake pkgconfig
 
-- 
2.53.0


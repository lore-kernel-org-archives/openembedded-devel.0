Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38702.1798270089819053562
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=I2SWUwjq;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38acbc73b74so3904811eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270089; x=1798874889; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nAwoXMW+bLEj/Z5WgRuHgaVypSB15x1wQzUcZtdudUU=;
        b=I2SWUwjqgkkP5uQ8vCxsI5rye09m70wYKUpUl8S4gnWqg8Ek9HAnrkHj1ZrxkHArMn
         Er44oVanwyS6tbRV8yW4Q0WxmvmbFVEt7CxNKR0EGbZRs7D3f5gSba5t+uJmHZNgrSQB
         96o3nbm20kvMkz+rSBosXl4IuFU9L5ol3gOzVKooiYHTQUbIRcpe1pimhGTgsyP6RszN
         pE4Alyg+KrJBrzk2ooq+/vvdEeqZ457sP16vyvI7eB99iwoVo+G7ZEV70HGCXoacR+m1
         7ClPWP8cnAXI5KKuHP+Ca7qouY/tKzlv1RXmXCei+WYR4C07NRDk7SjNgRUA9b+zes7q
         4veg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270089; x=1798874889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nAwoXMW+bLEj/Z5WgRuHgaVypSB15x1wQzUcZtdudUU=;
        b=ZAS8VV2d2h7o7IhVkz+saYF7SK1z7md/FQqfy3FnWmLamzanq1kyOkb3kv1ZtA0OMk
         wB16ub7c2dUBrc5NG7hdg9l7fS+xXuqhjuUEbXK/E4Pr0Ffj1p1VXjcwxPv0hVMfcCr6
         fgeowqAl6cymnm+TkFDik5H8lG3hEtH34W5axjIdatSOUy+9o6HvFjf/vqKXS+7FVCAi
         hA6YVURIbPytf4t9D1zfYx77aMGk8ySpDxx7RxCcO78PuuK77//+Lm38Mz6msm4R+G0C
         wxijeu56/fXtBRJMR9f5AP0J4OaxYM+D2r+RZS+UEvsY5MJJBey3xRqVbKo0OHPo4J+B
         OwcA==
X-Gm-Message-State: AB4q+uGpwBcFXJ+NxkBSYn2sYyloiScvcep/Iq08jSinEWldpdd0LvwG
	WGyVXT+jn0B0TkU1eDIFvuiForzvcv28g1+whVAO0B3CdI5lGgve39M8ymblLss+xxQ=
X-Gm-Gg: AZFdTZcX8zo/l7m81XkVHaN1RlZvr9r0uHlE2DSE+rAugfc4owdBEiOCcHX47Hr9BNX
	cahy+fzwMGTDdT2ew0TW7lpIyvCWImlGq9/ALbNiJIMpXk8TKDEwEW1tqd5It64QCYGPofI9cGq
	lRRjgEW1Zpq9ZSdv5qQuwK7H1rgYbUY9Rap6ibB0qhNf+KH65m9E4s2j8H32a6A1rJe5Z93dSjj
	tx5rPkUE95rjgYLKfWJrLBRc1ooFZAoR2REZ0ESYvniR187a2BF3RnHI0GFc+tmR0qnAABMcdVx
	6KYgpLf4wdvfcqWozm/Yp/f/Wht9WFvdF1Q2ZroCeyseqJPa9cmImrC4zGkviEv63Tw3s9AnsqV
	DT722I82qolTNTBRJqDZlBtYL52Lt6NRaF11Jtp0xLJGM3edKQ2zo3HVAGUd/hQJNtmBjt3ENCU
	vwynRHMHAk3cFe1+CFv7WfP77TlwS9MhxktHXzOa1vRfHxVw0MUMnLgCMGJ5oIFCxXu0Lm2WgMc
	Fgpjx2CtFxhHkl/VQf4k8E/248mUqkintL7cvRyJzJOio5HPx4OJE8PSSQOk8dpUUra+w95JviQ
	KkW0cWDz44p8dIDVUVu5lmvTfuR1NmNpdSm6E12/zDbAs0kOwKk4NOLGTg7OI24IvxqqbyX1g/r
	PDi7VOu/9Nd5jItYt6eAHAwcRrDnWEm/MnBJ2KAq3LuTpqSZwT0SJ1/ffeLQ1LcA6nY+ZbFw3kW
	8LNiEC7w3bA2OsfIQXWFsQNaMb6kYhqN1kt+AxQkVLs8GZWkMoJmnE+cuQ/NHOWg0kf7ztqhpUE
	nKie2LCuZfDzEVpuppKSeptvxGLbFO/ngY79tRxrt5dfXanwqEmXorEMMpsRi11Ojg2mcRmGblZ
	KRXW7qnU1T+OrWd0LY2WsaDdUg==
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr12491082eec.3.1798270089122;
        Fri, 25 Dec 2026 23:28:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 08/22] python3-libevdev: Fix the ptests
Date: Fri, 25 Dec 2026 23:27:45 -0800
Message-ID: <20261226072759.648047-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135065
Content-Type: text/plain; charset="utf-8"

pytest --automake needs python3-unittest-automake-output. Skip the one test
that needs an input device with a property set.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-libevdev/run-ptest | 3 ++-
 meta-python/recipes-devtools/python/python3-libevdev_0.13.1.bb | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-libevdev/run-ptest b/meta-python/recipes-devtools/python/python3-libevdev/run-ptest
index 8d2017d39c..69358be542 100644
--- a/meta-python/recipes-devtools/python/python3-libevdev/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-libevdev/run-ptest
@@ -1,3 +1,4 @@
 #!/bin/sh
 
-pytest --automake
+# needs an input device with a property set
+pytest --automake --deselect test/test_clib.py::TestRealDevice::test_has_property
diff --git a/meta-python/recipes-devtools/python/python3-libevdev_0.13.1.bb b/meta-python/recipes-devtools/python/python3-libevdev_0.13.1.bb
index 74a66e9490..307a4e00dc 100644
--- a/meta-python/recipes-devtools/python/python3-libevdev_0.13.1.bb
+++ b/meta-python/recipes-devtools/python/python3-libevdev_0.13.1.bb
@@ -21,6 +21,7 @@ RDEPENDS:${PN} += " \
 
 RDEPENDS:${PN}-ptest += " \
     python3-pytest \
+    python3-unittest-automake-output \
 "
 
 do_install_ptest() {

Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.651.1798569917063136492
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=an4BhQKa;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1dc305320baso1385761c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569916; x=1799174716; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=clFHs3E4vqEejp9/tOkuqOOcphkW00kTjnnLP/jSJDs=;
        b=an4BhQKaVXbx388XiwQx7CjjUAOfZtGcN+lxIoJO3BJqxOdKp+TeF6MGQrYU6HJuFT
         K7p5Iukjc5tvMxOlqUUcyD4kHYy5sN+rRxt8If7WHtCR32Uc662Pw5cFJZwx1YjtwmKi
         a05pKTRiCfZulcjdLKJ07PD6GkY+z6DvLXt09yVAHyMdPsImgEL+loP24x2t/tlddhTF
         2tK5Tkr/2RHhxBmxD7mRWmQ15YWhJDnD9yq95o/RGCmJSu1VXFTAlNo9r7vk/rAuq0B8
         RPZHVneV8VFKl6CS3IkCGgeUKAxSE9iZTQItwLyfm4iYX9z6uoR3WugwtcJ/kVgLeuS1
         +MhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569916; x=1799174716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=clFHs3E4vqEejp9/tOkuqOOcphkW00kTjnnLP/jSJDs=;
        b=OAXD4ktTKo4EOlrvlBEuGnuRzqtRvFnD+O3Sufvba8dHw2CZvXiTWh09YUTDOxYu59
         gnQA2U/GDy11UuCrptFIQGZdG98v7QXkQJ3nsF6TwL7AB2AOJOLu5uWtBXHrXZ3skchF
         hV6DQrAJo6F9UV1342Ukp2NEP4+boVbCM3E3+gkru+NSMlhLYN5mEhjtxIH7j4vROT6W
         g4uWDV8qMqu2vD3bwLZEmbFSHRWXjMVLAHjCrP9QvvM6AcI/+Pcgzuxr61NS5o5D9Y4m
         +h15SQHe268nnJTyeeZQU8CT6x/rJy7XZS0QyqYGdAXnsKoDWQy5aOPBn+f0TYEUgAh4
         g/hQ==
X-Gm-Message-State: AB4q+uED1s+n3rmaQDv3O3pvPTFlIH+xfwP752cQ+7frYTL8eEGZ1CuQ
	5+syU6t+DnJeedwnNzHMZEJiTzcXG2w7nkXwTr59oesPwk113o3C0JjhPlIzabpJVyY=
X-Gm-Gg: AZFdTZclWrW+6HX2vpYhVlBdFN5MdVDD65c92HYs9mK7A55jiLwKyfp90p+2sDdkIfj
	D+/PUrAqzsJ63a4SdYrKcL6hh3LFEF0M4d0Bgg9B0a1i9wzLNbmEg99ESb32/SzunOUoRJvqx0h
	HJ5KPrI38xxSHgStVVNvnA5UTWiGOwv7Qy+BS24tfqwel7yFSCE9l+Pjou5rZ84AXOyV1CWVvX8
	tMlZ6wrc9GF4SXEie3JE+wORtZAaA7NGgkdyTFmxDBpkvmNPZMMazu5ooGdRuyTc0VJVk+R3Epq
	VxyOqYt1ftP7G/xiLIuYsxTLmrR0Bk1VFtA5TF04xyPYEr1+2hvxIEP0s3I/CMD/m2qDY1yNeSG
	D4fNDgm9hFKojIOjQgvByj2fbfczA/bxNoclVBj+memTz8or9AmDG89GbTjTVygXnRjjncYukuB
	hb2nokcVHsFrD2UFlc/2sO9XU1B+SHzi4sd6+4Sc/cS+JJEnnojoT0iRB2wAe2tSK09p8FZNPV7
	ft/2Gl0hXOWSOXHJRug2ArojnX8nlZ3GD877IYwFdjyY4HcfTanHRLNeBr46DQ9fts/INbzWT+Y
	UweWa2OfMu9SfiwPhZaZSVF2kEcv0aT4gNgX/+xQ04FosXjF0zJIMeIK2JsrCZItjHUyYX9ThCn
	ziPyrfBDeBVV9wIlRUHJSQt6R+rri/9lKIG7+hzIg2O+VZaKbEjX9V22UwIMSIAIcNLAEtMIKWh
	MwuHnzH2ppQlDhwY73/LGgTwklX6MGCmR0/IayA6iyYwBqE4gdt5MOkpJBExCsG9Mg7Xf7Cb8l7
	2kloLovRdz4QS40nXwLcUFN7qEoKmQ83IajWqv2q1POggA/JlT75Il248+itiTT9nHPdMi6EM71
	VVwBO7WZiJOU9b5ktg==
X-Received: by 2002:a05:7022:b053:10b0:1b7:8073:c15e with SMTP id a92af1059eb24-1c9b6d54b05mr25536165c88.17.1798569916389;
        Tue, 29 Dec 2026 10:45:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/9] python3-huey: Upgrade 3.5.5 -> 3.6.0
Date: Tue, 29 Dec 2026 10:45:05 -0800
Message-ID: <20261229184510.3644310-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135146
Content-Type: text/plain; charset="utf-8"

Adds JSONSerializer and SignedJSONSerializer as alternatives to pickle. A
task whose return value cannot be serialized now counts as failed and is
retried. Fixes rate_limit() allowing too many invocations with several
workers, lost revocations of running tasks and notify_result waits cut
short by the redis-py socket timeout. A timeout of 0 now means no timeout
in Result.get().

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-huey_3.5.5.bb => python3-huey_3.6.0.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-huey_3.5.5.bb => python3-huey_3.6.0.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-huey_3.5.5.bb b/meta-python/recipes-devtools/python/python3-huey_3.6.0.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-huey_3.5.5.bb
rename to meta-python/recipes-devtools/python/python3-huey_3.6.0.bb
index 566f8223c7..c710db35bd 100644
--- a/meta-python/recipes-devtools/python/python3-huey_3.5.5.bb
+++ b/meta-python/recipes-devtools/python/python3-huey_3.6.0.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5cac039fcc82f01141cc170b48f315d4"
 
 
-SRC_URI[sha256sum] = "27ad6ea17379603f3f6e97e71771f94ffbf74484dd5b73b9472c9f2bab8d884e"
+SRC_URI[sha256sum] = "31b73f4df43d647cced5a6e566240b01e9d76361064f51523730af92a4c4a171"
 
 RDEPENDS:${PN} += " \
 	python3-datetime \

Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11623.1796296563530869995
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VBWTzPiN;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so5327680a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296563; x=1796901363; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfRyKfD9ExHLynmIIDIlHfw3A5pRfgXejQTik2N4duU=;
        b=VBWTzPiN9+BK/fUUkTuqHC8h2xkUvwkvtxQY+pNG0Awv77MlDIZ2kF5C+QyU4udExp
         fDjekiIpFX9agySVECX9nGtgJ8XWbbHl/T3bkq823tRVTzcebH0AMCV2G6As5ijZm2aK
         M1zlLmZACqZsJbhZbR3FJsLEVzqBFXRYouG4Z+cpxToDbOs9rK8ajGK46z1ASanDLNr7
         P6DfkP68rJbro8mavy0DWZO+xXHGvyQq5xixMSRnfO7xaeDKveTFkfbjg/hfzGOZxqv1
         oHBaTiTj3y49aJpztE4nrjETCSLdh3A3i0qMMm6z/IQ5aiVLGPcOrSS21P2BdlKRBMiV
         cQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296563; x=1796901363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfRyKfD9ExHLynmIIDIlHfw3A5pRfgXejQTik2N4duU=;
        b=CP+GDpJOJJeJpQhBmn1p2wOOp9jYZzb1i1jCrCWpm/3KqM4/oynAiePqRcfRXEiuuY
         nsje0mDBKfEUkr7Y1Rr2zILtDRg/M06HnqVGER9E9LbwWqcERUTTB6Dt9NKlqvtBPJL5
         X0DwCBjNiQBA5DDiBfMrD77ZgdQ0z00i+gSxWULYqxQByFRLrWOSOIKdj2n7BfRXu0S/
         U6Vq/JS9jAZqazFL1nQmvHnuwcIyziaDJuil6oMKBbvyTzB+QuF4oBEs1kRJtdrsAKr3
         GCE4VKO1PkC0gMlfV8ltTQKxoJhDfRUcl/KylJ+3D2oe6z8PeSnwk6mY4UAEnCMuLZVC
         rUcw==
X-Gm-Message-State: APuU4Z9ZEC/g7o3fWFkWUZV2p+VWV8NIXj50Gkj7WYbHxjtd07MjxxNR
	zZoPQTNSjsFVLw4WAik7RgSxL+KCSrRhZb0c5KtJ42nJhKyBsvmyhokGhYSckFML
X-Gm-Gg: AZFdTZdvzPMOqiBgLdiHFaEt3VP77Pw8LE9HxwDObBAYrkXs59VXBlw9gOtoT7I7Uzb
	xPEQrwn+xZhIIJdJySpTwr7Z+snU8BG4imGkb6hJ83CjZmGAejL749ZaellW+PfJ2rxo3C5M7aJ
	x/lg0Dgdoa4JAuiAnM3YL1gg7milSHYyrIs0+QJlnitjoyutJ2/Sb4rG06uRPHHjbGX3Qxq0ZyH
	C53I9MgL8X899se30GP6MA4dSb9TupN0DalVI8keqfhH7ZfIYOcID7/KYJnwuA+IAonzG7uk1A/
	xGC+ITesJcYYD+bhEqn8jZN3W4eKk9slGTDvIewTRxyUAPXM67ODkV63RgOP2NEPqpM6W8T5ktO
	DSSJOyIO530IOLhqA3fLwWhVKPH8qjgUpqwkCo743uRn1bDKtuq4nTH3g1eUEqgC0pem1nK+et7
	qTABhuLNKSN32rAABxMuZEM54y211o7UbpdGxzvFvXl9iv16QFFWZJOkMriy/Dh3WeGgjruobVs
	VKH3qL4cPnt6iiDyCX2BLJ1kkOpuLI/6qz7TeQWjEzh9IrqTu48BlfXOr30f/wSeJ4pLfWfPBCa
	iL8U5v8ZLAVA2c0jOVgq3sM1D8sZJN7c1pCtOk0lAwi+fqzGMt8GynkP+7gUer4abMi+rp50R5j
	a/D4OYFiQmP7qXl9ro5k70A==
X-Received: by 2002:a17:90b:4ccb:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b41c8d95e5mr43480954a91.18.1796296562936;
        Thu, 03 Dec 2026 03:16:02 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:02 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Martin Jansa <martin.jansa@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 34/95] pcsc-lite: use nonarch_libdir for sysusers.d
Date: Fri,  4 Dec 2026 00:13:05 +1300
Message-ID: <20261203111406.4182597-34-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133924
Content-Type: text/plain; charset="utf-8"

From: Martin Jansa <martin.jansa@gmail.com>

It uses pkg-config to query systemd's sysusersdir which is defined as:

sysusers_dir=${prefix}/lib/sysusers.d
sysusersdir=${sysusers_dir}

Fixes installed-vs-shipped in cases where libdir isn't 'lib':

ERROR: QA Issue: pcsc-lite: Files/directories were installed but not shipped in any package:
  /usr/lib/sysusers.d
  /usr/lib/sysusers.d/pcscd-sysusers.conf
Please set FILES such that these items are packaged. Alternatively if they are unneeded, avoid installing them or delete them within do_install.
pcsc-lite: 2 installed and not shipped files. [installed-vs-shipped]

Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 2db687f33e3190a54ad5a59f03cc0b852467db52)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb
index daa1b78304..8fa9f1041e 100644
--- a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb
+++ b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.1.bb
@@ -44,7 +44,7 @@ FILES:${PN} = "${sbindir}/pcscd \
                ${datadir}/polkit-1 \
                ${systemd_system_unitdir}/pcscd.service \
                ${systemd_system_unitdir}/pcscd.socket \
-               ${libdir}/sysusers.d \
+               ${nonarch_libdir}/sysusers.d \
                ${exec_prefix}/sysusers.d \
                ${sysconfdir}/default/pcscd"
 FILES:${PN}-lib = "${libdir}/libpcsclite*${SOLIBS}"

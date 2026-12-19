Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10358.1797657137604386533
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xyQmpGkt;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so4493233eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657137; x=1798261937; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFmRRQciIYTYa2eRTIZ69dWtc1zlEt+7WPI6QTJwQ9k=;
        b=xyQmpGktK9GlHRrq0Ozvonp/F01YnOTFz/nydYUU2r2t4/d0UUaFuSKpXRYdzq9nQW
         5jdkKG+2uZrhArZyzxU+fN0Z2H0Ki/jTY37W5D4uDW6Y7rsrSsf+sRtVNnkW/D8W5DEG
         cX4rO8KZV+kkjCw4GLnGcOVKb3jEcPTDx07M6Yqaq8iI/7HaFDVw1eflpUSyMqM7WFY/
         CmU5WlQBeNn24ne3Pp4dyckgfx373r3iXEoMSoVTR+RWo+TWRx/dAdX1bVjMGVj6iw+w
         9YiAuj5SelTcZgEW2OKdhd1zK7pgDBftrxZQiklhIeY/ZMT8fWodUXJLWTCuuYrJKsLR
         5APg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657137; x=1798261937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFmRRQciIYTYa2eRTIZ69dWtc1zlEt+7WPI6QTJwQ9k=;
        b=vRu7/WY7jbLBxJQMmF0L+GskNOfFJ3jmvQF0wby/ODOl8GHTUWmYsxJcyFNFdczWpB
         gPZ1fyVRvPvpf+EOU7NkKX0JeZHaQwEbOJVhYAOPFea93UWBbgr25+dZuvH3aspl+TjB
         DYfWI1bcUm7qdeqXWzAr6rbUZipWeDlLoNvWLld8glyQxi2YHe5roaZo7k48FF7tAg8z
         Ps3WUzeUhxNaxDHMmNybpfolL+tIj3ftnjuedxUUXpo2R3Jt4qi/Fuop7vxWBQw9pz+f
         8bufDO3QmQzDiR+nl6cYrz7CRVTEVW4FX9WLJ4VRG9BspDGrOEYigNvQBZWaIpXq3hlS
         /Ibw==
X-Gm-Message-State: AB4q+uHw8j+6LXDeZZTmv21vA5kh2Mz3385qEAsN2sRrLabb1m85lJLn
	Gtmwzh+3+G2a57TdXRoR5fKcI2Q9W1laRPQNsqhHbI44VlMIrV+TxjDNgB038Ve8wVg=
X-Gm-Gg: AZFdTZcY1GlR8rNKb/3Zq8TG/YNbm2359migrz9u5992um+sAz03h/cCrgeEKDfyGW8
	47R6IRwP0ILedGj1jObgjc8WKGntfvMKJ3Q3B/B/zc0pmn+WuzNAoayTOb80OkPTGnT72cl8/Z5
	HDovHgOgC4mDppxhcMRFyjA950f1owyshEhHvhMNlMvDZ6a9iBjcZ1sJ65jXCF1C+xHdmuyCA78
	GChOx4YwfgtyaqitGTfikxLK69Qd6NStpaApxRNgbEJ6tzZW58qMf678qee9d4HP3tl8nMRcleb
	j0bq4RpBfVVCaaEfr0InYqOD/1nuFPY4LwuE/Yqqyk65oFJaMkLqvWar/rBByMpmIvebQgMlKuL
	YMMfNzC1UgdcWdki1qBB3pe9V1axeddGhwq0QPNw9PojF2NEjgfNdPxs9zRdI1EhtLIC8e6oEnz
	TY6ga4+WKETMOEE8/wODyfhYkUJfGGQQYwPuzPLRrJV8llhaxo6Ae/iICI2vmTZPwnBr3yY5AJo
	X471NoXI7rbxoyfzvvMoeRUfGueu8IDT0yBfY0xf8oL09nwInJmMLPF6s9MVf/5QvgM/Fsn2V/w
	c36rRw6xoaSm3WL1CzTs16qCkzAza8mZMvsP4iCmoJDXQlBPFj7dxd9gFo6bBro1CM5YUgYV5fs
	hHooD50BTCJkNaTxrwWShcQNJuCOLmWTRO8EJKfFURsupFw4UgyQ6m59w3acp6O3Pz67ytSSCY2
	da/GMLd5cIZhD1zG6t6T3yyDHIpuV9oSXL9uhaHoP/o8cdqVY6h2ipkjw3qYqBzmULJubiw/x5n
	ugvaNyfCcHxtLMmYFERNSFOPZ/+DEODKy4ynC93oGaen89XTrEKRxF2WpBNZwwtYMcQNrxSV6RE
	ZURFgdBci5Qjvl7AbvYyISF97Q==
X-Received: by 2002:a05:7301:1e8f:b0:387:4867:8052 with SMTP id 5a478bee46e88-38a99ce1df1mr1217562eec.0.1797657136997;
        Fri, 18 Dec 2026 21:12:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 31/32] python3-virtualenv: Upgrade 21.18.1 -> 21.19.0
Date: Fri, 18 Dec 2026 21:11:43 -0800
Message-ID: <20261219051144.75146-32-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134698
Content-Type: text/plain; charset="utf-8"

- A leading ~ in VIRTUALENV_CONFIG_FILE expands to the home directory.
- Security: pip seed debug logging lists environment variable names
  only, not their values.
- Boolean options from environment variables ignore surrounding
  whitespace; RECORD includes __pycache__ paths of copied seed
  packages; read-only wheel images move across filesystems.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-virtualenv_21.18.1.bb => python3-virtualenv_21.19.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.18.1.bb => python3-virtualenv_21.19.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.18.1.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.19.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.18.1.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.19.0.bb
index 997b5da59a..b136adbb2c 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.18.1.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.19.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "a7bd065c3ac0c1d22f541065acfe4eb9ca047adac454d2585e8db0a77d4ce116"
+SRC_URI[sha256sum] = "123b198e16bd4700b02c01513d1c3c4e97fb0efb19cdb76c434bb1a3585e9d05"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling

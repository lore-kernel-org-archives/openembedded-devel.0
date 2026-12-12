Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34462.1797079354734348575
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:42:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rC3KP7iu;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce150734d53so972037a12.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 04:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079354; x=1797684154; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kiG+S2axnyHAoaZuS2PpLaJdIWdEe79ygL1SrlCMtK0=;
        b=rC3KP7iuQ4e0JIqeCIdPywHW4SErhnpGMl3ZRPClmg/oxOdpldsS4g7h81cLUn0YTw
         NH3MOjASmVVe3OTf8/zV/pa1oa14542Z3WpSkjYCQxKk/DmzOn6pnl27wP/PEkv8+DBc
         Etn9ubgoIE4GilzHcK8yUXglIGq21C6ILgmRdKZ6VIAiTN5NnZ1UzACIGBoSlRML3sLi
         oCQVhnF8L0OoRBv5S3rJZMMDV9J62MtjbBjQ6ULcPh3PQG4epIV25bV/wFx9ZBiPbUzW
         4SzAh9RDp7nvnjseXsvpDu0Bkt3XU5DBzYrMyQVUrvP6EjutwN5FNkONnzrxwKx/5t6W
         lxNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079354; x=1797684154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kiG+S2axnyHAoaZuS2PpLaJdIWdEe79ygL1SrlCMtK0=;
        b=wjU8vutTrwsWaTYl/UfGwc1f/BjHy87hxwG9MgLByvuRfu8BF16MvcWVdVHAtVOIO2
         1YWcNnC6tYYB6JE8ILhkYmp7wvkpOBcSsmlg7fY6wF1xuwPDp8BPAZbX0XfqdbdMiOtl
         li5QatHlzUuRR2HZ/O3TWCOt42rBkez7LLCJEQrDj1L4D/p7V86mx2pMrN/3zCj6UrWV
         2QiQH+ySRgE48QVoYpOvojThX0n8Bq0kXElCSFIrfMFFJQ1RT6xLwR7ZDl7uRKVi80FY
         mhu/axQVepaGyPuJy44Ej07ZSo+rwiJkfdQilBP4nIR0aA+RZs21hm3NYNagjlq+rI4k
         3owQ==
X-Gm-Message-State: AB4q+uHBWcJsGkv99rljSTbKVpllfae14GXxgVqEI9VWiAN5e2R9jADA
	8+5I4ouVw/RsYMZYoQbmOFFLbS8JiXa2vKYfB1V0BZLxpA0RgXvlr8kimhVKtA==
X-Gm-Gg: AZFdTZdfm5m+THdYZD6xBZYm4pSS2txECXmjOftwWLntGDks7mpd+13uRNu9hyISVkU
	BHuVkZmdPXp26G70kbrzUXWtSBovEPU2cuUrchtxYT9WJvivtEtKal6WUL9VjxeexhyBio5uZxW
	O6KPGPoYQF9cMCY2OK/TdisOkX3izpinM50P+yLweaY7SFVOyyQPuqKPGDZJG0HDMMdLEZM5g9E
	e2wo+wvr2YwTmIuEOyYgRqIrusuCTjYtcWMrhuXeXLsJf7pSZRpkmqJJoLVW4CKjzJLiFOVWkxm
	uMV5nQFsjlK79HifduZUTvsU4K7vQ4A0/o9qkmauwgtTwYRxNrR+NKJkN8cmiPQ/47x6O/0dPy7
	/YJKQBqufz8/j8J7gRAg8S3iA5+g7f630qEo9+ONiQbljTztOQTO0UOTJkQDme8+qydMNziDC6j
	MDelY6h0WY7+ur7Dn/sK99uVk96Nfbx3K2CI5BTg2xavCyR2RRH1RfKcvVOXYRFmd0trNmBOwtb
	cGda8t6kwhlE/QtHOYa2IrCvnYigFqTOe5049Z0fsRlUSnw9uFY3zEln2sT92EjI6qAczNUDITW
	AhgfuHQDjFFYi1SJip7fIFVP5uogahWFgbQ2HyO+VTG8vXO2fESwLwg7ANhAX88n1yuvpHhdrrN
	1BcU3TS4lHny9OGDmfaFy8Qfc
X-Received: by 2002:a17:90a:dfcd:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3b8e9d2f593mr521611a91.1.1797079354165;
        Sat, 12 Dec 2026 04:42:34 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45a3cadesm173051b3a.57.2026.12.12.04.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:42:33 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][PATCH 1/3] open62541: upgrade 1.5.10 -> 1.5.11
Date: Sun, 13 Dec 2026 01:42:24 +1300
Message-ID: <20261212124226.542234-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 12:42:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134386
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/open62541/open62541/releases/tag/v1.5.11

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../opcua/{open62541_1.5.10.bb => open62541_1.5.11.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-protocols/opcua/{open62541_1.5.10.bb => open62541_1.5.11.bb} (98%)

diff --git a/meta-networking/recipes-protocols/opcua/open62541_1.5.10.bb b/meta-networking/recipes-protocols/opcua/open62541_1.5.11.bb
similarity index 98%
rename from meta-networking/recipes-protocols/opcua/open62541_1.5.10.bb
rename to meta-networking/recipes-protocols/opcua/open62541_1.5.11.bb
index 8a15454f04..4e78e5b178 100644
--- a/meta-networking/recipes-protocols/opcua/open62541_1.5.10.bb
+++ b/meta-networking/recipes-protocols/opcua/open62541_1.5.11.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "\
 "
 
 SRCREV_FORMAT = "opcua_mdnsd_ua-nodeset_mqtt-c"
-SRCREV_opcua = "93c3bdfc9ea4718b503c6cbf57876237addd0f2c"
+SRCREV_opcua = "0efcedd79fde32de822acac48d1fc38007cea9ea"
 SRCREV_mdnsd = "c1be962b37e4b952625d9b0a873e5ca619b1a35a"
 SRCREV_ua-nodeset = "257db9ad98ee7ba4b67d3500b54bfc9d744a36af"
 SRCREV_mqtt-c = "0f4c34c8cc00b16cfee094745d68b8cdbaecd8e0"

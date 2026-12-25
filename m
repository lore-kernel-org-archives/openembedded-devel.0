Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24554.1798190934635511993
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:28:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=M/eg+G6v;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1630112b3a.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190934; x=1798795734; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l23YLVNzJ1U+pwejg0pV4pMx5Lb3KVCx6u2i0QGr/wI=;
        b=M/eg+G6vDooZJunsu6xADjOSeVHi8d8wVPNUE7OAd4KPqe5jawiwlVrCKEX0WuOvSq
         1P5G5q3jLW+OYM3HwlMKqX8end45nnH1zkDlNK85awftlKODHNad9Imd/k/zHB3JyxQK
         2X6/gfaXF7DdP9UdgJGC6kMJCeqSxVJ8wWSZBTOWm2U4REzzUKFuW/kv3qfvxkMywxnY
         GNDGyKmtNZKChBJsZmkBIg/GlgkWgx8451POUFAL+HLb0AoyPmub64u74P19c7YMuIaz
         ctiyn5BtgTP2WxhmGlRGVQCD3u+90uCg8dUO9cUhszc1CPsaGL6x///1ef4HlQw+MTor
         582g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190934; x=1798795734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l23YLVNzJ1U+pwejg0pV4pMx5Lb3KVCx6u2i0QGr/wI=;
        b=SqebT52pejDCgzdL2G9Mb98AUKAviHzPjrwKRYVTiywXtQam4o0b4KFL4f6WPENEOY
         0EfGliX8bAHsG5aSRkE9EPRZUP+ePwv9s4Mx2l3JOhfHMRuQGif+bugPXsjwHEvm4F6o
         1EG7fzMxrJfbAHV/egMh+3xbZdZzw89D/u9JGhpsbOuZo8HlhNR6F1mWRFlW6IsbbhAd
         l3dB8kBcnNyQUjsHvdwZlpWZoBrH5v0FFIWHyBKrvGqnQ0D5k2I5HG1fMuxyvfXFNdyx
         HFQAbIusXzeSG4T3NMUAXIiMPLihtjP88IpgTHR85tmpkawGhtmh2OLeLBwm854aDfS1
         EpRA==
X-Gm-Message-State: AB4q+uH09Emggc6w4GuNMqp+ZQY8DY2+NOyNe58XSEP0DLVprYm3/q69
	Rl3ztBhabgfIbWrybIUA1lKUwQhY/euhOOD9OWIMjTN44LH6wjk5EeWcLSj2ig==
X-Gm-Gg: AZFdTZejP38vJb+wLMdbSv+JQV6w4RwZu4lOqnCX/2WWFBiiBUW6eDbHymmgUcnwpHr
	6ciTyEbfMQInzMI9QwHfeSW7LZcqnORLWiNnZTVWJv1lMYRgTBq8asvt53ICRhVgmrL76Bg9hdU
	LpNd+Fa3/7AzFzVkM3S5t+kBW33U+ZPt2h2rM3JC15Quqi24x3o982nESPMTdTfllIp9NiyPBGl
	JEQv9hNjq0xfIgB/QRqMX3HJknG15zBbxRaOx6vJ5lgX8QCLCcv9ShVIbMWLGOZDceIY2xVMt6v
	PE7xEQQBGDkhUAkR6ejclffp36BltJsnw3rhhrD8lM+WNrOPNFGKwsRlcr+WbHKXnu6g9oDDcdv
	eyem21valoE4epUqJR2t2x9aHF4JC4oKc80AHWMZoOxVCdmsjwCfyhzha1V6jNFPscjSu7jnzAG
	b72w3jg+KzXWrkoViiMyfS3d4Jzrg5Emhzt71OUjwuCGLwbJzW9hEpTRu347ooVDnPn0cTXJGyR
	QPRcR4Fu5m1iqeU7gcujjihFXDNEln2IIWXpAiAIFfj4CvR6C/Hrg22vviBgTO6AziycoHJswtK
	7trCgMCvaZ337ey+jNyuFTLL+Emgeyzki/GL311lr2K9WPWkCTjfoYBoxAbnScQYu6vfrdZfaXY
	zWiu+ynFnQqJzGbbBrV+1KGIIyklP2tawsvxoGi8mmaCl
X-Received: by 2002:a05:6a00:3d54:b0:8e2:3d05:bc21 with SMTP id d2e1a72fcca58-8f274d9eb79mr8201908b3a.10.1798190933795;
        Fri, 25 Dec 2026 01:28:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:28:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 2/12] ettercap: patch CVE-2026-129431
Date: Fri, 25 Dec 2026 22:28:32 +1300
Message-ID: <20261225092842.1485070-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:28:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135024
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-129431

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../ettercap/ettercap_0.8.4.1.bb              |  1 +
 .../ettercap/files/CVE-2026-129431.patch      | 98 +++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-129431.patch

diff --git a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
index 8ac3c7703c..c25ab1a69c 100644
--- a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
+++ b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
@@ -27,6 +27,7 @@ SRC_URI = "gitsm://github.com/Ettercap/ettercap;branch=master;protocol=https;tag
            file://CVE-2026-125400-06_2.patch \
            file://CVE-2026-125400-06_3.patch \
            file://CVE-2026-125400-06_4.patch \
+           file://CVE-2026-129431.patch \
            "
 
 SRCREV = "0dc8409779f3a09cbfff4434b9a4d7b33480d88d"
diff --git a/meta-networking/recipes-support/ettercap/files/CVE-2026-129431.patch b/meta-networking/recipes-support/ettercap/files/CVE-2026-129431.patch
new file mode 100644
index 0000000000..8c98641bcf
--- /dev/null
+++ b/meta-networking/recipes-support/ettercap/files/CVE-2026-129431.patch
@@ -0,0 +1,98 @@
+From 5392d13b1a46c9c78300b56af07f2c54967998e9 Mon Sep 17 00:00:00 2001
+From: Emilio Escobar <eescobar@gmail.com>
+Date: Fri, 13 Nov 2026 02:07:33 +0000
+Subject: [PATCH] socks: bound user/pass lengths against the packet end (heap
+ OOB read)
+
+The SOCKS5 dissector read the username and password length bytes
+straight out of the packet and memcpy'd that many bytes without ever
+consulting the end pointer, which the function went as far as
+discarding with (void)end.
+
+Since packet_disp_data() allocates disp_data exactly DATA.len + 1, a
+client packet as short as 05 FF 41 makes the username memcpy read 255
+bytes out of a 4 byte heap buffer; the out-of-bounds bytes land in
+PACKET->DISSECTOR.user/pass and get printed by DISSECT_MSG. The
+password length byte itself could also be read out of bounds.
+
+Validate both announced fields against end before copying, as
+ec_ldap.c already does.
+
+Co-Authored-By: Devin AI <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+(cherry picked from commit 971807527d0adba6a61185c330029bcb7d275019)
+
+CVE: CVE-2026-129431
+Upstream-Status: Backport [https://github.com/Ettercap/ettercap/commit/971807527d0adba6a61185c330029bcb7d275019]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/dissectors/ec_socks.c | 48 +++++++++++++++++++++------------------
+ 1 file changed, 26 insertions(+), 22 deletions(-)
+
+diff --git a/src/dissectors/ec_socks.c b/src/dissectors/ec_socks.c
+index 8664982b..962fc24e 100644
+--- a/src/dissectors/ec_socks.c
++++ b/src/dissectors/ec_socks.c
+@@ -49,10 +49,9 @@ FUNC_DECODER(dissector_socks)
+    struct ec_session *s = NULL;
+    void *ident = NULL;
+    char tmp[MAX_ASCII_ADDR_LEN];
+-   u_int16 d_len; /* We don't want heap overflows :) */
++   u_int16 user_len, pass_len; /* We don't want heap overflows :) */
+ 
+    /* don't complain about unused var */
+-   (void)end;
+    (void) DECODE_DATA; 
+    (void) DECODE_DATALEN;
+    (void) DECODED_LEN;
+@@ -106,26 +105,31 @@ FUNC_DECODER(dissector_socks)
+             DISSECT_MSG("SOCKS5 : %s:%d -> No Auth Required\n", ip_addr_ntoa(&PACKET->L3.dst, tmp),
+                                                              ntohs(PACKET->L4.dst));                             
+          } else { /* User/pass */
+-            
+-            /* Username len */
+-            d_len = *(++ptr);
+-	 
+-            /* Save the username (take care of the null termination) */
+-            SAFE_CALLOC(PACKET->DISSECTOR.user, d_len + 1, sizeof(char));
+-            memcpy(PACKET->DISSECTOR.user, ++ptr, d_len);
+-	 
+-            /* Reach the password */
+-            ptr += d_len;
+-            d_len = *ptr;
+-         
+-            /* Save the password (take care of the null termination) */
+-            SAFE_CALLOC(PACKET->DISSECTOR.pass, d_len + 1, sizeof(char));
+-            memcpy(PACKET->DISSECTOR.pass, ++ptr, d_len);
+-         
+-            DISSECT_MSG("SOCKS5 : %s:%d -> USER: %s  PASS: %s\n", ip_addr_ntoa(&PACKET->L3.dst, tmp),
+-                                                         ntohs(PACKET->L4.dst),
+-                                                         PACKET->DISSECTOR.user,
+-                                                         PACKET->DISSECTOR.pass);
++
++            /*
++             * The layout is: ver | user_len | user | pass_len | pass
++             * Both length bytes are attacker controlled, so make sure
++             * the fields they announce are really inside the packet
++             * before copying them out.
++             */
++            user_len = (ptr + 1 < end) ? (u_int16)ptr[1] : 0;
++            pass_len = (ptr + user_len + 2 < end) ? (u_int16)ptr[user_len + 2] : 0;
++
++            if (ptr + user_len + pass_len + 3 <= end) {
++
++               /* Save the username (take care of the null termination) */
++               SAFE_CALLOC(PACKET->DISSECTOR.user, user_len + 1, sizeof(char));
++               memcpy(PACKET->DISSECTOR.user, ptr + 2, user_len);
++
++               /* Save the password (take care of the null termination) */
++               SAFE_CALLOC(PACKET->DISSECTOR.pass, pass_len + 1, sizeof(char));
++               memcpy(PACKET->DISSECTOR.pass, ptr + user_len + 3, pass_len);
++
++               DISSECT_MSG("SOCKS5 : %s:%d -> USER: %s  PASS: %s\n", ip_addr_ntoa(&PACKET->L3.dst, tmp),
++                                                            ntohs(PACKET->L4.dst),
++                                                            PACKET->DISSECTOR.user,
++                                                            PACKET->DISSECTOR.pass);
++            }
+          }
+ 	 
+          dissect_wipe_session(PACKET, DISSECT_CODE(dissector_socks));

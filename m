Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24502.1798190942074847240
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ffWxV2NL;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2241686b3a.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190941; x=1798795741; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+TAVwWFNFfS0OUjcPBsFrsWCKnoYNbgNL+FGfvlFR4=;
        b=ffWxV2NLxxVzwtHWFr8QDYIbo/60lc4h0HqaXPvyloIr9W5EwFL9SAbpY9SZBGZ+uE
         uvAd+qI9WxfYeL5LtXpWdbttd3avWRFjRk7M0/akHb0s/8hi+pQNZFrPYxYW/llVWbkA
         2n7uODlh8D83xczoLbEHgITVctPynPy0wTvtQf8QJxMuNFir56FJaxKvAS5A8xIzRLbL
         f4j2Dlr4x68ihJ/vi4k8ZG3XxIiCCRhUIy5DQGDsEnKrwlyafYn5ezn9joaHw5f7K7rB
         upz405BWv2P8Uwa5CYeReOJU7ErxfZq+1LMR6Ozgu0lX4GbIURuqCCGmpQ1MoR/QRPHc
         bw8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190941; x=1798795741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+TAVwWFNFfS0OUjcPBsFrsWCKnoYNbgNL+FGfvlFR4=;
        b=xhdhqOMBTUOLQWInnG/oU67Mvt6Y0D3pTBzkOPK5/Xg+XAMFnys9zWEJE56TaNioaD
         lEqbnFM5M3AMd9T2VUrrmj1vJ04MX9UAbai+0LiqyAP21MI1mrLp0pz5LUhJfO7EgSne
         L7PjbEnmd3RoafcPdjub+5mti5CNorEyVmzR7uWmET5FvYn6p53Y/HmKPY6KuETxwmfN
         7evo9nMgDlPNR/NdVVXKYOBdoaUYjdhzsGvPhwoY4p+dDIuu1iwXVjGpPLQHaZoa7y5b
         jWMb30ZqIqzKxk0SKwx2vifW2bfPoEcVjGrZ3K1u2YaFgMbeK6teqpbrq/hajz1MN+lR
         TV2A==
X-Gm-Message-State: AB4q+uFBewCw6Vk4Yg/T67vDB35EMUGvLSrBTo2wrGDE0EHx807CIl3E
	UyuAZ0dY2ybrcsAv/X9cLdvN8XyzdfyhaFpryq9canze2YrsrbJahdFDCji8GA==
X-Gm-Gg: AZFdTZf9/Up+2WvuVEnxWA+ig1P5wSaow1NvGBlE4WvhywF5hR5eXg+GnmuA2+OHqC4
	e8Wqwwmn1lDsBu70LCjh9ZimUvcuWSH0uXjMTo14gZfKnCmi8hZB1L6w8pJso7UwDDytSrbOIAw
	HgCVbx+E/gIXyLe7+rfWlJ/E2EGDQRH3Ujh8nmAHKnJTgfqw8arc5WEitxUVFklJ+4tbf/BE+9m
	a9etsiRQroHxQMp8IqI/Y1+uAnda1gE2K1tiLDn91A/0mtIyfC6+xVK1Uq2iqdYJgNKiv1amT6x
	wEzbOI35ILwq6eCimzJfNgCjOfzHh1M9wLmrFmjGFcWL+pnXiCG6t+295trylBFhYp7X9cKt5vD
	XQ+OFq9/sMwkr//+IZZL9Hd7brDbiasfBsMAjzoipq83+FViR/3LuJT1tnvybbnp4+ZsgVBCe+6
	GRLSBS5hBsFWrY8vDLq4mEc8cf1cm8nelhqtDVKfH/wzuLGsnmsCXYchyh/g9INwLMcrT4//lyo
	RseHimBSmrfkikbvbTHXxTJGwvudOHp7lXVc8feUl1R/oIL3HgkpepfpBUbR9MAWeoD+JoQyg0l
	s4t6u4upfbM9fyXibRGfOUH1estYoU2+OIlvyd5t8X9t5EBt8RRiHdwF2OFlLN2bx+a/VAhoCnq
	kBIh/jp7dJSa7tXNiA48Y4rrqjecXO7hR9pKcw03y3XLFJJl93xsHPe2y+qaFf/cUnoS6
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr9246371b3a.34.1798190941387;
        Fri, 25 Dec 2026 01:29:01 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:01 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 5/12] ettercap: patch CVE-2026-131854
Date: Fri, 25 Dec 2026 22:28:35 +1300
Message-ID: <20261225092842.1485070-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135027
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-131854

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../ettercap/ettercap_0.8.4.1.bb              |  1 +
 .../ettercap/files/CVE-2026-131854.patch      | 82 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-131854.patch

diff --git a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
index 1585db3e14..d3406d2551 100644
--- a/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
+++ b/meta-networking/recipes-support/ettercap/ettercap_0.8.4.1.bb
@@ -30,6 +30,7 @@ SRC_URI = "gitsm://github.com/Ettercap/ettercap;branch=master;protocol=https;tag
            file://CVE-2026-129431.patch \
            file://CVE-2026-129432.patch \
            file://CVE-2026-131853.patch \
+           file://CVE-2026-131854.patch \
            "
 
 SRCREV = "0dc8409779f3a09cbfff4434b9a4d7b33480d88d"
diff --git a/meta-networking/recipes-support/ettercap/files/CVE-2026-131854.patch b/meta-networking/recipes-support/ettercap/files/CVE-2026-131854.patch
new file mode 100644
index 0000000000..88ace6a523
--- /dev/null
+++ b/meta-networking/recipes-support/ettercap/files/CVE-2026-131854.patch
@@ -0,0 +1,82 @@
+From 989e54699960fe36b42d31db3ae1105cfb0322a7 Mon Sep 17 00:00:00 2001
+From: "Emilio A. Escobar" <eescobar@gmail.com>
+Date: Fri, 13 Nov 2026 12:36:24 -0800
+Subject: [PATCH] Fix heap over-reads in the MySQL dissector
+ (GHSA-r2hv-j478-3cfg)
+
+The v5 banner path copies 8 + 12 seed bytes from offsets computed from
+attacker-controlled fields without checking them against the remaining
+packet, and the client login branch advances ptr 36 bytes and copies a
+20-byte password bounded only by a trailing ptr < end. A short banner
+reads ~30 bytes past the disp_data allocation and a short login ~19;
+both are hex-encoded into the credentials ettercap prints and logs.
+
+Bound both seed copies by what remains after the version string, and
+gate the +36 stride and the 20-byte copy on end - ptr. Also free the
+not-yet-stored session and ident on the new bail paths and the
+existing malloc-failure path.
+
+Co-Authored-By: Devin AI <158243242+devin-ai-integration[bot]@users.noreply.github.com>
+(cherry picked from commit 56101d9ebae0179a53fea6778759ed60c970dbed)
+
+CVE: CVE-2026-131854
+Upstream-Status: Backport [https://github.com/Ettercap/ettercap/commit/56101d9ebae0179a53fea6778759ed60c970dbed]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/dissectors/ec_mysql.c | 21 ++++++++++++++++++++-
+ 1 file changed, 20 insertions(+), 1 deletion(-)
+
+diff --git a/src/dissectors/ec_mysql.c b/src/dissectors/ec_mysql.c
+index edeb97dc..48c2383c 100644
+--- a/src/dissectors/ec_mysql.c
++++ b/src/dissectors/ec_mysql.c
+@@ -134,9 +134,19 @@ FUNC_DECODER(dissector_mysql)
+             ptr += 5; /* skip over Packet Length +  Packet Number + protocol_version*/
+             length = strlen((const char*)ptr);
+             ptr += (length +  1 + 4); /* skip over Version + Thread ID */
++            /* GHSA-r2hv-j478-3cfg: both seed copies have to fit in
++             * what is left of the packet.
++             */
++            if (end - ptr < 8 + 1 + 2 + 1 + 2 + 13 + 12) {
++               SAFE_FREE(ident);
++               SAFE_FREE(s);
++               return NULL;
++            }
+             s->data = malloc(41);
+            if (s->data == NULL) { /* oops, couldn't get memory */
+                DEBUG_MSG("\tUnable to allocate memory in Dissector...");
++               SAFE_FREE(ident);
++               SAFE_FREE(s);
+                return NULL;
+            }
+             memcpy(seed, ptr, 8);
+@@ -154,12 +164,20 @@ FUNC_DECODER(dissector_mysql)
+       if (session_get(&s, ident, DISSECT_IDENT_LEN) == E_SUCCESS) {
+          if(!s->flag) {
+             DEBUG_MSG("\tDissector_mysq DUMP ENCRYPTED");
++            /* GHSA-r2hv-j478-3cfg: the user and the encrypted password
++             * both have to fit in what is left of the packet.
++             */
++            if (end - ptr < 36) {
++               PACKET->DISSECTOR.user = strdup("");
++               PACKET->DISSECTOR.pass = strdup("No Password!!!");
++            }
++            else {
+             /* Reach and save the username */
+             ptr += 36;
+             PACKET->DISSECTOR.user = strdup((const char*)ptr);
+             /* Reach the encrypted password */
+             ptr += (strlen(PACKET->DISSECTOR.user) + 1 + 1);
+-            if(ptr < end) {
++            if(end - ptr >= 20) {
+                memcpy(input, ptr, 20);
+                hex_encode(input, 20, output);
+                output[40] = 0;
+@@ -171,6 +189,7 @@ FUNC_DECODER(dissector_mysql)
+             else {
+                PACKET->DISSECTOR.pass = strdup("No Password!!!");
+             }
++            }
+             DISSECT_MSG("MYSQL : %s:%d -> USER:%s %s\n", ip_addr_ntoa(&PACKET->L3.dst, tmp),
+                             ntohs(PACKET->L4.dst),
+                             PACKET->DISSECTOR.user,

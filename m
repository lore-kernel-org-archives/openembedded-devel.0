Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14110.1796876922164355247
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:28:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=hxn60LVX;
 spf=pass (domain: mvista.com, ip: 74.125.82.181, mailfrom: hprajapati@mvista.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so2913620eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796876921; x=1797481721; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SyBrrnjlp+Vm4zwhcV8ZsTFCuCOcX9XrhSiq7tF0MWo=;
        b=hxn60LVXCV8fBN1A6CMV2U5YNdrT+dYg3IXtQM42NlAcogcs9XEiTTBKhHc4zxZQUD
         QN+nMuYWEMyJ6l/1zymtNwdpy05aH0UshqfegaIh2QDhQu3yA4IOYZgX2Vl0ARm901sw
         pvGWDIWTsr80Xxr1+CRuDgRdar6pCCq3eHBQQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876921; x=1797481721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyBrrnjlp+Vm4zwhcV8ZsTFCuCOcX9XrhSiq7tF0MWo=;
        b=QnEovYtYovIKTL8cYXpxRT/ioCSRxe67Nw2Ndnjc7gDJ/psaeJtR7HIcTlVVDrr5wV
         l433H/Uqia97eFEW9pQRX4z4rdvK3L0YRQfiBj4zCAsSW0kBsdLZAOyM7A3HDWw3ft+4
         2mw64Qwo6oBTnzoj9W0jLGgDrf3RlEfgallKdT+SCHSAQNxumVfhj58yV9rga/f0BxYc
         y5KEll0SSvYo7Y+soctxeMLQ2R4rpOD7/j+u4+9RT6fQ6bejMdlBm5lI+u2276lr5t5W
         Xy+qpRybEo9ZV1rEULwiuX0fmCeWjcYVJnOM+MhPlOoES7OZgw9z5Eq5Xh75LD0lHUAK
         k1bA==
X-Gm-Message-State: AB4q+uEABrqAuqj8BCYnNkZLtB0obJEzYbfJCMHwruxKGPrC8wl4Dlms
	t1cuBJUJ0b5MNdJclqpcrhZ2nnIdlNkLIlNSHmPcxdVAN0WAAebNAPXCqQK5tAJ3Y5ieMX1T3IM
	toBvF
X-Gm-Gg: AZFdTZfW17yJagWeRDgweix3k0k95ncDC5uK3Q3Y8ewgizV7B3oiFzZ69sbjtx25mPk
	whfRImQ+x7Xk/TClZnsKwGJQ3Od9RRCj2AT8X8NqvQYICTBW1yc7OkB0fxUBRwrLsj4824UMCC+
	NZl29EGWOZZGavAl5OTQUGiQvWGhy9Rg1R2tf5DlwvydJ+Tkf7id6r+8yK6oWGin0lG5RNL1djK
	HI0/Nh1rZSmaH+yXXXcrJxztucbZTA8aAqYdDKXcF5BpBaUEQfS0g3Eud1oNHtf2GrZDxpD69jz
	UJh6FoqbiUeZb1/hK+s0bXjGhAtmb4B6bI9uUTlC35Y85EDzP7IylMafXc9QkZko5gxZ/Pjzpa6
	PNdmgmtdyxvI7Yyk3H4N9qgPici0uJMzXmxhfC2J0Y0PabeE+XQ38+80BZUPWWLjgwUfYEx4t9m
	4lLA7IUI0rxY6A2gNRBmd91YrQtd6I/VWjlcnY/aSu6dFrTJAyYKK8X3QKK8S6nFbUn/yORLZgK
	UjpTiEykYaRkPK2V9DBPI49IQGnytEq7yXyuEw84XlWuUwj2RlEdWNCQEwKPeev8Qb74dB6sak6
	NwF4TKRMXCLTPcP74rhSIDyackM18jLgvrdL3/CckHNtCdV9X68dsrTNdpD5b6Y=
X-Received: by 2002:a05:7301:1609:b0:386:c5b8:960b with SMTP id 5a478bee46e88-389bc355cefmr4049411eec.17.1796876921301;
        Wed, 09 Dec 2026 20:28:41 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm14982693eec.2.2026.12.09.20.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:28:40 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [meta-networking][scarthgap][PATCH] open-isns: fix for CVE-2026-55995
Date: Thu, 10 Dec 2026 09:58:30 +0530
Message-ID: <20261210042830.24872-1-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:28:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134294
Content-Type: text/plain; charset="utf-8"

Pick patch from [1] also mentioned at Debian report in [2].

[1] https://github.com/open-iscsi/open-isns/commit/56718d4e9d1a4f51c30697b5c0534144bb41c9bb
[2] https://security-tracker.debian.org/tracker/CVE-2026-55995

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 .../open-isns/files/CVE-2026-55995.patch      | 43 +++++++++++++++++++
 .../open-isns/open-isns_0.102.bb              |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 meta-networking/recipes-support/open-isns/files/CVE-2026-55995.patch

diff --git a/meta-networking/recipes-support/open-isns/files/CVE-2026-55995.patch b/meta-networking/recipes-support/open-isns/files/CVE-2026-55995.patch
new file mode 100644
index 0000000000..c2e150eb4f
--- /dev/null
+++ b/meta-networking/recipes-support/open-isns/files/CVE-2026-55995.patch
@@ -0,0 +1,43 @@
+From 56718d4e9d1a4f51c30697b5c0534144bb41c9bb Mon Sep 17 00:00:00 2001
+From: Lee Duncan <lduncan@suse.com>
+Date: Tue, 28 Jul 2026 11:07:24 -0700
+Subject: [PATCH] Fix issue in error path causing double-free.
+
+In attrs.c, when buf_get() fails and allocated memory is
+freed, we also need to set the pointer to that memory to
+NULL, to prevent a double free from occuring, would could
+lead to a DoS attack.
+
+References: CVE-2026-55995
+Found-by: <keith@linnemanlabs.com>
+
+CVE: CVE-2026-55995
+Upstream-Status: Backport [https://github.com/open-iscsi/open-isns/commit/56718d4e9d1a4f51c30697b5c0534144bb41c9bb]
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ attrs.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/attrs.c b/attrs.c
+index 44d9675..8e48170 100644
+--- a/attrs.c
++++ b/attrs.c
+@@ -1371,6 +1371,7 @@ isns_attr_type_string_decode(buf_t *bp, size_t len, isns_value_t *value)
+ 	value->iv_string = isns_malloc(len + 1);
+ 	if (!buf_get(bp, value->iv_string, len)) {
+ 		isns_free(value->iv_string);
++		value->iv_string = NULL;
+ 		return 0;
+ 	}
+ 	value->iv_string[len] = '\0';
+@@ -1546,6 +1547,7 @@ isns_attr_type_opaque_decode(buf_t *bp, size_t len, isns_value_t *value)
+ 	value->iv_opaque.ptr = isns_malloc(len);
+ 	if (!buf_get(bp, value->iv_opaque.ptr, len)) {
+ 		isns_free(value->iv_opaque.ptr);
++		value->iv_opaque.ptr = NULL;
+ 		return 0;
+ 	}
+ 
+-- 
+2.50.1
+
diff --git a/meta-networking/recipes-support/open-isns/open-isns_0.102.bb b/meta-networking/recipes-support/open-isns/open-isns_0.102.bb
index 24c520901d..c08cca5494 100644
--- a/meta-networking/recipes-support/open-isns/open-isns_0.102.bb
+++ b/meta-networking/recipes-support/open-isns/open-isns_0.102.bb
@@ -15,6 +15,7 @@ DEPENDS = "openssl"
 
 SRC_URI = "git://github.com/open-iscsi/open-isns;branch=master;protocol=https \
            file://0001-isnsd.socket-use-run-instead-of-var-run.patch \
+           file://CVE-2026-55995.patch \
            "
 
 SRCREV = "c0e6d9fedc5a7041260de477fe1a8455fa074113"
-- 
2.50.1


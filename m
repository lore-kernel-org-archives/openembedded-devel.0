Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25715.1798440293199324038
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Prma2twN;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9497574eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440293; x=1799045093; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/XO8rwLBGjlkIdtNbV3UuCKCGCGUJzldnd3y4fblPZI=;
        b=Prma2twN+qDIZCE/PyC7FC+LzlA27fApBoftoOHrRP6eH2e6rIDP/P68U8XkNLJQ1c
         LZVf3FJdEo270N0/tTQMiF5zpVzIiD1C1Jx9RKQkblJVv4I75ovx3AcqG++BngKoZWuG
         sG3tkxtL6k+/q7i1wtUxyJAX/BTCmw602/c0xSRcqpWU6ZFfC/DtFck8ccZXIYTVKi9a
         dm9k832WIdFKTAbopQmHeBxhKx6uXtzJLeIASe6q3jw+/+evUYOJuM99CBGtFZDAD95v
         IoPnQN/bcftapwNV5qVVq2Uc3gfXPQGo41VU66SH6RXK+XxJ3goHjTLEr2aCuwQOIBUA
         kf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440293; x=1799045093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/XO8rwLBGjlkIdtNbV3UuCKCGCGUJzldnd3y4fblPZI=;
        b=sVto1etFOeTF8ptSY37gZi6N+WAteQcH8SS2f4ya6I1G8yyhl4yV58OdZgh9Y96Yct
         CqIkn6ZqEfknotD4e8prA77hkPtrj/NGvlh/dXSYTvNg6mbmi/dm7yFXoK11jCdyoo3s
         7v7T0oX+T+NaKVzuEsNHcz9arFjaoD072ataz/oZ6/d6jneEeEikOGWjnsDRc5qD6TYI
         baOPy5n4sDUr7hOx4hF53CUZ5AJ4PJJiqfX3tmNNHGzmHX9hiI0SXVTUWmVB+4eDhU9O
         25izCd8543MkWadiqYE5HuATFQcMf0TCwp+gALfTONFyW8GrBcdbmjum+6b9/FXq6Gqb
         13aw==
X-Gm-Message-State: AB4q+uFyANleYPsaNXeq2nUit6+1/ksdUXZydhHrLlZIWwLiv6/lVzL5
	vL5gWciRu2l40usEwtEcHhj5r1iP9/lNhMd++JhzRTNA6AypQL11kjlo1hZNdm6tiNE=
X-Gm-Gg: AZFdTZcUpWrgF9Wj6tgki5LFi8krfsthXUmYqVM8BRHlyLKa3S0W+YIcFiXBOI6B+Uj
	Hv3cDyVEkPowRy+KZN2dRTdhj8MSd5dvuwMJ+bhOXXXTJd7ea42wVWZAtPkZy9+yy27GTGfZqoq
	j8ZY0iM2iMRxVs9pX2R4u/CopbqF5sbYm3aG3HQ8ihPpbxSlNwM4cgedWLGj5u1p5bepQxYN5oB
	Q9A3M5J1M9GRpReHh0pe9QuBxK0iXqqGJfASvSwW53devYgLRspyz7wexhHVXpgDRCuuBEuwRTq
	sp0T2/CRa+tGKYD6MFaLz3R3BhtsbASQ+Q/xNpARGXzFib0uIyTv0dNeOM4pMcZYhfjxXyoxyhy
	QOor4Z3jmDMUe4cuF/Vd3TTrtrhGHqIVpVA/tRUAGhnO/E5gIWZywgigPNvBrEScJuMcMBLMOk0
	+80Nvjy+AuLCDJ4cpCN08gNt6+sF4f0541hR01VXcmxymucxGb/GvHhyFIMXXOfJ31J2bajdfwP
	WgBNlEeGu5kDiv4ATnwkXURpfQJd0YwSX9HTk9tHkaWXB026f/otuoVtKHHTw4OTbhMsD5tzHPQ
	ZMdKXpwaEGwdNWeGPuidYPlQ342RXgtecUovfo3e+6DgInvdfvi4GN/CPqYvs2yejSDayR3tDnq
	7VA0p8EvNf4/lW8GkzqTcsZjygI+Yj6rGZ3m1BkOCKKZJ6R0O++vACi6e/usivTEqZs8R5EH/9V
	OrtTJVBrMuLPemFNECKMEXrJ2Kl1NXjHed8Keq7K+RQ8b/3KgUblyolm/zfeY+v+17c7rASaN0K
	pLn/6kDrALQZa0sKv/BwaspSpJvxfvOUxKBJDXP5BHqmXj/u+s95qcrFTB2XM+fQIpWBFE9Noco
	OFgautIZDZvbZzn5QcaWRLYpIQ==
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr28518289eec.10.1798440292465;
        Sun, 27 Dec 2026 22:44:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.51
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 02/19] canvenient: add a ptest
Date: Sun, 27 Dec 2026 22:44:31 -0800
Message-ID: <20261228064448.1120267-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135093
Content-Type: text/plain; charset="utf-8"

The recipe inherited ptest but had no run-ptest, so the ptest package
ran nothing. Upstream has no tests, only an example program.

Add a small test program that checks the error handling of the API
and, on a virtual CAN interface, opening it and sending and receiving
frames. The second part is skipped when the kernel has no vcan
support, as is the case for the qemu machines.

Add it to the list of fast ptests.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../include/ptest-packagelists-meta-oe.inc    |   1 +
 .../canvenient/canvenient_1.02.bb             |  13 ++
 .../canvenient/files/run-ptest                |  11 ++
 .../canvenient/files/test-canvenient.c        | 129 ++++++++++++++++++
 4 files changed, 154 insertions(+)
 create mode 100755 meta-oe/recipes-devtools/canvenient/files/run-ptest
 create mode 100644 meta-oe/recipes-devtools/canvenient/files/test-canvenient.c

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index dd482da902..1dee904177 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -10,6 +10,7 @@ PTESTS_FAST_META_OE = "\
     asio \
     audiofile \
     botan \
+    canvenient \
     cjson \
     cli11 \
     cmocka \
diff --git a/meta-oe/recipes-devtools/canvenient/canvenient_1.02.bb b/meta-oe/recipes-devtools/canvenient/canvenient_1.02.bb
index ec4a568f01..8881254a3e 100644
--- a/meta-oe/recipes-devtools/canvenient/canvenient_1.02.bb
+++ b/meta-oe/recipes-devtools/canvenient/canvenient_1.02.bb
@@ -19,6 +19,8 @@ PV .= "+git"
 
 SRC_URI = "git://github.com/CANopenTerm/CANvenient.git;protocol=https;branch=main \
            file://0001-CANvenient_SocketCAN-include-sys-time.h-for-struct-.patch \
+           file://run-ptest \
+           file://test-canvenient.c \
            "
 
 SRCREV  = "23408935f230f59632eafd56056824f8e91cd896"
@@ -37,9 +39,20 @@ do_install:append() {
     ln -sf libCANvenient.so.1.0.2 ${D}${libdir}/libCANvenient.so
 }
 
+do_compile_ptest() {
+    cp ${UNPACKDIR}/test-canvenient.c ${B}/
+    ${CC} ${CFLAGS} ${LDFLAGS} -I${S}/include ${B}/test-canvenient.c \
+        -o ${B}/test-canvenient -L${B} -lCANvenient -lsocketcan
+}
+
+do_install_ptest() {
+    install -m 0755 ${B}/test-canvenient ${D}${PTEST_PATH}/
+}
+
 FILES:${PN} += "${libdir}/libCANvenient.so ${libdir}/libCANvenient.so.*"
 FILES:${PN}-dev += "${includedir}"
 
 SOLIBS = ".so"
 
 RDEPENDS:${PN} = "libsocketcan"
+RRECOMMENDS:${PN}-ptest += "kernel-module-vcan kernel-module-can-raw"
diff --git a/meta-oe/recipes-devtools/canvenient/files/run-ptest b/meta-oe/recipes-devtools/canvenient/files/run-ptest
new file mode 100755
index 0000000000..e35341761e
--- /dev/null
+++ b/meta-oe/recipes-devtools/canvenient/files/run-ptest
@@ -0,0 +1,11 @@
+#!/bin/sh
+
+# The send/receive test needs a virtual CAN interface and is skipped without one
+ifname=vcanptest
+modprobe -q vcan 2>/dev/null
+if ip link add dev $ifname type vcan 2>/dev/null; then
+    trap 'ip link del $ifname' EXIT
+    ip link set $ifname up
+fi
+
+./test-canvenient $ifname
diff --git a/meta-oe/recipes-devtools/canvenient/files/test-canvenient.c b/meta-oe/recipes-devtools/canvenient/files/test-canvenient.c
new file mode 100644
index 0000000000..2755e47491
--- /dev/null
+++ b/meta-oe/recipes-devtools/canvenient/files/test-canvenient.c
@@ -0,0 +1,129 @@
+/* SPDX-License-Identifier: MIT */
+/* Upstream has no tests: check the API and, on a vcan interface, send/receive */
+
+#include <CANvenient.h>
+#include <linux/can/raw.h>
+#include <net/if.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <sys/time.h>
+#include <unistd.h>
+
+#define BAD_INDEX 100000
+
+static int failures;
+
+static void check(const char *name, int ok)
+{
+    printf("%s: %s\n", ok ? "PASS" : "FAIL", name);
+    if (!ok)
+        failures++;
+}
+
+static int has_error(const char *expected)
+{
+    char reason[256] = "";
+
+    can_get_error(reason, sizeof(reason));
+    return strstr(reason, expected) != NULL;
+}
+
+static int find_index(const char *ifname)
+{
+    char name[256];
+
+    for (int i = 0; i < 256; i++)
+        if (can_get_name(i, name, sizeof(name)) == 0 && strcmp(name, ifname) == 0)
+            return i;
+    return -1;
+}
+
+static int open_peer(const char *ifname)
+{
+    struct sockaddr_can addr = { .can_family = AF_CAN };
+    struct timeval tv = { .tv_sec = 5 };
+    int fd = socket(PF_CAN, SOCK_RAW, CAN_RAW);
+
+    if (fd < 0)
+        return -1;
+    addr.can_ifindex = if_nametoindex(ifname);
+    setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
+    if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
+        close(fd);
+        return -1;
+    }
+    return fd;
+}
+
+static int same_frame(const struct can_frame *a, const struct can_frame *b)
+{
+    return a->can_id == b->can_id && a->can_dlc == b->can_dlc &&
+           memcmp(a->data, b->data, a->can_dlc) == 0;
+}
+
+static void test_api(void)
+{
+    struct can_frame frame = { 0 };
+    enum can_baudrate baud;
+    char name[16];
+    u64 timestamp;
+
+    check("open_bad_index", can_open(BAD_INDEX, CAN_BAUD_1M) == -1 && has_error("out-of-range"));
+    check("open_negative_index", can_open(-1, CAN_BAUD_1M) == -1 && has_error("out-of-range"));
+    check("send_bad_index", can_send(BAD_INDEX, &frame) == -1);
+    check("recv_bad_index", can_recv(BAD_INDEX, &frame, &timestamp) == -1);
+    check("update_bad_index", can_update(BAD_INDEX) == -1);
+    check("open_unused_index", can_open(0, CAN_BAUD_1M) == -1 && has_error("No CAN interface"));
+    check("get_name_unused_index", can_get_name(0, name, sizeof(name)) == -1 && has_error("not set"));
+    check("get_baudrate_null", can_get_baudrate(0, NULL) == -1 && has_error("NULL"));
+    check("set_baudrate_invalid", can_set_baudrate(0, (enum can_baudrate)(CAN_BAUD_5K + 1)) == -1 &&
+                                  has_error("Invalid baudrate"));
+    check("get_baudrate_default", can_get_baudrate(0, &baud) == 0 && baud == CAN_BAUD_1M);
+    check("find_interfaces", can_find_interfaces() == 0);
+}
+
+static void test_loopback(const char *ifname)
+{
+    struct can_frame tx = { .can_id = 0x123, .can_dlc = 4, .data = { 0xde, 0xad, 0xbe, 0xef } };
+    struct can_frame rx = { 0 };
+    enum can_baudrate baud;
+    u64 timestamp = 0;
+    int index, peer, ret = -1;
+
+    if (if_nametoindex(ifname) == 0) {
+        printf("SKIP: loopback (no vcan support in the kernel)\n");
+        return;
+    }
+
+    index = find_index(ifname);
+    check("find_vcan", index >= 0);
+    if (index < 0)
+        return;
+
+    peer = open_peer(ifname);
+    check("open", peer >= 0 && can_open(index, CAN_BAUD_500K) == 0);
+    check("get_baudrate", can_get_baudrate(index, &baud) == 0 && baud == CAN_BAUD_500K);
+    check("update", can_update(index) == 0);
+    check("recv_timeout", can_recv(index, &rx, &timestamp) == -1 && has_error("timeout"));
+    check("send", can_send(index, &tx) == 0 && read(peer, &rx, sizeof(rx)) == sizeof(rx) &&
+                  same_frame(&tx, &rx));
+
+    memset(&rx, 0, sizeof(rx));
+    tx.can_id = 0x321;
+    if (write(peer, &tx, sizeof(tx)) == sizeof(tx))
+        for (int i = 0; i < 1000 && ret != 0; i++)
+            ret = can_recv(index, &rx, &timestamp);
+    check("recv", ret == 0 && same_frame(&tx, &rx) && timestamp != 0);
+
+    close(peer);
+    can_release_interfaces();
+    check("release", find_index(ifname) == -1);
+}
+
+int main(int argc, char **argv)
+{
+    test_api();
+    test_loopback(argc > 1 ? argv[1] : "vcan0");
+    return failures != 0;
+}

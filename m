Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20534.1796156223460065906
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:17:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Wersxx7s;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a070781f63so5836661b3a.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156223; x=1796761023; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6GyC6q35hxiUBrNqNIVQAOka2Ybde6gNTBQsx9+gec=;
        b=Wersxx7syVgH+nlLXfUGrNCq8HfURQ8bOvo4Wd6OqPmDjZTQ5k2WNN1FNH53r//t9X
         QCaX2T9xZ/CwfcGYadhPFor4sbtfxQvKRO5fq+mpLUuaZcPqLTBS/RfvEoxGz8GNWmME
         4HM6FiDCakxPzAzYAHwIrFKrBgJ1iR+I7POs+fgvdWCKgOnshn//tpiMLPGHPLx1FesU
         eMj5A8I5LMxhhMN8mfF4ujJXwf1RUBAaekyby89yhqVn0oxQh9ZN9EbU8h5tnTswwzoR
         oiM+Pk9cxSxYZDgNt+RhqTuhWzwYGrzUxZHcjCODci3dd9H9HNrPRXWgK0KpOZqORdBX
         udIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156223; x=1796761023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6GyC6q35hxiUBrNqNIVQAOka2Ybde6gNTBQsx9+gec=;
        b=od1hDjOHs4GHgWW2JDFGS1qVGZorZ2/o7ijuF8/8NwMg6QBOJOLssYJv2tkQUkzG5W
         +XxeC1lMqgeF1+LePNGHR/6Susxf2BhvxCCVpAa3E2dyX20w/vCru7j2Xfrv99SEtx5Z
         01tsvfDQrgm8VSdEYo1djIjHi9tu7ubdRjF0Skh9mKgh1Sg1fQsLQp/NmhVP++2fFfJI
         u7zY03mc/T2SwvBUMHlBZKfkgnSVWLm5s5mYuKwAnVkriRwHGnIbcd0icKSKVzJD8zLv
         U/75nUzn7d93XkR9F5KRj4yALA/mB1yYM8wjX/Mt/rKbq2j5N2lQtl0VVoQQwtr/19BY
         2tNQ==
X-Gm-Message-State: APuU4Z/guhU1rSaGcv1VPL76rb23lMlBzqiAyWawW9BZRcwiYdOMgzPY
	EC+fFjQXymn/YBtp1+VpLdxNDhGU2lO/RDhlShz4BiHAIWMjTzlwpamnCEGnRZmJkB8rrw==
X-Gm-Gg: AZFdTZfuqkdP5cgZL/x9RYE0p6nWdyqlphl1+RaLZ7/vvFSyPM6K7/ZTqrRgaZDMRZb
	Ftklo1oIs8gGdmMflO8fY/p1i0si7rXOTvl2rgAVTZCpwkwnYtKwEJcUJVIWt1ME5hCOabedriO
	UbsptGzut6zhOchaskX7Xx4VILmN1NuBIe9xOhs+KEVQ7CdNhv0C7UwTQWz3OEPsBucWcKhByny
	j1VpSJH+gDEmrijQfv+ou4VJYBFotio3gVoWxttdFk5WRnarJZX3nKL8EemSirNc/qqrICODsnb
	7/4LtaLNQmaCXeWqL6oepLGu+vmaCoRkqzglDA7Mw1jM/5JwADt5zidmVXxQ48f1Jq21D73SmID
	N/TVti+FvAyfPtSPtHEqJUw9+UBSmSXyWuWMPMr9IosiluWQe7dARdCB5ryAldIZhPnXOajDHe/
	pM8QezJuUabCjnpCM7r6fIrR/WTdvuRn00ap4cqtwsAnQMl+v+ETawxM2hleaT0sjRrzNL5VBIF
	t2SduWqwSl7mpGEMWDoEzKlT6ko6CRuhkGImaqfw45VzGCZYAw4ld/aTco1Ka2AzqeC1Y0K5Mdt
	daLBOB1QbWfP8BfGdmBpellq4QiYzan6LX3gownC8Tt15nfKpZ/RbmLoh48P1nY=
X-Received: by 2002:a05:6a00:3c8d:b0:88d:20ff:15db with SMTP id d2e1a72fcca58-8c87d51ced2mr38569123b3a.54.1796156222696;
        Tue, 01 Dec 2026 12:17:02 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm20571597b3a.33.2026.12.01.12.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:17:02 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 2/3] ptest-pgxs.bbclass: add class for PGXS extension tests
Date: Tue,  1 Dec 2026 20:16:59 +0000
Message-ID: <20261201201700.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201201700.7-1-bbnpreetsingh@gmail.com>
References: <20261201201700.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133759
Content-Type: text/plain; charset="utf-8"

Run the regression tests of a PostgreSQL extension built with PGXS as
its ptest. The tests and their options come from the extension's own
Makefile.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 97 ++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 meta-oe/classes/ptest-pgxs.bbclass

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
new file mode 100644
index 0000000000..95ca4be08c
--- /dev/null
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -0,0 +1,97 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Class for running the pg_regress tests of PostgreSQL extensions built
+# with PGXS as ptest
+
+inherit pgxs ptest
+
+PTEST_PGXS_CONF ?= ""
+PTEST_PGXS_CONF[doc] = "Extra postgresql.conf lines for the test server, separated by \\n."
+
+do_install_ptest() {
+	cat > ${WORKDIR}/ptest-pgxs.mk << 'EOF'
+ptest-pgxs-vars:
+	@echo "REGRESS=$(REGRESS)"
+	@echo "REGRESS_OPTS=$(REGRESS_OPTS)"
+EOF
+	vars=$(oe_runmake -s -C ${B} -f Makefile -f ${WORKDIR}/ptest-pgxs.mk ptest-pgxs-vars)
+	regress=$(echo "$vars" | sed -n 's/^REGRESS=//p')
+	conf=""
+	opts=""
+	inputdir=.
+	for o in $(echo "$vars" | sed -n 's/^REGRESS_OPTS=//p'); do
+		case "$o" in
+		--temp-config=*) conf=$(basename "${o#--temp-config=}") ;;
+		--temp-instance=*|--dbname=*) ;;
+		--inputdir=*) inputdir="${o#--inputdir=}"; opts="$opts $o" ;;
+		*) opts="$opts $o" ;;
+		esac
+	done
+
+	install -d ${D}${PTEST_PATH}/tests/$inputdir
+	for d in sql expected input output data; do
+		if [ -d ${S}/$inputdir/$d ]; then
+			cp -r ${S}/$inputdir/$d ${D}${PTEST_PATH}/tests/$inputdir/
+		fi
+	done
+	for o in $opts; do
+		case "$o" in
+		--schedule=*) install -m 0644 ${S}/${o#--schedule=} ${D}${PTEST_PATH}/tests/ ;;
+		esac
+	done
+
+	: > ${D}${PTEST_PATH}/tests/ptest.conf
+	if [ -n "$conf" ] && [ -f ${S}/$conf ]; then
+		cat ${S}/$conf >> ${D}${PTEST_PATH}/tests/ptest.conf
+	fi
+	if [ -n "${PTEST_PGXS_CONF}" ]; then
+		printf '%b\n' "${PTEST_PGXS_CONF}" >> ${D}${PTEST_PATH}/tests/ptest.conf
+	fi
+
+	printf 'REGRESS="%s"\nREGRESS_OPTS="%s"\nPGBIN="%s"\nPG_REGRESS="%s"\n' \
+		"$regress" "$opts" "${bindir}" \
+		"${libdir}/postgresql/pgxs/src/test/regress/pg_regress" \
+		> ${D}${PTEST_PATH}/ptest-pgxs.vars
+
+	if [ ! -f "${UNPACKDIR}/run-ptest" ]; then
+		cat > ${D}${PTEST_PATH}/run-ptest << 'EOF'
+#!/bin/sh
+
+PTEST_PATH=$(dirname "$(readlink -f "$0")")
+. "$PTEST_PATH/ptest-pgxs.vars"
+NAME=$(basename "$(dirname "$PTEST_PATH")")
+
+WORK=$(mktemp -d /tmp/ptest-pgxs.XXXXXX)
+cp -r "$PTEST_PATH/tests/." "$WORK/"
+chown -R postgres:postgres "$WORK"
+
+LOG="$WORK/pg_regress.log"
+{ su postgres -c "cd $WORK && $PG_REGRESS \
+      --temp-instance=$WORK/tmp_check --temp-config=$WORK/ptest.conf \
+      --bindir=$PGBIN --dbname=contrib_regression \
+      $REGRESS_OPTS $REGRESS" 2>&1; echo $? > "$WORK/rc"; } |
+    tee "$LOG" |
+    sed -n -e 's/^ok [0-9]* *[-+] *\([^ ]*\).*/PASS: \1/p' \
+           -e 's/^not ok [0-9]* *[-+] *\([^ ]*\).*/FAIL: \1/p'
+RC=$(cat "$WORK/rc" 2>/dev/null || echo 2)
+
+if [ "$RC" -ne 0 ]; then
+    if [ "$RC" -ne 1 ] || ! grep -q '^\(not \)\{0,1\}ok [0-9]' "$LOG"; then
+        echo "FAIL: $NAME"
+        cat "$LOG"
+        echo
+    fi
+    [ -f "$WORK/regression.diffs" ] && cat "$WORK/regression.diffs"
+fi
+rm -rf "$WORK"
+[ "$RC" -eq 0 ]
+EOF
+		chmod 0755 ${D}${PTEST_PATH}/run-ptest
+	fi
+}
+
+RDEPENDS:${PN}-ptest += "postgresql postgresql-client postgresql-regress"
-- 
2.43.0


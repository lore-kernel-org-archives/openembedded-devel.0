Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26980.1796174760760772870
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:26:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q1gKPY0F;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5073267a12.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174760; x=1796779560; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QcFw40rZQoENMdQ3jnVchjsZsH/aNisz1JBdVI3tqo=;
        b=q1gKPY0F6X2MtRtVhyNoBkX7ZOQi3r69LDB6OkPIQOCqJwzJsprt3u7cvMORaQmnyf
         PUC/8Wy5HayWYqOsHu9zLk0cn2J4i3XTDIS2ctYDakbXnPwJkOaA7aL6DkUANOA+5LUJ
         5guEzD+ZGZUe5vnVnwiOQG0aIShcCTK40uebI7SJ/gloG/Dn8NEHxhGb3uW6VUekLTnF
         xNCQBsWN1x1SKGjsLt0qxHQuk/WDJo35284zBxleq2cKmcjupb8ZwPbgs6CtB7I3YQ1h
         W9Pn5ij15C2L5Q9PvzzXXiZuHECOQPArmp5UhIcjdmfIdapVoup88Dei76/gxgZ1R8VF
         B8Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174760; x=1796779560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QcFw40rZQoENMdQ3jnVchjsZsH/aNisz1JBdVI3tqo=;
        b=OIkDpD0iz3f2m+lA8Cz3cnwMoIfkWT2FDsTfbnzx7JwrLVcTEOdWZMFz0PDSI6eLWF
         llV0ZrjhEXu7Ni/xezmE1UxzRwxHTcS14yTsnlbxzoNIsBxUiadY5fkis8YKispQ+hDs
         U/vDEyB9ysuPexXJ0vztbUOweZzLhZHrMd2D/gGF67lhQFUXvWP6oRNU7PfGf2tqsHKp
         KSu5aECuIweUTRyU0Z6AelKp4pmCu/QeRz+6ZQdNaaGr5CgXXIRMirbzGaehOBbjiyES
         jSCpgrTg1pPS5ZLa+PZ+bvH0jYivy6j0le+BsnHy7JUnv0u4I8/Ylmic/5wYh95efDFq
         9Tnw==
X-Gm-Message-State: APuU4Z/L2aEDVUfNtJ7A9ZYU/rQkVfnWDoLhkdvHOK2X9rA/u1aUC2Ss
	xy8CLFth6USBU7JX3YTHMAPliWgH7A+G0HwAxePd/btkIzUhf3WKzCewAG7hIR//SQQGUQ==
X-Gm-Gg: AZFdTZefAsPv/zCXMc9bTdmzQyBNKTDgYF97Y3y7ulVoIANedz3aLLLroNovWaQhjfI
	pUJivua6+6UgkRUQf5LEOsvdNfO1su1grQwK1N8qhfjcTzW4Q99ZhbN9/oPmmzLhUDYTaei+j5u
	g3MqBoJ/cJphBHHLKwAlkk6QQMfSzQBRyW6aKMkb/6eIfQL7nTq4CelZtyNgofGfqUvOdpJuJE1
	LObSNVsY+JHHpncksC1GWkRK1fxRdQfXOV5M0PUbYUcxonZOAT12K+p9z/2PF9uX8ouNv4FQp8F
	yXtkKbfP5d9GK5SXqGALhmI6JDAsRoyKQmAWlK6quXLLl8iV7tHEuQf+/7lTpMjSp7/KydKzdwR
	1xex9B1c2cM2izHhFV3mXrwLSHG3qa6QRuiZaC4naY64u5DmRqnc5r7fxVftjRHgrdMURMiac1u
	wyu+uA6C/aOlUdzZnqWnrNR2raGalL3ymzp3IZdI5MEVfk1nV5+MWBsB0ld6knh7kUl2jtLD77S
	+6fYsUxFxgvRSUoUdzzQLsAS5YW25t6Sz88A2vmcVxsG4ocerNDOYPPC0LdKyrUIenwdl5apcml
	YP4y7dzzBOPh0Er2COaucMebHtwW1ANX03NKGFI1cjnCR8FkLjKrhI0YBghiz7MHX/SB8PB1HKW
	cdmRy3FzHZA==
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b41c8ff71dmr55940490a91.34.1796174760011;
        Tue, 01 Dec 2026 17:26:00 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm60875753a91.6.2026.12.01.17.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:25:59 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 2/3] ptest-pgxs.bbclass: add class for PGXS extension tests
Date: Wed,  2 Dec 2026 01:25:56 +0000
Message-ID: <20261202012557.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202012557.7-1-bbnpreetsingh@gmail.com>
References: <20261202012557.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:26:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133788
Content-Type: text/plain; charset="utf-8"

Run a PGXS extension's own pg_regress tests as its ptest, with the
tests and options taken from the extension's Makefile.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
v2:
- write the scratch makefile to ${T}
- install a --schedule file under its basename and pass that name to
  pg_regress, so a schedule in a subdirectory is found
- document the fixed database and PTEST_PGXS_CONF in the class header,
  and the whitespace split of REGRESS_OPTS
- pg_regress path kept as ${libdir}/postgresql: in this class ${BPN}
  is the extension's name, not postgresql

 meta-oe/classes/ptest-pgxs.bbclass | 108 +++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 meta-oe/classes/ptest-pgxs.bbclass

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
new file mode 100644
index 0000000000..8e1eda3602
--- /dev/null
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -0,0 +1,108 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+# Class for running the pg_regress tests of PostgreSQL extensions built
+# with PGXS as ptest
+#
+# The tests run against a temporary server, always in the database
+# contrib_regression: --temp-instance, --temp-config and --dbname in the
+# extension's REGRESS_OPTS are replaced. An extension whose expected
+# output names its own database, or needs other server settings, sets
+# them in PTEST_PGXS_CONF (pg-cron sets cron.database_name this way).
+
+inherit pgxs ptest
+
+PTEST_PGXS_CONF ?= ""
+PTEST_PGXS_CONF[doc] = "Extra postgresql.conf lines for the test server, separated by \\n."
+
+do_install_ptest() {
+	cat > ${T}/ptest-pgxs.mk << 'EOF'
+ptest-pgxs-vars:
+	@echo "REGRESS=$(REGRESS)"
+	@echo "REGRESS_OPTS=$(REGRESS_OPTS)"
+EOF
+	vars=$(oe_runmake -s -C ${B} -f Makefile -f ${T}/ptest-pgxs.mk ptest-pgxs-vars)
+	regress=$(echo "$vars" | sed -n 's/^REGRESS=//p')
+	conf=""
+	opts=""
+	inputdir=.
+	schedules=""
+	# REGRESS_OPTS is split on whitespace, so an option whose value
+	# contains spaces or quotes is not supported
+	for o in $(echo "$vars" | sed -n 's/^REGRESS_OPTS=//p'); do
+		case "$o" in
+		--temp-config=*) conf=$(basename "${o#--temp-config=}") ;;
+		--temp-instance=*|--dbname=*) ;;
+		--inputdir=*) inputdir="${o#--inputdir=}"; opts="$opts $o" ;;
+		--schedule=*)
+			schedules="$schedules ${o#--schedule=}"
+			opts="$opts --schedule=$(basename "${o#--schedule=}")"
+			;;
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
+	for s in $schedules; do
+		install -m 0644 ${S}/$s ${D}${PTEST_PATH}/tests/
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


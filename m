Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3476.1796349506234769819
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 17:58:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gbLdIMuB;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso235165a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349506; x=1796954306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPsOqCdrtmWrLkiZDx+vnrZqA2n2CiiO2/9H3scayhc=;
        b=gbLdIMuBsQsAUxGTMkb9JzEq2I3U7OtnfP0w5bzK+LguOGcG7CA+9TqI/GSpJxjCSA
         VmID1kVZqrReC/TtdK0nOxRiTJ/Bz1wGX75MN4htnSZwIIk7y3xnO2KnNEBgNuvj5gDD
         5g+BgGbKfvE71GGrz/silZ5Cf0P+PUJoxSgtAaoEZhXc9UYAYS8/z1NmaUO0BXLtkU7o
         HpjUEYeLJCSNluPdMMv2Nrl3M/HQfhD1tsp40UyHUtLen2v74v3xA8y8fGdfjJEDaUcP
         kKrfW3oYnzjbuTG3UQjCuSsK+9bggB8wCkoGxLjp7Z419hj19HVB7n5XJG2odIocwkqn
         s8PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349506; x=1796954306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPsOqCdrtmWrLkiZDx+vnrZqA2n2CiiO2/9H3scayhc=;
        b=0RcbwlHotAUGxUb+os86SfrG9M5CZt5XERc3AMpnON1XcAZJ9Wu0F6qDoSTSzjk5qM
         lkD2MXDlriKuje28qKpIbYkhb/lba/WFrxC0eMa3Y+YociFnF6hjhduF79yojTEFdvqw
         0uGowjNbbISgBgXbh5Q/ibdcBT+LkcmiSEM9vjFK/HAWBl08Th5V+1BYXeyrvIy9u++d
         1v0K4oDvdw8RmdOoaFOhv3pX35qE0RKz/e0B1LmaoWqu+p+8qLuZfbL5ovpDGCmdf6lg
         dtDqNYmkd1C7xDjtv5Ox6MtRS0vCCVPFu5g2AfgsBSthfOpNaGwKv0VpTmYl3BzclXEw
         OpvQ==
X-Gm-Message-State: APuU4Z8udxELXSS0I5xa+aSCeCYM6L0D/wKHODIrJuB3oPydzJ3tO2hF
	kAaSMWd3AfLe/1f3wwRtoEC/eXtikqLOtfkVb+i3f6cOy4nafi2MROobcqa1btxC
X-Gm-Gg: AZFdTZeDz/feKezZ1kJXwGCktvGWqR4X44kSFZUKr0uJ+vfJMvNz23SZffOecBeX8h2
	50y+74+qhzxoWdClG/8KGk5rryjqqIQgRZLW8ezL5CT64H138inFk8JDz8XvVkC1hjWSjCrSLuG
	lCSI1FL1MB/edQtR1f94wEB1wHmscMjkcMLIOh+McdqO6UW0nbbZuoAvYjhNI0GPKReH5TUxmNt
	eKmRPNbL0pUuZSlPvhqe0fXqz4MrGlMh/QFxH+q3k/OEdGQ6jW1fz3Im08SqM+t/I8RlS75pldt
	aySY504d6xUnhYLtcMccBUdbZXXsjDSWJq3R6GUW1otj2T6niONPNCLsb5uwEq4zOKffnYX7aXv
	T7ENAANfwsKLHRvcJbNeSD35IAiSe87Ix7Ae6bzMUFF8IeJ7LQDeqbQrQ9U7t4ZYyTqxX6ULL/+
	eHEoPgp8EyiATnQjuNTB8hvoOxbJJLvOfFBJNrD4Ltfxy8XB4ZazI5W/opCihsBDwpsqeDLNn5K
	JClvg14E/WPCwD+FczaACZGihv1I4ur1+RMWOKHersM35pm2Eepkvg3HJzODUzYuPcYd3q98yLW
	cOSAT6Ru4tgEY7sn/n5lLuME6RVW30AOnbeEebwwy3BzWamgspwdSFETTry6FJo=
X-Received: by 2002:a17:90b:224e:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b5e063ebc6mr313022a91.23.1796349505529;
        Thu, 03 Dec 2026 17:58:25 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm473370b3a.30.2026.12.03.17.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:58:25 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 2/3] ptest-pgxs.bbclass: read EXTRA_REGRESS_OPTS too
Date: Fri,  4 Dec 2026 01:58:22 +0000
Message-ID: <20261204015823.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204015823.7-1-bbnpreetsingh@gmail.com>
References: <20261204015823.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:58:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134000
Content-Type: text/plain; charset="utf-8"

pgxs passes EXTRA_REGRESS_OPTS to pg_regress ahead of REGRESS_OPTS, so
an extension can set options such as --temp-config there. The class
only read REGRESS_OPTS and dropped them.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index e4dd4c6c07..89f482ba53 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -24,7 +24,7 @@ do_install_ptest() {
 	cat > ${T}/ptest-pgxs.mk << 'EOF'
 ptest-pgxs-vars:
 	@echo "REGRESS=$(REGRESS)"
-	@echo "REGRESS_OPTS=$(REGRESS_OPTS)"
+	@echo "REGRESS_OPTS=$(EXTRA_REGRESS_OPTS) $(REGRESS_OPTS)"
 EOF
 	vars=$(oe_runmake -s -C ${B}/${PTEST_PGXS_DIR} -f Makefile -f ${T}/ptest-pgxs.mk ptest-pgxs-vars)
 	regress=$(echo "$vars" | sed -n 's/^REGRESS=//p')
-- 
2.43.0


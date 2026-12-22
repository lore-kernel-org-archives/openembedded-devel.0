Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.247.1797958864815479657
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=ebP17tSU;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D4BC622B6;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958472;
	b=NUUcNcpRhRYQVbfrLX1MOMorulQNZ95/CF/z8nzSajYPA8keS9P8GhQxTJlhSmmBChGo
	 +1vxSmFrkYlA14CeR2ruUbO5KFx5yFhbymcfnC/cQW5EqmbJfczxVwqChJygox5MlHnlV
	 IdkdEXxgH0k4OCoLX794C4aH1QTv5ASppRcpuTG9uuYyCcjOVSFIaPs2plc65RFKVThe2
	 k6BwMJKPPu8G7T0Dm7nrMbFE5VYol6Z8f7dcWyuv0p71ibhT9LC6pNrK58588CygDQfwa
	 /htI3GC5aoDwIrSb1rSds5IWoO0mgPOg884DhFqjkOsJ35bD/KIhyUYn1EiH72UDWbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958472;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5+uiKO0d6elfoIe9dCzo2vglul1yoLu427R1vrFxkZ4=;
	b=x6Ptq9Pd6C/FSI851vkHS+pfm3ktDomcpwxyZKZ6FCGJXbBIC6Fmq8El6VhJiKqLJw2F
	 1Rc1/cyqqIjUxdsZ5BIU/ITTcM5x5iHgaMvh+WB/aBaIW/w6tPTS++IdPp78+q59VwZP9
	 qYAS10vmS1w/gsxmUx0tJlTOVFHiTI8BBDWfr7uvTr5VxPRdT6dIGd6p3BK+DHVO223QP
	 rf8WgaztmXB6fOaP4DVG5o5MDxafNULNZjGejM/xhJ31C3SLism20fEHey3xR9pKxmCoF
	 nFPyIlG2y5N1Cw4mXodQMy7zYEsr+yvInwEOtNerQ4lCN7Wedv3YQrTsiHlR58hFRcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCFCB1F000DA;
	Tue, 22 Dec 2026 16:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958472;
	bh=5+uiKO0d6elfoIe9dCzo2vglul1yoLu427R1vrFxkZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ebP17tSULDcoz0Z9HHmM95S/5BOZ8ani1noNdgK9T5bQSCGyo+I34pVvApb+4JDos
	 SIH+q/sFbEXy+MGAas/5yMnGkRZjWKANA+KUk82io5zma7nOk+0iHet/f3q9dSQcUf
	 TptaMD68YGB4LymNpIQehEJ2EIbNA3Hh5qGqw1kpoJH4+TF/WnRfidsvlUqujSCfYF
	 eH9FyIVQIWm/Hb790CJ9K04OJzwSIaoZEOv2ulp0dlruhaqbry+M5K5Imu+zmboylq
	 E6/9wWc/zzY3OBJSgKNknE6VnImf6QpKDvK/+QI1Ca0OHQrghQsKTpxNswl9IwnqA7
	 3ereBC2iM443w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4884E5697D;
	Tue, 22 Dec 2026 16:54:31 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:30 +0100
Subject: [meta-python][PATCH 01/12] python3-tinycss2: add missing runtime dependency
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-1-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=774;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=gC6N87522JkLiq7HsPDe1xFZu5DrYssKf43h1/sbGXk=;
 b=2k0zuN+kCXi9FSTrPYkQao6TJ+MfrX6a9I8EviRVyc0lPRum47H1vG8ZIqPvlqpn2o8GOGQ+D
 UIzT0T+d0FOCxhYuGK5LZW8pNHfdwxOOWHqX2UqsBd5C6GeTgu5G/PX
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 17:12:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134874

From: Thomas Roos <thomas@roosesweb.de>

tinycss2 imports webencodings.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb b/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
index 44bab1fd75..c0cdfbf65d 100644
--- a/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-tinycss2_1.5.1.bb
@@ -11,4 +11,6 @@ SRC_URI[sha256sum] = "d339d2b616ba90ccce58da8495a78f46e55d4d25f9fd71dfd526f07e7d
 
 inherit pypi python_flit_core
 
+RDEPENDS:${PN} += "python3-webencodings"
+
 BBCLASSEXTEND = "native nativesdk"

-- 
2.56.1



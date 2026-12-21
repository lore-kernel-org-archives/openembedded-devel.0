Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51239.1797864964189780621
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FPNRnmIr;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5562560c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864964; x=1798469764; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xAEp8J2bv3EB2ec6mUeeyoqpVU1YqfVhSjO6mzRcWDs=;
        b=FPNRnmIrmqqc9hzEa7wa/XnMIFb1r094LJe3d30dYN5WHFLKRImJjTXWSLKQrZdSUZ
         gnZiplEOfsUF8w0zLW7fQ+nlPckcmFC025P6WQgaE9j0hwMmJtEn/zuLFZ3Sk1zqKR/g
         hxYh22n+dKLkjwMdFYf33iQ+dqmOfSJU2LFW/tTriyHqSbuV+ycYvNEAEsMRqd1WCuoS
         m78DFl0pLjt8lRqB2fBIX8HyWXJPz6CsDHteJhAmjFCLEk5hiFvRL2y+K/wkDhlP8v6Q
         VLEGS+b6ksuc1oIbcrSOZb/mgwJUr3mnZqs6YPWv1d9eV3Cdi8sSadx9qVLQqphvG6Ah
         QK5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864964; x=1798469764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xAEp8J2bv3EB2ec6mUeeyoqpVU1YqfVhSjO6mzRcWDs=;
        b=kw+zLgzFtZpquVxzd1AXc/54FpgV4Pk83yNzw8D9fPHdGR3cS5ycgO5KPjw53TgHV7
         0y2A/NTPyBesZhy7g9+NO4jq9MPm76stTacJG36E9O6irPyGFMqplJX6Ed44Gpciha6F
         T/IE98nW2ZviOMe061ocfJnTMo6ByHR8rLne2NbDDqLBxueiQKFhtBa/ZylR96O1bJGQ
         HLYkDjKGCCPY6+YlXQB4nPOudHRYLw/7q+t8XJDVCzNorVLPUsfDMCc84scCw2L+zjZS
         wvLPc+NqHW5ldQaXmA/G/AakBRM6MG/9m5S9ai0U5Ktif+4LWIPNxCoNAOrM9BYH9MIr
         xOAA==
X-Gm-Message-State: AB4q+uHcoTobgpssQpgZ0Yv5h+JfJU9T0ZIo79ml8N1C8Jt8fKVsPGQM
	NVbOSpGPyDIPWT8au31E2+ovm1+QeTMcaBdW/zwrXvrhK80XlCrmd+XP35tMJgC990i8XSZk
X-Gm-Gg: AZFdTZeDMuwKUtHeP44XRj+GbO2LypI3gNsyRxCsNipN8iEx5Ab/BW0CiQnhNXeO+66
	W6+nbbonkj/wSRODMlkgUWdJkT9/UzISOaItjMUbmlFgR1XdFakA+XRc6UpF4jKkp2gb8OVG/28
	9+8Ls460lazfHWltO/u5xqdtCxKrb8BoWxvDA9sTmxCsMn+YExANMnnbKoTCkZJXVonyWKl9Zht
	0HGy87az4o285T43JFqZnddVtL5Xzt9PM2c4gkgKKPAE1TaU3M+7Rc9s7zhSH3LUzDVZoWE9Tm2
	x+unofHGmwU3hY/5jhqTCIznWA2wWsDJRPO6aaE5daUPPh16AzW9Ng/NHdKa79lhKuHzRX3rhjI
	Yv9tSPlTiXWTbNi2p8nIeokqmb1zUDxkV188KsB2nqxdsuX31zAoJ2vMF5OQyFvpIJMQB4kyTg9
	Adubm5LFvoYALb73E776ktkNNfds3VXRu4N4zV3nL6ThEsy4JBFy63CrFfystg1QpqwV98+pJY4
	JleLqRIwFzIMdSs8CTBPcfb/ol97S5WM1LNlg4k/2ykpwQoTxg006K02qZlKnjKyw21xDHKx3dF
	K4C0KqrmeuUE5bQ0QVELh3HxljojVvYjPoQw68pl+OvQ0duxIlc7JG3pv0eQ1EGESReDo0VDqiq
	q6GwpDCbv2vvIrGttO87z646vtvD84hvG5JaK733hz4HGJ2qrdalBtO0GR2HJMjN1ElB/OZ5FgM
	VOi3cE/7rlvLHMNikTcbE24yAxpKTmSg9woSz9rMA8SbeQoPRnL9zk1gEor9cZVg4h3koRCIgAx
	WA6OtRO+JW/vrco1wPAgwr/OUg5MkW3V8GlBeG2vFDnq3aCDvEiZnlqkJPvN0O0c1bscyt+inQI
	Xx6FmuJrEVBGrcM3Io12oiPPKOCkEYSvlDFEfFbCEyYnM/M=
X-Received: by 2002:a05:701a:cbda:20b0:1b7:7637:250a with SMTP id a92af1059eb24-1c14ecb6135mr7132051c88.8.1797864963491;
        Mon, 21 Dec 2026 06:56:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.56.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 8/8] asio: Upgrade 1.38.2 -> 1.40.0
Date: Mon, 21 Dec 2026 06:55:54 -0800
Message-ID: <20261221145554.4042684-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134771
Content-Type: text/plain; charset="utf-8"

1.40.0 is the stable release after the 1.39.0 development release.

1.39.0 features:
- asio::eager completion token, trampoline executors,
  execution::staging_executor, cancel_after with a trigger operation
- Multi-datagram send/receive (sendmmsg/recvmmsg), a "spin" reactor
  backend, Perfetto handler tracking
- channel and concurrent_channel promoted out of experimental (the old
  names remain as aliases); dependency-free spawn() on x86-64/AArch64
- Behaviour change: io_context::poll() runs the scheduler task at most
  once per call; custom handler tracking must accept
  ASIO_HANDLER_CREATION without the context argument

1.40.0 fixes:
- epoll hang after a failed or EOF send/receive, co_composed leak with
  gcc 14+, execution_context cleanup when a service_maker throws, a data
  race in channel try_send_n, io_uring file operation hangs

The remaining test patch still applies; restinio and crow build.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/asio/{asio_1.38.2.bb => asio_1.40.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/asio/{asio_1.38.2.bb => asio_1.40.0.bb} (94%)

diff --git a/meta-oe/recipes-support/asio/asio_1.38.2.bb b/meta-oe/recipes-support/asio/asio_1.40.0.bb
similarity index 94%
rename from meta-oe/recipes-support/asio/asio_1.38.2.bb
rename to meta-oe/recipes-support/asio/asio_1.40.0.bb
index ef2341a67a..67a8cf4cfd 100644
--- a/meta-oe/recipes-support/asio/asio_1.38.2.bb
+++ b/meta-oe/recipes-support/asio/asio_1.40.0.bb
@@ -19,7 +19,7 @@ ALLOW_EMPTY:${PN} = "1"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=068306999fcd4c4f2ba32622dae406ac"
 
-SRC_URI[sha256sum] = "c04e0e66ac29741faad763a56f3c50196421d4b968009fc237c53314769bf8ad"
+SRC_URI[sha256sum] = "e5a837381f48370cff194b926589da81582091f22676bf6f5f7c27ffd66abdfe"
 
 # Releases live in per-version directories named "<pver> (Stable)" / "<pver> (Development)",
 # so match only the stable ones.

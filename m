Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17751.1797503733885145590
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JTYb26hD;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so836668c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503733; x=1798108533; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HVoZbJHevox9QI/30sbyyOj+hMkKQzXA5jcHAF428L4=;
        b=JTYb26hDKjh8gw1aqpmxQXp69Mmdgk1Tb0CbgfT1SXGjvMzMGaFUTyIlUAJmSESR62
         PukSEdv5UH+xbsPOtmw7k5QRrxZBqww5F26aYop36j6IL9g1ZlVOqPcRXX6TE9HYepQZ
         Ntl2x/Fe8n6Pn79AudAXiJsISQnipunmH90J6zUomC55YLlg1jsyC2jS8oOSydDeYQv5
         pXXIC50K1szc2uBYx8NAPwegaCtUzmw61mcXJ8e/TXQ9932vj90gyChCV1x9vtsyr+he
         G2GTjUyIYW2LDWnyf+dZ35P0WnstYQhivAinvRujOUcDkTI3fx9OqFXayKXYZNAknO4e
         H7NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503733; x=1798108533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HVoZbJHevox9QI/30sbyyOj+hMkKQzXA5jcHAF428L4=;
        b=FlXPL5QyugjIth7okQla7qkwNY7NhM/ZtNdFTV6L3g+/u8rURSoH8aYwGSXv1Fr26a
         PpUk7T2Zh1K+VL1ZqjOPpCMMzH6rsjyCz6ri3f4XDGW5CqYN9ZiSJhwuQN0cB984lpUW
         XIdaPQT53tDTlOMdKCFGavzVMNtAzeu+BM0PxCXPep9Y7Lk2KBGX+DnKET+od7sj+VFu
         kwPXcrlxi/duo9kYz1Oj/tjXz8+EKW5DkGd3sb+dRKbm8iUtt+V21+SnOgHyeXXIDUpE
         oS37fl6iWi5GG5Nn4R6AHAFrBOB44NBekOJMk9UIkcA0vLTNO6hV93qZUv1ovMh8JlgG
         FjNQ==
X-Gm-Message-State: AB4q+uHJ8a8eYW9+iUPcEVRsn6OdaLs9RW6rR/VQRNpGReVR4q90IkfX
	O69RkY7kyCdlhfylEzTn/LW9h0cVvWP912hFYr1cpk/zoFkh/Q9JbVwTBwioCaIPv4U=
X-Gm-Gg: AZFdTZcYiaP/t0FctCwC/5am6TBDhPvRany2Zmm55CnMz0SQLxM40DHzC4dt2emzyq4
	5BM17Ki/g9hHRd70YnoUx+gNkH00E4DB8+griBG/KHDAt24QG1owEYdDIb/pOCy5ubhFGLYcq2o
	JsfI5CGI41VRcJCynKRnIMjFL6uSXIFREnMFfxCm4FxPqvtvpIN6N170wAsQjaATCiBeHY0J5af
	QG9Ef+0+1Bj3VEuEJ6ElGjKg7nf3GziAkqXQ9xh3GNzWLdDWZgLhELe186/MDPzkqwusam4h31K
	UqEqX+XeCTvPvlZXYOAw+zSzRsiPMWPeXwYpATNqdEt4IkeLsva73izZVfATMMRkuyZ9VWP9Lec
	oYnRnrggWKSX92nsiAK6YpQWy4fVWhdeaxmxKrkYNGlllj3np35cpoYXPqlbf/0PV1iauExnRLz
	HEPJxuI2ToGnsCTnqSJ0DdQQoGL4dGvt6jjhBzXU7vxIL9bXAq8P9YmP5LYyE6PfbyVJPl/72wF
	83HAZkTX3x2dRiKB9s3EBNKYgCkg6GJ6/fEfQrJ3bJ6DtKt2N5Vbzph8N9h9DtBa/N7AOMp+dDF
	FJoLytWkO8xKzAQ5sQPtcftGSBiovwsDwPkAQ/ZYiNCSuSXOyOJrbWAddgpQZSvVCByRTPN8JIw
	lgj57g8/YVspBlQW9bcXjpuafNOh7nS86OZkbuibmTv0zd15bC4yaMtYPp7ACIcKzU8TOjT0WsT
	EREg0Y0DSdf0c3EJs0MAfW1G2yOYFh5JY3QYAQSV5B8SDKpS1BBXrm4P7bII/tjU2kj8gfkviop
	oqodNLaXoJHoijlNjD5wlvXyF2kWJIm0WjP1Rwfg+ose4lAOFbZgWwkbDVz7zeCT31BvVFsM7sW
	tjw77G8kdcQPZfQwrIivpQ7eJ6Q=
X-Received: by 2002:a05:7300:8c2c:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38a7221544bmr1808688eec.2.1797503733006;
        Thu, 17 Dec 2026 02:35:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm19533700eec.26.2026.12.17.02.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/5] meta-networking: Recipe upgrades
Date: Thu, 17 Dec 2026 02:35:25 -0800
Message-ID: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134537
Content-Type: text/plain; charset="utf-8"

Point releases for miniupnpd (checks RemoteHost in pinhole and port
mapping requests and drops the arc4random_uniform() fallback patch),
pgbouncer (security: CVE-2026-145678, CVE-2026-145679, CVE-2026-145680),
tailscale, drbd-utils (drbdmeta fixes; upstream check switched to git
tags) and sngrep.

tailscale 1.106.6 applies on top of "tailscale: Upgrade 1.106.4 ->
1.106.5", sent on 2026-12-13 and not merged yet.

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (5):
  miniupnpd: Upgrade 2.3.12 -> 2.3.13
  pgbouncer: Upgrade 1.26.1 -> 1.26.2
  tailscale: Upgrade 1.106.5 -> 1.106.6
  drbd-utils: Upgrade 9.36.1 -> 9.36.2
  sngrep: Upgrade 1.10.0 -> 1.10.1

 ...-to-random-where-arc4random_uniform-.patch | 40 -------------------
 ...iniupnpd_2.3.12.bb => miniupnpd_2.3.13.bb} |  3 +-
 .../tailscale/tailscale-go-mods.inc           |  2 +-
 .../tailscale/tailscale-licenses.inc          |  2 +-
 ...lscale_1.106.5.bb => tailscale_1.106.6.bb} |  2 +-
 ...d-utils_9.36.1.bb => drbd-utils_9.36.2.bb} |  4 +-
 ...gbouncer_1.26.1.bb => pgbouncer_1.26.2.bb} |  2 +-
 .../{sngrep_1.10.0.bb => sngrep_1.10.1.bb}    |  2 +-
 8 files changed, 8 insertions(+), 49 deletions(-)
 delete mode 100644 meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
 rename meta-networking/recipes-connectivity/miniupnpd/{miniupnpd_2.3.12.bb => miniupnpd_2.3.13.bb} (91%)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.5.bb => tailscale_1.106.6.bb} (98%)
 rename meta-networking/recipes-support/drbd/{drbd-utils_9.36.1.bb => drbd-utils_9.36.2.bb} (96%)
 rename meta-networking/recipes-support/pgbouncer/{pgbouncer_1.26.1.bb => pgbouncer_1.26.2.bb} (96%)
 rename meta-networking/recipes-support/sngrep/{sngrep_1.10.0.bb => sngrep_1.10.1.bb} (96%)


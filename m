Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17403.1797695869828382135
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WMI2K+KM;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf7625cso3939232eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695869; x=1798300669; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJTMrn24Ii43FDorFTwvmTFSzuNQGksRw5A5Lmr5/LM=;
        b=WMI2K+KMIcwmTbs76zj22qHJr5cVrQTMhZXz5Q4813TMxmGkTqGo8YkDD9KQDX5TUV
         ZCOlyNqq1ton1cwFT5Rjt+O7TQSWBDt/2xAyA8KiGhQicMYEXD36JvMzZIqSQcFfCPcM
         ZaDLSHEt57doQCzpgoBtQ78p1oOJl4m79P2SLiLYAHKi6C3kgqo1Mn4Cbt++iitJyrh5
         jL8E8nupuORZVwu6RHb8BU/UlUpD2IS6v4xZtjs9SaRocvYCdAFVO5qgqAv4BXhBy3H1
         J91gOKSbBzIGp1qfBCRZA1slxlEKIe34hZ4Snjg1PNs5GD7EcdWJahFI35cx6NYtXnl3
         A0Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695869; x=1798300669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJTMrn24Ii43FDorFTwvmTFSzuNQGksRw5A5Lmr5/LM=;
        b=F7tqIy8r3sSRtkE7vWe1Og92Ls11UJ7iu4vBC4Up08beLh4f2L8EWAy3qreLOA3j+X
         U/dGkXn9fBQjn9FJPemszF5+YQYcXiwAoVC6GXOYhQlPYkWBwVBBMvUUzfVtimJFPCua
         hEZsvO9yOR1c1iVLt9qDBoOcBz0Pbbaqn0CQIRdtwiNC4Qgd2hpMCLnE8JfGQmIT3Egb
         pr+pbimjbz1l0yLsLahfWME+NNmKAIq8iaRP7P06E+/ZdyHbSUgN81PMAtaxZvwnCj1+
         rurk+QHpOwsAMZQbaA/ltxGUMRb3J4hmjvtQNv8913URcpFka92rcmRfD/tUhhtDmYA+
         q1UQ==
X-Gm-Message-State: AB4q+uGzXt9aL5PJnOG+ZhVRdxCqPss7aedCjEy2In7ByOAPUFOLMww6
	jWZRPkVpmsZs0b17gILK15LS0iskNBizJCJOYs12yA9l71wiMq0sQyeiYtNhUgJLm7c=
X-Gm-Gg: AZFdTZebd5au9w0GuX+NgXzgaTMleb/gmF3HtA+oKvRyduhLYkEbhNkwqqa7JO3Zzmo
	rIYX1BLTIA/Z6aCl9E9fHId2oWV8WSxHNroiAjAppJhCvs9rHii5WjW0mKs15rVWm3whcFdPRzW
	VG8GmUvQZ4vpIGTp5chh+xlq/0gnhrS1RpXEAAgyap2gDa9PcsuRQqTHCA1rdDiO02B8RVz3uHK
	/3P6sJ/Z0T5+QAr3f0lAvyODsFmIQZinRgtQ+kK7ePzqeeHi+zIyHLuOhib+GVCxr931yujPp37
	9c+o+TYkNIaDF9Bsd6Qpe5A90CghsRWW62NaKtu8yYyPSuj7r/RbRAvSNwp/P8vEE/W2Z9+f+nT
	QLNxllF7RR3oi2KTuJ4Yv2BXz0kuod6LUcEPKtYbm/j0wqUyw7ZRwWG28jBEi+u5hCTdyrKkP4v
	y7fnZFcgBpp6/tj5VHMzNDboSu2Hso+UDYpOFaHEZ124XdL0V1rcp2aEdAN3kKbEjJ8k9QjmvIr
	pQ7wIjR5bjeKHjmDQhz/5+AMtUr5yTSQ54dX3NKTbsPabSc2NRyTGqPXuS/Kmq5PJ7xrCvqsi1A
	D3eJhpmmwEz3QKNMUuyMwHpL50ENWOXin5/e/9Sn7f9p2f1HWtTP61uYxcoG+8jSOZ45hjQ7Yw1
	DK/KcOWmxRkk12U9v//OJMi3abfuJW4o8lQTrcE88u4j/7KcRw4UwEQSoqvTIKcgzWS7HiW4bYf
	cTVMcpsYqo2Bx/2ghtus6iyUcwzito7Y50z0EFZpm3YKtY1W9+N+pDuHp2kdoJVt2kQv0PTGPBc
	0sDxYEera3rTolTqCkXI6TsRy+hJtmJMmYBboSwNwQwpczDaRdVhVdcLq+laPns//Sz45Ni+WdV
	oRStSnVUv2VuwUBWACxgfmlWsw==
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr3040714eec.20.1797695869054;
        Sat, 19 Dec 2026 07:57:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/7] Upgrades for 2026-12-19
Date: Sat, 19 Dec 2026 07:57:39 -0800
Message-ID: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:57:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134704
Content-Type: text/plain; charset="utf-8"

Point-release upgrades from the daily upgrade-status pass.

Security: iperf3 3.22.2 (CVE-2026-148288) and krb5 1.22.5
(CVE-2026-155441). zsh and paho-mqtt-cpp carry License-Update trailers
for copyright-year and link-text changes; linuxconsole 1.9.0 now builds
against libsdl3.

Each recipe was built for qemux86-64 from a clean start. The series
applies on master c2ec8e300d.

Khem Raj (7):
  bpftool-native: Upgrade 7.3.9 -> 7.3.10
  fastfetch: Upgrade 2.73.0 -> 2.73.1
  iperf3: Upgrade 3.22.1 -> 3.22.2
  krb5: Upgrade 1.22.4 -> 1.22.5
  linuxconsole: Upgrade 1.8.1 -> 1.9.0
  paho-mqtt-cpp: Upgrade 1.6.0 -> 1.7.0
  zsh: Upgrade 5.9.2 -> 5.9.3

 .../iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb}           | 4 +++-
 .../krb5/{krb5_1.22.4.bb => krb5_1.22.5.bb}                 | 4 +++-
 .../{paho-mqtt-cpp_1.6.0.bb => paho-mqtt-cpp_1.7.0.bb}      | 6 +++---
 .../{linuxconsole_1.8.1.bb => linuxconsole_1.9.0.bb}        | 6 +++---
 .../{bpftool-native_7.3.9.bb => bpftool-native_7.3.10.bb}   | 2 +-
 meta-oe/recipes-shells/zsh/{zsh_5.9.2.bb => zsh_5.9.3.bb}   | 4 ++--
 .../fastfetch/{fastfetch_2.73.0.bb => fastfetch_2.73.1.bb}  | 2 +-
 7 files changed, 16 insertions(+), 12 deletions(-)
 rename meta-oe/recipes-benchmark/iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb} (91%)
 rename meta-oe/recipes-connectivity/krb5/{krb5_1.22.4.bb => krb5_1.22.5.bb} (97%)
 rename meta-oe/recipes-connectivity/paho-mqtt-cpp/{paho-mqtt-cpp_1.6.0.bb => paho-mqtt-cpp_1.7.0.bb} (80%)
 rename meta-oe/recipes-extended/linuxconsole/{linuxconsole_1.8.1.bb => linuxconsole_1.9.0.bb} (94%)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.9.bb => bpftool-native_7.3.10.bb} (92%)
 rename meta-oe/recipes-shells/zsh/{zsh_5.9.2.bb => zsh_5.9.3.bb} (93%)
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.73.0.bb => fastfetch_2.73.1.bb} (98%)


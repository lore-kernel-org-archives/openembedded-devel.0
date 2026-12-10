Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13814.1796875473296890602
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lnSJmI8z;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so2461016eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875473; x=1797480273; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZV3C6aS8gfeVwMIgEkm/1cFKS+JrRE37QeerTJHiBXA=;
        b=lnSJmI8zPUsx5OPP1RMOtM2tkmGLG7teFXeK6k5r887du39z6Op/CeUZSpiuuxYdpI
         PLeEgIER25eY3TSygZ/5cHCVgWF0LF3KyMSXuRAw4dtw/L6Ou1EFYAT4BSkE1VzxXRTt
         PPAf8DlxevtG77IPwQu7Rq0pFXnXpMJRFuDc8LWFs5LmjtNTvfy2EJaEFdTnoq+sCmtL
         ccnVJHHClM1NaZdv0Z287iJDd3cfqAoRZoFWKUxnHcPMIGZivHHuFVIhXdNazsl9Vqeq
         HeuF9aEBWOforD+xBJeU7cAN+LGI2xuHvu13xbgtq3+1t6X3TD8SnEi4CuUpGXms4k1y
         jCtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875473; x=1797480273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZV3C6aS8gfeVwMIgEkm/1cFKS+JrRE37QeerTJHiBXA=;
        b=gljE38OGneb2Ll/MxrE5exj3tnRfQfCZFftV3OwIcg/g4NgFUohsvd4VO2JaUo1zQ+
         nRcnUV+d1uhUkOYzdR/DE1U+sgRsKAAk0nS1/ss1mmv4om7bUch83kCYdgYaMnoPz5N0
         hwOf+Zp+C26NEC0CMpb0xRvGUksLqVWybj1cS2kzNTQU2tPdf9YU1T2D2yNMFSTnel2/
         5Df61e2h798IRx5OTbDr/ZGHV9VTc24ktCf9ObMep4D0te6RvVexzqAa4KVrrpY/loi0
         alQMHeyUFstRGBOj41cVMNOFaFNY16XQdJDaxXu6lrgE8PV+wWZGG3bXgzS7mwzf/XUq
         aLiQ==
X-Gm-Message-State: AB4q+uFmz2RZPDPug3Kjxv3oKejjzeb52QIvS9qd2r+yZWsspcwLQj1D
	Veq3sbDzcK2JyUpbHKIRyplwLpTuE8MDl/l9iAqhsP1CVhRg9K/gYHDUPtTWY6HP4YlWJA==
X-Gm-Gg: AZFdTZdtGv7J+tfCyTQyLAwhpvbr0nld2IXXaZeNzn+DSvq/BTIymZ2JFu+I72R74fz
	a+c4oxeSla/rSqxAkU/wnyX2Mn4Au0xBrUxL1v6Iqf/OSqhP67MVxB1wsW+stc0WiRPmfqgrJhh
	Zlm+s1Xp72V8SogBWAjzzg8Yk4oAxbKKJoOYnlaaAz+ubLMyKitcWQgpGqo/dbMEv0+EdOzd2Hg
	5W4Q6PLW/PnVBucHZvsm9nzeVNz2F+ZgeW20wXXbsu87Xer8JffsTA/coTky5U9lwbpzuzt7FsY
	A4tFDvrqpcmutowyqEvMI9gsJmg4SM5JkHHoUI7Or7EdXn6DsuAzSsFW2njcS5IF+Ex7cWcLcfY
	ua9Eop4OQzsLxzHRVvzzaYhtPyp4M84Orto/GhftmyDw6pQivi1cQhDL/RMR121vWnxAODy7kqh
	RjKoA6FIKgL/a4eKervqUZMlqzuol67A6gYa/URUFohZfVRyHQFYI8xZWZVHQclg4gWBhlBoXPe
	OOgnrk8HqHRraEhSE4KaRFzqKV1yQfpCa+0d6hHS2SzJx70lEglnfGc+Cvp1rSzZARDEsSyS3iv
	Xad4zhkUX++45lMgSx4kJ7Nx/IOSDvgWRXXjbZ8KXiZEcu3pulp0QH3NhA1sWkrPkviF9oCACtT
	TfbKdlXUtUWNtU1/48jbpMRwpG635/PNuwUFCufiUEOqwIB3ZGtBshFJ5W0LK1mv9mPymkzvpse
	kIWv74mWbkGa8VcW85Jx4pCF6+9mWMGZ8ODWpLnF4onS5BR4Z6SjS81Z7SRn/N25NAn+whXTQmB
	TZPkU3h0n/PYyWEpgnKW+j3OAygsz2DRdweRqc7jCat8F3u7efmImNdblYQrRFjxgqnMPAV1sVi
	LuTR
X-Received: by 2002:a05:693c:8646:10b0:387:492c:9c69 with SMTP id 5a478bee46e88-389bc3a1a00mr4743916eec.36.1796875472542;
        Wed, 09 Dec 2026 20:04:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc8e83sm12572333eec.26.2026.12.09.20.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/2] meta-networking: Recipe upgrades
Date: Wed,  9 Dec 2026 20:04:28 -0800
Message-ID: <20261210040430.1701595-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134268
Content-Type: text/plain; charset="utf-8"

- unbound 1.26.3 is a security release fixing eleven CVEs, including
  possible code execution in the DNS-over-QUIC paths.
- libtdb 1.4.16 needs a refreshed configure options patch.

Khem Raj (2):
  libtdb: Upgrade 1.4.15 -> 1.4.16
  unbound: Upgrade 1.26.2 -> 1.26.3

 ...b-Add-configure-options-for-packages.patch | 29 +++++++------------
 .../{libtdb_1.4.15.bb => libtdb_1.4.16.bb}    |  2 +-
 .../{unbound_1.26.2.bb => unbound_1.26.3.bb}  |  2 +-
 3 files changed, 12 insertions(+), 21 deletions(-)
 rename meta-networking/recipes-support/libtdb/{libtdb_1.4.15.bb => libtdb_1.4.16.bb} (96%)
 rename meta-networking/recipes-support/unbound/{unbound_1.26.2.bb => unbound_1.26.3.bb} (98%)


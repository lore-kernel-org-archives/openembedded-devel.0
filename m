Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17150.1797695882234428676
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:58:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=v/CVeU0m;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1837011eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695882; x=1798300682; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAc0jqXtchae5fYjLGgsRHIEZ0/Q4lH6ESgftLsPfJc=;
        b=v/CVeU0mz89a+TspS9RSN7ECLVwo7TSrQn/pJggj5ANHbDpAsMxuMfeG3LZhQMXXM9
         W0Lq1qPtU12f+fmubbHk3SAqG/uJ1R0TkLlrY3TfghUZ3WsTeEtEcIa1kL0TVwP91Wr7
         1Ibzxglv+o07HJ26Fq8iV9EbBIjWYNkzrtmSpb6hQwVuE7rhAoyhE0uuxnzHKK+qcvyX
         G2kiDyV79Q6SltdfddMZP/b3cfG1FjxWCqmVLtQMnxLCCITHl/UWeXeELErb24nc4V1a
         7ThesFhPY5x8zQZKrmTW27sJ47dB+ghPyM9j+fdp9A1fQS76e0O9thKhmFB5DtnrbYKu
         ftyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695882; x=1798300682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAc0jqXtchae5fYjLGgsRHIEZ0/Q4lH6ESgftLsPfJc=;
        b=g5+zCnVXfCAzEKjj3zsGB34Y7lOcEbrKDbsiBr0zI3OkgJleTA9B7yVjzIem6wMGdj
         VzMSS7odB34N0Pq1GA458q9QE1/lDLmQ033hOH7j9KWw7WS07UNhAKganMdw9vv7TNz+
         fz0JJ2d13VwF6TreL0TqG+u+AtSu1644ZQOarFTG4OcQFKhqVcgUUQ5vJngB+EKqF14o
         p4Dmp4lJBsCDw3+04pEcIaapD9k1UTLErR4PC3jeRopHrEGOEYpCuYdJxfORBX/CZjoL
         q6RPyZJxmelgvC/kLSxolwc9EvFiZBC1tcBYpDqUh7iPP5ioVwlS1YURGTe/PKTwaXku
         39cg==
X-Gm-Message-State: AB4q+uEex1654lwSV5IhNvEyXITDYVLHnD0Wbc78qaha7PqLLNLNZwSd
	bzr1xerrDhDS4oLC780AZXCX4zAyEKDM50S6kDu6dX2ZEzxfQr8mNyQw78O75fDd7pM=
X-Gm-Gg: AZFdTZfkUa2tneXJhBbT9s3/qhwN9nKkmol6yuS6feMdz7ijGXMGU3X/b4x3mDFfLQO
	4EIPlntBZnqd09VYq0BPgu4CVR48j4NqYi3uLx7RrWowfenWS8FJw/oUHTrMXz+DidwUOcuYyUb
	BrtXA2S2D5V9m4OOmw9j3CMlMNbDgwazjmd0Zk4u9OGgJG1Z1VYI2Z17bhWdACPT67J6UTvlo4+
	vzeKgcXFoVFm0U0yRfbKlTwg34UsF2pr/dR8N89gJVvyple81H6/BsA5JG/tYBbz58O8aAI2Vnu
	l2OHk0Rk2Ety3qTlPvb0QXGrrJ4DQy+/dcrgjJgNyhKKoCjpSe67eLQGrSjis/fKn2ueLwZn2sH
	yOKrg7Tmw41OJquzAM0/dl5PeR9FiCCLB4g22irjlT2II+3bJYrBijgnBP+W+kfJTsxCSKKMtq1
	/McxE0OHXoieQ7XTkTfwySVd+Oa29FNKfRgJ1FRlDeaG/cChZxcw38VNNJt49niai0Jxky81Pzo
	zVFcmQcZm9foqTzdxvHTx6Yzd6R5NeB3FbmrEtktUraRDnD+zZh0qJOqrdS7BM5ZVEqD8/tcWqV
	IiN9VBvUkMLjcbfQ8/pQzfiNi6xzDpyeFv8al8G74joyeU28+KiZQHfnI/UQY9DFLRhaLBie5Dm
	FM90AkV6WLkxSrxzR1be5DPSnt1UN4yq1KVA2VsqhqmKrG3u7HlIJMBujtUDMI6uozKmDQ5FB9s
	ZzCCoj+Kteg1BrVEVGOSyCtwK8k6RK/SgwqExf36gqOJO/I5yiYOi69a7XsdghCEOEC88uYUOMt
	LYhWEIqF0pmqBKAbIvjcpBY+Bafw0QLN91udjmbj+QXI9FAQP1WuYbGsPzw7P4uBQ36mHuAYwyQ
	MyN7v+QUZ9k6M1GEnc1fiEIXCQ==
X-Received: by 2002:a05:693c:2285:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38a9a0dc397mr3390770eec.10.1797695881575;
        Sat, 19 Dec 2026 07:58:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm6904089eec.2.2026.12.19.07.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:58:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/13] python3-can: Upgrade 4.6.1 -> 4.7.0
Date: Sat, 19 Dec 2026 07:57:46 -0800
Message-ID: <20261219155757.423015-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
References: <20261219155757.423015-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134715
Content-Type: text/plain; charset="utf-8"

- Requires Python 3.11 or newer; wrapt 2.x is now allowed (<3).
- New listen_only argument for can.Bus (interface-specific listen-only
  options deprecated until 5.0), BusLoadListener, BitTimingLimits,
  can.player --loop, can.viewer --separate-dlc.
- ASC timezone/relative timestamps, MF4 channel option, TRC writes
  remote and CAN FD frames; seeedstudio hardware filters.
- Removed: ThreadBasedCyclicSendTask.event, can.player --file_name,
  the pywin32 extra.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-can_4.6.1.bb => python3-can_4.7.0.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-can_4.6.1.bb => python3-can_4.7.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-can_4.6.1.bb b/meta-python/recipes-devtools/python/python3-can_4.7.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-can_4.6.1.bb
rename to meta-python/recipes-devtools/python/python3-can_4.7.0.bb
index a45b3968c0..d6e998f949 100644
--- a/meta-python/recipes-devtools/python/python3-can_4.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-can_4.7.0.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=e6a600fd5e1d9cbde2d983680233ad02"
 
-SRC_URI[sha256sum] = "290fea135d04b8504ebff33889cc6d301e2181a54099116609f940825ffe5005"
+SRC_URI[sha256sum] = "081931457a878fc5620e3214752288360dd2b300a0d51e44e7fc2bec7530e8f4"
 
 PYPI_PACKAGE = "python-can"
 

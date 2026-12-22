Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76252.1797952031249765553
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K1HQHZIj;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so1411072eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952031; x=1798556831; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dF9DVV8AKnuXAuFEcU101baLkOMhEgG9efd3q025DR8=;
        b=K1HQHZIjeWAF+QkBbuPL/ssmUJ/oyuM3JvejB/ITbf0D5uP+klF4oEwK1YMf2QHfF0
         TuYgWj0HltPpD8ltFNnzWvGIiqNgCWCwxIm0euzZsJJIAp28+IqlXpi6isonbsJVvsaK
         7SHgbMghegSGHgJVMMz693EPN218WhwtKj++1l0pYyOQrqsuDKBJie9/XkQxNJxftnLe
         thCASrV3N+Di5y1skPTEUe04mPBA4Ee1UXXpAu23OkZllPYPgvP1Slba+ZmfRglvqDdf
         Klufh51tm0NQEQSMcO5iUB1gMT1gfcekO/xvu5/94F5VX5k/XXFCdpJvPfSVXX9Q+QdL
         bJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952031; x=1798556831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dF9DVV8AKnuXAuFEcU101baLkOMhEgG9efd3q025DR8=;
        b=JnZ5LwMLGYKAzIX5uPBJ3TZeigvJeavzDBbeKG1e7ibf3yfSEoRIFwXLq67yqG4pGd
         Q95veJTAH/Hwm5BR7bmaZpflil4eeWktgtEJqfcdhD3RSsWhbcIiFdAIWNrERmbBhAly
         6DjQ3T9RjYREB+/FBg22YbQUfSN/12JN6z32Q9HkSyzEUk00WJdB8yuzryezU6/nhTfn
         StGR6/jqX53SnLAf3/xssOvVfN+NF2KX7Dx39S+YLVDMJILi9DhDIBGV67bDso3hYFLv
         2y9GiE2FAc1WCpJaYH1pG9MbcD+nE8jtLta4KYYekAns9S1mGl2QJNtbNQgqApmpQgps
         8Mww==
X-Gm-Message-State: AB4q+uFuHRj0fODaOXge1jn3AsiSmc/FYLLv8Yxyz21EcjSB32nNLgFk
	P8SdRXo+kVPNBS489Rm6iJv/bjZBr4zUPNIcY1VVf6pOUkOZhQmYr4bddZG0QzI8esXioull
X-Gm-Gg: AZFdTZcG3OBdo89CHYMkcrn7mpLsY4BgkxrD09+59Pd/HjGGDPmMLAQzxhuot2ryoKY
	+QtC3a95Kmd7W7lINeVU6MCjVRxeOWZ4umMt4ZKYEmfoHAMP5Cr6fUF0LZwwNeUGj1MnnPCoUj1
	AqFplEKNXOO9Ac/MYNLZhNEZo0enh4HdKFnmG5V1x19q1gDib1e/A8UgZQVy2h71DzUYfXjDUMu
	RTef4s3WSgUsES4JmY7iCB/oW0svoywiKR0rwBo0Q/FicXD3xHdr+/GV3Cc2TIOcc4ZBm5sGs30
	IrhGDe6qneyzQZX7zsSXzNCDDS7OboI74XQrB8v3uA/bq6r4VWP5sKu7409dGD/XF8Imr86Xg0V
	aCllIK838hltjzwRoNwHMeYWG2uDxUJxpXbkMyJ/MDpd8domK/9H6FQ46qK24UkJFOJewG2lEzj
	kaPQLUq9Vpm95HD2uhydTkI/irB2yy2vC11jdxEIJI/DoQfEDUsx4IDXMI+UoQAzsIQ/qvltHbL
	Pf0x+J9StVfu0ZD+9tGb5Lv5iKlPl76+U0B5AMAqSPpTDhONZucD6xhB8Va0meKQjXg4w/JSKnF
	VKWTQZrUrSKYKW+JKU8vxFaT6U5J3GWsm95Ecm1DeFUSoCjvZ4LALFGKytMuD300ggyCgTvPc9q
	tANZUHAhk734lPTopI1vW/gDiu9eAOS8FxIk9tMT0TFUaqRPZJCoQVcigOb0VDCLMb1LTECHO0t
	LyB+NRoZdzYgk8ubTQJ6WtIb64ZDsf5DHr/YcvyjVBWl0xHjP+7w3olDKIJT759sBJtk7oJb6c5
	PPQl1BUqkWMJ9BnsCBikA+4PRlh93OIQOjQxIm/lbAgoWaXtHqtbCW0C6/FlWcysfohPPQ1nP4S
	xUjdlWgZH1NYp1YzK3xjQO2EAA==
X-Received: by 2002:a05:7300:80d5:b0:386:548e:e533 with SMTP id 5a478bee46e88-38b278b7c7emr3075608eec.18.1797952030508;
        Tue, 22 Dec 2026 07:07:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm42883400eec.24.2026.12.22.07.07.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/4] meta-oe: Recipe upgrades
Date: Tue, 22 Dec 2026 07:07:04 -0800
Message-ID: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134857
Content-Type: text/plain; charset="utf-8"

Upgrades from the daily upgrade-status pass.

Notable:
- qpdf 12.4.4 is a security release: a use-after-free with recovery
  disabled (GHSA-m6gh-7c39-8qc3), a stack overflow from chained /Length
  references (GHSA-3v42-h8mj-8q3h), a crash on an empty RC4 key
  (GHSA-3pf6-p758-8f9x) and several CPU/memory exhaustion issues
  (GHSA-xp7q-h22f-3xq8, GHSA-47qh-g4mq-h42h, GHSA-rqp2-c7cw-rpm7,
  GHSA-5fxp-mr4w-mq79, GHSA-qm2v-vcc2-w352).
- smarty 5.9.5 fixes cache poisoning to RCE (GHSA-4qj8-vmh5-pr46), a PHP
  tag neutralization bypass (GHSA-2475-g8g6-26jq) and PHP code injection
  via $smarty.const (GHSA-9cmp-frq8-fff8).
- libtorrent and rtorrent 0.16.31 are upgraded together.

Built and tested in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master 27c6230716.

Khem Raj (4):
  libtorrent: Upgrade 0.16.30 -> 0.16.31
  rtorrent: Upgrade 0.16.30 -> 0.16.31
  qpdf: Upgrade 12.4.3 -> 12.4.4
  smarty: Upgrade 5.9.1 -> 5.9.5

 .../libtorrent/{libtorrent_0.16.30.bb => libtorrent_0.16.31.bb} | 2 +-
 .../rtorrent/{rtorrent_0.16.30.bb => rtorrent_0.16.31.bb}       | 2 +-
 .../recipes-printing/qpdf/{qpdf_12.4.3.bb => qpdf_12.4.4.bb}    | 2 +-
 .../recipes-support/smarty/{smarty_5.9.1.bb => smarty_5.9.5.bb} | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.30.bb => libtorrent_0.16.31.bb} (93%)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.30.bb => rtorrent_0.16.31.bb} (90%)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.3.bb => qpdf_12.4.4.bb} (95%)
 rename meta-oe/recipes-support/smarty/{smarty_5.9.1.bb => smarty_5.9.5.bb} (95%)


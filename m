Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12818.1796635066973934683
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:17:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XtDNlRz/;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so6558393eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796635066; x=1797239866; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loYHWDKX2mPOChg8vjch+OwqRHY4E9sHQ5eJmFG1gnc=;
        b=XtDNlRz/U1hjX7caLoBRsy9bvpGYQT7W3n0JQlN/nvOjn2eu5Wl2kwaJzg//vSMl4c
         BfJzXIyc96FGgPwWEXy1ERwp308iByRfU5Lj30bgVEUahlhMO82c3Q2TBiG+T8QlAgfY
         RVGPie4x9kBOqcjjDgL7fA+qMrD9AD8Pw5fyNVjSZzds5kaW/Qa3FOQKvOFEXnls9rkJ
         NylAbSuuGtgEwZ8oI8QiKGeFBMngSMstOGYzLBqp7yinqGgYb+Ls/rdBr9SplE8sfSq9
         tukkz+rgwGm4AyqSgptA+cA69o42uixawn765/GHd98B+ssSz7veeesO7LpCsOEzXfWh
         fkrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635066; x=1797239866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=loYHWDKX2mPOChg8vjch+OwqRHY4E9sHQ5eJmFG1gnc=;
        b=zcU+ME+36IQT4MV/ru/YHzPHPdoAmGoGpsTtd4S1fR5tGBoIOfoOXg5MhUfXMzZFtv
         qRR/WqeP1Thob+OZxTjGM4O01zWhls3DvaXRbb7IPVRFkTkrD9H8nDe55hpCyM2npyd+
         qsxMBLGHKhY7mCfzy7zrqQs1dZyk46emjjn4Z60WOGu11Xje91v3a8hZXhbi37Wxc4SQ
         w5q6gPKxCNFFf9YXF1opMID2mbqWSyqUPGlh9g+IolbJoR2KMEx9i3EMPVeIi91PPZP2
         TTiKwzhfqhksTmKmL/FiWGMKmmga0XcNz8whmtkF7MrwZNVgB1kKA5DXrboG2NQ1iYd8
         6MkQ==
X-Forwarded-Encrypted: i=1; AL+hErFFtXiXEaSpR/AePKQFAIcOKTSBCTbTcutv4QDwO3NUztp672jORZhyWreQd1plwFHhzhtd8QyqYk5Jq3XgGq2F4f8=@lists.openembedded.org
X-Gm-Message-State: AB4q+uFc5LsxBN2SCBZIFVb1TiwewcQrfspyC1+xqNt1HINfYtqyzMbE
	/44tU+njolKxAZyM6ahuD1f4ERrX6atex/fdJhDFRZ4/BRebLKbELdKTjM5QJM40nQI=
X-Gm-Gg: AZFdTZfAH9NTy6rfY84U+Zz3f8q1tnV/1kPCWmpedewchXrHwunP4ZHdiG+D+A9lKi8
	YrTN9sRkRMFu2U1HLS9BFpQNt5MY4Jf2Qgefn+Id5XHjnFM8U+tkQWrRCwwDtGznnEkj1cgBX7H
	UT68nxRhzz/mcbBbuMpIH5CKNsWX+za0JF4DmpqiEpWhZKSO9X3C8Zs7wSmywyTeZilUOZXCgUq
	wrfOF3yc2sKNhNRT4IlqAwfguOByhv1hx6qwWRMdZQyaUZtMRfgGHJXHiIL9MR3G2sd1iERDrUS
	cJOsfBYKQLFwEOgB0y6Hjy6nxN8DFiUXYFERbMDWR8YAuRxDs8/oexNGSjtMTgcarC+YmVXwbrJ
	GF9yx7Kqdx/H/nHwndiwOvjs+81XgCGk/P4tKzbvIsUFEbppXHZEXerCxINbihxlqtRt1zYkm6D
	+VwU4VQlM+0sPMWLV/xXit8SXMtDeWA71Ilu1+14fpE3jmakED1fP4EulJYaDrMtjq54MQmz54U
	Pi3uPK51mBvKUz+HpHmHz/isVDVCQ2X8IPQpB4Lj4oAmXfA8ZBLqfzSB3nmdhjhvD3T7EMssJAH
	B/FnKE50bY6nMdnrgJLdJOJpVW2DZKJGFYOJ0tuWIIXLkFv3Ft2VBYoWI2Lr8viw+X+9kNGXHfx
	bs6SeuM9NaGUATVAbx1NGZfuoGQL1cozKtpdmz9+vRojFLgRmEJzw/NuS6iTAFVadagoaSpNlUi
	8uzZSIYo18WCXwBm+VTnQKt3xrBkTPmYoqOaavQslG6RSm7hXRIbBv45/VOFxoXnWB155wr5bMC
	I3dFs9P3z4O4N8brnLS2ZvFfAP67VL0RbMrYcSyB8g1vba+R13Cnp0ZfnaxuU1xVXnPiEmDfWoj
	mVcBog==
X-Received: by 2002:a05:693c:8310:b0:384:b001:4350 with SMTP id 5a478bee46e88-387521cd479mr10494580eec.24.1796635066245;
        Mon, 07 Dec 2026 01:17:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm41697830eec.8.2026.12.07.01.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:17:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Babanpreet Singh <bbnpreetsingh@gmail.com>
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	openembedded-devel@lists.openembedded.org
Subject: Re: [meta-oe][PATCH 7/8] plpgsql-check: add recipe
Date: Mon,  7 Dec 2026 01:17:44 -0800
Message-ID: <20261207091744.3768543-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206184418.7-8-bbnpreetsingh@gmail.com>
References: <20261206184418.7-1-bbnpreetsingh@gmail.com> <20261206184418.7-8-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134195
Content-Type: text/plain; charset="utf-8"

Hi Babanpreet,

Thanks for the series. In my CI the plpgsql-check ptest fails one test
on musl, on both qemux86-64 and qemuarm64 (25 pass, 1 fails):

  FAIL: plpgsql_check_comment_options

  @@ -1033,9 +1033,9 @@
   end;
   $$ language plpgsql;
   select * from co_check('fx()');
  -                       co_check
  --------------------------------------------------------
  - ERROR: internal error (Numerical result out of range)
  +                     co_check
  +--------------------------------------------------
  + ERROR: internal error (Result not representable)
   (1 row)

The expected output has glibc's strerror(ERANGE) text; musl returns
"Result not representable", and the column header and dashes change
width with it.

pg_regress accepts alternative expected files, so adding
expected/plpgsql_check_comment_options_1.out with the musl output makes
the test pass on both. That is best sent to plpgsql_check upstream
(https://github.com/okbob/plpgsql_check) and carried in the recipe as a
patch with Upstream-Status: Submitted [<PR URL>] until it is merged.

I have dropped the series from my staging branch for now. Please send
a v2 of the whole series with this fixed, and I will pick it up again.

Thanks,
-Khem

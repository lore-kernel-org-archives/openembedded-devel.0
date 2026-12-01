Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3957.1796096709947418377
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:45:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zepWxDHV;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so3843889eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096709; x=1796701509; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GS1a/bGyWOxm6VyjgyztlwkpY6cYNRiwtkGY/lVe2ko=;
        b=zepWxDHV8COL9/8oNkHCv49lkvxv9pytnSS4tnzGpnfAvQrAQ9cJRmq50qFmq9mkj6
         XFpQpy7XIE1SMk6ANouckyavR0OPWCot+I5naWtE3JVqMqxYoQun6O4A4VMaYwaJoOSu
         E+js0IbPZCz5+ivhDb7/i7jwMEp4lhhiTADr514rJgFsVujZBqQcPBQDOf1ilHyk80Zf
         tcu8J/g3w2ZpDGrrIMqmbEBijHsVq8z46elk6XrCDXwEpmm13+EVO5ELjJLedb+rZMfe
         BHtKm7Z2YdC23s0RH96ZnxQgCIxuKucCq05w+DiSwB5hBiWdACsa55YJ8ErMXDzHHuTW
         AW3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096709; x=1796701509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GS1a/bGyWOxm6VyjgyztlwkpY6cYNRiwtkGY/lVe2ko=;
        b=M7mSIQ5ZuMh8p1PaxUb1yWbZDdqLrYzEMCRjcciIlS7cDTJBQNj1S0BArtND9RE4Or
         O4xltbiQDkWRqk9DV4O51/K/ati397Kb6uv7pmPahufhaj74w6uPuvK7ue14j8JxVpRZ
         O88xnb0H3uXpbU6gsE/5/barsdHw7lgzYNMBA43c7h0UpUHVOD/ET0dgfrtHRNewDXYf
         AFLp/bzQJiJASpeNvIHIkvTuUMeYV/rgpUryYvkwOlDjwMz9UdKwa6M4VPl3h38LGCDk
         8p/bJvzaCbCXuXlMj0jLgw74OeX+s0rTXk7z+L4mp9glsvd7qDYJq8ldZlmGGw40chvd
         HLgA==
X-Gm-Message-State: APuU4Z8mHN8+FyO43k/6oo+pgv5+k66+fPzeZVU1S/qpG5q9rMG0Vhc7
	m+bnZ8S2PgBfVwhfFs3Pj1/1Qp5fdnQ289l2UkNgimibUgn9oZ5mkUo3KoiJZ5kw
X-Gm-Gg: AZFdTZfDjoXlX8HErEtgwOT92ygLUFyqQGHCZBfvtEC/yMbdmq+moIPdYiEB07B4REB
	E8wxkjggS7j6aP0iCp6czjL9nbrOJEotJIzlipZ8d2z9sJY7y7g0wcguPKrwddIioPWRUjtKJ6N
	Ch/2payLxDZk0k6MsDbuvH963KgYnvCYqqLFW33R9n8SKuZM9+64PHaFdrYJR76Yd7bn6W5ciHT
	+oQlG8lnrCTksVPBCyAH4lWybNnr7lznLsAnY4OPSm2Xx5Md6eFrWYrB47JrVjyqtOAepDHwrSz
	qFlM3+RTAk93ZCXX2DINDwSoj2zDLt0Dqmu6UFH0YQlPpe+CXq+wrMw4xit4gnot93x266gG69f
	Y29Or1loK4/6p8f3JzBJA+liRBPDmwI0ul9nI6a7MqSdBr14awX0j0UbJ+kSWGYiPkc3qCWbrIR
	OAQe4FdDeRa7B3z0uuGzrPuGWfsH6VkOA1IQ7vcUyo/wyDymelHLivM0US98BY1Mmbd9MGADSRJ
	6S9I6yGnlHbDzXTObVaU66na5iKrfcHz0K0ZJ6HlK294GozIigv9lO1kA5kjhyOXNXQBj/gqRGh
	r9FZhBKihCyecg/p81qRALouyqBvOSCmk2QhxPuwq4Sh7kyLiFrt/skE3G8946hkuv72RCxgnfw
	wbalgLChoA63k3OohJrf4uGPArk0gu19kBICAUdvsTpqfAviyWjZ+dkcInTU0YU5xqqZQGOQi64
	p3kjvD3U5Idk5mMvDuy3k713olFlDcN3G1LJX1hnWqUglmOC2PwNVjjAIirPNVDwsbpS8kRmG9S
	gqo0EdBbibsLcGr21ygM3jYj6dT4jnh+FdXW5AWnnL5upCY92GLKdbpliixeHwgG0h9lKQwXvrj
	Ynpl
X-Received: by 2002:a05:7301:d805:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-385ce953221mr33416197eec.30.1796096709282;
        Mon, 30 Nov 2026 19:45:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm94051483eec.29.2026.11.30.19.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:45:08 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 10/31] libcrypt-urandom-perl: add perl-module-errno to RDEPENDS
Date: Mon, 30 Nov 2026 19:45:02 -0800
Message-ID: <20261201034505.936445-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023529.2821291-11-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com> <20261201023529.2821291-11-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:45:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133690
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:35 PM Tim Orling <tim.orling@konsulko.com> wrote:
> The modules in libcrypt-urandom-perl need perl-module-errno, but nothing
> in RDEPENDS pulls it in

Crypt::URandom does not use Errno itself (its only errno check is
POSIX::EINTR()). Errno is loaded by English, which it uses: English.pm
aliases *ERRNO and *OS_ERROR to *!, and that makes perl require Errno.

So the missing dependency is perl-module-english -> perl-module-errno in
oe-core, and every user of English is affected, e.g.
libcrypt-openssl-guess-perl in 09/31 still lacks it. perl.req will not
see this, so it needs an explicit RDEPENDS:perl-module-english in the
perl recipe (your oe-core perl.req series would be a good place).
Then this patch can be dropped.

-Khem

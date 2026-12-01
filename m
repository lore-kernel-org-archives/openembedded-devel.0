Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4028.1796096711818824919
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:45:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xL2aLnzI;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so16910054eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096711; x=1796701511; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSbB/Vj0dAtIhlmmIVBdh3SQ+WzICRQv+g/rvbv0HQQ=;
        b=xL2aLnzI2Nng6WN9GXuloLv++T7idVcS34HdsvrivsUDoMBgJNAphxQxx8V2zyerdM
         Npz3oeUaFMpwvQ4XUAQYI2L3Dw36uYFgiieV+gOi9ndu0Hp1eERQXIwbzlg2lLgTLMLw
         YLf+0Al9mdKR9rA5ehBtPy2qLj2VieYZzvdYF3mp9w66Lm6ks3AL/7ZZoOdlqw9WJDrT
         VS/0vVPWyv2w+gi1OD7f3adj3ZtnOf0YtIUpKsRzFBmTY25IK5+LdbvjkTg4wo6V8R/s
         fufEFVmo7eu9K1jcQgcEI6oIqVIxTBkSB9pqmRIh8YHRogH+oGcFXrjxoLMy2tRZhtkb
         ZB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096711; x=1796701511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hSbB/Vj0dAtIhlmmIVBdh3SQ+WzICRQv+g/rvbv0HQQ=;
        b=bHRy+rneqlrOIKPshacpziFj4tYdcfhm+GARPGSrvp3oulNBZPzjnxr8taOavUaeeA
         xfFVzQHkhWgJGRtvzbg6Jz9udiFkLrgY+zwfHncDCg3sw7nwxzUOWabQVDApkyj2dkm+
         5ztkOmjV2e+/uY2JgxqkBsIYhpFHdTeq8ua4QTuc7sJ7ngjKGex1hhWKmxOJosNwk/01
         ebL/iUJWQSKu4xOFZly//c1Q5AF0AUVd9idtT5MYRULkEtLXwEk17PtcuBKLrqtC13fm
         Onz4Y0mFopFV/ibfD9Vbc4cWL99PLdFxz7aWZO4IdFupYf5Hf/OD5/GpKobOwFsOJBBz
         f3Mg==
X-Gm-Message-State: APuU4Z9/PIUiC5zdCIucnchYD1tJI4QjvnItybeU0etuqpHeeOOMdkja
	H5fXRrZqzNBQ/MZdUm9a2Cdx+9Z3grTqTa173lCXoe41Q6Rx7YZxyoAV
X-Gm-Gg: AZFdTZd7KTUkb+BM1oWkVBowvRFaKBE3EwS7It9eHHsNT31WjrU5rjPA08E51/Zvt3Y
	ONNAyrgo6rFGAAdmLiBjoONK2V5huR1+djvzF/O+8DKgaxy6BwphBANQq/2mFu3EaIQ2KSRVRpM
	PUGFpqr2FTPTxDXI9OF2uVXyti4F/Z80CDt4eKvDvDW3WkQYexhm5q0+PMi+BugNcQ0bXoI+vkP
	5y2EAZQ3CSFLpJ6GTPm4a7MSbb2Ql0bht1OMuEXElVMb2/LGQeilLo/jU1Mhm/s0O4z+cmXbazS
	Tu3iCnvQzPukrLPbWgZLPBzedZicDlNjZyu8MIrfeFJ34BiZNxTrah/WyNfPzZCuQJbNV9i0It3
	yLRwUx3sd8YNpYxV+Gq15ct18MUQ3BNQauAEL5vR2LFMiJy4hSGsAQGmzzdaSWF4YOzZiheglt1
	uZ/K3M6QagzD9aIO7NXpvSZT3oQhdxNDBkbaMoH+pm8MHsRV52/lHpbg8iQuMNXOCbuJuq6+L+2
	lZZ5Dl5p31dA5EeSB704e8lkZcEqwQ9r47a3Ey1Y/qA00/ygI1+YfWm1t8GgXxauUYRMN5Sm2l/
	cnE0TxMz9CguY9tEfD+wllYI5zUTuu2O3kAkM5BUzkb0RfYRgQ9K9/RnbtV79LXVJtF4RNCxNX8
	vFt8Aeii4xpS0QfI/Iee9AML49MhDaUibSh6Rr5PvfoIq9t9kRV+ZFZ6mIacA3XaMh1AsS6flZB
	vD1/89TLmUcuUqejTooSTozme/pA273BWqgVXl2zcP0aCgoTG1ItsdsGD+ri3HxWvg1AbMvxcmZ
	Q1+ERnoeVEjD52ekk7N1yWHJNlVxVsixP0e9QpWbkOI1qwKweQw481Yc4qR4X6LraF3s7o/CbHf
	nTEZ
X-Received: by 2002:a05:7300:1899:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-386b6e2a02fmr36336583eec.34.1796096711152;
        Mon, 30 Nov 2026 19:45:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm94051483eec.29.2026.11.30.19.45.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:45:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 23/31] libnet-dns-sec-perl: add perl-module-perlio to RDEPENDS
Date: Mon, 30 Nov 2026 19:45:04 -0800
Message-ID: <20261201034505.936445-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023529.2821291-24-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com> <20261201023529.2821291-24-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:45:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133692
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:35 PM Tim Orling <tim.orling@konsulko.com> wrote:
> The modules in libnet-dns-sec-perl need perl-module-perlio

Net::DNS::SEC does not use PerlIO itself; it comes from
Net::DNS::ZoneFile. libnet-dns-sec-perl already RDEPENDS on
libnet-dns-perl, which gets perl-module-perlio from 22/31, so this
patch seems to be not needed.

-Khem

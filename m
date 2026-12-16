Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8612.1797461824161361217
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 14:57:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=D3x0+HfY;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C61BF200210;
	Wed, 16 Dec 2026 23:56:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797461817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qMbwHRlGsqYhOfSLLS42ay2og3ItI8TsjGtPq9L3YLA=;
	b=D3x0+HfYhy3KRTPa4EvOyP4+YclXfjPiMVxAcPutymBGpic0ThLvA5Oll9t0o6Kfkup554
	k9cvJOTYtDY40wtPV/N7tpGqp2qrvXzHu1N9bkxLmalh+v3gC1CRvqGOZUh8WeMOow5Ci2
	Oe1uigMx3GsyZR2txniJyPsb+dJKMdBiZbwjVBUeO9Ny2lc8SJrVMQ9NuCXvYAY6d+aZ4k
	KsC1c+cCog3tpvy54abdGHJpmJ9P1X91aaIKC4ARr+R89FGmlAftNy+HwTTfE71pVPrlxM
	RNsa/wChESfnmmVkmBdy7bAKyfmg7k+UMOivmilGuc3dsDf1vYgLCk17hpPVTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797461817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qMbwHRlGsqYhOfSLLS42ay2og3ItI8TsjGtPq9L3YLA=;
	b=eVsLHp92DG+KbGO4KDhIMg29reDfFCfH4rpfBn6/QbKCt2ibJhphW3mfZsnNwghKAFgn45
	UlwVA0ijMucjkblBZImFFVKDvsc8V3ac/tTtIElDimsHC9nJiKg1eeAZHKLorWza4vc9lj
	z7VxtuaS3K0u4sMA7b2Bw3eg3uXIEfhkdmg5bEZA2la/hbhefzm5rbyejhC5FHkgfXaFIM
	KQqmrsOruK53uEj5vK3iSNUik/OnRBhNkfeMed4KkvlBGzL/TjmQJ1zDDVLI2qd4i0jkSv
	uyO7rnefHxmSPRwVkmy8pt27P0H+f0xP505PWatGt6jWqfGNqJRZHeAmAGnAog==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797461817; a=rsa-sha256;
	cv=none;
	b=Hpd611eFZpMPqznVhtO4f5ALEB3fZUdkYccCyv/r8KMgaWyQxzbCMnghBpVPhqp/cOMGyA
	9sVEJfB3pKv07u6A7fvFJeKkQIbWKf63dEb/ElN/6zBwgeyBedoNBBRyC3w2G79Kh/dsVx
	9kJNrbsMTQtAv+U5HOLlm35rf18nANM9tkRm6a1f1sO4loBCGLMX7ekkzUGW6XdYnR1NMP
	YMV86KFTFyxx+xHA1S38tHh2jQuVr3rB1uIlV7nnAWVloRicu0sszkBqe2G/H5bbbADHUT
	k7EdolA37FpE9iahkKVtjHAxGlK+hPHBDvplRuTV/aessSNdPGOG9uPm79FaTQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 9F4CA1BFA49; Wed, 16 Dec 2026 23:56:57 +0100 (CET)
Date: Wed, 16 Dec 2026 23:56:57 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [PATCH 4/4] rsinit: add support for different build types
Message-ID: <lfsro2wdxh7dvo2rmkqddcausrjhcnbi56oyml37czn2spamvu@pea3fibnehcw>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de>
 <20261216-mfe-rsinit-v1-4-08d9b28d87ae@pengutronix.de>
 <20261216173151.1907437-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216173151.1907437-1-khem.raj@oss.qualcomm.com>
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 22:57:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134527

Hi Khem,

On 26-12-16 09:31, Khem Raj wrote:
> Hi Marco,
> 
> This depends on 3/4, so it is on hold along with it. A few things I
> noticed while looking at it:
> 
> The commit message calls the second type "minimal", but the code and
> the RSINIT_BUILD check use "small".

You're right, I've changed the naming and forgot to update the commit
message. Sorry.

> For "tiny" on a glibc build, the anonymous python clears DEPENDS and
> deletes do_configure and do_compile, but ptest-cargo still adds
> do_compile_ptest_cargo and do_install_ptest_cargo. With ptest in
> DISTRO_FEATURES, cargo would then run without a toolchain. Did you try
> that combination?

Unfortunately I've only tested the "default" config. Will try the other
two configs as well.

> The /init taken from the musl multiconfig's deploy directory is read
> directly in do_install. I am not sure a change there reaches this
> task's signature, so sstate could hand back a stale binary.

Sorry I'm not so familiar with the sstate signatures. What shall I test?

> Were small and tiny build-tested in both libc setups?

Yes, I've tested both small and tiny. With [1] applied I can produce
static builds for glibc (small) and musl (tiny) builds, else static
builds are only available with tiny and glibc small builds are still
dynamically linked.

Regards,
  Marco

[1] https://lore.kernel.org/openembedded-core/20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de/

> 
> Thanks,
> -Khem

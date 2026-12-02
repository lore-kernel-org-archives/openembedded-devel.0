Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27161.1796175459608463758
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E3oqC8X9;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so17013892eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175459; x=1796780259; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BWLh0rVMMajcuOv/laISj5CxLvUSoqnKtKZ00g1klfo=;
        b=E3oqC8X9qvJEBXfija2RbEGu5M0UFi4/aRUQf54pGs4MS1tcJHvI5jzBRN/7faEOK+
         CGeBY1hB5Z2X8g9wbZa/Akd85YJpaQVsH2cbpVlDlGyxb+U1I5kTBxvX2k7YkUOSlapM
         zKVwDbI4B1BusITSZwj2ocdNArN0GdhHpwzVTPe3jqqthlfNsiamzl/pFMaC7Hz11v28
         60Cl3FDWidQFsESN6Og/sCq+wPP1SklPFu5KDyjAvGEDuGhB8JExKBUqZd/27IVEfXvO
         66XNRB65a5U/k1pCdX0wA9dmBJWGNtQZ3J8kA6AKLEGkAQWZ06VWqyO2NzegYDxHDjAX
         FLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175459; x=1796780259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BWLh0rVMMajcuOv/laISj5CxLvUSoqnKtKZ00g1klfo=;
        b=xTpKG75bmOkSn/9U5kk7QYh9hbo1XbGlmctf0tHI63igonUnfDDBmq2ck0vqLMVTWV
         WiXKKKxyMecs/nxjmPYgCihDqmPOsNSEqT6xqPTKM3zudnFgzetZEcv2RktAKBaIqf25
         p/TEdDgaALabrqaN/wcQIYxb+RvqyNMtzRn4aHT4p34WOVzxe4S5ovaBGPE3xO8KbJrU
         tU8VQZor8aiHbLF1UQeeMaCys1jdGBEDlP4rSc8rwEDkdn0Te+nh7vrqGk7tCPx9Lvhv
         FjazlxDJ92RAmGn/pw4EiX/A/WdoQZUB+0kQa+OKRkPWDxRDJ81CFeqjsPqIs3Jcgz51
         lkXg==
X-Gm-Message-State: APuU4Z9wI7FZZ+tgrmopufelE+s/i466YTbA13KYJW8Y7nhpMro5skm7
	YYY75jhxGGErqq2N1DtiIXHPUZeY4bZcoh36kx7XnkBwFzB2H5boLPPG2gQMdY8k
X-Gm-Gg: AZFdTZfNomfxMWQOQmrTg8wniQOAxKf999ZNxlllYq1tJ5IZHBXFMl8oL/nydgnPGFe
	2KG7M+dqCahKH8CTVSNUYEYv0MVbfCq++KkWOS6a37WGY9EeNfWzojOUHXsgflMfW9YjbtndU2i
	LdhIfivl5+awqyyZQ72VJbt/aD/yEkaTfD3CGB1xzgR5ej9SghSpdHrQseh6vRUzCZQll5SjIcA
	obgs4SWgk1rFCB7+fWoRY3bdvjkLP74eS6fvPUhooMPTQyKwL/xLSCLtWcnl1LmdUolW6DWyTIp
	NMxe2oTBLJ24z21NeNEFffihfN3JtCuitODkAmB/N6YKBwcZu45gFfccPdCvHQfRIJk1UhRJqNr
	jr2H05lIVy/xsYtlieGgD08WHlFXeBTbGwoU0R8QeHaAlN+1tZk6xR0q0tz4J1zbKzG368eSzsG
	aKLWjQ6SExYRGkkT/kGlR4XiIULQPFtpC+B6gKsMre2loEUXidwfAtEJycFrQNODeUfnVdB32Xc
	Ioe+5W7MKojEjSj6rAgXDayakir9LIWyB5cnpEsAzPqRhuWbY1fm1C2noYQK4P6FkjWsQzCIECX
	7BIwwhCfIKlcBmmbr5XS/AHpNArAn3mV4hLGlbxq0jTDkocHwPyE1dkqwM/GJNx9dg/D/68OD4p
	YvKrFYzXisexhtU48lEakJ6eMbgWIguBPIcXhDyizGrW0Ts9gS4j944ofl8ioO3CoyDn38aORtY
	yDAvtUNkQAAUtZRtMir8ctEiSyQ4HmHPwerjSx3AOGM1CTCQXPyoZXaBz8lVMtcaXqkupXoWCP6
	l+LkkwqGrpNt7eW4hg5IepdXYeS6hlVBYk/DombcW6d+M0DpY6uoKgrgT//WnFJZPCUf9qvhgkP
	voDG
X-Received: by 2002:a05:7300:1c95:b0:385:8851:fa4a with SMTP id 5a478bee46e88-385885211c2mr37860552eec.6.1796175458879;
        Tue, 01 Dec 2026 17:37:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm100637669eec.8.2026.12.01.17.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Leon Anavi <leon.anavi@konsulko.com>
Subject: Re: [meta-python][PATCH 5/18] python3-grpcio-channelz: Upgrade 1.85.4 -> 1.86.0
Date: Tue,  1 Dec 2026 17:37:36 -0800
Message-ID: <20261202013736.1713297-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201203145.3954930-5-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com> <20261201203145.3954930-5-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133791
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:31 PM Leon Anavi <leon.anavi@konsulko.com> wrote:
> Upgrade to release 1.86.0:

This also applies to 6/18 (grpcio-reflection) and 7/18 (grpcio-tools):
all three 1.86.0 releases require grpcio>=1.86.0

Please add a python3-grpcio 1.85.4 -> 1.86.0 upgrade ahead of these three patches in v2.
so we can have better bisectability

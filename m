Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3803.1796794436664759186
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:33:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vl5VEC64;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso1062646eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794436; x=1797399236; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKt5AJFwt0Xa1w2G4QnwPH7sIx8+RpP43bFZDPH6wRg=;
        b=vl5VEC64bWoxnfJD7F8t7VMYcpk8XExas7tkNR1K80M82Yupiu/rqNHBt8GnFBfr2i
         aZf64kXOSk4y5Sf/bVncBc42mhbL1kLwYCwKoweTxF/GTGOcwIUOw/Io2p7w6z3oU70B
         JLTtpjWeYsNQoysxfVuepnW9RSEX8fADTf63CsfxUjKx66o9fMpRDKgZ0PMq0SkRa/7B
         ag50L5nrHN+msSmbC5pLZxbU9k4gXdd6ceeEQkZQXB9FTNvcz9ZUI3jZqhhrmHLGTya+
         e3l6UYTpdBzi2VkXHW5B1SCrhgd5R+vIv1cUlD02Se/EvMsX9eAnYgQD+2ttmbEmwtBz
         KpTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794436; x=1797399236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKt5AJFwt0Xa1w2G4QnwPH7sIx8+RpP43bFZDPH6wRg=;
        b=hvMY8xLWUTOrJN9me/crMbXKq9PSvJeXYlk5OlANtWa3TRySOrje6qKRu46pP4MXC0
         W65oo0MjDv36KubpqoFKy8bOMsMrQEKCKQLs/7ZGR4pFg701rwJ4EOYPWVSb5GTyZR9g
         bSUVS5QWUB0gKjqgOBnPyE8wxRa9Ypu4ko78KlIOo9Vuk3TPNusunE1Sgp+BIKQS5Lld
         dE+zEAsBZHgSdkos3AcK/MZn2/PQ08LfP+3Q4NBIQvjmMQsxGI9yRyFUJ+RQH3mnOrIi
         gkRriHIw3I0V78/p0oF6AUtYcFTImP2fyZxAYc9Y7KbPTw7hjqqCbXkwK17Rc+zd1DBN
         PDIg==
X-Forwarded-Encrypted: i=1; AL+hErEZtU8BF/CL8MrSTK0PJyf8WNslk+yeDZMPK88VVRTj7l0LnvykHdZyhQqsuBnpLwa+g3VMnNUEh/uLmBMDClhOlHw=@lists.openembedded.org
X-Gm-Message-State: AB4q+uFKaCuLjxwiqVn555i0VIKLW2k93PPtW2TrKguLB+O3RDfRuKTQ
	MgkV9xtVIziZDjoQmeZ9w5tnK6zh+U9c0krjeNfPuhsyKajKUAwOJJH7
X-Gm-Gg: AZFdTZeQPPbcpssKuPpQX2Q8ntwCtqGUj+iJHdPWUKKSVqiSOnFuHmhiiG1AKWugDdQ
	JXKwXUBrJumAIAenlm/o7OraHdpS1uQjfjw6pq7e35/hLgRV7SEEgb49s99PQYwZ1AY8RoUJyfO
	jEzkNGHW3JGyPD7Z2CPLTABENg1abyKdrNBDuFL2zhDnCY+uPNLhARKVf2zT5ayfXSR6lQymk1W
	LB4kGoofrVzuElBreg+LVGlYvvQwQrM1htpQ6qcAQV4qB4hWBI7CdiNcTDmlcGOE9jIKQcEqcib
	hNYrZUXegcfI3qfo70q8Q1PcF36lyizGOPIH9KF3lSrAabwMxFSUNMsN9uKTpMwMj+zFOMwgyB4
	+H2+6xY9EWK1hhsMLmmIhb0MRMf3GGJ/XF0Kdt5U7OzfTwDAQJakWn4prwd+rFF4en2X8mRsGL6
	uXJaojalEEa/YCPxqmRDEqeWRuWRexd3hsYtBh9wLqVpCRxkdhZQU6YLRAz5KSQUfVIEgi24wer
	qVrbWr5rT/dG1Dc8RjDEoF/Km/NHjNtc/R38jXCKxjibpMbNu5Zxu8TD61NGx0rMfsNTN5Bc+eW
	B0TwHhRoxWfGxGn2dt0kt2ADSZXvXN0aEqxlI3/LXQ6mEfAeQHh9bnXLTB9bHEJbqkHQ15kAPJy
	RZ2TMv5KplJlSkP07es+/iZThpUaA1Ei2tvi0dIEnpC9QeT4LGc8t4BQ8mDopAFcpnsESH0Qxoy
	K4b9AH6o/Cl6UjBN1Nys7SITOTByG/vLLRsOPsWhqqt3rGEOGpu8sHBNa6vnPCm0GnBYnkxNsDV
	Rlzncr9TEPU5Ei+uO6Z3JYK3FTgHnUAYCnkbvhBArdQxy1My9uVvjfo/Q/DzJjy74nJcRwkb2Lu
	l2M8
X-Received: by 2002:a05:7300:fc05:b0:386:b950:6ed with SMTP id 5a478bee46e88-389bc60439emr1434929eec.38.1796794435682;
        Tue, 08 Dec 2026 21:33:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm4093483eec.11.2026.12.08.21.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:33:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Ankur Tyagi <ankur.tyagi85@gmail.com>
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	openembedded-devel@lists.openembedded.org
Subject: Re: [blacksail][PATCH 000/129] Blacksail pull request
Date: Tue,  8 Dec 2026 21:33:53 -0800
Message-ID: <20261209053353.622234-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796718053.git.ankur.tyagi85@gmail.com>
References: <cover.1796718053.git.ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:33:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134246
Content-Type: text/plain; charset="utf-8"

Hi Ankur,

Thanks, this series has been merged into blacksail.

-Khem

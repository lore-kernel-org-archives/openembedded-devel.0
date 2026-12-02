Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32059.1796200262316461808
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 00:31:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=NQR6rV/x;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67960c9804=ghanshyam.banaitsanjay@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qMxJ050215
	for <openembedded-devel@lists.openembedded.org>; Wed, 2 Dec 2026 00:30:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=X5IzamrTBy0rCC06YCKp
	/F8Z+3Rfhql9rLpEJIpJHMU=; b=NQR6rV/xwAyAtp6VJD2BHuEqjJu8tt4uywMh
	L0p0JmQiUCHo0j7PLdimdRUJcyIg2wMr3OdHZyFpImzVm6vjELhWc+ZJIf+BT1XF
	AKd+aY4PcaFycwU1w+LvR/j9PPzAZFpEEZDa2dGNbry5vlTeWR72Zv673+Fi7UY0
	iBgFbfy0OrPe0xGNXLu/tEjgRs9wqfgVV4RZqi18m9VfsDRZ0Q8P6QrERS7ZVfBU
	zvyWCZw6wqbyC54YMci4U+hd/H8V5jNmq2zX0HltRlR2ZwZ+xNwar67UmW1EsbsN
	x8FtOHC3+E/F1Q761vHysBTB3hvkadv2znuopQjZe4wf7hOd9w==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023134.outbound.protection.outlook.com [40.93.201.134])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u456dk7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 00:30:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MEv8GcmoBNl9tYCtdXQl5kUrFzHxZgsmvgOSKzsQzQBMSNYeWgqW5XhI3FCYKxjHFDEVrkrG1W5Xc0nD8gPbzIeFh9y/dAmQiNgjrOfEhyl+4C+HAMzsyInO1mjEDInYSAkHzwNijFvV0G82SxuGcU6ZExdwW3ZzLXofbvFCDbU52lPZe1lGI+PzO4oBi0Ut+nMWL7eHc6YcYFeT+FHhdJ1cE3Eeko9RdSvaalUFIzVD5H+87uubRMkCxXh93kW5sCbtXyNWjA5TAzhvc7nQyhskkW7xzMAF1+b5KQi/NSiWKNahmWEPo3zVv6rOoCFg2mX9ZEwWr3JwUvov9VeRhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X5IzamrTBy0rCC06YCKp/F8Z+3Rfhql9rLpEJIpJHMU=;
 b=LeXW3R/u7/PKnvVd/y1TB0aVSnvY6H5+3cZojk4WGtHxru6QHV2TWouKAwfbR91FJb8hJsrhiS0h+qFKmaxbSbDNUI6CJ+v6Ffs/k1M8/JJYGON0lOLwUCNWW9N6i/cy4FGGtsOouah95oKhoxIzql/UVRpgA/shwj6MPRXj0eilVK0IKoBlmL2GA4cgg1tr9rUtpy7azT3jjwYgD8teD2mKug95mFe9PODqkqG8h0babZYFtzHVXmdxqecQXnBh9uq609c+RqoFDUuZfc13IvDxcpnERbyza64jZy2/VogyAxe/tL7HpXr0eqsj+whg8JNt9L0swrzKCnvDpnjh2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ5PPF57F27BA08.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82b) by IA0PR11MB7912.namprd11.prod.outlook.com
 (2603:10b6:208:3dd::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:30:07 +0000
Received: from SJ5PPF57F27BA08.namprd11.prod.outlook.com
 ([fe80::d71a:4f1c:d4f8:8e5]) by SJ5PPF57F27BA08.namprd11.prod.outlook.com
 ([fe80::d71a:4f1c:d4f8:8e5%8]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 08:30:06 +0000
From: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][wrynose][PATCH] iperf3: fix CVE-2026-101276
Date: Wed,  2 Dec 2026 13:59:46 +0530
Message-Id: <20261202082946.2299734-1-Ghanshyam.BanaitSanjay@windriver.com>
X-Mailer: git-send-email 2.40.0
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: SI1PR02CA0020.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::9) To SJ5PPF57F27BA08.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82b)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPF57F27BA08:EE_|IA0PR11MB7912:EE_
X-MS-Office365-Filtering-Correlation-Id: 795c2f5f-fbc2-450c-f11e-08df504e782c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|18002099003|38350700014|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: IW1j/jUM0loB/jclNpYxN8dNaJp6+Sz3rV/1PcWVs/w7GCXMM9edhwC5cbWhBo6/ass4o2DyGc/kQNjBsM8FYq4eE0sZa7LzhFSdgoZnaU4SfA2z2/i+bb8MAsmW2K0enr6DdkMd/pcGR3Uh44cpaXxmBgP7CkLEe9Qibmjq7LDLc/P0jjf7/O6wWS2ZItf6oA+qQhrAUcIvbVAihd8Y2oQ/X2kmN0i4cEpFuN3pBg+ZKmlNe2dqpNyOYQzsKEDgfHSF3n10OPrV8qW8ZvJ+m7RkKbusQvsgNysQWfKSC78j0e4eT7Q8agWBYEtZCt3ovOuybQASQqGWRSajOcnE6pPxbA9KhUn1wLn4G2QvGLYMJSZLJQvifyLX6GppKsyqE2yCZnohelLUmr6KcRC9uFHQvZhgqaWvyKRTf2x5RZ8HN9i/O0cwaTX9nYjkmY1IZXqa5uYI+g/zT3TuVKselNBO9CA4keBPFmWB5HxMRIoIIblyqerB441BUeGYI2l2HzDyyA9KUfw9PiSdCSQxLCXq5zfoxofr+gM+BtAOcHGsHC7e6nNlHwos5Kngm22C/or4HoFq/nqAOwLJO0pbMUF3bkeXLWuuNm/Bg0edf0OiB7MeeHFcFlPilIgLAX47dRCS3z6D1OBVbM/B46DTCfycIGFkVQ7/EQWeuPbNzwWPt/yImVd2JUK0XscM85AnBbeaI5nbMI8zc2+iiLJ5aNIpK/u6d1LlPQsb4QBwzOI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF57F27BA08.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFgrYUxPQ3YzVUhkYnd5ZkhzTzBDT2xLa0NpTlUrZldNZCtSQjFRRjB4aHBo?=
 =?utf-8?B?d01IaHZJZS9Ja1JwUS9OTHJERVd0cVN2N0dTajRtc3JOeGJQL3ExcldoQWRL?=
 =?utf-8?B?TzRidit0TmhIci96NHFySmlaZXNCSVN4ZU1VZlNtRmkwSFFwZVhhYStNc3F6?=
 =?utf-8?B?NVVOWGpHR0dTSVJIUVZqbUhtMjNqN0oyeXNnVllQUlBrS2laSGM4N2pEZEpw?=
 =?utf-8?B?TnFyRko5ckNKVVpCMlVrdWl3MENSNnFCUFF1dHhHVitnbDkxRW5ZZm8rbmZX?=
 =?utf-8?B?dGxYQ2FKa3NQU0RNOGpxczRWNzM0R2JaNlVDaFArVGFlbURsREVTcEhocDEw?=
 =?utf-8?B?Qk42SVlQRGhlaUhyYkRJYncyNFRNSVFzMElnK1NTa3VnVWVoaWdzMVZqTURB?=
 =?utf-8?B?ay84QXBCNGlWOGgxMndpSGV6aCtWUmNFSGluYWRDU1NBSFkvSDd1a1pOZm5w?=
 =?utf-8?B?c1dQWUxEUDMzVktqZUhuN3ExOVNCTXJkZWhybFVyYlM2WjE2OE5wV20ybHJK?=
 =?utf-8?B?dUdtMTI2Q1VaT0d4cWJkcTh6NFo2KzNNMXF1WlNSMmIxMUJMaDRlUW1EWC9L?=
 =?utf-8?B?cFB2OHNjWkdpVUNVcnhPaXFITlUxMjdLUHdtYjd3NmpaaVVVd1hDdkZiYjVZ?=
 =?utf-8?B?cUJnaUdQSVcyQ1VFTm1nQXB4Y0hKY2FZOFV1SDBoYkFzODBFOWgyOTJxM0dN?=
 =?utf-8?B?Mi82NjhsNHNnK1JMTk5UZUJzRWdTU1RvRmZSWW5oR0RXOTBEb2FqZ0dwV3NL?=
 =?utf-8?B?VVhLTUVoRndWSU1QRGVIMnZ5ODdENDdZTzg1UkovTTM3dmZJSVdteXNIMkk3?=
 =?utf-8?B?c3kzTkdEVThCOHJ5L0tPUVFHQW1idWg3REFSMytpQVFvMS8rc0pITEx0cXJD?=
 =?utf-8?B?Rjk4TUhzQm5kZXZYVmwwZTJqeHMwYkkvaXY1QTd2ODRJNDJuVTJXcytFL3RV?=
 =?utf-8?B?amkyNWNpSHJxR0xzTmFrM2pIUTFHdmpBNlV5VFQxaXlvYnIzZ29MbmNiaGxV?=
 =?utf-8?B?bnE2Mk41eGpMVmhSYXdrRGVZS0pYMzNkYnBOMVBjV2pUSFZ5SUFHOXRYMzNS?=
 =?utf-8?B?d2JFaDRDbEc5ZHZ1anJ1eTJ2MFZLK0Y0K0xBTjBCRUpYckc2MVNGUGd2OGlH?=
 =?utf-8?B?WmtpbnpNNThQRXZzN3ZLQ1V3Nk5reTNoWmF4bzFvQnkvc005emFRSk4zMWtO?=
 =?utf-8?B?aGFSdllvWVVtWldSanpYaGZGNTdNaXVZcVBnVkZLV3dmZStiYlRZT0FYaW9i?=
 =?utf-8?B?ZTMzenZKM0sxNHp2b1pzNElJcVlvN2REcFp3djBzc21xNkQzRWdIT2NSS05E?=
 =?utf-8?B?K2tVSzZkRGNYTFJUMXZHSy9SQ0U1SXR5K0VadjljYkppOVc3eEp1c3pXRnRt?=
 =?utf-8?B?NWF6eHYyR3dkc2JOd1RHV0dySnQ0cVdTRjVHTnNrcFp3Q1ZCZ2VtcVRaRjRC?=
 =?utf-8?B?Z1VDUFRKZFVJOC9rM0lCUHFRWTlkZndaZEtQYjNEYUJwYS9IWGZrenlIZkd2?=
 =?utf-8?B?MWQzZFhSQnNtbUZSWWRNQlpXaTE1enIyckMvK3ZQaHludDd0NkRIL3J6cVNY?=
 =?utf-8?B?UU9JUWNHU0VGaFdOSmVQSEFOR0doMUlXZ0hZaW16aWdVbFdlOFFDbUZZeEpM?=
 =?utf-8?B?c0FXMWYwNHBEM29ucUZxa0Znay9HVldkY1VCWHA5dHRzOUF0YkhxVHdndG1n?=
 =?utf-8?B?dUVKSDgyV0pEMHlWbVU2eVQ1aFlBT2RRSlIvZk8xZWdudXQ0RFEvdVdRSkwz?=
 =?utf-8?B?Ly9xYlo4ZS92WXJrdTZrMHFLYkJ5d1RyRmxLUEI0cVl2TWhlR1RXS2N5NEgr?=
 =?utf-8?B?RWRCTFBYenNpM2NRa2d5QnhsM1k5ak93bkdpcENrTGpReFBNR2NnQWlLK3FJ?=
 =?utf-8?B?OTVXNW1zamNhaHppdTQ5VjlzbDZxR1hpMGFuMzNmZTZrdmNzcEhWUytUTnAy?=
 =?utf-8?B?dzRpYmVXazhLbCtHRnFGeSt5aFFqZXBWd1RYbzZGTE5qS2RyS2JRNkE2T1NX?=
 =?utf-8?B?WUMyZUpUSE9zQzdkOExXS2RrT0lKdDQ4UG5FVkJQYmkydG5EalhjV2lEUnhM?=
 =?utf-8?B?enR3WVZlZEd2MXpUWVZqRXB0VEpNUkhEcllmMldYN21pcFJpdzE3QTUyUHRV?=
 =?utf-8?B?cGpaRDViSTlKUHkvZTBuWHZoZUFmdldXM0c0SmxDS2dLcWpHVkhVS0E5Vy9E?=
 =?utf-8?B?cGtSVTRzZTZEUzh1YjZxWmpIVTc0SzdIWENlQ3pRQkFDa3ZvejRid2svcFBC?=
 =?utf-8?B?V3dtdHFuRE9sMzJ0RFlPcDVYOWtvQXRuclExZE9GTTZiOWdxTWlkNTJlSXZC?=
 =?utf-8?B?cUYxb3JEWU9vODVBUXF5WDhkalpmMzdlRkxpK1RRT09wRytndXQ4L2w4azhh?=
 =?utf-8?Q?PJKcpXtb0ws7jMSZDuE6F0Fp5p9k2O95z1MNx?=
X-Exchange-RoutingPolicyChecked: INfG4JK9GyerZwTWNVUlY660Njnmy/2ysaF9pOQ1aDlJ6c7DH05Cw0X7c0NIMGbIkMAJGuQD1wlagNX3AXWRx5+RUX9IyUHmh35+ZXjkCa8cCpS4pQOSBgV0uiP+2N4clApouTTD//+HnT4aOebnd5n4AAzmHQd7mkmbcib9M+QqiBotS61w+gTgg8lIE6pFxjvWEjLqNrsg783+63V3UHA2SSOrhGhkqkx2gixp12Ycdf4zaDnaG2YXkQnYO3twm8p5Ter9KuG+zh+o46qUfr7cRZleZxS1kZlYGYHqMVT7cE92LaHPk9zXGmrNoGw621iE4lWyP94tVWj6S7WWCQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 795c2f5f-fbc2-450c-f11e-08df504e782c
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF57F27BA08.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:30:06.7034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MT/RYl2a0dfD6ah7HfPVRZvAAwlnoNRYjI245oqLzc/EGmbP84cWguoX4b+4z1o44qodk5cUigr4kpGm49xPf6Ogc21DKkitwrb63c3p9BmKYwi/36/MN+VP+sdNex60
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7912
X-Proofpoint-GUID: 1npTNE_nRnEO1DSjgOzzSnhD_VZQcYMj
X-Proofpoint-ORIG-GUID: 1npTNE_nRnEO1DSjgOzzSnhD_VZQcYMj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfX/B87jAquOlXX
 0oxBAyTe3fecg4JfkivfsL20ifwzbvk7fPIGo4JSzAQOnd9omFR4NuSxopdHOJDaM1zKQDOuHUi
 1wCKXEC0joceQgOSL3jg4vxzo1IMDjhLWqfUkga+TqMZlMyiAuuh
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0fd712 cx=c_pps
 a=kguG1nR2ma0GTtLk2h9wKQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=NEAV23lmAAAA:8 a=PYnjg3YJAAAA:8 a=t7CeM3EgAAAA:8 a=vtXoPY2jAAAA:8
 a=MxgSmPlwdzWV9hl-b5cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22 a=s4FxMMpuSwg4a78zj2vJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfXy0OXfCuOnzdG
 oyn/zF3UdVRqw5CxyKI69cHgmrEsY6jz6rAHmx8z7haIllKYd5YQ3s38t7MDrBpINt1Bus0r0O5
 sCx89ZQD1qzHdd8P84nOJz0UiHjU7cm6dm5NSBzLPY8j7x/ETZAWxjicpjc5i4brP3GyI+a4axI
 ki5OzxwsZYgd7HekO0TFuu9QF+se2hSHWf0qk8KQeiKh8yWH5kX6jSwH1PHHWp3K79LWjxDhcPd
 WnNFMfimzjv5Hdu0FiOw28OzZ4K5+0RCCGcGB7NqVV4/yvOfo5yOOtuFctaACiXTHcJiEikAq8G
 Z9rnxnfOoXAxWQeLa0dhCjG3nrLlHBhmhSIrGlnAUtSEeG4VM7ExcVgaQbH5yWyOB5yvDdXB2B+
 NTi5o9zQtKKkU48xEBNS1ylHnYMsQB2QKuPG5KssOn8t8wjrjJ5d/VEnS1jwi1QvzwgN8sFQ+3Y
 uP6Sqz5ivXBZxQXB+/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020033
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B26qMxJ050215
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 08:31:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133823

iperf3 3.21 (esnet/iperf) contains a remote, unauthenticated heap use-aft=
er-free:
the server's per-test watchdog server_timer_proc() frees streams without =
cancelling/joining
their worker threads,so a blocked worker dereferences a freed iperf_strea=
m; fixed in 3.22.

Backport the patch to fix CVE-2026-101276
https://github.com/esnet/iperf/commit/9bea2d9a49d54870e2405c209fa60bf134a=
8a1a1

Reference:
https://nvd.nist.gov/vuln/detail/CVE-2026-101276
Signed-off-by: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
---
 .../iperf3/iperf3/CVE-2026-101276.patch       | 33 +++++++++++++++++++
 .../recipes-benchmark/iperf3/iperf3_3.21.bb   |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-1012=
76.patch

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patc=
h b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patch
new file mode 100644
index 0000000000..9bb8935335
--- /dev/null
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-101276.patch
@@ -0,0 +1,33 @@
+From d08588aceee48fa45832cae5e32616abb33cb0fc Mon Sep 17 00:00:00 2001
+From: swlars <swlarsen@es.net>
+Date: Fri, 10 Jul 2026 18:01:19 +0000
+Subject: [PATCH] Fix for possible heap buffer overflow in iperf_auth.c.
+
+Thanks to Claude and Ada Logics -- found by Anthropic using agents to
+study the security of open-source projects, with Ada Logics validating a=
nd
+reporting -- for finding the issue and reporting it along with the fix.
+(ANT-2026-FXH14FHV, CVE-2026-101276)
+
+CVE: CVE-2026-101276
+
+Upstream-Status: Backport [https://github.com/esnet/iperf/commit/9bea2d9=
a49d54870e2405c209fa60bf134a8a1a1]
+
+Signed-off-by: Ghanshyam Banait <Ghanshyam.BanaitSanjay@windriver.com>
+---
+ src/iperf_auth.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/iperf_auth.c b/src/iperf_auth.c
+index 84083a12e..51d1a1b6e 100644
+--- a/src/iperf_auth.c
++++ b/src/iperf_auth.c
+@@ -339,7 +339,8 @@ int decrypt_rsa_message(const unsigned char *encrypt=
edtext, const int encryptedt
+     output_buffer_len =3D RSA_size(rsa);
+ #endif
+     if (encryptedtext_len > output_buffer_len) {
+-        fprintf(stderr, "Encrypted text of size %d truncated to %d; lik=
ely invalid input.\n", encryptedtext_len, output_buffer_len);
++        fprintf(stderr, "Encrypted text of size %d exceeds RSA modulus =
%d; rejecting.\n", encryptedtext_len, output_buffer_len);
++        goto errreturn;   /* or: return 0; =E2=80=94 never read more th=
an output_buffer_len bytes */
+     }
+     rsa_buffer  =3D OPENSSL_malloc(output_buffer_len);
+     // Note: +1 for NULL
diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb b/meta-oe/re=
cipes-benchmark/iperf3/iperf3_3.21.bb
index de266551ae..c39ba7c26d 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.21.bb
@@ -15,6 +15,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Df2eb355b6d3b=
9d63b6b7a861cdc62440"
 SRC_URI =3D "git://github.com/esnet/iperf.git;branch=3Dmaster;protocol=3D=
https;tag=3D${PV} \
            file://0002-Remove-pg-from-profile_CFLAGS.patch \
            file://0001-configure.ac-check-for-CPP-prog.patch \
+           file://CVE-2026-101276.patch \
           "
=20
 SRCREV =3D "d39cf41526626b4e5a130f115d931cd6cbdffc19"
--=20
2.40.0


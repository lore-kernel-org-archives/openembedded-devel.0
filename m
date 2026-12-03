Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3381.1796331713791290150
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 13:01:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=Mfcjz5uy;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6797917a50=kris.gavvala@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IJ8AY058614
	for <openembedded-devel@lists.openembedded.org>; Thu, 3 Dec 2026 13:01:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=/JKiyq4wd
	dza7a2nztSCkWz2NOk2qNaUSGj9rQ8+5JY=; b=Mfcjz5uylW2UzQvj3uktj5o5H
	4DoSOn4yR2MZERRPukGuPaQWxpnoVIeS7XvrTKc3CGNOGRX+vK7ehOn0LRXBNaAv
	FLhJ3Ek4S55gL99RscLU7uOVL0ftdKkxb5I0Q2s3wTAArbTKFT2rBPUf74BVL0No
	eg/GxSzWKAMZPjyhh+pViwEIC/kU/js0QYRum0UG3ba300V8zqDl9Q4CZIZ869BX
	Tfnbebvg45o3t8bNqTEFFAx996h1KWb5t8ZkUDZswgbcur3nbnUVFaMBEf3VyVLp
	axKB1LaW6Fz4URmtqZvpYIhTVn2RG6erZIY9I3NknRfbpNZgT3hS0iGlHUtsw==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022084.outbound.protection.outlook.com [40.107.200.84])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jb8qkrtmq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 13:01:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zi/mlXbjCoKxsTSbGgVq0dit4iYbfjZX0dT3H8GD0CWbUYsjakFrdLz44jdZwbHsIJCRIHa0NdP2vE0909qZiT50idb0XUXK36O/mHiPbuknSvcALOzSIfrPq+h6FbFgUx+AZi1SuDSpJ406RVIlfHdMfgtma6BxVrsExwaIvWX0fyzdlj6zP00ffe116RvajUyiIb2RKrjdn/KV9cJlGqcb1/idbbNr2NIxVqodzJqAOtBGyXDpYdT3Fe4Ue5hUBgl9uNfR/v0ykRJmttgA/MGJnJ2RYpNsL8uverL/21BwoXxBD0Wt07pTAcXJsV54yBg0o2xrN5w/FMQ09wSYSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/JKiyq4wddza7a2nztSCkWz2NOk2qNaUSGj9rQ8+5JY=;
 b=PLg0Bpgrr0ZBmQcMRlmr1/5yDG1ehjNKve7wMmRT5bENqrtZTCDINbPPi4g9xsL58yqwRDof44EgscfhybQWvN0sHlC1FAnQmMB7tMi86lF7f7H09n6wmW781Ux89dp11wkvO3E3tLgl94fLslXi8uSNNrHTEVSPXbr2PRJddjm6H5ENMEcxnxYazkFe/rA3Y5F58TxlNTPw5pwvEesK2mNRaoCzAMEFcC2lpbTBgl8uCu0+LQXCaOz/oxkE+6yS+vke7HZbwdv+Dns5ykL3dOGA5jtGUd9qH02CNUZhtp7fhpSZbeu0YdTVwME5C2SVClgoFfRjaS/y6NN7E3+fzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS6PR11MB854799.namprd11.prod.outlook.com (2603:10b6:8:4f4::8)
 by DS4PPF9E4E1C227.namprd11.prod.outlook.com (2603:10b6:f:fc02::3e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 21:01:46 +0000
Received: from DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa]) by DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:01:46 +0000
From: Kris Gavvala <kris.gavvala@windriver.com>
To: openembedded-devel@lists.openembedded.org
Cc: kris.gavvala@windriver.com
Subject: [OE-core][PATCH] libcap-ng,libcap-ng-python: upgrade 0.9.6 -> 1.0
Date: Thu,  3 Dec 2026 13:01:32 -0800
Message-ID: <20261203210132.1188165-1-kris.gavvala@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR04CA0015.namprd04.prod.outlook.com
 (2603:10b6:a03:217::20) To DS6PR11MB854799.namprd11.prod.outlook.com
 (2603:10b6:8:4f4::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB854799:EE_|DS4PPF9E4E1C227:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f3b34fb-d8d7-4a05-ab6a-08df5180a479
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|52116014|23010399003|366016|5023799004|11063799006|6133799003|18002099003|3023799007|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261022075727099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: 5PcHl4f5vJia2vGDvWbZtAaw911EBX7sn8CW6gC/p43e2jJXG8+6PYQ2ecNMzJawTK2v8eM6EjMiSoDscEhuwHgzqL2i7ksRkxvgwHEBg6g3o5e6jfgHrpBz+P27CTMU/EqulYeXNaa0HY9FSDVXoTai/BRzGoz6zv0GPuKprPkMBUMrelfgVbZOhdI8mA0muOdJZd88BM5BRCSrqnxPjjffPtvdi3Rtnql61BLcaJLbRn1yCGM2WhVveOKb1FoAid6CstjH7eo5ufiNrk334kSxbULKdUTTmnBKw/aGuceo/LNoR4hUd+WNQWPJuI5fdCo4LyzCPkxdz7cJHJWKqYSz9m4Ddcc21B6f3kyHHEHePmB01oIlXJ6f/q0XbRgD0/GhxhSKqrTzl+YEogL6mqbUtLfLPVpKY5ZpHHoaNKMPCSPHx+7wlHRtRuzM+cWo/ul7PUqoxE60KqynQm7Q5y8U2antMbLU2QfIasASm74j2TAsC1PBBosAQEJzzIgT2RjxUUIxEng7sszT5Lcv/8pzCucvzMSb8jp8pZWdjw7YSjuvn/Gucg27xPsyj+OX8YnLCq6/dci7qJHrWHwmjH9RgIWcqXTYFrj8/k0vN8LS/GioqMc+RCbSMIZQvVVr6mKH296lktFBIi2LfshTwPawDU1WXPYngbWZ/3Ocu8iCFUyeq2z/HiqN32KMmno+YjfFQy9Sjtjw0a6YamApbbb8dpHzXL0zz49DOkhvFws=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB854799.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(52116014)(23010399003)(366016)(5023799004)(11063799006)(6133799003)(18002099003)(3023799007)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261022075727099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e3g6sgPv+PQlvni6fBKgt2hIfxBLs7yeUlwOwKrWxVaX3trzuQCHTrRHGO05?=
 =?us-ascii?Q?p7G2sUILnDzLeouc1uiv/1efz6kFpDDo9HjcIHoTr7vZi63X9eq5RHuZ6n+S?=
 =?us-ascii?Q?nTkKWIOzx0VUstMLC7h0K4C2QLMyKSHlzVqFXwFXjdQr/6NGLP5UkbikfIN9?=
 =?us-ascii?Q?ONdFJGUQUBYIkBFCpmbv3No0bVpk5+Zg1rFynnz44fj9soXvL/kPeEW3yJb/?=
 =?us-ascii?Q?ArBU3+AAiRtOhnOaV3KlI20BqAU02daThxhxVC/IlTf3bi4FEHKxeldZxn3G?=
 =?us-ascii?Q?uP5eNb1YIuut0LYW8F2pw/9mAzGLgNXwyTiC6uredvPbfZTspRwyRP06RbSL?=
 =?us-ascii?Q?0Yd4Y08Wop30M7sdo4JmJtCeeNvj6QwV4kHk8U1q6IGD/nP6NPSaUwkZyHml?=
 =?us-ascii?Q?ihgEghX/u64JnhLFN69Snzkd0LVgfrKHm4SmyhV96u/T7Q+RKUEvQj6dWxO8?=
 =?us-ascii?Q?ouWE/+UaNLuAZURtcK6GjbAMsWkLA2W+BJTsYy+sAlYj/qqo8RqSb2veo7ct?=
 =?us-ascii?Q?G08AKV/vzYKQfLI4/IZg48JebXD7gg9yHAwR85DURGLeNS+5jFThZBEEHbAl?=
 =?us-ascii?Q?UgT7rKjPYeF+m1vVUvns/BnrUE5TEjOY1IAwz0FacZvAMd/w1KbNwbpFTXY/?=
 =?us-ascii?Q?U3hpyotGkVrafw0VIkTNIoqlgPfnLVaFUyMXtmhrcmw/BPLJgtXCPIRsKWKu?=
 =?us-ascii?Q?BTS7RbBV8pZt2ipX2NN5eXA/7Tgg/47+XXTwtEKH2NdVF65eekcUdNKDIwTF?=
 =?us-ascii?Q?mQRGZUcXP2c7lsJ+VNpEhB3WutYDJh+z9zoN8m5tBIom82rdd8JCUstIr5jH?=
 =?us-ascii?Q?i6RHBV9bZDpZHUwWSEcN46ks4vJzFcshigeIJ+cFHiFB+8K6XqJQcs46f0d0?=
 =?us-ascii?Q?TVKzUSqrcFlr021WqLImlP+lKaxHT+gfHnyzv6UY4HFLazgLx3IPBsc5E/Md?=
 =?us-ascii?Q?k5eMx+gOPU8mH+HIQh5z2s2JM7xNc57MlkgRaAo4IH0++elzZ3gKx6j9DNhK?=
 =?us-ascii?Q?Tm6H1PlOX8hq92RNOPBhSamxpr3D2JyL/RDZhifGTiNS6oneJDEw/a6Fq9Lx?=
 =?us-ascii?Q?XB2ZLPqot0KMKqzJhLjROG3AG6euehkEV8EYq3S9fVPzzFU0WYigpsB6oJYH?=
 =?us-ascii?Q?YV6psmZveW5JjxcbETFS7A1VaaIvHGMsRH4jASvP9AccaPANZ0ma2vzH1ulr?=
 =?us-ascii?Q?Cdk2wMs7PpzNXbwDCZUa1mKEVb2uJgkw/F5LDXp6HwpZQCVu6QXTnCToAiR/?=
 =?us-ascii?Q?brAZv99gQCN23tAWirUl0ZH+ZLoduNi5xrlbE5RuvOQwkOxWOaHl4I4FYGYk?=
 =?us-ascii?Q?sc6wpJ/ziRdf7ZfmV2In7wERMOovPLnGB/VeTa5krlGpXfTIHXJw96b9xX8E?=
 =?us-ascii?Q?i0yjMJhoBBFgoXvJ19y9y6Xc2IizBD9PstcobVErcERgM80EWVvvXH/9Bmqx?=
 =?us-ascii?Q?vmE36tcoY9OZZjqEbWUn2eKiWI12dOZUthZPuOiLRNEeqjAKJ6yWY3CN4/u2?=
 =?us-ascii?Q?WiFsIZgM9+E0OVfWGRyW0Li6tqDYl7S7QjPoRvZaVRS3WWag+b8/j+MMTwu0?=
 =?us-ascii?Q?50hoyyJjc+0TJ6ifdudzHrwWDfEy8kFC4+0sUHgS75CAn31pWX1KVzqwZMxf?=
 =?us-ascii?Q?lAEmUMhWl/mCldncjL+/cTFLGSTUMpAuR8zAaxvBvi8ovWbP9KjLg0boiRQY?=
 =?us-ascii?Q?VT+F55vEuqHegbcaSbxaEAXIlcfpF97K3AI7RhPxBC0IT/ljAqDsx0Z2ZU4K?=
 =?us-ascii?Q?h9v7xLWkAKWmRZnXtfKaW+5r8T5hYP0=3D?=
X-Exchange-RoutingPolicyChecked: nOWKJhyEWOO2Tsi+PCjEXB3du9ov9dYL8QvmULA6Tk9v1+4HsKvRP5Ngs91kAr5an9LCIORgKcqBK2RpB8QDkU0rnTQ7u5HGXRvxwkNYACnd8KV4rA4P8Y7by1IIsBDUsKbJCLohgPbStztiqK5aOvK0OURW58IntgzGqtYayq6ZDRV4JSMIiMQF6FWhzJt0fqKQ2ww9HQm1fuzwnQAyAteJqQWOdPl2Q5rG13SlZUOk8S85olx6KVcCj2brCOsH49cKelX/YI3I2LxpXHM1uXBwjwyaImRXJ4LI6eKO/C0g3oDb7OscMgG6xM34cNmnMJzxOIm/eFPZ4iRDyUK3JQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f3b34fb-d8d7-4a05-ab6a-08df5180a479
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB854799.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:01:46.7600
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CTWxvnj56fXh4GoahffOB6bwlRrTxj0xpnZ8bGapvD7kWqJVT7Zks6m/4I9IZBND2b5/tT48EB3tn2yzliD+pzqw5tLilnh5EmRqbgKqu14=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF9E4E1C227
X-Authority-Analysis: v=2.4 cv=baT+w+PB c=1 sm=1 tr=0 ts=6b11d8c1 cx=c_pps
 a=rTfqarZ8i8SbNC6eR9Rc3A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=P1OIpmoYAAAA:20
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=mNga6rq3ZKTKkFs_fMIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: LqWzaKtR4NK_l-YLWldr3GIcMI9nV2A4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4MyBTYWx0ZWRfXyIsDZ2a45EPB
 lV9902gFaaNbgJBj/S55bOi5RwBELDoCGr9bFQoaxthPf2kal5iZpRn0L+VLhHMQ47y4CtOpU2u
 DkjIkmQys8vyl9ttavegtyN+RWfwFEFTIRnMXTTMF3tOfsShNWrm
X-Proofpoint-ORIG-GUID: LqWzaKtR4NK_l-YLWldr3GIcMI9nV2A4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4MyBTYWx0ZWRfX1b9bWm2P60sf
 TkDvF4cGP/cgnQI5o1mwMOV/wZaT+2w/TnRUBrzadOjkajP0e+rapcUuqVfLnirhnIg0wq4zquQ
 fuDiX+PJceZyOezVZP1vpHGkHXdrEyA7i1wWhdC7EaR/7uxZdekxfg7tL7EjZogeRi5LN9i3fkR
 KXR2ud4cEavdHzOR+KrRfx7YHa1u3jyh5oBI9mblXRHaXvqM9eTlMnnSnSPAL7ieO0X4qtQTFZR
 cZN79bReUIEnGDd63nWAW59IVQ5XamrvXp+ZUn9CtdepU50yfALExNnzSfCZirnWRW4kr4QEq/w
 /NXsMJ1tq5StdGfesZirBO7zF9Uh2GqkrdXKYAKoPTefgl80DixMG3ipx4hmifXGa8nVs62CA3c
 BFAeSWoYRycZZMWjpsPm6sTW4uVDAz0+sZumMs/GsYOVNUzyg9kbOV7VI9MYHnsnwCQdzIoYJ3u
 2e3/Dn+yuYPtx49n9XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 priorityscore=1501 impostorscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030083
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 21:01:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133989
Content-Type: text/plain; charset="utf-8"

Release notes: [https://github.com/stevegrubb/libcap-ng/releases/tag/v1.0]

1.0
- fix IPv6 procfs address decoding in netcap
- fix UTF8 text wrapping
- Correct capng_apply_caps_fd behavior
- Fix cap-audit command lookup when PATH is empty or unset
- Preserve the effective flag when writing V1 file capabilities
- Fix capng_get_caps_process reporting success after a bounding-set read failure
- Report retained permitted capabilities consistently in pscap and netcap
- Fix netcap skipping processes with short names
- Fix user namespace detection in cap-audit capability checks
- Preserve cap-audit tracing when the main thread exits or a worker calls exec
- Fix cap-audit task cleanup on newer kernels
- Honor supplementary group DROP precedence in capng_change_id
- Escape terminal controls in filecap pathnames and utility output
- Prevent false capset evidence from corrupting cap-audit recommendations
- Detect compat-ABI capset calls and phase transitions in cap-audit
- Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
- Fail if another thread's bounding or ambient capabilities cannot be read
- Invalidate the previous capability snapshot when capget fails
- Fix cap-audit JSON output for executable names containing invalid UTF-8
- Add on-demand tests to verify kernel interaction. tests/privileged/README.md
- Fix Python capng_updatev calls that fill every optional argument
- Prevent filecap from writing partial capability sets after a staging error
- Preserve configured ambient capabilities in cap-audit service recommendations
- Report incomplete cap-audit traces, return status 2, and withhold advice
- Separate cap-audit JSON/YAML output from workload and diagnostic messages
- Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
- Report unknown privilege state and incomplete inspections in netcap advanced
- Use effective UID for netcap's non-root status and report both UIDs
- Fix cap-audit YAML output for executable names with control characters
- Mark cap-audit traces incomplete for capabilities newer than its build
- Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
- Keep DynamicUser in cap-audit service advice instead of naming nobody
- Report the actual error when cap-audit aborts a target launch
- Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
- Add capng_last_cap to report the running kernel's highest capability
- Add capng_update_list for counted updates in C and Python
- Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
- Remove temporary staged capabilities when capng_change_id fails
- Keep staged settings and apply other sets if capng_apply probing fails
- Add cap-audit --follow-descendants to trace children after parent exit
- Honor repeated AmbientCapabilities= directives in cap-audit --service
- Add L2CAP and SCO socket inventory to netcap --advanced
- Show packet sockets receiving on all interfaces as wildcards in netcap
- List capabilities newer than the build headers in netcap --advanced
- Distinguish absent protocols from failed socket reads in netcap --advanced
- Fix netcap --advanced builds with Linux 3.8 kernel headers
- Report unsupported ambient sets as empty with older kernel headers
- Keep filecap reporting after a file with malformed capability data
- Fix netcap --advanced attributing reuseport to the wrong socket
- Accept cap_N capability names in capng_name_to_capability and filecap
- Reject unrecognized flags in capng_change_id
- Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
- Fix capability names in cap-audit's Python code recommendation
- Check capng_updatev results in cap-audit's code recommendations
- Escape backslashes in untrusted text shown by the utilities

License-Update: FSF postal address updated

Signed-off-by: Kris Gavvala <kris.gavvala@windriver.com>
---
 .../{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} | 0
 meta/recipes-support/libcap-ng/libcap-ng.inc               | 7 ++++---
 .../libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb}     | 0
 3 files changed, 4 insertions(+), 3 deletions(-)
 rename meta/recipes-support/libcap-ng/{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} (100%)
 rename meta/recipes-support/libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb} (100%)

diff --git a/meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
similarity index 100%
rename from meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
diff --git a/meta/recipes-support/libcap-ng/libcap-ng.inc b/meta/recipes-support/libcap-ng/libcap-ng.inc
index 0f3179f59f..65de06e71c 100644
--- a/meta/recipes-support/libcap-ng/libcap-ng.inc
+++ b/meta/recipes-support/libcap-ng/libcap-ng.inc
@@ -4,11 +4,12 @@ with POSIX capabilities much easier than the traditional libcap library."
 HOMEPAGE = "https://github.com/stevegrubb/libcap-ng"
 SECTION = "base"
 LICENSE = "GPL-2.0-or-later AND LGPL-2.1-or-later"
-LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f \
-		    file://COPYING.LIB;md5=e3eda01d9815f8d24aae2dbd89b68b06"
+LIC_FILES_CHKSUM = "file://COPYING;md5=221fe32b39ddfe4181d4ad339c399d05 \
+                    file://COPYING.LIB;md5=49661bf6d27e417182aec780342f41ef \
+                    "
 
 SRC_URI = "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "c382c641ca5730442289c09d3c3d30cc2c8635a9"
+SRCREV = "442be80d643ba0cb5f8d43b4588621440cc248cd"
 
 inherit lib_package autotools pkgconfig bash-completion
 
diff --git a/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
similarity index 100%
rename from meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
-- 
2.49.0


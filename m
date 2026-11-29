Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960508;
	b=H+JGcFedmV75w9OMgRUjXS4nTFUGsdAfF8xhG91s6/+zkclH8X3YimcCMpnYgJkH8a3v
	 3uXV7cpUzG51PwE0raiX4wzFfFb4BHJTj5tez8UP/KmA/zHJRJjzy3PRRjH9uqazEEi9X
	 Utkd/Ih7ZfKGkEW/jKPGTt9xk6Ce8CAq3Ml/E1rVeg+zSiOH1a5q4QdRaaGTfcw/fHh43
	 NKbig90jCLC+kN9C3Uy8JdmdZycqsgur3W0e8AF28jDQwYVzWe4NL4r5f2UdxeNOKskKS
	 Ds8JkHfmHgsIPBPZhZz+RZ6/rQIxw6059AZx85BDTFUt+w/qagZpFQn1zo594LD+vAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960508;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=p4WjKG5oZ99IX6Z2sjbc1SR3oojGRyDtZKEUtoBjAdc=;
	b=dshG9Pn6qiczmykkcfmHlQl/PS9Mqa+TAIbHvH/LSDGFDPYUsE+H8FwvIBW1/LOimwoa
	 pntwJWnxaD2Q12WVxXyHFd6nEvolL//ORKRN9ZsBFq7DjFYn9dmoLLV8dkcXD9G/4kXmB
	 MmzXN4ApIy38SwTshOaUvvMpPIHFtlF8tMfc5P2eXWDWrcAsYx8C5KE8KM1eUbvGimqHh
	 CtQnRTTWlpnQt45YdC8DEP2rVgNtv53l8la+YgAHNly5b169cfefcKSCUk5Resl5ZRMt6
	 Jfm4gIu5B1Tb+YaMxVunRXbW0G/9EwZGqJwCYfd9xRZpr/ZnIFbf1R6sxH+8xBcJN8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fxYDv3Sh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.45
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013045.outbound.protection.outlook.com [40.93.201.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1362606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 13:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1362606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fxYDv3Sh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qDTWhUkds3Gi5Ld+mAODzZzHqaVOIM9fPBXC2z/DA/tFEhFXxEmfMqr5tCD2sr0p9ORbVLUd/i8jAVDI8rx5XHcXWmJp0PIYnDuTs9y9pLPs9r7HPJK0Tdf6WyfBu1zJKGhs4TziPdlzLacFpyW14X/jlcOgb7NsUHFrAwo1IekuJYDhPc6I9L6KO+Us2HJu7+GVc1nldsZWQ9zw41hzkHn8Ho8DH1vUbVr0BSMA88oknv96i/2syi5mt997B1PkcNO380f8NJFsr/B2S3K5Fkq9rCewThUwab6kTan15PAIduYdSxi4FXmT9l5PAq1hEhcr6aMvX5kMXpEIPuiTcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p4WjKG5oZ99IX6Z2sjbc1SR3oojGRyDtZKEUtoBjAdc=;
 b=P3CvXug3Gy3X3BkPx8Dg6Ri3VyIQtDYxNeOywANBsFU/8nqOS1i/+YZKrr6MhyyjBC9apU2g52qiQ40FnAsRjkBsQW9+/Nitu2kXAeGV9a+SPibTVsDtMdKrYuHSG7T6vMdg3/nkdnhwyW2ItYomhgRq9U1bHj51n/kdIR95I5sYYOTU4omaJnPrOdCwCaDKUd3fi7VSJ8gJgi+p86xUE08kn+89JB0eHm9ZHVdL408LGqyZTqWRc/GQN2RpjsHUZuNvOJHQKYxTAvFU1P87virVWQrrLyiX/tz3RZAeyGGh0wdTnNYu9kiE/j3qGhN3w/CW7ClbSiCgQWEwZ9BQew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p4WjKG5oZ99IX6Z2sjbc1SR3oojGRyDtZKEUtoBjAdc=;
 b=fxYDv3ShMU5m7aS82/60PuF3C3hSBTICslkgaUX1IFVOs3A2n9NWNGYMCL21JecHHaRK8UVoKpTQxuX+w3STQBNw9LJmIdrRDYnZH2Ph/t2eyCC2Mz/W4vkt6J3tScWJKCAPvVEIAcD5flYGDCV0jPvZyjszJaxsVZxkwVemZDOxXJyn6yjHq2BrR1I9sVQA8Hy4pooMto0qVV4IDQUHFn9y8SI5zLfSl43TE+DVNFPuny4sNerAmil3UllpcfK9scy/51AK8LlaPoeJSvGpK+E4xADxNAflPpS07bISdLQuF8t53jba3x5JmfHBzMOPBeAY2+8rI3gPbVjgy+eQkw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS7PR12MB6021.namprd12.prod.outlook.com (2603:10b6:8:87::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.7; Sun, 29 Nov 2026 13:55:04 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 13:55:04 +0000
Date: Sun, 29 Nov 2026 14:54:52 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, Sasha Levin <sashal@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	fangqiurong <fangqiurong@kylinos.cn>,
	Rahad Bhuiya <rahadbhuiya2021@gmail.com>, sched-ext@lists.linux.dev
Subject: Re: [PATCH 7.1.y 0/8] sched_ext: Backport dispatch and task-state
 fixes
Message-ID: <awwurFP9mJLaEyd-@gpd4>
References: <20261128102535.655465-1-arighi@nvidia.com>
 <2026112913-sizzling-predict-0c02@gregkh>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026112913-sizzling-predict-0c02@gregkh>
X-ClientProxiedBy: MI2PEPF00000B7F.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::413) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS7PR12MB6021:EE_
X-MS-Office365-Filtering-Correlation-Id: cd99a3d3-25a4-497c-494f-08df4e205e46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|11063799006|56012099006|5023799004|4143699003|10067099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	K9RRjkjF5X0wy3irFEX9jTrRsDy6E8/pENy8Ahy67TW/7RkRaiB5vA73El5d+m30Sh/o/vtlqOMacVFQZ7f2ESOAs7vpv9ypyJo7UpCAW3irKTOiqy5PaYUA/AiYOOL3EpHmEZ28qnOX6vfLBNvXnHU/2Pv9eRT7/tNbNfizQqeFoKf6Z+VZHN8a0Aer97+3cLgtTcNZ26NlMEhblCckzy/LoL9K4+B+anWvjuDBwIPUsP+8l/6mBteamgt4RE55EwcxLkhyV1M0W49GnBOxYXO9AkgqQub6gPruMj1ftpxEHc7PexRCzByXFqlNEO99SXZ9Mug3wnsS0YR41gqgTiHU91xI4tO9/k7Rf41LbY3e3ghbKhb9IKec3qh8shewvStyLgsrx8HzcyJmfEC/z9+K4ovVKGCOxJOjeVLLj4haXPmIMbjZOa20JpRXAT5dfPr1TeJrVG3y6SGeaz8Nv2Ny4bf+Wjllvet8AL253/mQJKtJzUCZFMn8hAeAYRVdun6Oy9ZmZ1/CSNJMdnXaJyRI9hiEaluj7dTnOW1UTTRKyzt9U5Wjk0cdYp+/AnixB2yxUcXC4nAP3oZxlis9fIIMM5WJ/nKgCMXtLrdNPF5Gubg3bSRU5dh2y7MpKoAqJNAYl6YO5OFhLbUv73lU0N4EGwpMkp4gHQND1G5WEgg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(11063799006)(56012099006)(5023799004)(4143699003)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?58Vi25q/r2GI0f/aoKyvW6llAvj/4ljoe6asBV5563beeypDcDRRAyQo0D1X?=
 =?us-ascii?Q?zvHRTvUekRWc9WaiWCwTsf0JwR+AVp3JchZIDtvccTy1fnZ2V5MfCeEeXPzO?=
 =?us-ascii?Q?pGyAqsR90LEcu7TgI1/2oKMRsosr16+nHv8m44T+aSz0v9FmBFmCOt5QJC8X?=
 =?us-ascii?Q?iTePzK8c7U+atwnOqAesFg73hW97F0PcmvmOTX2Aalf8t2Ti1CpSJmPwoAbF?=
 =?us-ascii?Q?GfffID6yx+ZH8ZV6v91E1sfJYh/b/x3NEiXQYf/rTe7hijmOzeiQNwSA8OW4?=
 =?us-ascii?Q?bOkxdlkFHFzSwhyoeQ0aaMwIudAXcUgDHdJTuAmcJR7ETGb9YaQsAsvIl+yQ?=
 =?us-ascii?Q?vfh34hhAqNuuySpihWy21I8L3eu6DhEnyS5U06b0kCS9nKYd84xDaKUXrGIn?=
 =?us-ascii?Q?+CaFS4szjUbwJD2jgcAJBO6oHf2SkfL5petwhzlNOkUnZ1P644La4R2OgH1r?=
 =?us-ascii?Q?tv0y8zY7qgdIN+XNI/9YQAWofpnuMtZk2jsENnzbNiJDY04EYOHtwZp/Yg6p?=
 =?us-ascii?Q?kjtZJ8sSYUn8wqdiAuTo1PZW8tAwBjvygkJ5oiUz4c04bKooxSoxZ/g7lpYo?=
 =?us-ascii?Q?bj9arCY3ZWds9+NPr2MluaTXxTn9rCNbkeWxNPg/hQCIUP70SkLAZaHweGU9?=
 =?us-ascii?Q?jwS/TpXctsWi/UwZLJRkxMm9DqZbdlA8yrAH8LG+XEvH3vj+ZkTBTCjPi8sW?=
 =?us-ascii?Q?iqzuYyteWhFrqAn6cv5ZnrLB2LlEiS2VNQHJKYF9wPmQA4N4QLlKtem+k0mZ?=
 =?us-ascii?Q?hpckQAW7BVecmlrXI72t9a/hJfc85JMadIAWdOIG9lleJ6l8Y89qzp6xCGAC?=
 =?us-ascii?Q?rGqb0x7w3Hpbnut5XqqH1t4/lYYuFN7eofi2VcnVkw/pFagw/sn3Dnp/12so?=
 =?us-ascii?Q?E+FUu3glcN5qkl9WQuFQOIjwNZ9hm0HnzvKnqdG9NUevP8tLqyAn69Xf34vd?=
 =?us-ascii?Q?dkdmpkgKTrmSIRrwf5XSHb1HJcYIP331Is4DgGzIsEsKvvco1pZm/6u1kw/I?=
 =?us-ascii?Q?2CihZVNyGrxDVl5VkOhZ/BHY7SuJR1JKj3RGQoPiPRuBR0XxNO3z1dcpp/cm?=
 =?us-ascii?Q?9HWyeY+P59KDHUnTjacGHCdzLLZOOrTi9pCFflTWmqQEi57VTkIT78M82vb8?=
 =?us-ascii?Q?G4L50NXy9GwpWdYdycivjKSlGsHdmn5THT1TdBHFiV5jpN9LtCZKvqW3nBVs?=
 =?us-ascii?Q?Y92gdVFucjhOay0oFMdGBdAH3doIK0Igj2wo3qFJSXRObTJBPeLDBtIZtDmy?=
 =?us-ascii?Q?yAsaMuT6wRXQkUgaL7EB6XqYzglfwvGqC383XNWRG0Qz+ZeSNQwilb9oPfXx?=
 =?us-ascii?Q?RWti6gVgLYqiztIwbF7MmpZWSuX5P2AmllgxzcZ2eVblbwjj4IZkeoiDtTv7?=
 =?us-ascii?Q?BG8l2VCrNC9wck5V/2CUFjMNlpzY5FDGLALyTfYA0knTCjJ6ieeAW7TDT1tp?=
 =?us-ascii?Q?tU29fX/Eh3FyIZ1nfs42d0WibcNGmKI7S5EvCQ/BIJVCv8VsXTWxWEmgX2K0?=
 =?us-ascii?Q?nbkLxlMARorqHMHjWHmy1ZMhsI1GkCh5tBQb57mUZ3lYZsyJoDapkS/DqF5X?=
 =?us-ascii?Q?4qhjMymoiO4LtY81EpBMpu7ua/Trepmib5F40bymAs3NvIq/j20NW+8yRbM2?=
 =?us-ascii?Q?8mCSLlfxNGee7TCUuWc9UAhbTdMJvDpWhWyDd2EZVuunyKXlVGHENIvgBY7c?=
 =?us-ascii?Q?i9tS8ZBbR042/7VgwWlvAjODkYf1JCbwvFIS6JestVHndHZh?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd99a3d3-25a4-497c-494f-08df4e205e46
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:55:03.9069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +VnY6YIKaWUSEOQr1FHiUKwzDluNfjb8kJHFcfZTn0Is+5UwRllCc/KrykOLQ4yizwEWJ35DeBWltACHAT7OPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6021

Hi Greg,

On Sun, Nov 29, 2026 at 01:21:16PM +0100, Greg Kroah-Hartman wrote:
> On Sat, Nov 28, 2026 at 11:23:43AM +0100, Andrea Righi wrote:
> > Backport sched_ext ops.dequeue() and stale task state fixes.
> 
> 7.1 has been end-of-life since September 2, 2026.  There's nothing we
> can do here with these, why did you backport them at all?  Why are you
> still using this obsolete and insecure kernel tree?
> 
> confused,

Ouch, for some reason I had it in my head that 7.1.y was still
maintained.

Please ignore this series and sorry for the noise.

-Andrea

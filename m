Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401448;
	b=1HcgXcYf+8Wuv9+V3sAp5TO++qFv3oFnjr9OfVLOfp5U2u63+qGLHnuzMNN7IxQMNyNv
	 aVThJwkUgfLXabLhIIpCewG7HFtVE+viNHtWiwOPEIilxQnArG6Wq4KZH5pkChnCGhTap
	 QUXlMWyHW49nYXVyjPP2vgSpCvf1n99rpTfdq6a1nebtAFg5Q5FIJLhUuSqDRZa/xuYPy
	 QrwvMoEUIPX4Bu4kspIuMbzBaZEHWghFHqhlr09Xfi/L+f7onPpcOni7mDaBSidGtaXQD
	 fKfL3yviAV35ExPCK21vgvrhpM+eLEiVF324MonU1+8YmZy5dmNBR/2kVIsoR3LSuZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401448;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UCcCmLAT+6miixqhOd4MHtLWbYd2Anev0WyKODLri6g=;
	b=x0qVyUZHWXroYqjMg0DZnqSdOsH43SqBhgvhvVt0F1S1uvpPVeeJAFG6ZMfMkptft8Iy
	 ZePcXgLVloaoqejhF2IvTDuw9nWqGD2IzowY0N9Z7ttMrfODNSJ2w80X62eBSrL5Vsjwz
	 5Emv6HY6F7kHpJ64Mgw6tfI9CYfvXQ8BoZeSIi+jH9YwaxsP0b1PwXt0StEROfY6R4sLl
	 iW8KkY5rnONRwFUGDWko7nE7tvYxl8LIU3fg/kobspKgU4we7Nq75VB07tImv3AUv5rKb
	 t/GYuIS5MkNs6Mmr595hMSpES4hqx0hWj4O5mYiSNbKMP3v04j6S/EeXV9agNCPdrBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cDAjk8cd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BB0606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 16:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BB0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cDAjk8cd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iWKenjdIL7kCz0DOWWgBeqxm9XrAD3vCTYD20DFj9ckDFboka1rpz4QljtTFwnsrlkDh4ToFekLrhnvFb2qY8tKn2zNWj4jBFZEqXaN7sjexSpnxLEsrrKcRxbboA/hCF80F0HhVq5xZ0t3ux03Tu+k7kXA9XB99ILUzuRBcSAdlCOYvMqkNjL0BmT74gkSEKvYz10cFvbaL55r1iGDPt45Kw6XY9przYYkOFJxjk/AEucAzDd3afSnybp0HssNnyJaOGuZ1S9xTG6u4A0a/kcpSww6IgqO3LH1QpvwXOrMzB2qTwbXsMxNJR8ViAgtMK/zQbYmM2v3PYT/CPQEK0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UCcCmLAT+6miixqhOd4MHtLWbYd2Anev0WyKODLri6g=;
 b=Mk6vjDwfeIDe4mGFUSnyszTwjUHq6DNa11z7a3XM04D+ua/nxyebcXiVMMCSMu1XWRVW0fgobCvt0Qka0z3NOdzVWy4FiGDHvpiHYWH/FF2JruQw3MrBG3MPShrap5EvuWYKkmIRguWOFWO12VxWCg/IE8k5uPUHGBP1VMFN0XQpAeL2Uj8p3vW7Se+tSunEM2j8myf7uKBYmp1RdLliyfXBwpiZgBt5ffPjVjCi2Fvk4e5K+cPQaqhl2DIZi+mXCT0TG7HXd/eFt/fKRxxnrr+OWUR/C4pFkXB3OZ78Tr2LiozoE2tnPN+VF5emOUOQGMDbm7NnZy+DY94KD5oKZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UCcCmLAT+6miixqhOd4MHtLWbYd2Anev0WyKODLri6g=;
 b=cDAjk8cd5v3Is3/nP9Fob+PlV4mP9qpqQxS37f6mW/seGuW9+aG6wPaz8uKQTmXPw7JYSYJxplVBwHQ9ZzpBqAtVb6+KOahe5C/0v1QZyUdD2RU1WShm0YfrEaX6p8QioLE/IVs8WAU5LJjytGp86tVYnpLsu0YbJ+U+gXbAwiBWNzaSMjJkyaly+PEHV4lDF33DYYLiWTapDxjWwD7lv2c0veqI5TTtG8qKwJr1OWF6+7lVqQ+hKpz/OEMRvNL6g4GOXqtmiPELOw/cmcJX+QdEcaH31h6F3VRuF80GtcdNC2tv+WEVLe/yr33F28Q8pnYVpHwuBPOx2YXEFU/NTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH0PR12MB999114.namprd12.prod.outlook.com (2603:10b6:510:390::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:24:04 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:24:03 +0000
From: Zi Yan <ziy@nvidia.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
 David Hildenbrand <david@kernel.org>, Ye Liu <ye.liu@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 6.18.y] mm/huge_memory: prevent losing PG_waiters in
 __split_folio_to_order()
Date: Fri, 04 Dec 2026 11:24:01 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <9178920D-18C1-4B96-93DD-E097495CCA65@nvidia.com>
In-Reply-To: <20261204034828.2496862-1-sashal@kernel.org>
References: <2026120214-jolt-buffalo-cdb4@gregkh>
 <20261204034828.2496862-1-sashal@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0761.namprd03.prod.outlook.com
 (2603:10b6:408:13a::16) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH0PR12MB999114:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ef3cc75-81ef-463f-a3a9-08df522302ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	dPDf/GGZRyRM8K2kwQiWeO2W0cg9oOCmCEbdfSt+a40iXeNc/tf6Dwdruvzjnb0HTPkpCkPIWV3I6t2zHtIwNPX8lefca/h2CJw3bnlz4RQxim1Isw1eObuud8jVxpr8Ihv8gUnfcYpyPr6L3ybRrrZ+NCb7nFN661ixm+Li++RWFLa+ZG5Ov4cJpdMj+dT5o3V2ubf4hBVbbXVRx9C8DYegZDoPxMcXsEl4+5sLkVN4k6jjUZyu4MGRH7boAMJ2B4AK/9bdrNEk4CuCZJ0f3SiiS6XCsnEIEC4dOYbEwJ01KSE1y4KsoWVNK0OvT0xUDwm+6FVgRTZ1/2XaM6xWJeKje8CvLVElKD5j+eq5LWLBxkQ3l4FUVtCZDTeIwG+vey33X+YhQvT/WgIcy81UZyj7ZHuZTQXp3a8x5n42HPBI/MXFvs1L2ulkEHwUWx7+86KgAQaij8srMZ6ckdhMH70osBS4K36avKrXlB/Rv2Wr1PZZL6eTKSJkaoGbn9BpKVpJrErxhkZ1mbMkUh3LRZ0AxpUcmgfAcQfugf85TQsMfm4fOfbXgBXSwJDfWbvXHsMAJwYZDuFBkXpyYWxSsWHvqxkmMC1TKsbRyY59A2cHSybnRnt+5D/lXO6ANAMpy81oftbGHiph8S5C+vDt2QPqsCfodiV+e0mBVMM8E9k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v4Lypjkt4EvXGo8ByQ+TciRQ7pCB4P0vQJDia8o/rs+jDrXApDPpsU0YwDTH?=
 =?us-ascii?Q?MRhg5cFC5lBHIBfcuourMge8EDbhykw0kZU/sFldcLuTXZWVOfRtmGWqchAw?=
 =?us-ascii?Q?J0iLDfQST4jHiaIlRK+MNTO1uSyZleTo5hkFL1VIhDX1VLDQFjcGYUC4azR9?=
 =?us-ascii?Q?9kdotxFNRapJMb3tOi5JEfMmUwK1SsFiYgBQuxHxsAFf3kWiUHbOR7+8lj8C?=
 =?us-ascii?Q?kcAA7ZhMpwi2ZaFxJdV/KsVWgmkYMg0jvPgMX3YfDUxsEE6eUjmKqGhumrVk?=
 =?us-ascii?Q?aeJ/faU1bSltqZW/I+c05FmmnwOXkumEYNJGj5pl+4G22+vUBXYZzK/rqTiv?=
 =?us-ascii?Q?0eJNOhZ7Y8Jdz4U0kBPcnDK4wyEI5nPZ15oXjFzDeOWMiI53Pwgdy12uhuxG?=
 =?us-ascii?Q?e9P+U1wN7x13Noxn0GT/KlQ96Uggd05i80hEkK3xZyruSSgCDnh9eXgs1DKp?=
 =?us-ascii?Q?VOZc5dmQAdrKoMyM7wwAiPpo/Z/rQzLNz/B4mDdDkGfLcat2QuvZsnKi2WE7?=
 =?us-ascii?Q?vmr2H1DtUEVZbpUFmtQPeXiDbhXPc1RN2EbKghdDlYLBMB3py3jSX9L8YzpC?=
 =?us-ascii?Q?NXsLb/JQTBggiZwatR0BWemu6aUBlcob9wmxvInUuZ8nCAPO5m1W3zIprwI6?=
 =?us-ascii?Q?Jl/IcIui0Rgyh+PK3JPecBG2bNsW7uT//B1VniYHEIjGzBYp57Kkt0fr9hib?=
 =?us-ascii?Q?0YTXVxtyBm3kKvh3Qw2NkjhV/XamCpQxruNDEfgFGbHdWCNrXLhkl3p8tCnz?=
 =?us-ascii?Q?uJTLvE1RQ9Lkb0Z4kt6tJW5KECGGJ2/VzvZZ6q1kPprMcRTzxIHdWkUIO23/?=
 =?us-ascii?Q?02KCi+FfZ5W5de4JIVnMynkXrCsCbDvPcimijVy4v626N27YfnvpB8JDkB1f?=
 =?us-ascii?Q?ytVrloMH1xbNFs4CKNMEw3GBDivdIeweHX8WUbyV6m3HUk6NaPfe0WkfiGjk?=
 =?us-ascii?Q?H+a1RBKQw6AgTaEyEyRDC7k6nEGEEVvv98lZUwuVj3qhJH6OIGK1WTEGi9kI?=
 =?us-ascii?Q?tFHmEtXGKuLMZRzxkTPVFkmLKrj05otYLWE7JDkS/uVMcBRLCs5SroSj44CR?=
 =?us-ascii?Q?GYDgNMtWba5x3fF45WsXvatwHnjpYsCJktPp/+4mdah9+bAdwU823JWJU03e?=
 =?us-ascii?Q?ml3mAkRXq1m/GxIf7htrkuJ4zbLPmm3f0g4OSr/rUVakvQ9DKa8JxnQyrSbf?=
 =?us-ascii?Q?4WQbbA9/+YMPDCX4/qP9QGihfArZ7mEeTJMVFJcf/4R1Rlz7QRJ8wuOx+l06?=
 =?us-ascii?Q?0rqXVe/TCpWEazpzSBt5faNGMR1Kf99pYPCUsXf3a3enrd6J9tjVLF8IZp+A?=
 =?us-ascii?Q?L3nImnTwoNRdDn9ks3MwnEEvJeC2u2OQKS6amEP9B7ZX4oBwceSwOzOCziMc?=
 =?us-ascii?Q?5HEWsmwrTn1yVOyPJnnpg4eVhIZ2pwGrpWZtdxyLH8qzoSXpfZu0bbpGbua2?=
 =?us-ascii?Q?XA4PEX29k/Lbw6wr3hQChqB7Q7PyCmuuY6a1WuwHSNY+zkqgzlnI4Ny4R9u7?=
 =?us-ascii?Q?M+31f14Hqf1qpOLdljdINbiOnd3dkSw2r6XP9Bpm/OJeCZNX4+32b1f/EgYK?=
 =?us-ascii?Q?3ylegSMygh2/GvC0jwDTpX6wo8FAh4z6b/3wXIaKLdOcOfynRnA1I38OrOOO?=
 =?us-ascii?Q?dOe4GD36SM4gNuY2A76ml8y6d2mhFC5QHxBB/eqM+VM6Q6sjNATiNJVaLdce?=
 =?us-ascii?Q?Q3Jz+2ocAwbQlrIoeCvD92A/6S11/9isiFd5LPQFGvfVgBcyr7Yv6hD3cSDT?=
 =?us-ascii?Q?W3xkrB01fA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ef3cc75-81ef-463f-a3a9-08df522302ba
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:24:03.6529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jYnSuJd92tm2Ewk1Ft9pSmAPgaxeqb6YV9QUJg8lE2iV5sEzdnmzvrxPht2luZrL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999114

On 3 Dec 2026, at 22:48, Sasha Levin wrote:

> From: Zi Yan <ziy@nvidia.com>
>
> [ Upstream commit 7183af7f01c839ecef87840a90c0d8c5843f37d7 ]
>
> __split_folio_to_order() calls prep_compound_page() on each new head pa=
ge
> to create a compound page after clear_compound_head(). prep_compound_pa=
ge()
> uses non atomic __SetPageHead(). It is mostly OK, since the folio is lo=
cked
> and frozen and no one else is supposed to modify the folio's flags.
>
> However, code calling migration_entry_wait() can reach the folio by PFN=
,
> then access its flags. It is because softleaf_entry_wait_on_locked() us=
ed
> by migration_entry_wait() sets PG_waiters concurrently without taking a=

> reference and the frozen refcount during split cannot block it. Meanwhi=
le,
> __SetPageHead() does a plain read and write, so PG_waiters atomically s=
et
> by softleaf_entry_wait_on_locked() will be lost if the set happens afte=
r
> __SetPageHead()'s read and before its write.
>
> One example code interleaving:
>
> CPU0: __split_folio_to_order(new_order>0)  CPU1: do_swap_page()
>
> 1. clear_compound_head(new_head)
>    new_head->compound_info =3D 0
>    (page_folio(new_head) =3D=3D new_head now)
>
>                                            2. migration_entry_wait()
>                                              softleaf_to_folio(entry)
>                                              page_folio() -> new_head
>                                              (not the old head any more=
)
>
> 3. prep_compound_page(new_head, new_order)
>      __SetPageHead(new_head)
>        tmp =3D new_head->flags.f  <-- load; PG_waiters =3D=3D 0 in tmp
>
>                                            4. folio_set_waiters(new_hea=
d)
>                                              set_bit(PG_waiters, &flags=
=2Ef)
>                                              enqueue on waitqueue, slee=
p
>
> 5.     new_head->flags.f =3D tmp | (1UL << PG_head)
>        <-- store; overwrites step 4, PG_waiters =3D=3D 0 again
>
> Later, folio_unlock(new_folio) sees no PG_waiters, skips folio_wake_bit=
(),
> and CPU1 can remain blocked indefinitely.
>
> Fix it by setting PG_head along with other flags in new_folio->flags be=
fore
> smp_wmb() and clear_compound_head(). The remaining compound page metada=
ta
> is set after clear_compound_head(). In that way, after
> clear_compound_head() makes new_folio visible, nothing overwrites the
> PG_waiters from softleaf_entry_wait_on_locked() by modifying
> new_folio->flags non-atomically.
>
> While at it, use data_race() to suppress the KCSAN issue reported by Ye=

> Liu's patch (the second Closes) on reading folio->flags in
> __split_folio_to_order().
>
> Suggested-by: Kiryl Shutsemau <kas@kernel.org>
> Reported-by: David Hildenbrand <david@kernel.org>
> Closes: https://lore.kernel.org/all/DMHE8BEEER1H.2BIY52NXATPIA@nvidia.c=
om/
> Reported-by: Ye Liu <ye.liu@linux.dev>
> Closes: https://lore.kernel.org/all/20261029-data_race_huge_mem-v1-1-11=
2e331291c1@linux.dev/
> Fixes: c010d47f107f6 ("mm: thp: split huge page to any lower order page=
s")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: Ye Liu <liuye@kylinos.cn>
> Link: https://patch.msgid.link/20261110-fix-split_folio_to_order-race-v=
4-1-cc5042f33408@nvidia.com
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [ sashal: Dropped the PG_dropbehind mask line absent from this tree and=
 adapted prep_compound_tail() to its two-argument form, with the __prep_c=
ompound_page() declaration placed at a different spot in mm/internal.h. ]=

> Signed-off-by: Sasha Levin <sashal@kernel.org>

The changes look good to me. Thank you for doing this.

Acked-by: Zi Yan <ziy@nvidia.com>



Best Regards,
Yan, Zi

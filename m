Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401765;
	b=O0wvzpVuPcO9Y63PxdsnT/7oj7lq1Nd12K1bQ2LKcUkSgKlRoq9rNTjeHbD+Dwb1byqS
	 uGoTkat4oUnvYmEpWzVJvb0wvMOpGA9+h/npfREBXaR3ZSX9LvG/OAVtU0718EM3kfeah
	 B87YCOwX5khj1DkKZBSzyn75z9xavaof9+qEUqDTa5bkM9sbd7iloezu6mWkivwYJP3FB
	 lvshCaEU66KKksUkpIDLr2cRH56XBfEa1yuWlrWOBsLDM8KdHKlUNWnI964br2zD51cP+
	 6f+KmEoTJn1GNwhYHancXGrghoe+SQNQdbXcbrUOZyDHUyWwFfdQrzY7XG9toQzAJhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401765;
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
	bh=1Ni2Dt2NZ1rS38JstPsVsZGUYEYzF5JknDJqBxqGmnM=;
	b=g1I92/Gv529W77oC10p1eqvPVzt9w1ySJ8Q4zMyPzCFe8z9iL8EuSfSzD9zffC68hb0d
	 OGqsGTys9WwOhYkqExSKjdYut+DOIYviRkHfkdA6ytAh0Tx0Ie1YlKEVK2dLQS0Gn3ovR
	 4UInRrIyEFvcQA3EtRKwwkCtxNRrpYChWgMwxc14xDljbia/CHAOEUYWFvKd+6dLtqJWg
	 oxB+Q0iVjRx8IukqiMdx82LUzVoPyrqFJSe1uiyfYg75zkWEGXBrbMso2QSFeYLKbiZfb
	 W6Fd+SbsAfqiq8vKEQAHJPsldCrUkmc+LFBA6+U14tNl/9e48f6r+Y5PvJVy59AiSgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iOJ4ReSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.37
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012037.outbound.protection.outlook.com [40.107.209.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684C2606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 16:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 684C2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iOJ4ReSh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9cnNMgvgJnG7jBLXQlErY4lUFqWIlg4lifqfyN8sMvBxFTWKaKBBNNCn+/Pr5/b5oPALLTkWIFw/xJOfuqbWQO3xopi1zQdQNxdUcDHqJ0RUAnBHgVYzOoEQ7DuGOYmT8KmuuveLEKPBq13RtuBzVELx5iFrh9za9CGFg9LWoGN8ev9CZRkzdRFIPBHjErRndQ/NK2k+SVK/8CSAdKhNAoDcFzUqGFhBLiFP2yvA184QRfFBY2c+xupInS1zwGdU61MZVulPQqCwKEG9OhgUXg6WGF1f7CqKF59TTH2hTBZXTqFYSeRomqsHFPnLdMHZ1W4lbkmC4u1E2WhVDGSGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Ni2Dt2NZ1rS38JstPsVsZGUYEYzF5JknDJqBxqGmnM=;
 b=fjlefQJ0PTL5OUyitmM9sldFrR2O9eIjABct4j7wAQRti1gf2kPegO+2Ksg8TPEWU6k2ei5aOsG4yXEbhQXa1JP+KEjnKh5w3G/W8JFgjTtlB9+3ngFUYLMsAE5tyAvRMOcRZRmjicmEmJf+r8K4EddOxUyZtmcUl6TgErUISp1Am6lutyrd1wpCYff63yTUzWJNU0wwLZPbazhQ2/6389M85NX9CMQt3/do1BghCcm7mpFhm4c9b72dfFH2gs0oJIAS/CWC/Ljnu4wMFMbhEkN+WwxbPZ66PO1bdUUSF+i821aJzjGO3kJjz7GJPwxn3k7lovuagIvB7IMr6x5Rqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Ni2Dt2NZ1rS38JstPsVsZGUYEYzF5JknDJqBxqGmnM=;
 b=iOJ4ReShoFFTadV8D1IKyb84lM3au1JF5HQ+sbFO/G4/FJL85jkhsBT+QpfgpwiVmADaebnlx+YefGmEIuYCUCog+Ulq1D3LRGqy/spnWxSD9Le7xWioczOuLZWVcHGCA65pnJ+Choklu9kIFniwCfnZhE821651nAl62MOC9C9WkF7EHeFLwAe8yxpD6DmnNQqoC8+17CdOgQrjqy4PM7pABzXPe0zC5aY1mjJF78X4/a9NeuD9QsZJrSHODQ1PxGJcRo5PVoVubVcJzT2AaH6/ciN6iGvetwoOyQup+QUHflG7V0Hmf/9DYw40sZlz/0ez4BT16C6ztsI5JOdQvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY1PR12MB9602.namprd12.prod.outlook.com (2603:10b6:930:107::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 16:29:21 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:29:21 +0000
From: Zi Yan <ziy@nvidia.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Kiryl Shutsemau <kas@kernel.org>,
 David Hildenbrand <david@kernel.org>, Ye Liu <ye.liu@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 6.12.y] mm/huge_memory: prevent losing PG_waiters in
 __split_folio_to_order()
Date: Fri, 04 Dec 2026 11:29:20 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <6DB5875D-BA81-4AED-B746-F7163C92B557@nvidia.com>
In-Reply-To: <20261204035432.2521698-1-sashal@kernel.org>
References: <2026120215-fetal-threaten-7c70@gregkh>
 <20261204035432.2521698-1-sashal@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0555.namprd03.prod.outlook.com
 (2603:10b6:408:138::20) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY1PR12MB9602:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bce9fd2-0072-481a-3123-08df5223c067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|5023799004|4143699003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	vozoMArC0JesVyTyGOe3GwP6w7z5i3Pf2JwfUs6n2kobxuBmiBpoiQPTVCM+JuztqsQHbJLyJn8mUDcpWBXuCr/mBj+9+xlEqNTagOl3tysIiQlznOg8IGiJ488/JbYFnTwIq0o6Cxr/5qQHCWavDyWTFL5LJdTWHlFIm1gov2DvIX8JN8YrAh3oF2YnvOWuvIbUGmQjbpsA2XQ2pLwT9nt5golrW+gWABHh7bhKc7GUX/N9r7W+gRWYE0ehKucTbJltDklL8rp6R2h0ZrdgYhMK10dIxnrwFaP9jpLF1SIWhUK/UDVBAi8rELshAL+IaS0vWEW+K+hXD1heSFGBwRbhg4EUelN7p5WDhqz9tFk/1ISIJeOLWxMz1u2q3WBO1GIGY+qwowN0aLgkS99ruR+B9ZxVWAkfAT+dFhYC7Tgvu7CDYrWvkfqND+oUV8eh+KHQYw9U1zGsMSu0/7zMGgzQu6gfzP83gpVbGCVXkN5+WnqyzTYlNxUN27CC1PV7BAbeIV35sTVrQDpbpbyroKmmuCcLgygsAPgV2RDcPDuD793M71JYFdEtKRNa0KGS4X+OusuAUsMN7SxCRUcEsd/Tm/xKvG2x576KwQkndbRofK35PnJRtVRVfAekF4bWxmuP6MSy/Rdeq8h9Og5gvJ4L/BgmwEgsRalizXbHmUY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K4j+T6VjXYYRsUZPt80bWo+9FJOJwOpL8vxSkhdRSUXsdHA/lPqq/nhwlxKc?=
 =?us-ascii?Q?OXriaV02JaaosRhcJWm2r1rSNYT+BbsOef28sgB2l72rYaWx3S03i5tSm/8h?=
 =?us-ascii?Q?JIEOI6bCEhAqB87/XGGCp4E5Nm8rHzGMgA/UGfMIr6lOvqbVnF4uxE4XtyU8?=
 =?us-ascii?Q?L+wqH5zXxKw1jGlIjBUASgVGAPD0SwCUPigFxGJ/LoKzRaM8OfY/+Nhej+M5?=
 =?us-ascii?Q?tY9c3DXjh7W03n8Rv7LLn6ga3ODMxYPksokoaz2+t/UKmsTKRO6m3rs4Qvcy?=
 =?us-ascii?Q?Zl1ig3+uOY+zWxvmSsj4S+dZmDGApcpYzO0YKl4UlTgtU354kQjo/bHsTspa?=
 =?us-ascii?Q?Ob8Ok1GhsuQeMLKJLni/6LQUHImKUHbrTiNHiCsgOPlgR5FGKmDDdEizIeR6?=
 =?us-ascii?Q?nNEaDDisiG1OueBgjQS54yGSTvkRCoqKc/Txe+aQiUs37yIWkrH1eVHOB9Eg?=
 =?us-ascii?Q?00BIOWjScj5UY9IAuBJAV8nElTFoQbDdMHvxEIQu1KdqFg0wL0RAmLHNQrq8?=
 =?us-ascii?Q?HOEWqiEjUxZhMHQvF6vdl4GSLXEcjHJhvvoHZQXc1LZ1wf+B2qoyLpBrP08W?=
 =?us-ascii?Q?csRZBYUEE1pZ0ciNrOYckUL54zGvn/0t/0v9I1FXbXqQ4rp1pPU1i1MTycs3?=
 =?us-ascii?Q?Kg0+bgKFJcfweo4GK4/RrguVjKwiYnqUUvuxNmouUVZoApCFYuz5UR7qt3TO?=
 =?us-ascii?Q?cPjWi8or5gtZSwjVey43X4TJKd7L+IyTmJH49KMqJfoXZrWmJHdOBPQxpjae?=
 =?us-ascii?Q?283MjCWUqp63X3zFopmiGpZsL1I3JlD5tf3D0WkrCLogNI/pne4Kc96l7jWW?=
 =?us-ascii?Q?vaikW52ZjZ2tK0pGFWpdt2OfXJeAnz/vQSoT0DWPZSXJuPRvCheGQER8QHwH?=
 =?us-ascii?Q?7/46t4WpVz+O5ulmlkBveQU/74JdOiaLTWPcFa2taGYmGOcpt6oIUyzLQyYQ?=
 =?us-ascii?Q?If1POiUk+h5jm98FrWcDDI33twrpZBwOraJO9YCt2uy3GAoezYbW8EGqP7Ia?=
 =?us-ascii?Q?8nxlmwD6TEow+m8dOOLXyOJzlP5iLCAfmTFMME5paXbsiagth8G6Th7TLukd?=
 =?us-ascii?Q?sHJ4T0z+47fYm6X9+sNLO+vqVOTgAqvMQbxXvxJ9jMfAx9YF1cJv1YXLmydC?=
 =?us-ascii?Q?l7SsVmxWcSN+EtoxWOHH9GsPE1o6gxidDwEZ3tm9nJBJqQ2W0oyNKTiUvhqu?=
 =?us-ascii?Q?2P4Cy6GrRi/iZE5g2QlyqkkhihIbiQifGwGZYRIxDJFlI3Vs4roxX2iP/NWT?=
 =?us-ascii?Q?e7CgMx22adNjEgkXgsN5ZGKcJ3h1Wk1NsKn8vIFiXf80GCTFaT6ojIdD/EUl?=
 =?us-ascii?Q?tjJ/SWFOt3DCGkPYarfaCelx+LD74xQi2bAvgcI7FbSAnUU8sHJkLMtObyDz?=
 =?us-ascii?Q?qAnrKMD4quIFbxjd5JNCVncEBWINnYmfaQFwPJp/YqXYZtPfd4vIHbxTuo64?=
 =?us-ascii?Q?k/8GngMSMYpGDU0xCuFvWnTQWKMePB8PvYQt0n3olLiJGSc9g43p7c6kUU/4?=
 =?us-ascii?Q?gAp7vQfmQAgBaQQ235R/mebMhnZnN6/TKtyl9J8Wfc8y3R7Ppmf1u/ih+QBt?=
 =?us-ascii?Q?nt8UZBoPekC47+JhIqc8651V69WdkbEWGj/Qqny0JcZLfb/YXZ/qdBphHtBw?=
 =?us-ascii?Q?WrgYp8jJrUfOIV0Qz//PCdCODLDxHibhtIRJAlRKhQfwqpM0yVz5vS3WCr0g?=
 =?us-ascii?Q?q489qaaTuLYBMAcg7JC3iob+0WA0rkFP7qCwvrUl1KthMlS92aBCmq/+BD8x?=
 =?us-ascii?Q?fcUd2rN9QA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bce9fd2-0072-481a-3123-08df5223c067
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:29:21.7402
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5ZhBa6RLmMbFtWLeh9WmqWMMky0F80/F5Nm/RGgCZXve7RGgCzfjalBCic7x3Ooi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9602

On 3 Dec 2026, at 22:54, Sasha Levin wrote:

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
> [ sashal: Replaced prep_compound_page() with __prep_compound_page() in =
__split_huge_page_tail() (no __split_folio_to_order() here), using plain =
unsigned long flags and migration_entry_wait() in comments. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

The changes look good to me.

Acked-by: Zi Yan <ziy@nvidia.com>

> ---
>  mm/huge_memory.c | 32 ++++++++++++++++++++++++++++----
>  mm/internal.h    |  1 +
>  mm/page_alloc.c  | 17 +++++++++++++++--
>  3 files changed, 44 insertions(+), 6 deletions(-)
>


Best Regards,
Yan, Zi

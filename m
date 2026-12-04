Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378566;
	b=JAKYzNIJn+b08np0KBWST6KFOZeV1qeR7fKZ33zwjcXghUvKfvFD8BfYdGt8TxliXlI7
	 9LOKhuyuDVduQrmEn00zyT1wjCmMnB/Imc9+mv1zTt3wFchA0A+LjV72N2X/Eh36gbDBE
	 XpcJP0Dy+0ssN0oXXGGbiQSMyBJNF7xbPukAfnDAP44Zu9Nwvp/QKMuNPTOtmIA0yQr7B
	 c5jZJFfvWiD29A9oCqkBLcHkrrUIxZNhLdXcynkar9+M8T85cOoe82x0UutlrEqL5dVZw
	 nJA2nbOfrscx7ahE+rL8GUH6KnP76pQilH8CNDZG4c9HFRxxjn4YJqDHhnBPQTg0nzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378566;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=ktrVA/ZPwEao1FtS+RuhPwhwGO0Q7fw8Dwj3xbVA2zo=;
	b=XMMi5AftqCqdALSMfH2sLncC6p2hf8n0G1fUCdWPRFWNx91cvsjkvLMWkFBdJesXnQO1
	 0+Wsr8DwcZXr3mRkQBA1lJCwYg6FB+Nu4keHIQ3T3p/jgrn3berVVKORMYhEciQwW9i+A
	 xqjVJRk/7b61+5BFJ7TyieFH/LQOuS5LlSMc4HGzlzccI30SFbSVIfjlTt3e9ekpy2QnO
	 i6khfnjmwZj5/Ri/lr2JCuS4WwQ/fxuUPypwz44DnfsOgN/2mPKKFUobLsu2fTeJtX4ib
	 ChCYpL7WFJXWCLJHknoi5mHgPZmQLeu2+y7Yn9wcKiHiWv7NP3plYCYF5+kn4tsk/4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3tKsxuVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.7
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874D5606A322;
	Fri,  4 Dec 2026 10:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3tKsxuVJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NAjyJruQDzzvJ8FIovV42IxtpMbHkYrZgYiock6rN9eSBFDNprgR3vW/g53su3LMar94UepA4sTBqHAvtiTiH02aGOhjQTx3A6asd6GCRAVnGDvrQoe+UxSb/xZ8at1IIrLaP9Dw51O6EDGENFns0CwzB0TBuD0g2QIyUdgPXRB7Rlojwpy6HzCjKrfIkC4LJ0gsTsD+M6EV6e5MGLwCaErokH8Ruz/TNuWkkrGnnZp67KLyordSNMAIjk3B+ctbsJuuEFnXZUw7OITUXRrEUEtdF9VGCneWUmey8wm1gTLDkx5QrO5e+k/0y9KFxh5xAgOgpabTv9GDyU0VrL/uXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ktrVA/ZPwEao1FtS+RuhPwhwGO0Q7fw8Dwj3xbVA2zo=;
 b=dTG/zvf1a7ipB8KyuKOfPDWQGLf0Hch0uhTPtcteqF4dxDcs5Cdmq6EsuYz+Bfl1D11CjR3ABBAKW0X1rOW1pH7ZiLAso/4ZDe3qOD5cnbioRfoae7C0v7U84EiFZrFWRHyXYC3VNrFPAuw0PaGChxlpG3wnSVaMzHCxz1Hhe/BB/YcMZZLgUaXxNke9s/R2O5zVABnHZwVVd9AmdH16VycYryuN6FRhKJfLRj7y1cA46fyZ4gxDZ5mkPOV+0YW7La5QwC8KDbha+IMPc2qrLDysSL+a+Xlvrh2gJwlS5ztVKeGJunzbMomTmAXtYPo7l3ICpwW17rKwN7DVuN7uoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ktrVA/ZPwEao1FtS+RuhPwhwGO0Q7fw8Dwj3xbVA2zo=;
 b=3tKsxuVJnMurSfgTa6IdvK9GfYkOHIfFaFlEmqRPBB1RPF7Hx1XAEl1nVo6UlLnmq4+xOWS0ZLwidPrLxOddhk3vxJYTJ8ZZnLOkK85u8rSnlQLlkwWcEGEkRAvlFxlmc4pV9IsOXr9kcnLcGE13+tzNjHvrPfDf6JbLmLHIBT8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM6PR12MB4283.namprd12.prod.outlook.com (2603:10b6:5:211::21)
 by CH1PPFDA34A4201.namprd12.prod.outlook.com (2603:10b6:61f:fc00::625) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:02:40 +0000
Received: from DM6PR12MB4283.namprd12.prod.outlook.com
 ([fe80::9eab:812b:ad20:6087]) by DM6PR12MB4283.namprd12.prod.outlook.com
 ([fe80::9eab:812b:ad20:6087%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:02:39 +0000
Message-ID: <34b0c554-af90-41e4-afce-a8e992adf1bc@amd.com>
Date: Fri, 4 Dec 2026 10:02:36 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] sfc: siena: use reset_work in
 efx_siena_sriov_reset_vf_work()
To: Ziheng Wei <zihengw03@163.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261204031110.1758569-1-zihengw03@163.com>
Content-Language: en-GB
From: "Austin, Alex (DCCG)" <alex.austin@amd.com>
In-Reply-To: <20261204031110.1758569-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LN2PEPF000202AB.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5c5) To DM6PR12MB4283.namprd12.prod.outlook.com
 (2603:10b6:5:211::21)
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
X-MS-TrafficTypeDiagnostic: DM6PR12MB4283:EE_|CH1PPFDA34A4201:EE_
X-MS-Office365-Filtering-Correlation-Id: 3de23bd5-2f1f-4c09-2c30-08df51edbb0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	i//EO5GEn96Bm4aPvS5RkMci2L8Zf3nbSYhjDbZtOcmrUKGMKbtrYVKtlolhGyKTRKXCjvWzJ+L4pZ42CknB8P6sfmA20QnKXzt/5RwUyKVYsurQxfyc6asogYccLot6bmiUTujnRhGUQS/fhp811itzLBpp+I4cojcAnAroTm58KCmYYavNsk2iZG4KDF9Td/dvB+HIqHAJIlQ8Ue/XFwJK0hcq5xl08OPEO6+i7nOs75TO+1JhZW8zYFeB/qp+woEuzGBqgOh+YIm0R8/wxh5oDleM51u/urCdHicRtuocEVZx6/OasyaQLUcGE4blrOtIqLf+qKMIcrHGD6qoIbnaSuyYP2iPlBl8lU4Ojt8+W1l61FuU6d20fJ4gDhw8EHRFhgRMw2c4NO2tSrvCjECiiNIyeIiWjxasVX5POJyeRQVpVfKd/lkkF170QpjaFoIYb/FKCAlDC7Y4oLh/EbYyb8pAp1nJ3Au//Yt+dkHcaE3NYVwyukwRq5QUSuRs2gQFm1p5CGpSXroQXyNvt7ZXr+SAd7RsdBqdWFeq1EUHmsfBYR4qnwntSmks+F0eH0ejg8jq/ld/OjuVml6kQXtCXy+qWrpUnrzyKUUqJb/+PAPKpHi+258uA4LoIj9LdBwSCHU8QY/AhIKm764CwsVblfAK1bKj9dm1x3DuKUo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR12MB4283.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S0gvcDY2Q002VWcyVnU2bjV6ZzZpb3QyaWxJUjVhWlp5YW11Y0l1dzNTczg5?=
 =?utf-8?B?cGxvYWJWbitBL2dDMXlJRXJRRzY3T2ZuNnlZZTJUNTE0R0RnSTdxaEpIL3gx?=
 =?utf-8?B?VFpXMHJvUnRZNS9Cc000NmYvMy9zYk1LR0pPQzExdHhwd09QYlNycUtLRXBa?=
 =?utf-8?B?YktnRmRBQTRYNE02dnUzTWw1eTFNQjVQTjdscTl1RUJ4bVdBZktDSVV3L2h6?=
 =?utf-8?B?eUFyOG04aTBzUkNDV25BOHVLS3hmbmllSTBsYnB4UDRwcnJVLzZINWFHdkR2?=
 =?utf-8?B?TnJOVlpIQTZhTjVudUZhY3NoYlJZaHJLUkZKRU05T29QUVIxMEEyMWFNWnBu?=
 =?utf-8?B?WitSNCt3M2dJL3JTYXBGYkNnUktNWGZoZHZHeUd2SFN5WTZqVDJ1QWJEUkpS?=
 =?utf-8?B?UlB0bjBYMVU5c3BnbWZleHRxeVV6Mlk0cFk0QVZjbkRHWEIrcjhPNHBYTGhB?=
 =?utf-8?B?eWh3aHYyak56b2lBMU9LUDB3ZWlNNVp0RzFsZm1iQVdGZ0w2blByZEFJc0xp?=
 =?utf-8?B?aUxvYlg5a3N0NFN1c0o1ZFE1VkRoYkRBM05heE9HaVUzQ2tzcE1STldoREE3?=
 =?utf-8?B?MkdJdTkxZGhaM2xuVmdZZjFmTUFDa3QxZVRnVldkeGJvZFE2UEVyREQvSDls?=
 =?utf-8?B?MUNNUHRGdTFiYnlnc2lORUlyZWRzb3RWY1oyelMxTWpyQXRKc2tGZ0laMzJI?=
 =?utf-8?B?dXlSa2tKMTVmWndDZEpONERZYy9hMWRWRDRvN1NETXd3c0dJalY5UmNQUGNU?=
 =?utf-8?B?SHBlWS9oSG9DNm14bGhEdGIrVGt6dmVXckJaSzd1VGhvcVNMZXdxaEJudyt4?=
 =?utf-8?B?SnJocGlaNjNZNllvcldhSWdWRk9TbTlRVFVBeVdLMWhRaU1QUTNkZmx1RDNV?=
 =?utf-8?B?MnBvWlF1S2k4NkZPOG5HVEFDWklZNXk3TFBiSnk4Rm9YZDZreVhreGlJV3lp?=
 =?utf-8?B?R0pramNWR0tJdUxBT1Z6Um9WcGZ0UUcrY1REc2FxNVQ3aVJPc3ZldExMNWQr?=
 =?utf-8?B?MHVDZXZaMEdUZnVCdU8wdlYxTVBKUEh6cFI1WGMxN3RJWjFqN3lRRlFGTGh3?=
 =?utf-8?B?K2VTdS9JM1BiYWgvUThPM2dqRDJKNW1ZVUxsNkpvOWQzeGgwZjRDYkh2YVZL?=
 =?utf-8?B?b2UxSjgzbXU1Zmk1Y2lhdU5aY005dHJkT1NYRDVOdi81SGVjYklQRWtPMnZT?=
 =?utf-8?B?VHNZQmJSM1REVklLeHRISHFYTGpQM1Q4a3J2aHBFdjlBNUthMVpuWnd4eWYz?=
 =?utf-8?B?NVlvWER5T08rWmFMQzVrbXpwdnNXMjFpeXpxbTd4R21oNzdmREMzSVZPS0hh?=
 =?utf-8?B?VzlybXBZdFZTc1pRNVZFaWJhMGZGeks0bnpUc2taQkVwaFcxK01FSjhTNm4y?=
 =?utf-8?B?Z3RtNEFJU3IxdWpzSEMza0dUdk1RZmkrVTNTZW5uZzgxdkJzbm5sQUYyQ1N6?=
 =?utf-8?B?aTJSM1N6UW1nL2crUlh6VkZPU2Z3Q2svcVFsbm0zRmc2L05GbEFMU0lkWUlM?=
 =?utf-8?B?UlB5MTdKbW1rUHhhOVpwTGN4L1FoUG1iVTlGcUQ4QVk0aGd2K29EQzdsNm0z?=
 =?utf-8?B?bjJ5VmZKRGwwV3crRFVSUm5xVjdjckFaOXlvOEE0TDFZL2xLZFlOM0dCY2Za?=
 =?utf-8?B?L2JGZ1VPQVR6YTY1bThSOFphOGMzVUp3V2dWS2JaQUpZTEhiOEU4NVBkY0NL?=
 =?utf-8?B?ak1IMHBhQUl2TGNjcCtlcEkwaVY3NVFqVTF6QlJLRjlKQlhQNlVKbEg0bHhT?=
 =?utf-8?B?bFdkQ3FkQVNSTXlDektyL2kwQ1BCMUhra1E0SDl3UmFtdjkzNmQ4SzF5RnlL?=
 =?utf-8?B?QWpRRHUwN05iV0pkaWxCdk5xNzloL3NxVFBvV29sZ1JPRC8yelZBVlBjUnY3?=
 =?utf-8?B?TlhJbUJKMFFPMzNpWERmTThZcGFZVGNhTEQyZ29kMWk3ajZkcHdFdVpKalhY?=
 =?utf-8?B?d2xmNDVJbDViS3JJelZPRWd1LzdscTZibzdGSkR4a2dwU1dVaGoxenU5K0k0?=
 =?utf-8?B?RWNZR2t2MVRMUWlLbG5wQUN1V0ZRN0JpWEN1Z2dvWDNIS3RiUjdKMTBaUHNz?=
 =?utf-8?B?bEtPMTFabkVxL2l4Y2JiTlN3WkQzcXFvQksyRlRwUUJTWmZCdkk0MzE3STlJ?=
 =?utf-8?B?a01KR0FLalRmdlYyNFNYUElxU0kxUGJkSE5KRmt6K2tnU1V5ZHJyY2s1RVZ3?=
 =?utf-8?B?dHVPWVE5VnFsMENxY2FjY2J3bGFwWHBzWjRiU3JyeGJFVDBzYzZEZ2NnVjdr?=
 =?utf-8?B?RWpCaEhpdHpiaUpDVHVyenRpVmxCcU5FN2J5SG5FWUxxY2hhRDB5OWhVTFNZ?=
 =?utf-8?Q?sCWip1sDsOG7xZoALS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3de23bd5-2f1f-4c09-2c30-08df51edbb0d
X-MS-Exchange-CrossTenant-AuthSource: DM6PR12MB4283.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:02:39.8549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wmdlgutMKtNziu6zmHPzcD29ySf2j4Pl3wPgXK0G8jiMu1SZwfv2TqRavQ+RW+XfZGs1MtjTc00HDS0+H9MSag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFDA34A4201



On 04/12/2026 03:11, Ziheng Wei wrote:
> 
> efx_siena_sriov_reset_vf_work() is initialized on vf->reset_work via
> INIT_WORK(&vf->reset_work, efx_siena_sriov_reset_vf_work), but computes
> vf using container_of(work, struct siena_vf, req) instead.
> 
> When the work item runs, container_of() computes a mis-offset struct
> siena_vf pointer, causing vf->efx to read an unrelated field instead of
> the real struct efx_nic pointer and triggering an invalid pointer
> dereference and kernel oops in efx_siena_alloc_buffer().
> 
> Use the matching reset_work member in container_of().
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: cd2d5b529cdb ("sfc: Add SR-IOV back-end support for SFC9000 family")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/net/ethernet/sfc/siena/siena_sriov.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/sfc/siena/siena_sriov.c b/drivers/net/ethernet/sfc/siena/siena_sriov.c
> index df7157275..6178d03fc 100644
> --- a/drivers/net/ethernet/sfc/siena/siena_sriov.c
> +++ b/drivers/net/ethernet/sfc/siena/siena_sriov.c
> @@ -1007,7 +1007,7 @@ static void efx_siena_sriov_reset_vf(struct siena_vf *vf,
> 
>  static void efx_siena_sriov_reset_vf_work(struct work_struct *work)
>  {
> -       struct siena_vf *vf = container_of(work, struct siena_vf, req);
> +       struct siena_vf *vf = container_of(work, struct siena_vf, reset_work);
>         struct efx_nic *efx = vf->efx;
>         struct efx_buffer buf;
> 
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0

Reviewed-by: Alex Austin <alex.austin@amd.com>

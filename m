Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320086;
	b=o9+yheOWYrAZzC6/p2hLu7CSU/RcFse0qkCZu7spk+srmjDAmZadHd+RjwgUzSO5m118
	 9EIQe7X8QaTmQHfuw2egPJwqTjAXZYmRxYJoXpFUGjlVzTpR0YlRqtkmKbMDTzQxj8R2E
	 25c0kmCfwG9AOtqJ9zvqSPLrHN/UcseyGktKMNXCPvYEYOlfBZZ8jHwhs0nvGkWJs5DNg
	 WI2GShNdcKWiCXKEF80nh5/IBMD2fUOHtuMSxyRHLd6XGIUNKDceNqoJJNmacS9HHxMBZ
	 ea7Z6wbbIwoPc27LKrkkXnZwk+28/mjUdh+SM+Hz6YkWa3fkAfvsAp46QXdpHqpFhaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320086;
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
	bh=tMqyp5DXrN5wR3FP5hCwjdXHZNCQF0/qK/BOdGkwiCo=;
	b=btwXJ12c9sZOrO8JTUtYfAaEPSngYyeOlGws7bAYCPzjsf3ec+MPSeO5N+ww77vlzAoy
	 O2Nq7+ceZzdr9csEOjBJVLQDwaD035975NNhl8k284KcTru5Yb4WmUsMSQGAwGfoKZl2E
	 NmI6bKYPhm1w/XESkRylR32ow/tbAxISIE+hN6j8WP0P98hv9oZ4jXm56U3Levyl4DNfu
	 4Yeq5qgdr7w8MKTK2AI8T/GRkL3aHjgM7WjO/jFnHhpbnMmLOMzoUCnUJ0efDSx+0aYLj
	 K8kSEAFlHKC75xWBYgoA1gGSCtLPJNCZoSa92Hj9LFQRSMIOIc6a+QWYSJ+Q2jqW6Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cE+PTm47;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.12
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011012.outbound.protection.outlook.com [40.107.130.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0787606A32F;
	Thu,  3 Dec 2026 17:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0787606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cE+PTm47
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lBBxfoDBIS6G+LQgAoqhojJ7N2DI+vYqwpAwWG3GcPRIyXiMKuurhJRi53MFGK+l74V8Go2UEfFrYtJEhKdE/ydaoW5+KHGFr1Tzz53QJ/70g4LZDUjrHr1HlIfr/DicYjJEAoOfhxHjTE/F23BaFPVU2YhoDVu0owRZKLhUURaVrNrET/7cMkScsENBSeX4IkNPOTOOUvs2ed1dNaY0kWIpsj567JkeUm9rS/fa9pHfhN/etNXFTaPRQkBIIeN7cXosa7GGPQff3AGh322YLBJ04cUYQf8SOkCeE9lUYaaN6PSZeJeEBiT0YBxYo/SbX3kpVoQX2pbh/t4EgChohA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tMqyp5DXrN5wR3FP5hCwjdXHZNCQF0/qK/BOdGkwiCo=;
 b=d6lgSmKOOQqa/fLeeUk1ccgOob3nxx/OEO1dQO1zGbcVKJKDpkbn42WaUDP6cLniCnnB91Fbx89uaAZCN8tvlksC78ukigJ8RhUUsLnontP0lBTnjGI/1kMfXYpYpdvpyydZ9EMBxPZxcdTvM7bwM52xyqPqOmoyXgh+gBhbg9u+vFaGlftk9N9haKghIb/fLglb+ealibAvSXxTOyVlUtnZcF11AZ3FKoxs723vtykm4Hg03IeS8kx5eUWe8oUGbBf6tsHo3KPFkzgWtdcCoAyfjdQCl0cssiWo5XT/FoOpS4BW+52y7/LxjmQp9oaXcInGUWmMs/Qil07Oi4ufZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tMqyp5DXrN5wR3FP5hCwjdXHZNCQF0/qK/BOdGkwiCo=;
 b=cE+PTm47sEge9dLN8Nl/M1e3JHotb8jIriEuQJJ2z8zAEFnxcQk7hXYLlX8C9aytjRzt+zBitkKgQ+pLDWOxIQ6Iwqi5+Kda7j4U4FfSml1ODFU40qRr9YqFab01w/fXXpoy3/8PeYy63IBXEwC+Q4Ay62ECeW+4DBkM7XwykW95/mhvEaS8ymSQDOTv6PPyOV3z/D0pCBsXSGGm3t/NlGzZQi+q8PvZ+lTsrfkANeUL9yudpI8d/m3SVJklTGnttkU1TejvuTQs0YMF++nL99iRQlgEEodRxq3Ds9SR3GA3QMPiS+7TVmIASJMZklEi/3zAtWVrkOuBjKqQuvD/5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10764.eurprd04.prod.outlook.com (2603:10a6:800:271::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:48:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:47:59 +0000
Date: Thu, 3 Dec 2026 11:47:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/10] dmaengine: idxd: free the event log fault item
 when no record is copied
Message-ID: <axGrRtyciSmbA1Uf@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-4-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-4-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH7P220CA0064.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10764:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c778ce5-0a70-419e-b91d-08df51659244
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|7416014|376014|4143699003|18002099003|22082099003|56012099006|5023799004|261022105027099003|11063799006|10067099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	kZIUZstupBMX9+jRtNXl4VeQqVyJNBJfZkdbGAj0h4rWArbu5DbeyDbdctBoC8hC+E7YlJYby4vASn5bifKXBVvA+QkAgsyyypfgfa3UAGS5AOkzg/8CX4B751FEdvWltimahRJkjPV+Sd6VFPJ4P5Z16wEsULpjTU/xawIWnwiAj/8VO1dz/YdGfPhsFaIVo6RbGgVoiVoJYcxZDjtWvrfjvdrC+fXxnUOH6O85lJfDlc43P6gyaI9kD1qtYVzbZDv0SnW1vhCqxYZAXulGOviqTTXZbas923vXsa+RT9aEov2iVGCjhBJniFsPEogGVOPDj+158X/Aa/tjyaU7VH6MiQOLN5OgSI+dEAfyqfM3/763mb9Qdjdktgw+S9VeUQoGsu+Xtf3+54bbQTs9O5Ce/edrhVt83kkDke8/om2RGI4WpKoZhxho+elIVMz43RWGZPgU4wmODgh1SkloiEwknnpqa100bqXpKpdJg1abQgtVcCNXcXeQXXQRVJavmiOtxp06Z24TF9rlRP7fOkPoGo9+5QTIs5m5CnEPKsntYiaaU/xRSYcAa/iVbYYeMoJZIZu0xKHxDhzH7UF5bAUybh2E09cNxoUM8lglUDVPL4DWnuHvbvaO8vBej+wSfSyxEwaBcQvdXXANcACBIGWYl6IjSfZJJw4U7Gcu8W0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(7416014)(376014)(4143699003)(18002099003)(22082099003)(56012099006)(5023799004)(261022105027099003)(11063799006)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gW+2CWbnPvxIy+XBcCeoJexwTZ9VK09i41XoCRlgxalq0twCwEQZYKJvavRU?=
 =?us-ascii?Q?lPCB2pfvP9CkD36r6ZfT8fH1+G2XzTTOu52awy6k8s755LygwIefy8f6ZJdM?=
 =?us-ascii?Q?ykN+SHFHQcXYi8h64hzh31cECIp/A+Ng4S3LB3RSZt3nYfaejSSMhHRCtO5M?=
 =?us-ascii?Q?jrbGqUf8m+P83G6rIORPWiVX8zpqptVf0UYXWNLAI0Y9TzDjU5/nVDuU5Sir?=
 =?us-ascii?Q?AUSQdiRO2Cn1blFsR2/mCJKJYMFYrUs2psT4Sh5nMeSoxwG09p4CIWCGvT1n?=
 =?us-ascii?Q?dVbrYuY17eMSyvDEbjZ6FotyxZ39kS0nt08z1rdNBN//Uo5Eg7lFMKQDDeUv?=
 =?us-ascii?Q?bB8YuxfKLTo3AMMrWL78LlrOxkQBPSXt6QR4L8o0DLCOmoH/LWfBTT37TAYJ?=
 =?us-ascii?Q?dx5DIfHltR0tUBMtuk6cJxtVhkMdRD/XHU/M35i1IobVVsqY84gRX9FUrqlZ?=
 =?us-ascii?Q?BOXlmvobKDre9iIpTyEelQmqh7qMZtwbFtmjYyBNW5RMmekNeK8nceUSk9k/?=
 =?us-ascii?Q?fBSjtBvmKEnn1sDoZ7fGFflI222jMv46iBzFEdhn8RySqOzvWsn/c0+wabfk?=
 =?us-ascii?Q?5yfYeAW52uVjzNkMmn/jzDPVu67B9onrzlhAUJYS3dgtZmdH0KMnk4Kindoo?=
 =?us-ascii?Q?KpfbKAK9ZzQju/Dx7bvYcyDze4FGLl9bdESpvjQoRqDFV3PXfPZdu8CbYaMz?=
 =?us-ascii?Q?yIvTVHvJskLZpr7snUkXClTDu0Wt4kVqGBek75lHiFvMtfsLyEztbjUNV+y/?=
 =?us-ascii?Q?cbTZ+AsqvgA6jCxzT7gbIqHkGu3kId0ngFWDEZrGMRKf5YxIx2GtyOpzehfl?=
 =?us-ascii?Q?Z99qtoOf3T309QV6M12zjNbMDQHA5t7aBoMiKhfPGqu1ZdOW8oB7aEmuvOsk?=
 =?us-ascii?Q?ev1LdTd2g0qL7tatvlV6KnKB3yBi2JByhwZmLqBWAr70E2sa25c7CwOl8yll?=
 =?us-ascii?Q?BlqW2kF75mtj7u/bbq/NfnCWCJRLwI9OygEfHn/EoQYrxVAEEAb3aM7iYdgA?=
 =?us-ascii?Q?BLJAE97xfSa3VQRmB3nv0JuLqOTLloPI/NJr/B4p8MDNSeEHu5iUT1gsvabT?=
 =?us-ascii?Q?9T/E7fZcrWDEje/pfQPG9vgpBnbaVyE0W6cEsX9/fxIR1mavogmMrUlLS7s5?=
 =?us-ascii?Q?4YfVYg2Mx50+tX+cOSaGciVTUBVfhcFW5fJgoXKW8MUmaL5X2L7a2JrT5TSB?=
 =?us-ascii?Q?tYnrnvdveDXCpAv/bNX29YtVf8IUU8HRiG+C8P6WMuBAPTiVQl9+HobZsrdm?=
 =?us-ascii?Q?8g1EYQV+xWDv1ez3SPat/9JP2qn4jHkag2sumr0wEAREIXPJ9Ax5I5tJAA2u?=
 =?us-ascii?Q?GKDqo2SVkPQnXhBJ6UDIjP2xjOJaZSfzMsZKkvmlXGJeHirORlIf/7g4p4KI?=
 =?us-ascii?Q?COJFl9IG84GedYHB+UelwAPZnnRQcexMNw1vpKI1JThBh72MVieILJFC6RGN?=
 =?us-ascii?Q?K2v21BAam4NsbnI329nOtOQyoFhVKHH4HWikc/iLP3OZHTZpVHMuR4bYfSVE?=
 =?us-ascii?Q?EupuRiAiipAj1N9SFO/lS5T1LJkTl9kEbT0XEUsDJHbl5/YTjXTsI9xaS36g?=
 =?us-ascii?Q?oOop0q8EO5YORlNTT7o93SbF4+YA59iVpG4tAs8ekJ+3gs53H9AFVjdMSjD3?=
 =?us-ascii?Q?NJBpY2OI7oMBgJneO67Qd+M8+gaZxuiRYy/QlMtPcizn39BYY4/rezUM0Jy6?=
 =?us-ascii?Q?8fRvr39lhqWrSDCDB6o0iIBbf5B5mxnCs6tNW2rNoF8c0/Ntqt0UoLtZMcQ7?=
 =?us-ascii?Q?crWW0GzsdcLE9R/6sm3cv5ttQtfJ5VtLGJzCMQbU1ngFZo04ktup?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c778ce5-0a70-419e-b91d-08df51659244
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:47:59.9386
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t3Revi1WJcE7bOws14Bf0qzVLpBzqXljbUbQfnH9zzQNLeF9IfWXtPTIFC3nm/0VI4hmocAMcEhFQ4S8CfSfNL8g21qOi/AZMV5H4XXU9bUWQROtt+ixCSgnpCBmbbys
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10764

On Mon, Nov 30, 2026 at 11:47:14AM -0800, Daniel Byrne wrote:
> idxd_evl_fault_work() returns without freeing the fault object when a
> batch event log error entry has no completion record to copy, because
> the batch descriptor did not request one and no earlier fault in the
> batch failed its copy. That is the only path where the worker has
> nothing to do, and the only free of the object is at the end of the
> function, so one evl_cache object the size of an event log entry leaks
> per such entry. A user of the work queue drives it at submission rate,
> and kmem_cache_destroy() complains about the live objects when the
> device is unbound.
>
> Free the object on that path too.
>
> Fixes: 2442b7473ad0 ("dmaengine: idxd: process batch descriptor completion record faults")
> Cc: stable@vger.kernel.org # 6.4+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2.
>
>  drivers/dma/idxd/irq.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 65f3e389113c..9210a8a148fa 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -264,7 +264,7 @@ static void idxd_evl_fault_work(struct work_struct *work)
>  	}
>
>  	if (copy_size == 0)
> -		return;
> +		goto out;
>
>  	/*
>  	 * Copy completion record to fault_addr in user address space
> @@ -305,6 +305,7 @@ static void idxd_evl_fault_work(struct work_struct *work)
>  		break;
>  	}
>
> +out:
>  	kmem_cache_free(idxd->evl_cache, fault);
>  }
>
> --
> 2.43.0
>

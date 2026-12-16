Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450001;
	b=g3m+8kulDeeQEpO1Nr0fN/xn9tzhbB8dwOlLkQwJO3HwKRbeXxLvy4nPd8/hiP0JSiI/
	 5NFK0Xjdr6vUUeNa7kwj42HFxurUghCzs24orpCJJQC5Lqz5ZYUoKoINJ1j4MbfylBiuQ
	 tlo5Lkg4V2WGnbMWnrXstcTTp7uYzUSUSE5KmheRDyzpzFIM08NJJeBBm4HTwVGMEOtVt
	 fyRO++Ilkw+KyYq3ZTm9IVnzRxpwjKbfz2YethhU7BHnUm7B3FGtmbLsRXGgIB1I2uFCR
	 RIkJcCHLOAel7Q8Cbh7QkobwjdWeAPObWSqBTbFS8RpjB1h3UJB6R7KDjq8x/8Ulaqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=pjf3sGTKhH2dCWgWzIY/VcKRBx6nJaRmnZ4AWzsxskw=;
	b=MbKB8aw2WUn2NsrXDepbIt4kN6ZU5GSXjcrxdij2+SRbFRde6dxFX6kUm/04MSyoXU2j
	 FYZwr17iTCP7O0/MMrVraok2UvxReIHMKVno99wChZzf7lV5UksILGMcZC03GjFaHzS8i
	 NMskbZcNIlGVTiGo4Y5LEl4f8uk1Ia1dllC8M5XRIXMLnaWw0TRCznwn840eZp8KOkoPc
	 4YL7zXapf//iG0fR9AltdoeyFzMMQvrR1LGo2wrU3FYZirI9sAUOBL5mb/MtoghgjtsmL
	 EXFz4b92XE/qA63aLI2lVfltzX9KNaeITm413w8pjBg/F/xxHfT4yp4s7kkPsG35c1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aAxh1sdy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.45
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013045.outbound.protection.outlook.com [52.101.83.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E30D606A31D;
	Wed, 16 Dec 2026 19:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E30D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aAxh1sdy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fCOvuTaaE/CVsMRi4c7/7VdP38DmkesITM7ykiidi9yqf/vz7Qfh39JOdh2qKqMBmDdpVYpcuvgWMWjNPCjreiQEiqO/RaUwNRgYoaGC1ENMCMF4Tg/xxi6xbjf6b3TqmHrAVNHviu8qQoJKWvtUhn2FTIj70MrOOQT4nEpXf/zai5+eTKf943lYUqV9IudSQM15fUZsS0nt5b/6L4GTpEMdqg1fNijSwTb0wHkD7H2+5iFEuoRgJcYEh0cFUjpEy9BJjw+td8WM21N0X/sXWF5Hdgr4d4pydvAU08mxDsjrZtITRrs5ttOV+rco46WjNRBRJe5DQCbY0CxIk3B+1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pjf3sGTKhH2dCWgWzIY/VcKRBx6nJaRmnZ4AWzsxskw=;
 b=K3J2cfIbLfsvntjCDX7bN7p6UKDg49F5OxSQBT9R1IWbZnsU7mlSRsUaZP78EYqaDs4jS30MZU0oOus27va8zCEdciU3sZmOhFewijIzcjuVw/90/2RnRaxOAdpVCzF97BQc6eDIAdTwG4LVcJOeC2cWRwP4H5lA45XJJrbFtgWdnr0bvnKtxzmWOkoA/k1DBsezqsI/gBTrsTyM0Y0ZQHAU9pxxUDs1ZAAfnHENWLTerhl0zjHWBbNVphYJOkudSj9c1PrYKHCMVbyw7ixeplGplZ+8XOIYasLOXJ5NRlbKto/JnF3Q+tJSDQFXma1m1lemk19a8ytVxtQs7QYUOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pjf3sGTKhH2dCWgWzIY/VcKRBx6nJaRmnZ4AWzsxskw=;
 b=aAxh1sdyEBoERzByIE37dltaQhBjYYsze8QKVBZM6M6ofUe4H4eD+KP+2LilnE2iG2YlrbMvOvcZ8wt+pUaT5CcTUL4RSeXo3iFfhcau20vYdP3fxlOTNXRWGi5U2dbM9S+yamyGD5L+cO0qYf69xBVb0EZ28UZlQMydDuHsVrzXVANGhSxrarz0vT9JeAG30DqzgQiVvBhNjNAHm7PxzUpoIsXig+k7oKip26nHF8FuOaNFNAZjrCJ3KRhNutFxVEx3pKtmqC915r2jU6iv2tYm+Pxxyklj+lXqZLbsgtEmnza9r4OWiUELJYcyUGfXoqL6LTIakMQbOBGPzyZZjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10740.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:39:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:39:57 +0000
Date: Wed, 16 Dec 2026 13:39:52 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Akinobu Mita <akinobu.mita@gmail.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 8/8] dmaengine: dmatest: Avoid unsigned underflow in
 min_odd()
Message-ID: <ayLpCJNLfWLvZZHQ@SMW015318>
References: <20261216191002.2963792-1-lee@kernel.org>
 <20261216191002.2963792-9-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216191002.2963792-9-lee@kernel.org>
X-ClientProxiedBy: CPH1EPF00000548.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::646) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10740:EE_
X-MS-PublicTrafficType: Email
client-request-id: 34bb5f64-ffca-409d-9eb1-3db0dd41a518
request-id: 31f76532-744f-4787-b8bd-08df5bac5d51
X-MS-Office365-Filtering-Correlation-Id: 31f76532-744f-4787-b8bd-08df5bac5d51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|1800799024|376014|56012099006|4143699003|11063799006|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	R05CRwDjKkgj+dE9otwmkLqMGCBP1uUyOSazY7kxK1GnhZss99jK1IrDOnu/E2Y0laaOdqau/aYAO2G++DkihMaRdo4XKH/9NBT9oLuE2+iqcpoqnKPXDLz80KBvMWqhezz7xTq8yqtx0Py7CKWe3ZLOqwlWOje5hFT3/jm8xphtF/VeVUVO39As7w5fBLActwsUB0h6/Bi1mOmXQDL+sQIC/cq9rNYCMtxOVhsLPEWWmfLmpNmlXmnqYSU9NX9j8ALF8x0wf8CjV7mpyJQhTKzKe6GHnDLoRurbUWkOQCAG7+nBz5LRJFd+lIdD/ZiEBHy9qv77RsRH/cGA3E/8QNCc/rYVNUj1Yp8vcdOYOAeB64pA3yxBQH5NbvgkvpshMoNv0SeLBHo1XhPjma6OEjt8uCp4+UsCKog7/tQnj7uyWH0QuzylACUmOD6/xF7D/WgLI+Vt/SJZrhh5Ms2mHs/1HsDB2+B+au0U8Q8739DHrpR9u67f/09c9ctvhQzuu7rXA6kSacH8IApr1cx//d6rdk8lkGeEe+zdpyKA0+islczm8pnH9ckFS+YwnqB9i9hfSVBdmVsmj4USSciQCLrd6nfujW1pwQvu0ZwA0XE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tc9wqdj1kpTds7GraPS8LpkieYg0iDCDKl4ejswEJ+kE8FSvAznxeNGle/yh?=
 =?us-ascii?Q?MO9OuSpCSisJri1NVmFpt7oLliuRMtqtoIMXXeyc13jAj8Y+sOh9fVeiG5La?=
 =?us-ascii?Q?G6ATT6c3aG7frYH3aAt/xKWAvID/VtXthc5dYYlycl6SqjJ8go/P7UrpW8W8?=
 =?us-ascii?Q?rQJhf6SB1Z33ZBZIp66mopHK+pA4UWKO5tS0vCdeoVsd/YwKPQ1x895suNp4?=
 =?us-ascii?Q?BxdN+jjyuVAC6YkEUTocxrDGMeSHEAHw7Q4mHSVnKXSWFlHjk2gpbG1Nxygq?=
 =?us-ascii?Q?qxb8GpWxdejuu9jSiL3HIggpwnWTycV7NSQvNeMXo5rP964R7XnBevJyjUJi?=
 =?us-ascii?Q?a0Hx5syeLvQakdbKqCCKQGoFtLWFuA+RXG07obqCFbEkEgOxi6WAUGJxRce7?=
 =?us-ascii?Q?z9kjFHIRiKBvuT4B96XxRepoxUZja47QMjyJypMzqBLRka2SCCXSz/+yamFK?=
 =?us-ascii?Q?mMmytLtQeMX7xZaTebnrgJVvuwYyQTP6/F8GmgbUmH4bMXGgQy2DTKFpWjUv?=
 =?us-ascii?Q?iiC3oc4LQRudy1W6CcIcGbgOfWJ+95gcNCz0mo31ugz5t6s6thjv0XsYggWK?=
 =?us-ascii?Q?PcP1RRyThquKwIooNQ+9zHmYtOCNFVB4x+2OsXvDa6nYqD+Wz+XFnx9qxm4E?=
 =?us-ascii?Q?uSbij2FurKMeN21wMzThHPusyVa7g/X8GsJx1DxKVOXq6ETZ0A+RoqDDsgMd?=
 =?us-ascii?Q?5MV/xapE694Pa86aH5wwCDIfp8dj1uxBwWdzAi2eojzigOrp5i5QeLii9wRQ?=
 =?us-ascii?Q?MXPmfuS6T62oyvG0CN0ZmpCx7D/jQyQbmf8MMVi7cdbuK71/ygsB6Yj8HMAe?=
 =?us-ascii?Q?1xX65YWAbQiuTCCIrNK9HUw5TG2qbQM0e9EfJJZYcxHO+O9mLoYFT4Z0w3mm?=
 =?us-ascii?Q?Z+ev3AQvBVQiwGvfxVQe8ddj3C7ojcMpPZt9G3gzXTIEzx6q/38beRPF9PFd?=
 =?us-ascii?Q?cSCPgPVVWdapmnz2HF29Usf9or2NVGXqHD2ITpr1jqkRIiZGzSgy4s4AyX1K?=
 =?us-ascii?Q?Jq++jFJDyyD/W86/HLsn7QeJZf1Yf7Fe7Df8I/je6By3rn/6x7o46xLOnNJT?=
 =?us-ascii?Q?TGYqYyBbnkSpFcGDjfGG2+je14eTgfV0mMjgt1qkrjUx/TP6iQcBt4bFf+If?=
 =?us-ascii?Q?YWv3Ic6S9CU/xMmHZU5gJUlS+bS8LLuCe7aFy0EsWyfHhjDO1eMW4bM0g4Hd?=
 =?us-ascii?Q?4vz6tt+MQfjKATZ+6tqiP56o1BqCYf15Oir5YTYXULEJcOUpHB0k05oqjAqI?=
 =?us-ascii?Q?Hht5s8jdB0K7FC7SNtI2ozhhWW5cyx68aYek8kDCGVHbwp0J8lDoFgmFoobK?=
 =?us-ascii?Q?ButqwFIw6sMZ4Rb6Y3ft9Xmbt+2CuhkO3rhoZ0ObKZmP3wfO8QeNwZ6b5EDX?=
 =?us-ascii?Q?jAz/CTs9kIwd2wIhrsVWGo+B409uYfi0ZrElWA5ytMZYHbSu6955q+9/zfUi?=
 =?us-ascii?Q?PioqjJ796HPmRS1V3+a01HC+fLuJxsx1K2PVajk8WMXxOTyU2WpnONAZhI7H?=
 =?us-ascii?Q?a8gFYZcp7W3T/OAu1qeC2M1yXWC61Eo62GuzU2qSQWG2tHQEpYFM1eTWtvas?=
 =?us-ascii?Q?LSfoNqbUBcZoAY8Zb9hBljzlDq80dIliOzFljnOd6CeVXAHSBmp0+NcdCh+I?=
 =?us-ascii?Q?L9lc4zIQyDkLUk+R9fBMhFpK7clYw36ugagqrnSthNMWmYDXqb0i8kBX5ov6?=
 =?us-ascii?Q?kcGuWPyQ4HM8JJK7y5zNfKRC6TbGFU758RdT/KQmIZN0+xuZsbfJdVooQzXt?=
 =?us-ascii?Q?2OOh90Gz8t/EBjERxyAdVVzPmgXjSDXdgNM7kLmI9UghseTH0u+w?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31f76532-744f-4787-b8bd-08df5bac5d51
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:39:57.0045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Iqa94bEcqI32kFwX+D9txApbz22Ubcvm2/wUDYChvCpiLcXMaW/met+FubvC82nOTUlEI12HAIte6Y/HaonXv5r6iVqKBqze5iWj8gZAVIOwj7bzYy1ntw9FD/eDA5oM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10740

On Wed, Dec 16, 2026 at 07:09:11PM +0000, Lee Jones wrote:
> min_odd() computes (val % 2 ? val : val - 1) on an unsigned int.  When
> val is 0 (for example, if max_xor or dma_maxpq() is 0), val - 1
> underflows to UINT_MAX, leading to bogus allocations and out-of-bounds
> writes.
>
> Return 0 directly when val is 0, and abort dmatest_func() with -EINVAL
> and an error log when src->cnt is 0 (before allocating pq_coefs on the
> DMA_PQ path).
>
> Fixes: 8be9e32b310c ("dmatest: adjust invalid module parameters for number of source buffers")
> Closes: https://sashiko.dev/#/bug/linux-9e3609e3-36a6-4773-9317-c216e1791213
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> v3 => v4:
>  - Log an error message, return -EINVAL instead of stale -ENOMEM, and
>    check !src->cnt before allocating pq_coefs on the DMA_PQ path
>  - Drop Frank Li's v3 Reviewed-by following the code change
>
> v2 => v3:
>  - Rebase onto latest linux-next (no functional change)
>
> v1 => v2:
>  - No changes
>
>  drivers/dma/dmatest.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
> index 2ae3469397f3..f66732eba995 100644
> --- a/drivers/dma/dmatest.c
> +++ b/drivers/dma/dmatest.c
> @@ -457,6 +457,9 @@ static unsigned int min_odd(unsigned int x, unsigned int y)
>  {
>  	unsigned int val = min(x, y);
>
> +	if (!val)
> +		return 0;
> +
>  	return val % 2 ? val : val - 1;
>  }
>
> @@ -640,15 +643,24 @@ static int dmatest_func(void *data)
>  		dst->cnt = 2;
>  		align = params->alignment < 0 ? dev->pq_align :
>  						params->alignment;
> +	} else {
> +		goto err_thread_type;
> +	}
>
> +	if (!src->cnt) {
> +		pr_err("invalid source buffer count\n");
> +		ret = -EINVAL;
> +		goto err_thread_type;
> +	}
> +
> +	if (thread->type == DMA_PQ) {
>  		pq_coefs = kmalloc(params->pq_sources + 1, GFP_KERNEL);
>  		if (!pq_coefs)
>  			goto err_thread_type;
>
>  		for (i = 0; i < src->cnt; i++)
>  			pq_coefs[i] = 1;
> -	} else
> -		goto err_thread_type;
> +	}
>
>  	/* Check if buffer count fits into map count variable (u8) */
>  	if ((src->cnt + dst->cnt) >= 255) {
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

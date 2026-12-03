Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320220;
	b=YbvVmkbspJLaQv4VOw+mB8+N5zFoeC3WRjf/H2+WT6Ab+Mu7liaLUEuX/fMEulPv+urw
	 nt31VEzzjI3r4SsTZbWv1REK8uW0V4kaqCSu6OU9jjiEoRBSwGBrhfHFhwEHhjvm6gjVu
	 DkEep0o8xUzVOaIXk5CziL38SF2OsWsFxFUBp6zjwuSDRq1gS/R0QlYom7PVNCjAemXoQ
	 0VMJYdJFDPM93PWCd4D76SX+g9lki82Jny0DKLG+bpr0Saq9kT5iA4gyAOcuKUovoFec6
	 qM//yGH+IRT/ALAV36PlWAkzlQM9qPqYJUcToanv2CDdUSd1KTU6icoyCNnVKLacBOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320220;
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
	bh=FZyrcNCo+ceO3iTz1oUTsWzJTzxr5Sl7YITkE+0qxY0=;
	b=tcn0vi10gnQ099YNtf/Ik7lzPOEs2a2wxpDzU+PDqcI3ErfaTqXhZU3rB/V0yrqmtHfE
	 PEO84ayP/C61kqBrbn21TDB/022O7OkNqgrM6zG9b6pqQdJYdLVc5KMPp1Yw13QUdLC0g
	 Ck6ClfQuWfulU4/fFW5Wwfm7PTa6TfwSKWuPhkEwYw0BmyA5Rb2lrV9G7QRgx8SSYTMqS
	 /izo0TeV7dDnMIblbeXYmKUOTngh1tmlhink6wSKkjW1gR5Ra1Cj5MkmYSv5OMCH+OUYE
	 jSwE1k286tg8aADsX3jh0S3ZR7M47mQ81hE6h/R8eMqzQP5zHipT/E8VBsxjxP2U1ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MANPhvIu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.20
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011020.outbound.protection.outlook.com [52.101.70.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA638606A322;
	Thu,  3 Dec 2026 17:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA638606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MANPhvIu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eek6617NoDZSof5fH4S9FCCmAqVJGF2KhDxJ8st15reNw4jYtrYBovxDgJy7mSo15CnSaFnwzkkk6hiWbO6obIjzygEkBSqZngkmqEgFQ5iGvUEA8E6V+9OtjQ70SmWopsVj1IW/XWrKHcOLdf8sXom9cFIwVbnVME/3daTcAmqcqz8megbJpcw6wRNX0RKUqxnGkNWtT7LSJlKMLYllSr85YcwmzQoWbcfu70XMdxiNWl+DXTIkjFVMqzrfw7+B4srqG7RTN8las2ItvGmqMlmHDVVZ0Nr04BQHdp6NX41W6wwVgpjXrg2oXuBVm74rinuhPzO4eJWyUp7QQluzEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FZyrcNCo+ceO3iTz1oUTsWzJTzxr5Sl7YITkE+0qxY0=;
 b=fcHnQvBG0XiHl1BPp4Lj9V3y2hZqY7E/ahrV747wdqeWCzv91aTNFDPhZjNSeczvxaiD3unOoEhw2VglIrEAy1FQi60o7b+LOgkk43WbVprNXQXSfY1cTXno83E4Esmr2iipDym5c9hbOQzUaYY4zb4B+4cX1BXLFkTizDns6BUjvrDAJnE2YeyHOe/8fFPdvZyFOLo2i2241fDbT04OrZwv0/b7WJE1sF8tbkCVEZviWPVkUMJmD5MFWqSfP7jUfabwZ5Y7bod69216VRqJaRpt8B8GpM7Sq31/uGNZYjKInOgsZav+hCkBy1bsmZqLdc2rtip6D6e6022tX+9xnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FZyrcNCo+ceO3iTz1oUTsWzJTzxr5Sl7YITkE+0qxY0=;
 b=MANPhvIupH92QV72K64J8OfkmMCYBDQFFP78rfv73o9zE+2FinOelNHmuHZLaScg+N3Ldem/fqBcNzCxvaUj1x/Yvzn7VV56FhzuIimDkcEIY3bvo/9PWAMkz+w8sxcT9G3mN1wxOyzg1T0b8CmjdXflg2LuVKuosPIsh1YWyzrwnelsK5Dqo4GLEqzQw7PQqmVtgtaJK61p6vpcZIyTd91Au2azG0wdiy1smhTG86R5cUFYYTMVNgj2O3TAtWCbUpPOkJ4eoCBL2IdzX64V09A1P0ftmDr26FJTzQqQRzG5sk08At19VeksWnxfp4h6IzUCkRZE582y5edH8PTljw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8626.eurprd04.prod.outlook.com (2603:10a6:20b:429::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:50:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:50:17 +0000
Date: Thu, 3 Dec 2026 11:50:10 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 08/10] dmaengine: idxd: read the event log size under
 its lock in the setup
Message-ID: <axGr0kJbfS8v3uIV@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-9-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-9-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPAP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8626:EE_
X-MS-Office365-Filtering-Correlation-Id: 5430d36b-977c-461e-f3d0-08df5165e400
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|19092799006|10067099003|56012099006|11063799006|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261022075727099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	FRcPlCzh+Dvh7xwgJGdM+81PwpYXZkFGRAXpjbu2jRCe6OVCDW5azqfIcVkNH0+hcnfrmUkbVmf3pTMSJDcFOzpOIv72MEE4JStwUayrN59Hx09rhYlJL+A9rUE8uQEW6LekmTtz0TMplmlbxmx7QdI7AecRx8oa2J6mGiRJw5IddQhegwCqlHmEpg8jXmhpfCSvisN6rKXv89oFCHs++0mdnimZfDzU82YI1rDt8M+nFszcrrf2SxusFVCl3UBTmfcKDWhjCE392lCf/uyfzejqJb9CIjvHAB5KQaUya/qFVqA9WZC9wUTyoErDu0Kfxzt7wMd1saQ7H8CVAp9hEIiqwAM49EFertqhuespID0yt6NdzGpojTKl96q6wuNg/Ydzm2SY1QJHnFfOzDoHUpXjY85WJQu/cIiWEmu0N3PquMz2BOmcYntDNqgr6cviFL46rVCxxtHPL/Xl055QWlwEXBOjJIMbdcXZuebIg4hbA6nCpwNAvU35kIrx7ykI83Ho66OmPqItdrWwfVqe+W+Ah0mcF98X2MIu5k/AdCBAsui666sIV2qjvvtf0ybvRbhMGnIq95OpwrN03K/TXDjeaTqGQydIakDvqGEWhwXvKmtgI6IaKGdNntYbRcFgwvLSktgquLJMCQbwn89HMdqa4kXMgyWQwJditXZEq+8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?k4S1qoL0iTNU7ZcaHjPgKRLoYGUwiTx3eMtb0TynmBj0u8aFg8v4G7TOblXF?=
 =?us-ascii?Q?NbKWfkQkhW0ZM2jz1ZFdva34n/CjzHYGfQfuzky1zbQBC44hfBMqnsVuLfvZ?=
 =?us-ascii?Q?mUvVlWzdiKjQUTfvVKSXTA4k5nKdatQJCrBudVqgISppWsU7ApkMNG4Llz9C?=
 =?us-ascii?Q?GBMC7LddSNJaIUfrR+eNoihrdgVQDLZgOSFGqE9cE+FDIQgNCRlTIMYK/RgK?=
 =?us-ascii?Q?Vu2av1IVFVAc5vlwJhWXuZC17uIIvTieP7EsILGsvyBemB999V/ppoz6bve4?=
 =?us-ascii?Q?5XaqKgHCZnA8BRY7x/VtWti1kaemPufIsxu2uMS8SVUqSrCv/NGoqiVUPxed?=
 =?us-ascii?Q?zgv7ikXN+SSt+IsGc+NLTtZBQJCXbeAkvKn9IN40sBRpi/LSfszd0PWdEjV8?=
 =?us-ascii?Q?1CFgLPcnDIvaq1Og4Vn/6zDG3Irr8JXNDEeiAOiTpH8N184g+9HEhTxlG+p3?=
 =?us-ascii?Q?sciIHrrnpcn4wModvL+CmXl5O14PM1socQXpIVIr4VxfKeV8l8zeh3c+V7bt?=
 =?us-ascii?Q?+OsLf29wFSQ/u2f9XSv8LJEpjE+WxB7JwvX/0DwBhBiuV1iDWlgqvGqlfq9m?=
 =?us-ascii?Q?7OF+X112H70E/KX7xhHbREb9jIVqHVAUk8EOoEBTfl6dNT/U3PxhzBiMbwgS?=
 =?us-ascii?Q?BBoPTtT4BTbkk/SCMZdgDtqrFiJhAvHlxAPI7uqcCcDM0RS1w3Zs+rii3AdJ?=
 =?us-ascii?Q?pc2vX1BuFZgBMEsJOHy+aWhmglH9H1cUMjt6aSP6xTzV6vNrv2n5n+ncSedI?=
 =?us-ascii?Q?Ha9RJoKzqqf2S5pESd8mpY4YJzDXfwgaE/XnBLXVO0P9xSSi6YsETknceVJ/?=
 =?us-ascii?Q?Lyk5/HeOcfmQ7GvM+fB+P/0nqPxzlD8LiCAm+HY9e+tsj44oHaySu9P6kwvo?=
 =?us-ascii?Q?5oshNQs+F5ifrSRlWtW++fyjaIIo9GFbZlfQQ6QRPlFVJOmBDLt6qOgDBuWW?=
 =?us-ascii?Q?dUMPLvJLsheEMyLkl+Tn/ODQBwJSx0OKobDd+VltgM/QZOFMFDi/vcC6CJFP?=
 =?us-ascii?Q?MVS3F7X1YAjNZzTur71ysaI8ErXL+TBiYGNkvQ+kZt+UeYaYaEMH1WXg4ZFj?=
 =?us-ascii?Q?+aOVP2X2wLOsFYR76DKdMIDJqlMT/2qzTaVLpPiW68obP5k7tvUT09f+9KCF?=
 =?us-ascii?Q?9MtvnNn/wpx5SNK7r2JEb07KVJMN0Cqhd9PldQ660xD/enpYTUlx3gTtHvZW?=
 =?us-ascii?Q?xbCC/eujLbE/Q0+BlwduDgwokYn1mywaDy41tfmeWCMCCkBKc46W86nNf18/?=
 =?us-ascii?Q?yZZjr6YQlZcEB2mZfRXQ0ntpr7yD07ZLPzd50pDIEHhSPoGNsiSrN8EcT/Tt?=
 =?us-ascii?Q?FkpZM+CnFpDf3T5nMLEwXyiYp59XBScc4bPblVTgrANh/ceVKoUxAk1xDFoU?=
 =?us-ascii?Q?FeG6lx2TSbwfyAKM8zIRPvjw3Bs17EL71D8Hsdy6k/EVNCgYgU8Ns4Ekf0BM?=
 =?us-ascii?Q?FA0/rmUVgIDmNYwe2Nx4b9hFBmh96Yr0fQTElixSWA9apY5mYdV+Sgl/1h2A?=
 =?us-ascii?Q?E/hcglYrhdDdLmgN9mV6Vl6N6jj4LTa6EfM09eF6iVQ3HFkAbEFMr+VGI9cK?=
 =?us-ascii?Q?iWwayRBiWhnUDO6B+ePJ7daZP7UJzar2sBNgx5Kl7yBLMh2sP2dCzVR8n6iX?=
 =?us-ascii?Q?ILePJiZA6GerM4jSQ64cuYqHE090xRoAs4m8jX/4wXHygRcjyXzmaoewZ+lG?=
 =?us-ascii?Q?pc7r/j8hvpQXTDfmw0APeA5U9ZhJehAFcrgoOOnTQMVtX6izfX1DKJ744lxr?=
 =?us-ascii?Q?v2XMBE63tJtu/cGScvaiJ8QWYz7LnP8/WiGLYYTUkh9nEOoD7XU2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5430d36b-977c-461e-f3d0-08df5165e400
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:50:17.0887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s2xQaNqOV5+deMlO7JCI3zfDBPVCJsuKZg6Rgxn1cFS44TciB/8zRVyO5dDUDIA20ayFX73U/MZGWAPblz0BYz1eRzKqN3m7M5i1lk1/oVVm16lN7U0P3/w6tdxi6J5N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8626

On Mon, Nov 30, 2026 at 11:47:19AM -0800, Daniel Byrne wrote:
> idxd_device_evl_setup() allocates the event log and its bitmap by
> evl_size(), which it reads before it takes the event log lock, and then
> gives the device evl->size, read again under the lock. event_log_size
> can be written until the device is enabled, which comes after the
> setup, and the store takes no lock. A write between the two reads gives
> the device a log larger than the memory behind it, which it writes past
> once it has logged more entries than the old size holds. A write after
> the setup changes the size by which the log is walked.
>
> Take the lock before the size is read and hold it to the end of the
> setup, write the size under the same lock, and refuse the write with
> -EBUSY once there is a log. The log keeps the size it was allocated
> with until idxd_device_evl_free() takes it away.
>
> Fixes: 244da66cda35 ("dmaengine: idxd: setup event log configuration")
> Cc: stable@vger.kernel.org # 6.4+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2.
>
>  drivers/dma/idxd/device.c |  8 +++++++-
>  drivers/dma/idxd/sysfs.c  | 10 ++++++++++
>  2 files changed, 17 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 83665f7d8d6f..d1a8ccc14bb4 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -773,6 +773,12 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
>  	if (!evl)
>  		return 0;
>
> +	/*
> +	 * event_log_size_store() writes the size under this lock, and only
> +	 * while there is no log. So the size read here is the one the log
> +	 * is allocated by and the one the device is given.
> +	 */
> +	mutex_lock(&evl->lock);
>  	size = evl_size(idxd);
>
>  	bmap = bitmap_zalloc(size, GFP_KERNEL);
> @@ -791,7 +797,6 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
>  		goto err_alloc;
>  	}
>
> -	mutex_lock(&evl->lock);
>  	evl->log = addr;
>  	evl->dma = dma_addr;
>  	evl->log_size = size;
> @@ -818,6 +823,7 @@ static int idxd_device_evl_setup(struct idxd_device *idxd)
>  err_alloc:
>  	bitmap_free(bmap);
>  err_bmap:
> +	mutex_unlock(&evl->lock);
>  	return rc;
>  }
>
> diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
> index 6d251095c350..bcd74b1d948e 100644
> --- a/drivers/dma/idxd/sysfs.c
> +++ b/drivers/dma/idxd/sysfs.c
> @@ -1708,7 +1708,17 @@ static ssize_t event_log_size_store(struct device *dev,
>  	    (val * evl_ent_size(idxd) > ULONG_MAX - idxd->evl->dma))
>  		return -EINVAL;
>
> +	/*
> +	 * idxd_device_evl_setup() reads the size under this lock. Once a
> +	 * log is set up it keeps the size it was allocated with.
> +	 */
> +	mutex_lock(&idxd->evl->lock);
> +	if (idxd->evl->log) {
> +		mutex_unlock(&idxd->evl->lock);
> +		return -EBUSY;
> +	}
>  	idxd->evl->size = val;
> +	mutex_unlock(&idxd->evl->lock);
>  	return count;
>  }
>  static DEVICE_ATTR_RW(event_log_size);
> --
> 2.43.0
>

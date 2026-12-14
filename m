Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289357;
	b=dojzFsmmUptiWr557ZFjL7AxzkarlBdUONfiYDjbhYqyNDS0avjMzIN1uwrfjD8Fp4Zk
	 DbF4zH2/Ib3FutKrwFl/+aLmrcH6rQrVoxj1Pq6k7Jtbcrah1VVy4al+7U4i2EZCyKrAU
	 GoYsSld4S+3JmkhN7HXiEyyipuJmKgdeHTAkM9vsefODjILYnBhrvoe7WGJP8SX2CZoR7
	 8WKDzZlj/c4au8rL6jgnhvrJG8RCkrxaIikf8oHmfavBokO+2ufjaa9puX8fyY1Okc0B8
	 scF39S+QUazbHkBkOEII9ZzIVTObTF/MxnyWNBU9B0ARXC3QNNoUoKvDFvFqFiaRtQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289357;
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
	bh=Po9euejxybUaOSXvNfhIbNSXAdb+/p8SFDsT2y1OMpw=;
	b=T5C8d54Z5SaV+linMhzCS4CSh+v5x2P6I9pK3SAEAFXsARJf5u6ol6ALdr7pWVg+FBqx
	 p21DA81PbyKY3wGuuKAcJdYs2vn7fSEirZ0l8IBggLnqJb1JpXm/slh6cHMStYJimcCB+
	 zryWtz90VTik83Ld2okYndaC3JvTyQXHieg3j0GrYSixZA/C7JC79Tvq2xAoZFpeN4Szz
	 FHQHroozx3dbqTswVmLkMG0GnLDhxo6GiB9NjsLKkevV9hpexdtqH2W7l9h94knv08X05
	 Ak1l/0QdKIyuM66gzyMfCmVQtp8gAsD7uMVV0A50RqNLkUVewQ68ttbi+bYZaigycwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CzCZGvpX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.30
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011030.outbound.protection.outlook.com [52.101.70.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB8F606A321;
	Mon, 14 Dec 2026 23:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB8F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CzCZGvpX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QFZu+RdzrK9B2a2CUceqaEh2rqKIq5jCdIGidc4JHnXQR8XMYk5G44T0BRl6lZeEKOFON/t0H6zsrsZFMryrX3TePo8ud3K6ifjoQ0uqkNRXv75iz3Udpasggp46asobaVSp2PgFDngXrhjXv/Q+pxDVvZ04Ye6cEGs9eNXJlYPKPiV+eTgUdtjrou/0YygZvmX8TaFeuHrsm/R4dHrdaO2ZAJXKEZLSb2GeodMI66vaF8hFrldPBs5vtxoYiaGzDcefs7vKMty7h4zlsvzAZ8Z2c9LcDYfNRZI+oJdP29UECEr3eL+1DYSBsrVLeV9oKUPNkIwpPtNCfeL9eGqNKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Po9euejxybUaOSXvNfhIbNSXAdb+/p8SFDsT2y1OMpw=;
 b=BHIOTNq01N04HEzdv7YtWtU2l9wHOuXRmatf/TPE7nJ2IUrhqMeg53C2RWWbWC6iDEDI3mmUkIuRoLiCFyV8TPDuGAeBH9Xh81ej4V8scYrW+FWHyh0wfy+bTUFZA4IGwNOswSISL35zJr0w6rOl/JIrjji/wuaYnGl4c78RrbGnj3Hk5FMxqWmkYzDDVNRE6TgMzXqRjKEevtxNszOT2A9ewuhEqjiIm9xXNIVtIHbxu791CSl/8YzzEcZemLZt4/HAKkuwAe8CuTj2JWnARiYLxfTeXmKPipDrH1BQGw9qmhtkaLagePPflQ0h3LrewveiuCpOxMxyF6WR/1PHAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Po9euejxybUaOSXvNfhIbNSXAdb+/p8SFDsT2y1OMpw=;
 b=CzCZGvpXjkxHs0MTlKxiXsvCx4JujcKtos2wqrFkjjibdhItUtgRVP+jiohgYgeY16f3UyWNHT0hNmslHkIzEehERtyZiQvj7DDrCIYkhf0bc+T/VKzOqGzC970jo2w14plVjWj0GROjV8toJzwv6D3JgZycALallqGsgV5N+WotX9gs3IL5PlxzBMc9Zq7QIfaC7M244lS+0c1kjN5XaC9hGXq7RLmHrzz3FeGczFaMctOIEWDFOobFPe12j19i6hBhkdWqGdRmfLqJZrnytI7xo9X8zMQwLJ4bKkAoM0V/b31p+3mJNciprV82Ped1N6+zqnOiTrN5WAkBdHoqfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9497.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 23:02:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:02:32 +0000
Date: Mon, 14 Dec 2026 18:02:27 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Gary R Hook <gary.hook@amd.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 05/11] dmaengine: ptdma: Remove completed descriptor
 under vc.lock in pt_cmd_callback_work()
Message-ID: <ayB1gz0QCvbVAo4b@lizhi-Precision-Tower-5810>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-6-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210200719.3541000-6-lee@kernel.org>
X-ClientProxiedBy: CPH1EPF00000541.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::655) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9497:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4749e3ad-b649-4c6e-bdb7-bb5001c7e7fa
request-id: a81f3f2c-4ad3-44a0-4047-08df5a3655d7
X-MS-Office365-Filtering-Correlation-Id: a81f3f2c-4ad3-44a0-4047-08df5a3655d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|5023799004|11063799006|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	G2DDE+Piwp+0R1pGH2byz1GCw6sLH5vA3MquWiU9yxFutAl2kj5LoLvVLA5rgrgrm1XLFvo7Wfk/gF5LlA96DV6YElagOPUON9rGof/U5XBGywvfF749wL045ua56mufcb9KZecHp/BV+RC/awS5JxdhJTZNApXQngJHrfLwuxvF+t08CWy5Qb2JCNY22xQbN2GcVDEFFXYRWsdRI6L6PcwV3T+OTWywLeT2lai8iWcNtgMAoiZcXzj8MbXsmWohDREgpdxQfzf8nIUOtEAbaUJKcqpL8s9a3SEnRucWBIv/773SR0jPngfaIkaY4/RyYNvXqdmysSgoTB4av50HcAUe0Bt2ZI9EphtYqk+PDI2UQr+leyOhFz8DvpnWfOoGBNLvh0jKMEHFATAjxXAwe/jQw40gLakk3FDoxvrSwT62bUkxJdoO+naHRVFNVCPXtu/UImR5t6rc4VmNFXQyFZ5kHF7j75KB6s+7lEGo2uNzmojta79tfbnBJP76Bzi4IuNmpIBUlxU8A9GjJuj5Ju2EfrHth0jJmlJ4KYUflorx7DQHxV767Ffu6W6goRL2bmWwlIKExmM/ZMsJH1fSglNXEUk8+OxqF3L5CF64qc4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UKMDMmgD3O5F8G5Xobxld5OeSvwssBBp+MUyKdrKua2sC3MKAvE7Gc0ZbKHD?=
 =?us-ascii?Q?jO5yD4Z1ht+g3zaHrp4OfqwInOUmKo+GXzvT7tebSSl/3Mt010sKJP3VDD1l?=
 =?us-ascii?Q?C1KIVsfhScTakOU1gOpKqBGEuGyioSeDMuZVaKjR7pL1zqgGs10+VSHxx0WP?=
 =?us-ascii?Q?8DvSGNVmqW/g7jMiVAJvOa3DxFVr8RaIvOZnH6Geojie6PxnpM9HsfCUDHr7?=
 =?us-ascii?Q?LW6Udk/8m6CACX2g6tJkFfo6X4T/E/WxYp2GvbPQNHbwb7BfFwlnLpydHzjC?=
 =?us-ascii?Q?0P0I2XPU3s2eeIJ8CTSDDZqSAI70HOCqCvbGYQr+sdzwAPTqyEtMSGZXzyia?=
 =?us-ascii?Q?moethFgheptuh9akG0S+pzSKAp5RnTD7NNh3GCT6bIYeVTqO63vxqCeHSDeE?=
 =?us-ascii?Q?HgHs3N9X08T4lqCqr66G1PX7QpmCAtErG39s1N/WaWnkEYluVA9XeoaDLgrW?=
 =?us-ascii?Q?ipee5sHHmnwBop4Sb7IfzIEyNv2BPClf+2UcIfRwCDe3BeWenC9qA0Xvlf5+?=
 =?us-ascii?Q?4wKEqZnLLebfGXE/EJI/F4/nQlCNz6WcoGq2vuBMBE548Oj9AyQTGOZRSGhO?=
 =?us-ascii?Q?AbTA4M95KLS8MaPzaeTs6fhBlrjUTTj5pJcYiu6vUf0gsFrQEk+dkaEt1VXA?=
 =?us-ascii?Q?f7zy2I0ljsz97osbArPfEegqnjDkz71UtUniGJF1QIWBw/uejnx4IVqtMvN8?=
 =?us-ascii?Q?ypMBlkCHece3QyQd1OJAOsqHKhqruIcraQDTTgJLAVs9gRIl6rcGXSlOYgQo?=
 =?us-ascii?Q?X68YJb7ukhEy5JM2Lu/Ge3zbiVxu5urK231romtvEf0CzPwia/o/26yXiMpS?=
 =?us-ascii?Q?jr0zNt6TqlV0Q3LWoWFqIm3T48lvpLcFvHbFPHl+7+wV6PsHNKImpZ0PPVV8?=
 =?us-ascii?Q?NnNiWazXVQb7yJmntTd6i7YEcRaJPgc9XHW3TdHMtWLBDURbZiqiYowQfd1x?=
 =?us-ascii?Q?mAvApS3vRG/zumaj6N+7tharvXNw9hhXIMewiGa7Qs6BdAxcEChjjPl13Cq2?=
 =?us-ascii?Q?Q7yM/M5H9uuHlvxYY1KK9EqsgUDkUbudQDAWQNd/vxuMkJ/GSFGTw1hIgyKG?=
 =?us-ascii?Q?7P56H//+omFh/Cswb/0fSK1EhRRbVtNrW8ajNfUjQq7X1hbswM/UUSEg7eBe?=
 =?us-ascii?Q?ltoUj6zc4PxPCIG0SORfed4V68jQkQMZPVc1MVi5RmV72DcC0bCYYVa1iIOl?=
 =?us-ascii?Q?1B118N1oSKEF5CBoFtx9Le6gJ8WjXfNTf4IcdilzEROPsQs8sSCJlIy6ecYJ?=
 =?us-ascii?Q?RY/vrLiKFkZ/cGFDoiZXgKjIMjMaotORxeJO2kLcyC4A/2QPyvip1nzLj3D4?=
 =?us-ascii?Q?80YnaoZzViDujQ7kjAAKjacWn7tHkgK78G0NzG5rMGD7AjXYOMmkzO9myEi6?=
 =?us-ascii?Q?wJdY6FaqiCqjvZ4PLMb4F1PwIuinxnLQXJwX5TBFnhtWN0G0sxj47QSh7wg6?=
 =?us-ascii?Q?I5XGjvAz5ioW35pDvtYr/2U+Rud53Gl+1lRO01KmtpFW1twzdHQGAIfTd6zc?=
 =?us-ascii?Q?/zWL9Msv82Y3+c6GR62qjVEz7JuCJYG2v0dQzPNMr+6baqk5mwtsGmXBRFkZ?=
 =?us-ascii?Q?41ULBf/3/Lu5fJDe/VsoqHAnd6nUQ4Zp6tdwbSxwns3E9WnDBWS2PHoN5XJf?=
 =?us-ascii?Q?SN2Mk3u/a765RjoL++O98zAX0YzVBfLY+sQ6qhghd1T/V+EiRvL1rCIClHqY?=
 =?us-ascii?Q?jusxFQS8svehNztWvTy1fxKY9JbgKehw2aFJ+FkQUnaE/Ql9RqvgbP34TK8C?=
 =?us-ascii?Q?GU0sWXFOgRaLgH43BnAIByzeP5ygul0pJkGyE/6X2qMIoy3RO1MJ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a81f3f2c-4ad3-44a0-4047-08df5a3655d7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:02:32.5467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sRd8R2uglIovIRc2j+ML6SrMmjlp16jXSD/7bj4JJEtOdAPqHngN3X7hNaqklpDqPH9joD2bFXF2VHiIHr8H+lG4TVieaMYXOWMdqSGBm23ocXk9sbpfdNCE+FSXXsEx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9497

On Thu, Dec 10, 2026 at 08:06:07PM +0000, Lee Jones wrote:
> pt_cmd_callback_work() drops chan->vc.lock before calling
> list_del(&desc->vd.node), racing with concurrent virt-dma list
> operations such as pt_terminate_all().
>
> Move list_del(&desc->vd.node) inside the chan->vc.lock critical section,
> matching pt_handle_active_desc().
>
> Fixes: 656543989457 ("dmaengine: ptdma: Utilize the AE4DMA engine's multi-queue functionality")
> Closes: https://sashiko.dev/#/bug/linux-55f1563b-5563-492a-a291-1a5b772ffd42
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/amd/ptdma/ptdma-dmaengine.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> index 8e2bb6868158..b1255bccb10f 100644
> --- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> +++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
> @@ -365,6 +365,7 @@ static void pt_cmd_callback_work(void *data, int err)
>
>  		dma_cookie_complete(tx_desc);
>  		dma_descriptor_unmap(tx_desc);
> +		list_del(&desc->vd.node);
>  	} else {
>  		tx_desc = NULL;
>  	}
> @@ -373,7 +374,6 @@ static void pt_cmd_callback_work(void *data, int err)
>  	if (tx_desc) {
>  		dmaengine_desc_get_callback_invoke(tx_desc, NULL);
>  		dma_run_dependencies(tx_desc);
> -		list_del(&desc->vd.node);
>  		vchan_vdesc_fini(vd);
>  	}
>  }
> --
> 2.56.1.987.g2ec0ab4260-goog
>

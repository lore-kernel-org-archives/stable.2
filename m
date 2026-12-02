Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796243637;
	b=gcFpzDtcQok5KuuyavOvlmu/AWM7Iy9ndj/8zD3cyb/6rWD9UyBX/jr5RAreBIjLO0rz
	 xQ1tNDu7W4K5BqQ+Qg0n6gH2dsOaTZTh3ymAj+3Pt9rMH6g+qB9UCQpzDc+MDXigrAiY2
	 dQnpX91fZQP/kRrwMf3QtNJfNWF6Ci0uR9q8fIdRrYLDXl9r1zlighWv4WEuszCpYk3EV
	 8jw//+3MmwkZ/qYWHuPqhFW47dOQxbC9qDArXC3AE9NteCWmiyhALSadDrIY3wQ20BFJ9
	 //qKvePeT4/FwCa2YF4rQyv/Bh2ZtaMCJX3x6Ahm50trA+ZtFSUiFZMPANblb9EVRhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243637;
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
	bh=w2+kNXE1ex39RflfpkUms5txCKEAOEbks+zTeo76Rss=;
	b=yVqAudP+9Uy6yWwUr2KWpBILm8k62Fsp6as8Y0BmYPoXS+xLelksmf68UE2pF95p8isE
	 c5pBPrXFbkjjH2gIY1MTXn3jUvgV99jwQf9yfEVER99uXFgYxh72vy4Xp9yZ5qQl+J034
	 0JAmV3n+Ubk01Gc2v1T3vyBSqU9kRe3kAZY/Ufbk84PyOwADNwy+sTNBKt8w5rpNNACxR
	 KF+aRhhrupBIaO2t39b4Uv1O0mW2+5teXGpWd08fbH0ZqKRmkUFd3dL6cjJvDLM3pzk1F
	 r/huXa+sGSwx34xVzBNhkAT2b/3RAZPLfj9f+4jj8rPBbyO9CJiEwlAnNtJB8wIoiGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jyw6FfLM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.30
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011030.outbound.protection.outlook.com [52.101.70.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECFA606A322;
	Wed,  2 Dec 2026 20:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jyw6FfLM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PgSdjpa+k5US/vL2T61fPFh9K/xnTDZPOefuR6bN1b3V5+lbVkSUu6Ob20vFSQDuuC+UkkzamZMgGqb4O0bIrdrBDEvHRzkhUhqhD7tu/aP1CHhYcnANm1ksSk0obq9D5BPE/uP3x4FYAJARdjFWnA81B+PzzTkZdCjnsd8UFMnxtKxbOyh78+aWqOV/CtIh85+LhNMmOfbiDlG2p8m4adM55jMzRZFWzhsQwNHTb0uHRvbeLdnyG19sLUtAkyCnu5OA+4IETQgf4b6FSmOLUbrP2BpSHgfnhYo3eCx3PG4e3Y3sqVQBxUTmLk1FNZLQ6Qmo9Pu7qOdW76EZhybLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w2+kNXE1ex39RflfpkUms5txCKEAOEbks+zTeo76Rss=;
 b=vRXkCSwx608KKbkGgPn6iYv/zFZYuCpOM725zT3fAQXQtwyu27qVwg0O4KDTvrR35knFEwKZWXWFYtfWHD33543W4oPJWNUftEwMfjN5y7D1b0hJS8OGeI7cU9sYgJlQG7wM8KSQ148d7DarXuofi1MT7S0gwYOMFu9UeNg0YF/ZADYL0WwzgewToDoQwxEvkjglZXNNBXerOIPTjQeRBd8pxqVI1YLc5uBqAelIwIyTWT0yu8pbyz9FEXPrETO6poUmyRbfjJ7Fa73hKvlvVDrHlbwuwdDrIpovOtOEW9X6S25AMPgFa5SsHueX/d9LftgprZgPYkikmJcgzv+JqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w2+kNXE1ex39RflfpkUms5txCKEAOEbks+zTeo76Rss=;
 b=Jyw6FfLM0lq2vCok6hxXcqBV1PUj4kxjlayXze9pQZPGV9jEk2yLAdAk8lsuHgWEEjNCyT+GW81RTVZnH/UnkA3YPDfw7UNIJBzH/KMXDjv+ZTXxOwKJi3CnsDv3gc+VFvTz6h1NpYqTSUeNEJfjVfUAwW1U1MdfRD+4Umgpt0cyeANCBtxWbU32qi7HV+vklGxjjkqJkrGcF8z9z9rGd8s93N2WU4nd7/PCwItTnFXzZcRUAsG6NyLv2ji1wmcKtzK4aPKopmj30hZusOMVGFLXLO6XBLvSoncaUpcVNJS+qLqXYaiXcTPxNtlJSev+4OJocCtqmD5eh1XMIbatgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11615.eurprd04.prod.outlook.com (2603:10a6:800:2fa::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:33:53 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:33:53 +0000
Date: Wed, 2 Dec 2026 14:33:43 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] dmaengine: mediatek: mtk-cqdma: read residue
 under locks in tx_status
Message-ID: <axCAp3dZ_ggk3JdW@SMW015318>
References: <20261202064537.1605363-1-zihengw03@163.com>
 <20261202064537.1605363-2-zihengw03@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202064537.1605363-2-zihengw03@163.com>
X-ClientProxiedBy: PH7PR03CA0011.namprd03.prod.outlook.com
 (2603:10b6:510:339::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11615:EE_
X-MS-Office365-Filtering-Correlation-Id: 015ccc33-5a3d-4895-c57b-08df50b394d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|7416014|376014|261022075727099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	TkR5zAgZcTNy/MQ+0ocJdrLf3c7mE1RPcTWYNBGuFK/P8oexsadCD829EdbAbj9aOE27eSA6zVlORbLkVN1v7N1zkj9GrbjzplM+yiX/u5SjGhGzOaFX217Wm/p/GwMjyJHzT8gzMgedrki+JHJ/44VKZcEB5LP+2Bl+Rf7rdNrzNYfAUPlwxlFGitXmQlJLC7BNfMRHJ/s8mERg5IfmB84kwXsFsGhQxsjEBgsak3TttYnAB5jGr9ndU1nLCTDMfIJqiRmf7BYoENugfGZmUHomBgHovtdFS+vmibNg1izje1ycHCFWtK0KQI9V+K5BYbbJQk2M2AluLqykN4vPc1v4F9BM4J162eciXTy4E3STjKFwWhgIvvLyDkuUdhWz/AqOCdFtdDFXZsa7wGGqg1+pZ4XoNUxx6VPNPrmL8Zz/lNbqclorUgHWPOG9P8MMIq5MDgjEn21e9md46jgymIRdeEDH63zPp7hDlREuKeUn68pglKfZ+y0lQyWI0afGl9TV3PDGR4yfx/G58deHxbwBH0V+51EI5RYtYzreAwql3WAsY1zBrru4Nwvheo9P7g9GCxrUCIzWXe/DHnMIxudCwQATkjt86J30vUeTEVaWVdMGd8jE/hTc4TzMF20I
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(7416014)(376014)(261022075727099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rJqYaFndRKhYkZgY18jQs3qv7Zye9KcNc8+DgeFDYF+NYKS62H1RDBpkarWb?=
 =?us-ascii?Q?4mpPDVUUU0iTE3Lxd4o7lMOM8bz3GpDMzhMjrLween7wCg5e96lI1UbSzfry?=
 =?us-ascii?Q?FYuBoBMXezO4wh4CDDAYCjkG7WF90lfWgUNI6kPftoyXZpNWPihsgWo9fhk1?=
 =?us-ascii?Q?udedcJFiPSU/pKX4TgBstLct7aNRo8kiQCDBSLLMHDMsaSmiur3+kDziX3mG?=
 =?us-ascii?Q?7BnXKd4VyyfAoewvCTlva9SsZUbNqebMK5L4W9NivIxYbURXTuQRuJBIVPX+?=
 =?us-ascii?Q?W7tW98kIM/3EsQed/3YO301VlrWlqto/7Gksa2GtWG2fjmaKaljZSvIksR9q?=
 =?us-ascii?Q?fcDfomAEOQXj4djai7GnMgsupokVqXIegpqJj/ilTW99B12XntB1Cy9us8i9?=
 =?us-ascii?Q?8cUtMDPj2WeKdMrkuKi/stEtFozHPJqWBWmgbqDpwZxxZyQy7DzDRUzcmP37?=
 =?us-ascii?Q?Je9jDhpgerd4DXX5RAL7v4kM7Zd/x5eKGXPgUk/Jb+fBZDnFkKtHk/OYQTzj?=
 =?us-ascii?Q?s+s4kLU/Au3Wgh2zEMDbflUC+Yv1iSfZocy+z9dw3KqJftmoYldYuOn3LmZt?=
 =?us-ascii?Q?fytLU2t2LpsIxYSaolkxpVX5uCSr5EiAVyIF7oAH/b+aqbERtyLBKLF5rMPP?=
 =?us-ascii?Q?47LvKzyMBMoDgR8KzZhq6ZU0tEeN9/PejmU+pgzr5irldwTAE1ZgQYNFW8CV?=
 =?us-ascii?Q?oXtetlFzZpGwD+YdUUm/H81eKJsCu0sLeeeqBQhGFEzILQDDvTPzPaoxOOUP?=
 =?us-ascii?Q?xBOaOKnBh2bNdBgl1dufZ/EfNIHDoI7mlKT3Tk4ZArujnBFI7DzywAJ3h/XB?=
 =?us-ascii?Q?w54/n/8sVGALiAHdd8gENkabHz8tszvw1ECOCb+3CzDbm4ILVzvGZrb3IO17?=
 =?us-ascii?Q?iC78L+59W02U2fBG57lzKO/Rrgpd/IiQusvQ/RAIosLcJewz1f+kkfJmq1C+?=
 =?us-ascii?Q?36UDEMamv5p52fMDmzocprzLM5vdRNyjl4lr3RUT/IXP9iE9S2ty/lVK0AZD?=
 =?us-ascii?Q?3yTbZY4ipy5n5qU1U8ItD0Hcv750pkY7BppWfp3KRw23YCkVv/2+qNBJ8rzR?=
 =?us-ascii?Q?26amnj31jeqxAco/mm9WY6rylJbcc0j77R4rQ3EABMX977dzZ5dnQomRxms+?=
 =?us-ascii?Q?1i+5K6SweduWSHDcy6Jylqt3ONPyTUNCtsT/kMIzGTV1KBDX053J4D258XGD?=
 =?us-ascii?Q?L80PlUhYGHFS8MVMsq4ZSLd59NlwguT3IVgTrg8k3/cU+rl+E/3qXYwD/N1+?=
 =?us-ascii?Q?EykrpoHkbZXRFhxawEosMpvMHwhFJ2kMe+rqwbwawAWUUMUfbErQmijgxIcH?=
 =?us-ascii?Q?uRKU6+/iKfPBIGvynX23t+LXB8q0Gp0s+/jGcSbG5mTPAeAHLix7BtLIvvEg?=
 =?us-ascii?Q?CjsK2SkunpYmqqjYp0zxvmk2GbfoTzMfaDM3XFWqpYG3ClzZs/cS8w4qa9Pn?=
 =?us-ascii?Q?nX2eL1t1FRS6CA2c6jp1gjragSBFf8BiIY89tfBm//ZFxVoYHBHZNU7NrDzg?=
 =?us-ascii?Q?FF2jP7tB8bM4wktc9R62WMz0sKSKPjd6iMQwI0RW1TZ9+qg9NUqyeTFgwc9F?=
 =?us-ascii?Q?5saCSudjdBR0IxOylophuyZ+fkqn3BNhzuT0h+90iCZFawhtILbJzOLw60VM?=
 =?us-ascii?Q?cI39TBMUAQOBx/8N6Trjfou69n4bJtT521GA+kZV3Wympy5Vsa1qyArSEup0?=
 =?us-ascii?Q?Nsg0IGatPLWsz257E4RiCFEbLVul93ixzCobTi/bhwVVoRXAjWbD8NGkZASr?=
 =?us-ascii?Q?c2FHvHZMre05i+YOPgIQCw7d4X5uykvRrwfHR47ksbSJwqKvR/GH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 015ccc33-5a3d-4895-c57b-08df50b394d5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:33:53.8354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: poH5MXZyUYded1yDKO7xuo4V8kEyMu0R65hJWn0LtdoLqPTfFuv4PkS0kEAivFmOJhAu+5XlByNAwSrtUptoiF3bZ6AbkqOMeQDJUsGmwGaSQ6JxPb3s/xBK0586wWkL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11615

On Wed, Dec 02, 2026 at 02:45:37PM +0800, Ziheng Wei wrote:
> mtk_cqdma_tx_status() looks up the active descriptor while holding
> cvc->pc->lock and cvc->vc.lock, then drops both locks before reading
> to_cqdma_vdesc(vd)->residue.
>
> Once the locks are released, mtk_cqdma_tasklet_cb() and vchan_complete()
> (or mtk_cqdma_terminate_all()) can concurrently update residue or free
> the descriptor, causing a use-after-free when reading cvd->residue.
>
> Read cvd->residue before releasing cvc->vc.lock and cvc->pc->lock.
>
> Found by LLM-assisted static analysis and compile-tested on x86_64.
>
> Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v2 -> v3:
> - Split out from the lookup fix into a separate patch (Frank Li).
>
> v2: https://lore.kernel.org/r/20261130134245.1412154-1-zihengw03@163.com
> v1: https://lore.kernel.org/r/20261130103317.1383850-1-zihengw03@163.com
>
>  drivers/dma/mediatek/mtk-cqdma.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
> index 758452c5d..1b4fb373f 100644
> --- a/drivers/dma/mediatek/mtk-cqdma.c
> +++ b/drivers/dma/mediatek/mtk-cqdma.c
> @@ -451,13 +451,12 @@ static enum dma_status mtk_cqdma_tx_status(struct dma_chan *c,
>  	spin_lock_irqsave(&cvc->pc->lock, flags);
>  	spin_lock(&cvc->vc.lock);
>  	vd = mtk_cqdma_find_active_desc(c, cookie);
> -	spin_unlock(&cvc->vc.lock);
> -	spin_unlock_irqrestore(&cvc->pc->lock, flags);
> -
>  	if (vd) {
>  		cvd = to_cqdma_vdesc(vd);
>  		bytes = cvd->residue;
>  	}
> +	spin_unlock(&cvc->vc.lock);
> +	spin_unlock_irqrestore(&cvc->pc->lock, flags);
>
>  	dma_set_residue(txstate, bytes);
>
> --
> 2.43.0
>

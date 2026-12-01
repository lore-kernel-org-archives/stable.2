Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116350;
	b=mrs1xcfyao5rl3oTGt/6EIWDgitVoONbXlM/pjJhoddKpc/8fjvRkzaZsE8kA8g6EIBy
	 Al24pBrkgThMO4sJuqfIMH7QpWGrxW1v6FyKR+enzM12ORO4RIUDzAAHjHa8tScVMMHLQ
	 84vPdtnLttcO/xx/kLB7KiSsdI7+9HaxJEVTTq3sdEdPJzJrgG/deJwRlsR3NqlKG1Vru
	 xA3s+EgEgB6fhXXT6yA3fc9QA929HAnVo+gQw1SHfHJRIOwuZ0LLX4UwfDI0H4MPgyD9g
	 En0YsrLimxOZjI3MXgNyWVHpq6UVQSV7lX2d17iFTkkHpjLfU5pgIcDyvHgoJFDD/Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116350;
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
	bh=GxrKkX23IxTIVZbH55Drn+oS67jaKr39zP7MGtJ4vsY=;
	b=sAB8Vh6VEehSdq8kCzLgUrL7TT9LQAkWY4hSboU8Ed+6yFXc9PGcxng0EdBCebV8s74u
	 xPC2f4FGnXTPBia9FOxc+9zDtXskz//evl3pKLEvLjLdkHZcVjFOJJA1GbtWKWxbYWAhv
	 C9alEc1T72fi/gJwmQQuE2kTjaW1bym+6KyWnpN8Vf6Uz+jw2TJ+A9cSKB0Al8CynGCbe
	 Sx/ff5xPJrFQViIj5+BPYP+0F56Elm9n31fRTg40ya6g5cP5yYf32hvKRHb88YnE7yBvA
	 y64pbGFysEHvV69bROyCmhww+vQ1SsA8IGE3GtlMvS/UebaADQyKO7n/bgIQYd6WKXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=isnM4brF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.65
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013065.outbound.protection.outlook.com [52.101.83.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A14B606A320;
	Tue,  1 Dec 2026 09:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A14B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=isnM4brF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QwpJ22+znGbe5juIrepDf4pSqtngKOlHE094EJkW+KUnGDmIl5ZKVsQoeuXyjbjQZBXkfs9rWDqpWekYArNvFbuvqbmiLETD7pv3ceU2TCLAQMG8CEh/5TOC2REIQzdDhb7+lNwPg/uAHCJTArAeC8RalhgL6ZDsGVSZV+NG8kuPk7IE7jV88aiJF4WajldiSnmE6Eym1PBv3crMFS1zo1Qa2Cw6dNmJaheBM7883Fgi0E95o2jihdl33cRB3rZhNDaq9MnhZWw7txombnpPT9RN/2KSal+fIWD/OdKj4TU+GTkAGE7/Rg36VjHnT/W6RnTxlmfg0w1Ikw6YgCW8Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GxrKkX23IxTIVZbH55Drn+oS67jaKr39zP7MGtJ4vsY=;
 b=sgyLsN2eNqQnviY+v3p1WImPTCDRhPBuFmpkRy38cyezph8ElxnQUZ/GY6LV8+sUjic914/O1nayZvA+oWhnLvp2PjVkXDQRJqzN5I+y9XkjWeirzlNfJtVyIBb7EyDqoEdKQarQsMUAcLRXaLDiSIvwX01mXeIJ5Z2mn6qwIpPGZrN3HeHdacTE04VJg68jSu5xXYYJ7RyABNII4EXhBSKB2keaugJUFtl+UkGs/wUtIP1YPvivtjfJINhGTpHRJjmdog9rAFTetbS8bFPP0Pds82ZPD55zvAZBdyj9LTAJlGPQTmRE3L610xUho3r+jZHxdBLhzMLW1MoNKH6OOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GxrKkX23IxTIVZbH55Drn+oS67jaKr39zP7MGtJ4vsY=;
 b=isnM4brFkKR4zttxUl8lZN86oTWS6QWrWJHb/gLUEC8ebJ4mu7dlbZFPCdOBzhmG7GAq/JPF6SYmzSgW+cc18ejLZr5tJ1pnkzc7rsm0pkQ42zUnaJBqCf1dQZpa1cl18aARkzbPew3QF7JbR7vK8C/AsjB+5rHAz1lJdKOd0eLPLWC03vfF85OCJz1rD4p+tcO0JpwAD8C7oouSyavAeSOYLSDRQvkK17NhndyrB4hxqkIZ2W92KD3i6mpQRLHiRufNcubiEtTRSNfxj2q25gq5OCemLN8ZKC5WvpEu4hlEzXa7ftHqjlx4Cz0vNPnEuQGuH5jgvMvMgl9Lk1ErGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by VI1PR04MB7198.eurprd04.prod.outlook.com (2603:10a6:800:126::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 09:12:23 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:12:23 +0000
Date: Tue, 1 Dec 2026 17:09:11 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Elkin Cruz <elkin@google.com>
Cc: Peter Chen <peter.chen@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, Xu Yang <xu.yang_2@nxp.com>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] usb: chipidea: udc: clean up bounce buffer and DMA
 mapping on enqueue error
Message-ID: <gua4bw65m2lxgh4rwdxgr3fuetwlfgomnpbhwfxfm3jgv7ncjy@qcv75hmtefyu>
References: <20261125222212.1434148-1-elkin@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125222212.1434148-1-elkin@google.com>
X-ClientProxiedBy: SI2PR04CA0013.apcprd04.prod.outlook.com
 (2603:1096:4:197::6) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|VI1PR04MB7198:EE_
X-MS-Office365-Filtering-Correlation-Id: a14356d1-4781-4517-329a-08df4f8b35d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|19092799006|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	elvLK52Emdby0LGw8fjJOjIBmDfa7MQWlwe1lnDAwR2pE5emM5Ay0sSdtgUyUVlCIYkCUt6unBVPu+nLEa5veg7j8wiOyjOiAHSVr/rrTRoBmj3FZJXYq1tNapiBT1xRvBZEoCphISblWKqbVKgCDcviKT7fW+9DU4u0//RJ1veEPjbnR74P+cg+kdoujhhbrvehLvy/sLz5of4fXN64UdLezypLrMxxVPBEuouxziqDRN9u327WFJZ8GGv79W9OXgqRk99GIwNTiKe0SopmJdOVsl3PjwA/ZktCnBTFzdUYVMuCRWtgCzt2nZBvKTbrc+adVhNqyZP4ISrjdCTGl7MQGjvy3OXu+hL/5lfqHNpkDBdzYm9NkHvr37ceBcPQMigDkxG/lLzPL0ahAkbnZC3Pg3sh1xHPQ+U57gl8CL2avsDEr1ZPifVPH24pzC+J7jYysAVomC0jYrqwOVW0k2vC37p29n75J3s6GNWFeZNT/7ijbanDn5EG0W0yaV8IVFY25FYBMHZYt1iVRLtqikTf2UbsRnK1fTc0uZ9aXAUEaJGCr3I67I/nYdPcZpunv/lBT8sCEnpC1nIgraG/VW7r0k1An+iCauBczNxwdE0B6muRrvLwOTpFQwvxXxVGHoS3jGuCs3o1NiiVExKNBZgX/USv8PETWzsLqWeLv5E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9422.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D9tt3frZvKXbEQeabyFPYnMELfBeyjJ6hPwgw39TDPFfQWXPaAWl50PWtBOt?=
 =?us-ascii?Q?wHaoId75KIOywaxNxlMkEYJ0wu0KwGq4vTK1M8g2vZ5cKfQmVhpg5qTRL0kB?=
 =?us-ascii?Q?RL5OfkXlq72+F/7ll3iC8vJohZvSPx/MnsaVytejVf/Mt3qcumK4fZLbW/S2?=
 =?us-ascii?Q?J8k4HRR34N+MMQ3TNxKsVRzGzjgkkjAZih7NnW1kzdwyx/z9bZiyhYczeCYo?=
 =?us-ascii?Q?1oZSe/25hhFMf6Dk7G0nXzkrsiseM76P0U+8jEs26J5iWSzEdEQmjZDXByUT?=
 =?us-ascii?Q?1Yqp7ijVku/1F7yNMEkkifBYd7AVEtrVkPED9T2y3hCZyi9QwOTSWyabvtxI?=
 =?us-ascii?Q?cz1QkeiHMi6+EsqnYDTyhwnjYAWinZ9JIXFUUhgAm7jwolwf3/4ooy4Tgvzk?=
 =?us-ascii?Q?aBwjMSe0VOKYGXySSFYPsSxXIqSNRnVO5xVNm5CS7KBr2hm25W93IMoO+hqd?=
 =?us-ascii?Q?W6DLkz9Kt4DrHVM3VXeLvf8uXjUSidO1DJIMJuP2RX2YVeY1kNKz4oOcMPAB?=
 =?us-ascii?Q?5XTAnqCjSY0lcFLrvEekjZZe3COEHOv2xj2ZIDScMA+AhTH9cvRLxLet6i7B?=
 =?us-ascii?Q?NQBzequG/7Fla9GRBXobvmn3Vw1PBnq1rMGDPSA46tSOGuDoC3wLEcEwlaur?=
 =?us-ascii?Q?QXHCdYg4U/VayZInKxdXh/eKOU806l/YA8k8lCpwyphVClX0wvj1hq0OzlJ1?=
 =?us-ascii?Q?/Jx2xhtQT8Ovp7tQeCWlSkO12qJYEJ4aASrBMAZe+xWTrp29lPrBVeXRcmM4?=
 =?us-ascii?Q?KIIIJrEpsg43kSGrCVkMKQ+rVDKw4J/vf7erwlDsTGNVqP+ZUmstCjsxgVP/?=
 =?us-ascii?Q?x96r9RzgVFzcYHn9YRcSe+UiEvBcnD/TgOiZmBUpNCYhWYOcMPwASe0JGDJb?=
 =?us-ascii?Q?fQKbagr2G0NyK0PFcYh+Rqh1AhQleWzLo7GFe5OJFq62dPNs4YK6HVB/cS8J?=
 =?us-ascii?Q?DUjYAbPK0BVQ9E7X1KeWSN8lyFt3FhR70tF+dHzBzNGWdLkvOiBczJwPMQjN?=
 =?us-ascii?Q?an+2tTD8EjCLieDTNelCZoMN+jRk6Jm08JCk+iTDAGyu/6FAUHzw7hMroC3f?=
 =?us-ascii?Q?BwPzysahISBtudtc2EbXr7yr5tOd9O4YPMD5xjS0VEsOKI+KkplZ3UHZr9VZ?=
 =?us-ascii?Q?g3yJA39EBPlaWBs5U8b0JM2/ilNx/oMG6b9tKdY6yT37su6OBB2xRMl/Hcfu?=
 =?us-ascii?Q?+CAKiSmxN2mg0A6vuxhqhD9qIJZtqvKvy4s42SlOTaCobWEtrlzvp5QxQ3DH?=
 =?us-ascii?Q?mBA0+D7y13QDxj6DlcipatzYyVpreRaxHqdZ0B1f6gOgU8BE/UWSeTo22PrW?=
 =?us-ascii?Q?v+NQcB/MoN60yQnWkctDUeNmA0NgOSs5sX8kgmu9m33yZL2+3pDACG380FrG?=
 =?us-ascii?Q?LgLrOi4TW1o5i4CaKhvxsFS/S1F9R+RqGkjgPqlDTxxoxw15VW3t15Ud1XbJ?=
 =?us-ascii?Q?PnIbO9jsEqCS8wtk306c6wmrjz1KWL2WI/ZnWBJeQBwR8AHFA01GdksFsx5b?=
 =?us-ascii?Q?j1w62Xcrh0uhPJfUz3wN4PO2X8XF8jhx50zQ7oJT+8TB8WwVyFvPmucF0im4?=
 =?us-ascii?Q?/2e52+L7EBeLjBcTHuwIxydtAZv7ppHmwiwSyc+dsFooX/l8vCHYuroxkPo2?=
 =?us-ascii?Q?kFlcR/gead6ylf8dX4D6vIByEWQn34eotk9E99sWyPnqoz6V0SjbsEPrIoaV?=
 =?us-ascii?Q?ko1ym7cAOhNVhYf3PWd3FoRcXP1G7ahe2wR3XkaYijRNvAkm4RVgUt9L1wrd?=
 =?us-ascii?Q?k84UMyFSRpwOA7jWbtLxVbUzRjL1djtXadwQKtZQkMKdV1apXAQ+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a14356d1-4781-4517-329a-08df4f8b35d3
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:12:23.4350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mbPH7KBaLIxxTpgKN92O2jhnpaaXaMsT/zlkZ1aKuCK9lqnGE6BL4QKnN+640qwlCjb7QTnOqMf5aryhwmOjCuGQnK4WS/Oy5QG3IvKYTyNHqZ79y9UvAfVAfwGY8LJ3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7198

On Wed, Nov 25, 2026 at 10:22:12PM +0000, Elkin Cruz wrote:
> In _hardware_enqueue(), sglist_do_bounce() allocates a bounce buffer and
> scatterlist table in hwreq->sgt and swaps hwreq->req.sg and
> hwreq->req.num_sgs to point at the bounce table. If
> usb_gadget_map_request_by_dev(), prepare_td_for_sg() /
> prepare_td_for_non_sg(), or hw_ep_prime() subsequently fails,
> _hardware_enqueue() returned without unwinding the bounce table, DMA
> mapping, or allocated TD nodes. Because failed requests are never added
> to hwep->qh.queue, _hardware_dequeue() and _ep_nuke() never clean them
> up, leaking the bounce buffer and leaving hwreq->req.sg corrupted.
> 
> When hw_ep_prime() fails, flush the endpoint and restore TD_TERMINATE in
> the queue head and any linked predecessor TD before freeing allocated TD
> nodes, unmapping the request, and calling sglist_do_debounce(hwreq,
> false).
> 
> Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/usb/chipidea/udc.c | 29 ++++++++++++++++++++++++++---
>  1 file changed, 26 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> index 98658b65b936..dad7087fc0cf 100644
> --- a/drivers/usb/chipidea/udc.c
> +++ b/drivers/usb/chipidea/udc.c
> @@ -681,6 +681,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  	struct ci_hdrc *ci = hwep->ci;
>  	int ret = 0;
>  	struct td_node *firstnode, *lastnode;
> +	struct td_node *prevlastnode = NULL;
>  	unsigned int bounced_size;
>  	struct scatterlist *sg;
>  
> @@ -705,7 +706,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  	ret = usb_gadget_map_request_by_dev(ci->dev->parent,
>  					    &hwreq->req, hwep->dir);
>  	if (ret)
> -		return ret;
> +		goto err_debounce;
>  
>  	if (hwreq->sgt.sgl) {
>  		/* We've mapped a bigger buffer, now recover the actual size */
> @@ -719,7 +720,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  		ret = prepare_td_for_non_sg(hwep, hwreq);
>  
>  	if (ret)
> -		return ret;
> +		goto err_unmap;
>  
>  	lastnode = list_entry(hwreq->tds.prev,
>  		struct td_node, td);
> @@ -740,7 +741,6 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  		struct ci_hw_req *hwreqprev;
>  		int n = hw_ep_bit(hwep->num, hwep->dir);
>  		int tmp_stat;
> -		struct td_node *prevlastnode;
>  		u32 next = firstnode->dma & TD_ADDR_MASK;
>  
>  		hwreqprev = list_entry(hwep->qh.queue.prev,
> @@ -790,8 +790,31 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  
>  	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
>  			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
> +	if (ret) {
> +		hw_ep_flush(ci, hwep->num, hwep->dir);
> +		hwep->qh.ptr->td.next = cpu_to_le32(TD_TERMINATE);
> +		if (prevlastnode)
> +			prevlastnode->ptr->next = cpu_to_le32(TD_TERMINATE);
> +		/* Ensure dQH/dTD link termination is visible before freeing TDs */
> +		wmb();

I think above are not needed, because EP is already in halt state before prime it.

> +		goto err_unmap;
> +	}
>  done:
>  	return ret;

In this case, should 0 be returned directly? Otherwise, it will duplicate another
return line.

> +
> +err_unmap:
> +	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
> +		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
> +		list_del_init(&firstnode->td);
> +		firstnode->ptr = NULL;
> +		kfree(firstnode);
> +	}

Above pattern occures in many place, could a function be created to simplify it?

Thanks,
Xu Yang

> +	usb_gadget_unmap_request_by_dev(ci->dev->parent,
> +					&hwreq->req, hwep->dir);
> +err_debounce:
> +	if (hwreq->sgt.sgl)
> +		sglist_do_debounce(hwreq, false);
> +	return ret;
>  }
>  
>  /**
> -- 
> 2.56.1.839.g22a8290db9-goog
> 

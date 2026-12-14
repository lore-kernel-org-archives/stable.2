Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276685;
	b=C4u2idjKfBSWDBtN6yMrsk2hJ3EYkgscSscm02mOpe+JlaPFS+yz8qBeN9wyDFO8uUUK
	 Qn/qE4Ps6OMMzL9tdnfJAghVj/FezYq2dKFbOSNV+H7kzIP8IOH/WmpCA/IKyTRwtvBMA
	 o6AGn1IG3gUV0ZHz78fb+KxzpznIw19U/YJV/7NMrHNTYyHeSTM6XRA496VVLWWESrlp3
	 d5zXz7Vk8XtKDp9l3wbfVN/h7B0R/IjJsXO2e28E4dmoBJXrLGUm6axUH8QcDF2w1WyCF
	 P1i/lCBnkhNMHn3Y0c9nw8lGJi+S11GfjoKs7YP+4cZQz4gfKqDhqqzQXYMtrwxnJiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276685;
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
	bh=gWlPQ1VutPCh8brqnQCxdqLJCYH45BZ+/MIe15gB/Os=;
	b=ofjjaymIEyGhWuayAi77v0th3rpsACXBQJjMmhKbZJqLPyWPqt+XXqBnr+Fz8ioKyrqV
	 Km2trUHR81SlXXr0Itxi1jZi/gzPY5IfLV0UMe3pq7FosrazMlPIRqUgrFx4MzbpZBlw7
	 wAxAn9aJ2O3TuQdbBAifnkefA8sVzve/fvnR2Eu+yXwA4BWNeW6bQUwZWR0AQAeVV+EbD
	 Bn4SENbxU2NfXax06IAUYGY/6fSQnC969/8r6fEulSVqTTi8hQq/DSWeKBFD/oIG6v6Ac
	 Zu6PbswJQoP/giirgXZsObDBdfXnePCzRZkfme2DsCe4fMyEk6SIOQb6i8FmzfU4Dfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xK7KxODf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013068.outbound.protection.outlook.com [40.107.159.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC489606A31D;
	Mon, 14 Dec 2026 19:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC489606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xK7KxODf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAHm3clYpBOE4/d0mGhP9nFP3FWR3ffC5wGyuazQdEekeAnZ/BZxPIhj9B5wJr5Xi9XpWahDCL7qzEhmPV6LBQTBUepO8/cTXD7owKdV8T9bKKuGVURqPXkax/gQDLg+o5aeZ3+f/F8ckPpsKC23E0QnB1mBqHoHxh3xNsiibHgZRB0hORad45ojUX13+TvmOVbW778add0kyj/BvhoE4+mxFoeOvw2o5AFdTpDEu3MxnyagZAX5s0yjq3WfHrbjlmUoUU3T9am5VNWgOgwQ+ua3ak1rmysVo4HJg/rnOaGOp6jsfR849tjLdxJ69OGAbYM/ICDCthGLO67lo7bPBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gWlPQ1VutPCh8brqnQCxdqLJCYH45BZ+/MIe15gB/Os=;
 b=pQnwfgXXaSXUiqz2WJOhIVhOt6/vZs7X9Dba37gCCwe6rZz/enF8ATICBdVLWw9xBHj3OMLVDmRklDGLwb7phnEQisgXw9x6TInYnishacI8OecpiEhT+MsHQJhDIMbggiQ0EXQ9g1VEZUE7CofQkBKOTpYzMb874YcFSMKT3J5yTYQdvW61NEDIUuADwSmf3LEapbnOraZXpdTgVAQkHPfhrNNjA0IM9INTTV66UY+bkZHyf5OVmPpJMM+We6uEfV/K6f+G4IFM49OaoMyT653adwIWPTzPd3Eu5xtgbFVbdH2jR0hhjPd+urKaDuC1JquBa5snKaEF5DQ/PJesmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gWlPQ1VutPCh8brqnQCxdqLJCYH45BZ+/MIe15gB/Os=;
 b=xK7KxODfKoDjLEGT5aq6kWVI9HS6Gmy9dI+IH2+qFsV3k8P2CCpl/0g/Y/s8IUmRshjoIdY3G1La4B4F0eVNBpSzRJ8W7DNiQavCYLCkfu7gTfbt9H4qUW3ODn/oB7ZdUo8zGo+rBBtL/LzH2AHTOdRSnKWJRdjaZwwoOiOLeB4Oc+f2aNqaQAUXvUy7/JwWg3xNjusCMtpT/9Rs45sSQsyojlznWU+DDXn+VlWXNpZp8Qy/+qgkLV3vQmd2kF7QiOkTcI1IkdGnP5mzv+5oLRZ04bFLtfgdjukbbqmgafIgAzPd0w3HxbDMsyH/swQwa2nyz690yuB1aqMi13s34w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI7PR04MB432308.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 19:31:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:31:21 +0000
Date: Mon, 14 Dec 2026 13:31:12 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/5] dmaengine: add dmaengine_device_channel_add() and
 _remove()
Message-ID: <ayBEANn3QttxCHHJ@SMW015318>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
 <20261211152138.597608-3-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152138.597608-3-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH8PR02CA0046.namprd02.prod.outlook.com
 (2603:10b6:510:2da::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI7PR04MB432308:EE_
X-MS-PublicTrafficType: Email
client-request-id: a4bb848d-16a5-48bd-bea3-49fe063c4135
request-id: bb976624-e446-42d4-8f45-08df5a18d550
X-MS-Office365-Filtering-Correlation-Id: bb976624-e446-42d4-8f45-08df5a18d550
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|5023799004|261009223027099003|18002099003|22082099003|261028144727099003|261102130727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VQmO0mg7UGbyv3JimJ6pJnoFIoLxNlAy1Biul7ApNU41U1C+Vppx4aDWJlLxW2JG9Z7vEXUyKHretPdvYy1hqucbSmS8SuzHjcfUAUlv0POzxS3ALRIObu3LndxSRhdg+f/06DBD37qqOg8zp3KvPFVbGnlobi2jnPSRdopKKlgf9imFHSkC+z43GLGtrQuWsFX3JzwfaFJ0fyMav0WMFu+t48D/AEVdaXNVysWMvDFAyi1+52ixbvxw1Nbz/l9Y8DzKAHPPjesZUxXloFmGj1VsMOT7eNJgZH8SjkVIarrzmf9rHsYF7fY5nQki22jy3c8MirQj/jVxf86TLRww0Hxs3rPFsY+vhxg9kOzUAC4VHvkPXBgLRWHQwholmhoplY6493b2VOgGOtR8ssBuvYlbw/amM2Uz6VB7QaJh8GXp0b44u7kH5ORK9pKqYaF+hn0KHVY7k1+jQSuRNrBhyzZNw4b+QaLVCT9Yi6B91CvlLXbDFYcsKdASib9GEgXqhLQYA3Ddicqpkm9sZE2osyaSdDFoPsqq/L2ndj2uFBHsnoNF6mxa0Nte7vcdr9T3zjud818fKHrUpVwp6439KVGpVS1TwlJK+XgSuyaHR5MHU9M15swDuhKhZ5eETph+aOC2Owy43zNnaSpiH+lQOaVZQzdV/T1z7VY+0ZdmXdA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102130727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hptQGxw2oLLwd93fxQN1olozhEfGgf5IygbjzyBroEUs7igSkMfyK5Akv3CI?=
 =?us-ascii?Q?tYnJmSYTPwtQjQrW4d9Hp1xHMzNjqC+WVzV3VLJF3qJSKTiHcFqNJi/IisJm?=
 =?us-ascii?Q?aUy3lBuTZxFLltDhodZYiKFmfMMH0PVlN0QzxvKhpfQNN5Hq8P+yGFp7VECw?=
 =?us-ascii?Q?Pn/62+7Xgn72GMbnIoe/ZzpePEYJsMJyPB9tzaCZxtZ7wRGM9i36/Zc8oOio?=
 =?us-ascii?Q?aNxBVkaWThAvsZ1qsy0HsqnUJubPqIrJAF59oc2dUk0KI3SS6kEXrelGDQO3?=
 =?us-ascii?Q?wpnHmegVjOto5Izm96Zdqyq3m0vsfPR/E2rm6cAzpPB4IyUP7BoXTWH8GYJ7?=
 =?us-ascii?Q?92YG+m3UJFrC6+7ssRII0m0RedthEg0xx4+5FWhl37Lw9OV3Ayl4kxNAw3wR?=
 =?us-ascii?Q?rLbVgK32G2RFNwGgurlI450ko3unsBl00GGHDopTcTXaMBOTAlDsjVKW0EOp?=
 =?us-ascii?Q?iKKZivk5dONZRLwaUMXhcnQ4F+4IHO+E5w1Iabtveh4iYiCr4uobqKJ2XQVh?=
 =?us-ascii?Q?HDM0U6jAvlZm25x+KvX0x+Ktip5a2z12aBEYkn4bgPMXfpg9q7ioaBAj+MH3?=
 =?us-ascii?Q?8OAgj31DoFY7EyOCOUmZ1l4xgfpW85KnB6IcrKUmPZW8+tzp1Duz2M05J0hU?=
 =?us-ascii?Q?REP9nxAVd8oQha7/C3cC2VmMTXDP4wdrwBhUtnqHK8QBddqbOcP1n0CmtVUm?=
 =?us-ascii?Q?VeZDE0QVrznrS42T6u85lwHAOxTIuRJjcUKgLr1yKsROFpPOw6Hj5QFOfiJY?=
 =?us-ascii?Q?81gtm1ilVQT1j8l7v2c4h8A6u0nN+frs/63PMEhrMeT7WjMYiVS04OUusLSv?=
 =?us-ascii?Q?NkMxa2WgAyud+UXfAfjllR0SxfA0H3VIqIiTWdNt69L0MiSaWK+aFJVuZmZx?=
 =?us-ascii?Q?tWyY+qW8IaVzZR4qK5/QiadZMd2C6Ca5sHTpNpUoIaLPFrAex+mIWiC8YDJL?=
 =?us-ascii?Q?I0HAVApDHDb2dvY5hW72geqB7V0D4gjSptTO76qDcXKc/cphxDjDN+cibqBX?=
 =?us-ascii?Q?Iiiso2QDtfXHctvKL0az0QkeS33LPehfGCxTKUCofzxUy6dRg5KdBHA2Gl10?=
 =?us-ascii?Q?JJMPf8hpQ0hrLk8b8f3Nh5JWsj6fXfCUANdy+A5NcjfR5kkYo7/1eXkU/qGu?=
 =?us-ascii?Q?wlPDvM+R3p0/BgbExjK0qurLZdoj9CSeYRVSSH6zfaJ/BaH/l6Jr9OaZ1pRa?=
 =?us-ascii?Q?ysHOcgHP7Doko60JIKA8WdEepeK2kk+IF6RDoSWRG1/plz0edsLYkWoisHtj?=
 =?us-ascii?Q?B9gJCpMhdN6mPgwscOAryK7GdJDZ5qne78SPSNyfHImgDh1VELradOXxDjXM?=
 =?us-ascii?Q?P+6/pJ/tARKLmbja+roWzNRieGODT5YG2Mhj+pgYkbKZ2juLyTmDql2bkpfl?=
 =?us-ascii?Q?pAwM2i7gLxG/PDnlm0D2tzWGY9JsA293PX2UR0Iv1pOYvmWOmXCvSgv+pLCW?=
 =?us-ascii?Q?sRw/fozzfWk5WIuBD4egPvHshw3civxDZX6EK2wrhPacok+1u6/lb3ygfPQP?=
 =?us-ascii?Q?ZvN0Z6KQB0O8PPNZ/Ntxk/DilOVqwE3fC7Jq6QfZ+Ks9Be6C/83vLAm0KDGu?=
 =?us-ascii?Q?omuR3tVR1zk7XEKnfzyr4Ueshbb617aDQrcAufhdheVkCpviOc3PXcwv3O4l?=
 =?us-ascii?Q?8ZTcWZrWlZvqpzMngrNfOOA3nBON3JJ5i8/xflfgfvf7f9Zlc2Ixb1L4Gn/W?=
 =?us-ascii?Q?MJ8WWHE+3qeyo77feQhksATw6rxUwfwxCNOfgEt+PqmkB6cuAt7ZpiBD42G4?=
 =?us-ascii?Q?CCDtFWnuJIjRD4U0YkhbPdW1u32Ayg7sWjeBX1/vChFHgUcPTWTc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb976624-e446-42d4-8f45-08df5a18d550
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:31:21.6723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UDI7da+Qmc82J3txmXOc6N5NdyCg/9cI/srYo8jaDdwzgLwtbfK0nIQiAWiwrMP1YoCemb4jpvAf+ImZgmwsYbE4E0+HhgbCehmfx3Dc4c6s8Htj3bHm5sKbVuK7m9wA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB432308

On Fri, Dec 11, 2026 at 07:21:35AM -0800, Daniel Byrne wrote:
> A dmaengine device can gain and lose channels while it stays registered.
> idxd does that for every work queue that is bound to its dmaengine
> driver or unbound from it. A channel request walks the channel list of
> every registered device under dma_list_mutex and may hand out any listed
> channel that has no client. Such a channel therefore has to be linked
> only once it is registered, and unlinked before it is unregistered, both
> under that mutex. A driver cannot do either. The mutex is private to the
> core, and dma_async_device_channel_register() requires its caller to
> have linked the channel already.
>
> Add two helpers for it. dmaengine_device_channel_add() registers a
> channel and only then links it into its device's list, under
> dma_list_mutex. dmaengine_device_channel_remove() unlinks the channel
> under the mutex first and unregisters it afterwards.
>
> They are new helpers rather than a change to
> dma_async_device_channel_register() and
> dma_async_device_channel_unregister(), whose contract leaves the list to
> the caller. virt-dma's vchan_init() links the channel for stm32-dma3,
> the only other caller. That driver has the same window between the link
> and the registration and is left for a follow-up.
>
> The helpers serve DMA_PRIVATE devices such as idxd's only. The channel
> list of a public device is also walked under RCU alone, and its channels
> hold references for the dmaengine_get() users, which the helpers do not
> take. Unlike the existing pair they do not call dma_channel_rebalance().
> The channel table holds no channel of a DMA_PRIVATE device, so the call
> would clear the table and build the same one again.
>
> Nothing calls the helpers yet. The idxd fixes that add and remove a
> work queue's channel with them are for stable, so this one is too.
>
> Cc: stable@vger.kernel.org # 5.13+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v3. It holds the two helpers that patches 2 and 3 of v2 added
> next to their idxd changes, as Frank Li asked. They are named
> dmaengine_device_channel_add() and dmaengine_device_channel_remove()
> now, and were dma_async_device_channel_add() and
> dma_async_device_channel_remove(). They no longer call
> dma_channel_rebalance(), after a local sashiko review of v3. They take
> DMA_PRIVATE devices only, and the channel table holds no channel of such
> a device. The rest of their code is unchanged.
>
>  drivers/dma/dmaengine.c | 64 +++++++++++++++++++++++++++++++++++++++++
>  drivers/dma/dmaengine.h |  4 +++
>  2 files changed, 68 insertions(+)
>
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index b1cb466f376f..b923c0ab82a9 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1164,6 +1164,47 @@ int dma_async_device_channel_register(struct dma_device *device,
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_register);
>
> +/**
> + * dmaengine_device_channel_add - register a channel and make it available
> + * @device: the dmaengine device, DMA_PRIVATE and registered already
> + * @chan: the channel, not on @device's channel list
> + * @name: the channel's name, or NULL for the default one
> + *
> + * Channel requests walk the channel list of every registered device under
> + * dma_list_mutex and may hand out any listed channel that has no client.
> + * A channel added to a registered device is therefore linked to the list
> + * only once it is registered, and under that mutex, so that a request
> + * never finds it half initialized. The driver's own state behind the
> + * channel must be complete before the call. A channel that fails to
> + * register is not linked.
> + *
> + * Only a DMA_PRIVATE device may add channels this way. The channel list
> + * of a public device is also walked under RCU alone, and its channels
> + * hold references for the dmaengine_get() users, which this function
> + * does not take. The channel table holds no channel of a DMA_PRIVATE
> + * device, so there is no rebalance.
> + *
> + * Return: 0 on success or a negative errno.
> + */
> +int dmaengine_device_channel_add(struct dma_device *device,
> +				 struct dma_chan *chan, const char *name)
> +{
> +	int rc;
> +
> +	if (WARN_ON_ONCE(!dma_has_cap(DMA_PRIVATE, device->cap_mask)))
> +		return -EINVAL;
> +
> +	rc = __dma_async_device_channel_register(device, chan, name);
> +	if (rc < 0)
> +		return rc;
> +
> +	mutex_lock(&dma_list_mutex);
> +	list_add_tail(&chan->device_node, &device->channels);
> +	mutex_unlock(&dma_list_mutex);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_device_channel_add);
> +
>  static void __dma_async_device_channel_unregister(struct dma_device *device,
>  						  struct dma_chan *chan)
>  {
> @@ -1190,6 +1231,29 @@ void dma_async_device_channel_unregister(struct dma_device *device,
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_unregister);
>
> +/**
> + * dmaengine_device_channel_remove - unlink and unregister a channel
> + * @device: the channel's device
> + * @chan: the channel, added with dmaengine_device_channel_add()
> + *
> + * The channel is unlinked from the device's list under dma_list_mutex
> + * before it is unregistered, so that a request that walks the list under
> + * the mutex cannot hand out a channel whose sysfs device is gone and whose
> + * memory the driver is about to free, and so that the unlink does not race
> + * the locked link of another channel. The driver must have quiesced the
> + * channel. As with dma_async_device_channel_unregister(), a client that
> + * already holds the channel is not handled here.
> + */
> +void dmaengine_device_channel_remove(struct dma_device *device,
> +				     struct dma_chan *chan)
> +{
> +	mutex_lock(&dma_list_mutex);
> +	list_del(&chan->device_node);
> +	mutex_unlock(&dma_list_mutex);
> +	__dma_async_device_channel_unregister(device, chan);
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_device_channel_remove);
> +
>  /**
>   * dma_async_device_register - registers DMA devices found
>   * @device:	pointer to &struct dma_device
> diff --git a/drivers/dma/dmaengine.h b/drivers/dma/dmaengine.h
> index 42a3cfa7e597..5f36b52b6567 100644
> --- a/drivers/dma/dmaengine.h
> +++ b/drivers/dma/dmaengine.h
> @@ -208,11 +208,15 @@ static inline bool is_slave_direction(enum dma_transfer_direction direction)
>  int dma_async_device_register(struct dma_device *device);
>  int dmaenginem_async_device_register(struct dma_device *device);
>  void dma_async_device_unregister(struct dma_device *device);
> +int dmaengine_device_channel_add(struct dma_device *device,
> +				 struct dma_chan *chan, const char *name);
>  int dma_async_device_channel_register(struct dma_device *device,
>  				      struct dma_chan *chan,
>  				      const char *name);
>  void dma_async_device_channel_unregister(struct dma_device *device,
>  					 struct dma_chan *chan);
> +void dmaengine_device_channel_remove(struct dma_device *device,
> +				     struct dma_chan *chan);
>
>  #ifdef CONFIG_DEBUG_FS
>  #include <linux/debugfs.h>
> --
> 2.43.0
>

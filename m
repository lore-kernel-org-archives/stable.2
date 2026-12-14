Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277108;
	b=fENtjK0PnYAHuaNEX0abGxF/EUn5w1UbpCeVd/u5gNidBU5tnxq9xnkQCVcP/T5UQL5D
	 U8lPR3BBkJWUul9Ar4wUo1w5XDlTdqHefRWzWDlBZB78+l5t5V8X/kh5xR5H8G2MYsNbm
	 5lzWZDqz+/onGVF0neEahyLYQ0NyjY3OhNYI1czoeyNLhI0p9SVLIS1GUiYDFlXvfvJmL
	 BbsMsqA24jf7LQvGr13gGmUIfU0e2jQsA/2JRUgIX+0epBf0UMZp0po14VP2pngakOjDR
	 38AFqhC5qS4zl7NVZSeQWKAEHM48xLiEVIT7FI/G8ZoGIWXIieKddoZMXx7PtPJxxSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277108;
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
	bh=lbqPl0/QDKKMWYHk1V0bHyYox0SqBZRxbOEx4fJTjyw=;
	b=jDxJkxm4xORn3ixnDcpjipuJyW87zfWC6eCuZ/suTzVBZahKs6N5RLAVslNTaxUbAPCe
	 0uke98P1ZQlDSO8ScTuufL8wIkcq4amzHDeB8mbu3XdI5Y3U0Y2vdgN7dFxeI3gUJ0pZa
	 OrPJVFB9cMuAIQUrRUspxX5Sh+Dpz8ROj43H1LVCZASPVrkihwLnizfrhhnUyA6FxLUGQ
	 8saTqYx7x8bADPHM5GDyo7MVPmEdXDuKJuG2LBQHuD+0IbXr7ONf7eQD/DRJHIYrzNfnj
	 qMglFb3e1ikHxSzEgu67YqlanVA+kbhQ/5iSM/HEqmX/V/cL9E049nv0JokwJJLjuCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bj8jPYlW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013059.outbound.protection.outlook.com [52.101.72.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8CB60A2639;
	Mon, 14 Dec 2026 19:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B8CB60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bj8jPYlW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u7m6IfDJYR+aPrDr16B6Mz4GZNbBrnD72P0MxlJDTLVe3LPyxDbAjM0iiVB+7b0878LgyUEFq9ObwudVIYH8CzvgAHj5UVBMhOhwFLYD2dQu5JIrbUiHb3wfbROpOeSn448ihuK4gKt9hVG59mh81ypadv3RwaOThqpg6IDoaNRvLg3x+viwgReUKCyfTj3R5a9phk8BJN/xP0Soq8h8swyOzUFRy7QxXT1VYiVsrvE0jwAW7PvBIRKm0LifjYyDWoPl3LNYxi/r66KSyicRB5GpCP68VKACPgp9vyCnVZyIWTsXKW6VD5YHISzPQ2GvervGequm3Kptjy4LWi6Erg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lbqPl0/QDKKMWYHk1V0bHyYox0SqBZRxbOEx4fJTjyw=;
 b=CnSKuwv9bQziy2k6QoR90OtVsJC/zXSjSfC07ymWXG8aJoOIJhO+LhELviM2U4AqTLTp2qbM7u5kZNuJjA7FIpAldKuo6CEFkICBgR1auS2L2Tht6bDmo25KGfroNjEDktJJvN9iHlZh5tywrKjL/6DdNlCPlZiZL4tbT8jMqjZNwkNFsICvpXp1LTaX/yCtLX1enmBPcEHHuBwYrItkPlYt0IgYuBnSlk9QdKrluHLf1ZLvdmoFZidakwAZPIs+7/x2mlq88bAkeHlGWmHWoYwUu+esH56IbnKZJjAZpFSxRSXyd732UFseT2P8Sri6hYXzLBMgZ0eNZv6EFqwzbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lbqPl0/QDKKMWYHk1V0bHyYox0SqBZRxbOEx4fJTjyw=;
 b=bj8jPYlWDIl8uO+hj+lD12ePAfBN9v8LeUVjab5Pdb6IGcDxn9XsQGxeYN4X9ZkYVxXib/LpduDrQ4cmCs1avj2zjxi7kpFdcmhGcHV+EPmO8GL+bm/9l5HqfjM2Lx8BrqeBrfCtBIJDX3YgaU57jteuug8V1d5muebs81WewskZmh/kvzAZ42Ae1FWUWuAou0D/tukumxd2fwc5eoiesGr0TE17SsrMjccJaOyyaJOaU1wMQCiqtRJkwKlAkqKHdH6CPV7tRNEjFKc/tC6chVhCgWlUmf7YfdLKTNBSfQm3UxSsNThsB8PBbbA1Uj/DEQS8jfDhWQbXRgu/1IyV8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7314.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 19:38:25 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:38:25 +0000
Date: Mon, 14 Dec 2026 13:38:16 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Dan Williams <djbw@kernel.org>, Ruoyu Wang <ruoyuw560@gmail.com>,
	Zhejun Huang <zhejun_huang@linux.alibaba.com>,
	Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 4/5] dmaengine: idxd: unlink a channel under
 dma_list_mutex before removing it
Message-ID: <ayBFqCZ8jvxnbyQH@SMW015318>
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
 <20261211152138.597608-5-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152138.597608-5-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH8P220CA0058.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::32) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7314:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7d7940ee-be88-4668-bba6-a81d1098cb1f
request-id: 3f899abc-9dd8-4ed0-41f2-08df5a19d1fe
X-MS-Office365-Filtering-Correlation-Id: 3f899abc-9dd8-4ed0-41f2-08df5a19d1fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|376014|366016|7416014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A+OEegWoCgxUMiX/eYAcBukrYnIiR2H+V4ZemBbrTxf+RwdTvM/D9We1qVtNNEUAoJSMG9gBtai9YEh5Rai6MA0CUDqo59Vab71b5a4Ms4lP058+Try0OykV7ANxYfWJQLaPFuhmoXu+XDuxZzk5Ax30mpdh6YMfHkqUFOahGWO6Xjjj4ysB99aZo+tm/kzJAzMiN/1G/mgVmMtfMF7P8RGgUgr6eQJRt/aSMRiNdsTf6wlbu07gWFBQ2ACm/SW2SiHuwIl5/QJbnzZBY5bkqUhAmHG8HbjubKQK/liG2Wr8JO6Dr89qu1GyabZtqBZenTqh0kqJUOUP8vlmNqealrsaamxunS3XLGyIKaGjqV8FtbJrhq9eOXKD7TQ6XRnIierUJANXSRY1wOMl6n4DiQaxa4SBKe9YttbAKpZyg0fewggvbtu9NULlvS5j1fS7i2QroU21XY9xd+Ehr2PfqCpZorrpvZaq5DHwX5tMsvZD4px/Fhn1oGPCcwsLWr8/ZsIT1KU95Ky8qE07UQxDfqG9OZbVVTAx0HCZcHa+x48YGRbgjR5bV2joXENOBwyJEoLs920QbcsCnbRkpu1aEaB8amtbTxI5QhYaVqn5U1rhIxVg9Kkur/n5jL6Cyv08J1N3tvEuhvmwf5tSkbXGuVoTTFf179M3t+f9jj/REEc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(376014)(366016)(7416014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4gS1QpK+iYFbVaqNGF28NE5uLklKJcjt56vXmuPD3YHba9sZN+M08w3MrDK0?=
 =?us-ascii?Q?eCauGe9npRAClJ00ypxPn3HJ9xtgeoUCrnyrI6cC2KDz2PUgHDur9yFIte8N?=
 =?us-ascii?Q?g88W3N1+ItvxhAqmjcVEcFR8zG1Ttgrv15HGPeIvNtrZ7vcU1HfadRdbWPdp?=
 =?us-ascii?Q?oGzH0lq9AGABIy16VMkoi5MLEyePZsbO4wZ19QQP3NBOtYEJNq0a2ButlF5a?=
 =?us-ascii?Q?wRnaDpAgH43MB4KIb8hVXchrKpLmfokQEimKaeCkM89AwEoLS69DYYZ9oMf1?=
 =?us-ascii?Q?+6AMT7dPSzF6v+V1uZMGAOhFg1jDXO4Bx5pOp9l7vRy1Zjz5ASp2gtLOHfrA?=
 =?us-ascii?Q?ILDyigg3F+wCv9y3t2yKdtviK7o68fhv/0jC7fUlOxitSKCtXgVFXDD6/Q/C?=
 =?us-ascii?Q?EXVP0Wbhd9et8HQmxK83Bun+C+1rAHr7iGY8q6LInZ24LOcJ1Vs80Cpig36T?=
 =?us-ascii?Q?o/sbpy56T3m4YR/RY5vUdPkyFzVNUx/X2i/U6j8kMxGDK8iv04XXWtHMlJ/3?=
 =?us-ascii?Q?DnrPefyW8aF6btF137zfhMqejCH0LIwVNHTbFBQk0k8GnyNh12lzpWo4PsdG?=
 =?us-ascii?Q?bSifTgAcR1GtKxrdHVgNEB7ErLAxDh8dXYc0MTzvWYM1hZaJwanKptAo3r7q?=
 =?us-ascii?Q?rEQP5HgGB1STpWFd5L94AC/FYxIeRtSwTD14dTvzyhPtbLm7rcwCHE1jQo4e?=
 =?us-ascii?Q?onYj+H/+Z7fldHI53E1c+xzcds5ZRbw8/bVVKwgO6b+PB6PARk0pyw64hqLu?=
 =?us-ascii?Q?8XTZRo1Zt60mI6q4n+t9yDCFdSSEl07/c1NeFb1RJrhypWKq6xtcJYqpmX5X?=
 =?us-ascii?Q?6koSAtxBRHsM+v1w9napLvmF4TebyHwcJEPzj36KaeFPg/dt/y+bPLbdlf+l?=
 =?us-ascii?Q?sB6kYIxHYkT6cPp8jMXkFchQ0+hScjhxedf6DvVzF3tmkZ/qpblcQ5IMi3HY?=
 =?us-ascii?Q?KoYL6O782+RXuRFvrUzLDGs+hlutn+yA8vO88ou00piQuQJUgPpPLyifq5lx?=
 =?us-ascii?Q?St6Vtv8GqDXo64hvim31y4maMnB442m4GXfZF/CctfYfX3diC8Gbgyx5O/6K?=
 =?us-ascii?Q?4oPaxTje4jrCu8gFCOFIS6+/GuPG7clb9h5ljoxr0ft1gFUJwipvgJLxUfi6?=
 =?us-ascii?Q?fBi+id2kv1MnBmHRaNVLG7fvmgsFvH8vkrnFflJ2N1TGiP3JxyLg/VW4qKo5?=
 =?us-ascii?Q?tWkpvU6ZS5EAbrgsmWK3p2g3OvH3nHT7CK+8YZLpIs17e2faoeUwBP8/Crb9?=
 =?us-ascii?Q?SkCXbD2WIOAnfHqSDzdsscOGWkzBvzNFgbMlKfkI8bBdVTDIay0uegxtdaCy?=
 =?us-ascii?Q?GFqXZM7yxZHch8WR0dIXovBXIEsbb1a1xmmOwrqu35repAdma6t38lVa3qmP?=
 =?us-ascii?Q?qWPgWOOYXLaA16EEZRuA8rdf+j5qzjWgLdBhAC2rXwi2BEsZE6C6/DvpXr82?=
 =?us-ascii?Q?0Hn+hFttHTd6JFSKlL9fZIxqoNookDxPEChQWKeYmYYeUO+POn6kHTpl9XBc?=
 =?us-ascii?Q?g1vcu5FUWxvtxQhW2GYvSamzaVqQgUburXcmp1K7IW2LjsMRo216Bfww1smq?=
 =?us-ascii?Q?CGFOfg3BcFQ+/vNDH4x0nu0+u1i6TDn9xqWNBn9rw75wMNaqL/Z4tVsFh0nZ?=
 =?us-ascii?Q?EphhTBLSUGvs5zqFKN5WJp3IjkVhFBk0KWhJQuJazI1SGCxov13e4yraJbqN?=
 =?us-ascii?Q?g1GI1/a2H2snbOKv0Bd3xOZynowaNgJoqYneGw0f8vsXDaiPxwEvti0a17Fp?=
 =?us-ascii?Q?asHeS79XVU8RqMnAVfr8nV+QXwB1hilTdvcVHQ3JZJQHi9XX0qao?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f899abc-9dd8-4ed0-41f2-08df5a19d1fe
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:38:25.4826
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CErPM8BPJeZhvV6TFk5S0RL7omOXjdf2HCb5l0WeVCNqbUQ7gTf0BKvI8xUmqIbxV63XtMmNDyvnzZFjJiGsyPtpR8OFRnpqLL4wvyKeC7KE/V6sSXBpqFjqLfI17JgM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7314

On Fri, Dec 11, 2026 at 07:21:37AM -0800, Daniel Byrne wrote:
> The unbind of a work queue unlinks its channel from the dma_device's
> channel list after the core has unregistered the channel, and without
> dma_list_mutex. A channel request walks that list under the mutex and
> may hand out any listed channel without a client, so it can still take a
> channel whose sysfs device is gone and whose idxd_chan the unbind is
> about to free, and the unlocked list_del() races the locked link of
> another queue's channel. The quiesce that precedes the unregistration
> kills the queue's submissions, not the channel's presence on the list.
>
> Use dmaengine_device_channel_remove() in the unbind. It unlinks the
> channel under the mutex first and unregisters it afterwards, which the
> core can do and the driver cannot, since the mutex is private to it.
> After the locked unlink no walker under the mutex finds the channel.
>
> A client that took the channel between the quiesce and the unlink still
> holds idxd_chan across the kfree(). This is a broader lifetime problem
> of a channel unbound under its clients, and is left for the change that
> reworks the unbind for channels that clients still hold.
>
> Fixes: e594443196d6 ("dmaengine: move channel device_node deletion to driver")
> Fixes: 397862855619 ("dmaengine: idxd: fix dma device lifetime")
> Cc: stable@vger.kernel.org # 5.13+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v3: the core helper moved to patch 2 and is called
> dmaengine_device_channel_remove() (Frank Li). This patch only converts
> idxd now. The idxd change is the one of v2's patch 3. A second Fixes tag
> names the commit that first had the unlocked list_del() in idxd.
>
> New in v2.
>
>  drivers/dma/idxd/dma.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index ca73fb81849f..a7d996739b1f 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -312,8 +312,7 @@ static void idxd_unregister_dma_channel(struct idxd_wq *wq)
>  	struct dma_chan *chan = &idxd_chan->chan;
>  	struct idxd_dma_dev *idxd_dma = wq->idxd->idxd_dma;
>
> -	dma_async_device_channel_unregister(&idxd_dma->dma, chan);
> -	list_del(&chan->device_node);
> +	dmaengine_device_channel_remove(&idxd_dma->dma, chan);
>  	kfree(wq->idxd_chan);
>  	wq->idxd_chan = NULL;
>  	put_device(wq_confdev(wq));
> --
> 2.43.0
>

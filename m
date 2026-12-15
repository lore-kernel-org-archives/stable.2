Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322997;
	b=VW5NtnWl0GwXrSE/PfTjEGxv/fmiggPZCvD9vve1pGAyRx9FYI/Za6kbGP1mvxhDOwMK
	 2QyVeoPAw0djfCRPjDkZfr6+Obedq15jLeAl846pxqB/UCqwKLJuKLeQI1Gk078goR7yD
	 G3oH7KF7gM84B1JXt860hfEum1/3kmnsozokthjpfk4N9P3K3u3w3Avo8gWCk+VVa4MNS
	 GjL7p9E3AUQ6N/lCU0621b2Hrt6cwsG9sNdxwPv0gNa9AifzUOEZ5JMuH2fFZ9BNdY7J3
	 OmAEDfq6oW6GJGFTNyHvKBXRWzpJffOMHonaELpCLC7/KxRiJG/z8ZtdDGIEgYOay1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322997;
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
	bh=OL3+HICyKFSCqfHIPfrpIMOVTvMm3Z7xxcl5gOmDLc4=;
	b=CuP3RnML2yaRFlP2b550ZrmDRejAQtB4eL9vJs7WXizZo66vE1sis+P5zYK2UVreVJJK
	 aRq2iJOV1ElrYi3/hlLvDwtRIkEzjUvJCZJRdgvyroJsze0wSpYiPr5AqlPJjJ31sxBob
	 ovRQzAo7d/8ve9xxP4Mdx8rt1L5aKKbnCBzJGhSAFDz9tRZaFeAaptMXCnqJQgIBi2mbE
	 yX0+6bGXNIGFalmRG3NGJgxuvBud9eUjBS4T9gz68R0CxdDRiDMdDW7iBCOFj9qVNnrwy
	 DXIRUJokI2OuYzt4lvEkaOdNudGr56Z4yBP+uEVqLZ8yyepFETjKE7OoF+egaKrnrug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="vioIi/KI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.50
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011050.outbound.protection.outlook.com [40.107.130.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384BB606A31D;
	Tue, 15 Dec 2026 08:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vioIi/KI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A/nKkwoHOqndbFO93M3zqzwW5uOOgNJqhQ+xW4BTjcISFBSKIB9Wkn1HwKGwNSXhqXScQHQQa2uJ2D5jCdw2m7fuf9GAa7vgAw3Lyt/Jsk5vLxNa7H94gShEyrof3TT1AeyuJ9fv5HFC2nkmlmVOr2FUf36ssXke+5u8f5idrdaVd+ItnCLrvp73zOwCzCXSdKeu9FsM+0QDXAN4UwWV3r3rhppwmByakPL3Vs3Pdts1YZYs6cMGYquaOt1shKGIOX7C+7flJboy8D/AiUHE4rquFbbIUq7Ou9nJFbNFYoeVjUgS8UU2qlsCviUzZzfYZH2mCmF3fj9xtS+447eNyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OL3+HICyKFSCqfHIPfrpIMOVTvMm3Z7xxcl5gOmDLc4=;
 b=vhYAKBl9ons1f/K7NrUQsky2hEXaNnMF/L+UcChg7GCIQ/yMsryLms7fuln7gKgsEU7Y8aI7bKjA6Ihl4x9yNsgP7JX0lVzigrbqX/OJymJ2h6r6au6kv3CCQEbio8lOFFL/flZDJwJndcGAvQi6hlTAJShY7IScN78IwvlB7tXdE5Noz5miw+67CZ3m6Y4qVAiSuxPqpjMNt7G7b/7OLwa1PvZ3+7Uqg6CqUl6JzR5fPdncYP2+gecBgv2ifVYZF91IHPTKpvFw1TrLrCfCSh5vO6yPHrzQPhJWBXnVMto/ZKiSwtUgI8jedDQvb5Ky0W8r3pq3vkkX6UdM4Iq6kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OL3+HICyKFSCqfHIPfrpIMOVTvMm3Z7xxcl5gOmDLc4=;
 b=vioIi/KIK7ErqKzOUvcM/U2BBoqX49brpQgTqbHKxU0tV4KH/mk+EgNKZEayN6ZNn8kewxJCh2JpwQEEQDHdRW1q19aoWVYQxt42njUXCKI+2sIDN1fGIMjcoRP6JGaLkQG6er8u8z2PZu4Q6DSLecIEDMa3PNPQMuzCmokxTAY/mK3hhe32802LCwwNa107X7ZJodUdwLwUsKP2S59wKNi6LXxkZMgm1xImun9RjP3RklEIGu3ehcnubGoKZ0QxPtp5Dh2H79Etil0haPCTiEV8go1uyIlkw/WITINiN2ApSWcOicp14NRajilKhsWiyr2m5yaRc7CBAs1+s2bdHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by MI7PR04MB125905.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:23:13 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:23:13 +0000
Date: Tue, 15 Dec 2026 16:19:56 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Elkin Cruz <elkin@google.com>
Cc: Xu Yang <xu.yang_2@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: chipidea: udc: clean up bounce buffer and
 DMA mapping on enqueue error
Message-ID: <oru3gjhbn73zv5h3n43hb6b6ggt54q3wyxwejmn7gzcwcspecy@zpxgiucyt5co>
References: <20261214224159.2498481-1-elkin@google.com>
 <20261214224159.2498481-2-elkin@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214224159.2498481-2-elkin@google.com>
X-ClientProxiedBy: AS4P250CA0030.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e3::20) To PAXPR04MB9422.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|MI7PR04MB125905:EE_
X-MS-PublicTrafficType: Email
client-request-id: fc47b607-3fc2-43ab-96d8-0e89fe0856de
request-id: 692baed9-e512-4ef6-45c4-08df5a84a8f3
X-MS-Office365-Filtering-Correlation-Id: 692baed9-e512-4ef6-45c4-08df5a84a8f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MMK/rR4I4fxQcPxzHRO2AzPpATXyQOnZQWLddJxHb0aZc6NmAlkLv3mMgslu+y8KJUR/LuN0o5WqruMI3QU1U+VbE3PD45uQftiZhWEdEne5vm/PPzlpiMt9s12m10PlCSFfbv0UJ08KW6DFfzjHV+dAM3R2I+x1EuVbJgcHE9JxL4TtY1pJgXcm+nVmr8EKtxDKeNl3htj/jF523j5kOAcyaz5AJjGmyDp8q8oBZqYG3bDT2lbSskUE0/7cpYKI25K7NgXe73DbDq+8+M7lxqAl5qEfM29cda3a7exm6gXQewMUz/Nbm6PnfW0Bl0snbDJKvOAnZ9nzRTFljd7+cv/ZrvbrxGzT8n/ja/9mUT/dRLDSN/RAUjj1PgrzWzzfsvazRljK+P5K/JfMJeYVBHdSzZW8bTI+CR5Deu/W606gUI6swwXbWpthukjVLNbxdHaSUYWmdHBfBxyiXjOTyKGHZnZloWzRmRX0elID7vbV5Q1tSxq6aeCMOU1PJ2pPOMnGJCEKTD5GM1GHOHDk1eVjLE4vAZ2BtZCWjrEwNYsNMOtIP4I3pSJYHP5+iz7KSUTxj4ASs3nV0WgjgEnwJbOP8wESrNdyro+yUJ6+r7YEI/qaGSPD4u0Z6ic47O/JIT/9wbdBWMHutdELq+rI0w6W2eXQuSS2RmUgrM8I7g4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fghQWsNLIZui838wgAH0h0gidSsQvzI4T7dr8TdvnynOSGk1yal5Dx3xeeKO?=
 =?us-ascii?Q?vsNkUaZNI4rRMuIGlcpHn6qBUlxg6LNtBjs20RWxUsVf1M8y8zjlsaL+EgHi?=
 =?us-ascii?Q?XQeZbHVzDANIY9Pp74V1BHeRsWvA2vTLDN9LYCB4usxzgeDq15x3FqmSqoh+?=
 =?us-ascii?Q?WI91R5yTDtlpdzNDlf1MPZ4K1cMFxK6Zo/5wsvRfid9LtkZT3Mn4XVEcCtRs?=
 =?us-ascii?Q?QfzTsw0MD6upbH3Hjd/JWppXafqk3GzTnk+yD3ZsljDcYH/uQKe5L4fZ21UL?=
 =?us-ascii?Q?mFCrTpxdV04hSct9bHtStn7M93mi1njihseGqrSONrMONDZ7PmJ+mCrCcYF7?=
 =?us-ascii?Q?gLuMvmlcqh3jAbAK997P6oTJe1OCSWO/JB0WBlOB+4EN2ARroEjOa/GUmR5a?=
 =?us-ascii?Q?MLnuHCSy7noSqmDkZ2ijRe5xVZgcpe5oqwsn3nwht/aBhUIckx9rqA1tv2H6?=
 =?us-ascii?Q?4Zf4jYf5LKBwceUAEgS4MuJCJuOdRH1wI6xAw1hciRoAoM/yokzCMuDpl6kp?=
 =?us-ascii?Q?WOKVqbEVCHJQ+viiyhO08VumjWvRmUgmf1QKC1hS9n0+CtzeAdlOP7Q/34G5?=
 =?us-ascii?Q?fwLDQGA9AcXAMjCd3m/wXdnkRw+zkohgllgQwhyyGp7Sx9pZ6Y7CkAbaFzn1?=
 =?us-ascii?Q?iCvRcxhPZb7tPDwwbpSTiWsJirerd1AE//440T4ip+h+4y6GA40DQ5/civDv?=
 =?us-ascii?Q?Tgn3CiToqY1mpkVYVGmZU+Ag2c52zF5XC+1xmH/QfxRBT32+r3/Sq6XPUkss?=
 =?us-ascii?Q?uXVcE8Z09tiRM8WzJSHhkuzmTUbjKmIOmuFZN11yFCHDD1WvOjnpQLPhk0aV?=
 =?us-ascii?Q?rrKtanywAzIBWYa+fjKelTGU3ER+nt+aTbK6rEp5PN4stiVJJysx8gg5qKAv?=
 =?us-ascii?Q?kd8HEp9OgOTyj9a01C8ENxwUDXdlZ5+ik2kwPE2dH3Rxh+SY6Xl8Ufx/LW1I?=
 =?us-ascii?Q?uR+GHP4mcT6BM+Lox5JGfgp5QVfv7v9dJwnGHsHXOY/0yehM1W6d/U98XG7d?=
 =?us-ascii?Q?SOPWV8CFoLynE+1b0dWiTXZBZ7BQ1Qry8aGUamBO3uwE4EstJe/WjKabYtRd?=
 =?us-ascii?Q?tbGc5B77fw05R3184TTrFgXroD83MAzc/l+P8uxfQ1UV4pxL0ZPAmbQHGLkD?=
 =?us-ascii?Q?an3KU/4xOBWMjP8nyat+WtQ1ntLBNtRFwkczAeJayPRS+9CvT+HZcyjbaKqj?=
 =?us-ascii?Q?fePhr6f/6XmNU+mtE156fvW4I0j8b89h2fSoK764HIoFHVvziDZe3dcX0VvO?=
 =?us-ascii?Q?0PTLhVHgx05ddTp6MfLNe/qRmQh56mSoI3lVCpso5O1yWonL8++QYMBEWXjz?=
 =?us-ascii?Q?1AYWn5FMTQsAYgxoIJl3qcvt8O5Mry5vfEogM3bV+YmCySNzs6yBbBvVqwnX?=
 =?us-ascii?Q?oiuISIyC4YQyxBIHwkK71Cs9dlSOY4Zu8k+cfejRh3YhRoQDOn2cBbvhgvLe?=
 =?us-ascii?Q?51G255TPj3miozVKb5OwpGN8UrKnZMR/nF2DsKq/UcCUU2eVJv0Ge/JbHUVb?=
 =?us-ascii?Q?vP0JMAOUTlpFyqnzZ8JdurhSwURazcPPpbWP56RK/Of0PnTvl49JlwC71IKT?=
 =?us-ascii?Q?U0n6m9cIZn0/K94WyYSb5XR3VvgxLstEfAapYy5tbmNUGhswIBgAmNR/dj4a?=
 =?us-ascii?Q?Ba9S7AbnxUFmxU9aStTYY0E4rDdiy/RHsse1GkL0Y4MAzgX8QCnqVetiyiIm?=
 =?us-ascii?Q?PIz2ea389emHpq+2fkGVkJ2B0XBQcF/2iIb9owEgglHiPhRRH7Tl9oJ4Ygn8?=
 =?us-ascii?Q?8/eUqRF9rrVufcb0XEE6kCX4//AcahTosD7bfL7sHGSK07LDmu2q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 692baed9-e512-4ef6-45c4-08df5a84a8f3
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:23:13.1133
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yNV3Q+Ecz//47MNyjnJy3j5lIH4pC5WhAr1VzZOotAg0qHqDbg6sfau2vRpYI5EaOc+v0lpgdOHjTQU/z8luI6AhGdE/J6+FIdVctcwjF4XuixGWjDkn8mR7ad8kNJ//
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB125905

On Mon, Dec 14, 2026 at 10:41:58PM +0000, Elkin Cruz wrote:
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
> When hw_ep_prime() fails on a control RX endpoint after OP_ENDPTPRIME
> completes, USBMODE_SLOM prevents hardware from auto-flushing EP0 RX on
> SETUP arrival. Flush the endpoint with hw_ep_flush() before freeing
> allocated TD nodes, unmapping the DMA buffer, and calling
> sglist_do_debounce(hwreq, false), and return 0 directly at the done
> label.
> 
> Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>

Acked-by: Xu Yang <xu.yang_2@nxp.com>

Thanks,
Xu Yang

> ---
>  drivers/usb/chipidea/udc.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> index 98658b65b936..a99077434a29 100644
> --- a/drivers/usb/chipidea/udc.c
> +++ b/drivers/usb/chipidea/udc.c
> @@ -705,7 +705,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  	ret = usb_gadget_map_request_by_dev(ci->dev->parent,
>  					    &hwreq->req, hwep->dir);
>  	if (ret)
> -		return ret;
> +		goto err_debounce;
>  
>  	if (hwreq->sgt.sgl) {
>  		/* We've mapped a bigger buffer, now recover the actual size */
> @@ -719,7 +719,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  		ret = prepare_td_for_non_sg(hwep, hwreq);
>  
>  	if (ret)
> -		return ret;
> +		goto err_unmap;
>  
>  	lastnode = list_entry(hwreq->tds.prev,
>  		struct td_node, td);
> @@ -790,7 +790,25 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
>  
>  	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
>  			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
> +	if (ret) {
> +		hw_ep_flush(ci, hwep->num, hwep->dir);
> +		goto err_unmap;
> +	}
>  done:
> +	return 0;
> +
> +err_unmap:
> +	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
> +		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
> +		list_del_init(&firstnode->td);
> +		firstnode->ptr = NULL;
> +		kfree(firstnode);
> +	}
> +	usb_gadget_unmap_request_by_dev(ci->dev->parent,
> +					&hwreq->req, hwep->dir);
> +err_debounce:
> +	if (hwreq->sgt.sgl)
> +		sglist_do_debounce(hwreq, false);
>  	return ret;
>  }
>  
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

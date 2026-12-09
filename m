Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.159.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796831844;
	b=c1ebbm8uQXB7zjYCDzJc3MJtGKnRRQofaNNJH4mOgfLp5Wlus9mwpiWIl0QWOuoipsKA
	 REmyLA8NBHoX32JGbDhPxNpy39YMqcnHPevT5J1Po9FN05Y2y3VCLrOq39NDfXUrUwzci
	 1pDmy1rpmcPPFW8ixYEebx7TFzjPx8bCVeqlX9usSCtwM1jJKejbSkaA1vjt5LLzNhVe+
	 9IqHKqoLN7Q5PQAQMLuYfO93ITAxg3kLU70EcEf+8i/Uv4dvyKZIU39K2dGeGvBaYAmvE
	 8ncLqO9HUBBwKOyKkFacr81Z0PynTAwDBlo2zMRubRcBvPspWYHjAL3zWPmG8IKKe9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831844;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=/Mx0CMPsUD/kAJdDSZzfZoyO2JT9/VsqsY9GuR3b8Tg=;
	b=RTIeSURiSSJ4tfY3yYHPjbUZO+/8UxGHL/yQNofVK7r833gn8rOXN9VRXvwRMKqJmaPU
	 ugbtc7fJD5glL2+T3GWK/hm0DflYMTTipxgdDNivZRFjl4iG0LvcuFUETZzgc3pTOpQ4F
	 r7LXF7Bcq8c+TPK6iJErcFkgtt/bKtwjeoBTKVoy4U1kzm37rpLUeKFloR/SihGqEwc17
	 yq9Wo9DLprZyhYBD+MNZBEa7GkSdnDuiyqZyHCi0AfWVERe9O9cLCraGeahEB8gNzVKSx
	 pxhOnZa55Ub6FW+CLZ3hEPGBqJlVuIZbR0z1c7uXSe/qQ45jPEo88ffUTlhiTpbJGRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ck6iSuju;
	arc=fail smtp.remote-ip=40.107.159.58
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013058.outbound.protection.outlook.com [40.107.159.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB11E606A31D;
	Wed,  9 Dec 2026 15:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB11E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ck6iSuju
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nayitZgwsYaM3PUX0K7g1Z45gSEnnO+o4khI3noDBqaOQ1gvt+p5pgqHEUWoXvjjxYDMmV8adB0jF9JNpktLbkThaH6PbY39vkFuI0YjJmj49WvAj//KPjAfYWKBXKiDN3s91gYkuTLIyKc50+KjtTEz3KTMmwBVWSOM/j/ntGmNIIuairA0Qm5kBBwD9n+dskSqTBRDRPc8bGi06CWNTzDTSC96AofL9Ofm2NS2D9qak2eXOQL1EkLKF4ddTxQmfPh91Mlh0eo57I4dSSBf6MRrWmORDVB8vcGkYPGHR8zne7Tkf7CR01QLJJEyswfqnCShNx2qF5oNUr8XgLZ4qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gxdIkL+ODg2/A5pisQ7X5zRMIbWfAPeZepjzSwp31GU=;
 b=ToH4BzIV8rXmBAvu3ADeC6ujWG7ewG8ia0TLLxSgCcp2TKpeviN1JNaS8bkPiRfSDlP7c2R8daNkobSYdZUu8WCD5H8v3lCj6v5cTJDFmzWuIDx2hNcKD89ZAKwgXkVscCIshaJEwq+H4ei3leAAcJbUCRKdqsrW0JhxdhEbIVLSjLNBLY0ynnTOuqs75oRX4j3dhF9+TlbTlsFD/n9QKjFpOLmoVMkJ66/F+879kalHX29LZtaxfgzg1DBY+yf0iGd/MAVK2OkMg0fhPMpPb6HP9IpAdiqvjIyDvOSmAluVftHeQV22ufHqK9AGziQDzofr26Hd7DmpjxPqce0AMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gxdIkL+ODg2/A5pisQ7X5zRMIbWfAPeZepjzSwp31GU=;
 b=ck6iSujuy4A70mV1BVpSUirvY6Rj1S5J6QDCS0eZgHfYgceFiZLyD1EYgqpRbLkAFLYMFEx/nFc8HU6uzqSFFpsA+nuNKW6QSky2jZRu+LLLn00VchyVC1dQrZPYBAVsrb3XQGV40Nr3lrfCqkRL/DX3f3oFyV4WeiUTwfVPuPDu7AI+NA6Y78VJv7ol7a1jINlLp4oRtAr7VL9puELLcDbV932O/YD2+Fdx3qNt/aWy2yVZH0xv9NnFeUlntwMukqtCv2LIg41v7VC4uXV1ncd3SS49cRs7T5myKXEunQLS7Pap1/MPbtQsrpzcs/rHFclbEmwJgN+sCPBcT+McnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7881.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 15:57:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:57:17 +0000
Date: Wed, 9 Dec 2026 09:57:05 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
Message-ID: <axl6UfwrqzEK_0bj@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: PH5P220CA0010.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:34a::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7881:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9357116e-6a8d-4f45-be95-1fddd8064b6d
request-id: 96cd0122-6eca-4db2-3ad7-08df560d19a6
X-MS-Office365-Filtering-Correlation-Id: 96cd0122-6eca-4db2-3ad7-08df560d19a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261022105027099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	30MAuN2Mp7pNNrIGdSQKqdFvz8Q8znTAYnL6Aewh/PwZdTeU1smMfPLjhQGf0ogxv1ndT1afKviHRmCsGASdD6NdO3UWr9ak9IgKU70eqWv9JWQljMPEKj285D0ZNdYt/3SbqLkCi4KVS5KtI46iBwC1wY08Ob1+88d5iMndLf3/7JN+Ro+/v8JfNZa8fo3pkmUqOf6scsEHqrdqIHuRbs83t7lggoaqJrCTBWxqFrWYJu32DyCe/Rrvh7ZckowtDxJ41+wREg6Gfof1mh3V8adSXUWuQzFMSL0Vl53X2lkmw9DNUKRTNMd3v3kaZAU6ovjfC1oDE5fK2xhD973XyIL/Hgp7pHrxL67xCnidZ5qbI+qEp1+lnx0P4qjPvp/tFbMORbQ+Zn/VTOamjKGqn8YwFxtWR0kRvVrSWd7w3vth6wUzrOxpKbjYoyOJrdktPPP47t6ornm8jFaJWDqeWzFN6K5aa/DTh2WF2E3+02o0F1O+I7wG5qVN9SpryfIeVurMeZe7sVFmribpXwnnMev9Hseqgc4l/8OoA+Z4xB8yZG7I3t1Ugkuzhp2BVZSC/okmxQ1pCb/LWYFQz6U61jLkUvDGE73MaVL0k0x6u/wsTgWrQTmgGX9ao25T3OXz
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?yfb59OB3HeSROsyD9dVF4Zmrx3nIOSrADeqwa4FExEO5ZoZtbtYV4OE4bU?=
 =?iso-8859-1?Q?8LYVAc7HlAOAGQiBkukTpdjRHNgQOGKfVraakTL9cZEF2GnLHbmHUkksNV?=
 =?iso-8859-1?Q?kYQSgbZyeQJHmWekGY9kdPT5cZlzEFHqRsMsyuCDoh75ufD5rLqoLGCFeh?=
 =?iso-8859-1?Q?do3uqSDhOJ610mKxZAsKObzw1xLdGgt22zWgnxRvr1MrjHbjk5vxPw7lLl?=
 =?iso-8859-1?Q?7BNI18oHqK71g0Pw6PrnbWQKgVdoJhSmq7UZHAbO4FF2XqjjcyFNV1gS39?=
 =?iso-8859-1?Q?XWyQSDe1wItUrVfD/1ks5Frgz5J4xGHlOOh2T9dkteHsGH63cYQocXoH5r?=
 =?iso-8859-1?Q?uaUPBGsdS9Q5YrmlVmnO6p9JfU1Nr2K6b2ynFFz3+tey8/Y8mHZKZ3lbam?=
 =?iso-8859-1?Q?m6NK57I6ioqWZhRnCY+mj7H7oONNVpVNSLuGjLyz2XjDsW8bxDV8oGp+aM?=
 =?iso-8859-1?Q?TclFEOJ8gj5qlrVe7wdWuG89JlIUrjH3IvLg90JQTYevE3bI2vokor/E8c?=
 =?iso-8859-1?Q?6yfM/k2P0pwSnoa7TsdF3jQirKOTTBsG9yTugSUKnV5SE/bQfSDmy6FK6D?=
 =?iso-8859-1?Q?Oewd940Dg/v34aarRcuX+98+A+hGMNsCTrjVWlIso5H4ayI6TGgL2Rnk5W?=
 =?iso-8859-1?Q?2PCQN1lBCmd3En9BHMyceS5bOWzZzDitIPBRYO+ckCz6aFce+T+qAiPpyD?=
 =?iso-8859-1?Q?2pdEL4DzzSA4mA47qZrKKyON9mvVg3jbQuOvWasIK4c74SLZWTocdBJHFJ?=
 =?iso-8859-1?Q?Lg6PzNbRWZ+Op+sDuwZD+VLBKUDsFyzNB1upGRRRo+5QP7rr++zyoExBmw?=
 =?iso-8859-1?Q?MYYHw87/LJvKtVQYvLlv3JVEj3bHQOEg725ex2+zTxO350Nbh6S5D4sqAW?=
 =?iso-8859-1?Q?QItTIepGelIGLMhoGVuxk9IuD3SWoNYSBdpZVpFIrhl/d0ATgu5bMvBPwE?=
 =?iso-8859-1?Q?MAHpNPh8vYfbDpadyVbYavZy3zPWu8Mh/qVPinhiup9mDt3l9T+nQEB80M?=
 =?iso-8859-1?Q?TZ1Kz/C8W8LwNr7ZJfJ8hn3/YLKRAy0Q6tJsApoCx9Ixq3RDl1ySTwSSQU?=
 =?iso-8859-1?Q?Y+FtebRdQWrYaFhTQW49dSag3BNfNk8JmdGyk+B/mXJx7JlXGd0I1I9B2S?=
 =?iso-8859-1?Q?W96KLdq6JHfozFWfWyyPHhse2RcwyEeUUYDaHP+NGrcBcn6MMfazOGXi3v?=
 =?iso-8859-1?Q?xgzvO+Gg86BOZ5ySAwiVBR0y5pge2Cz2cHbr1xnDXVuaHaHifZnv9TGNDF?=
 =?iso-8859-1?Q?KsOCg+NFua0Ra+TiMjXTRYcvNgiDY/uNrwBV7Zjs8b0CETtf1a8DWZt7Gr?=
 =?iso-8859-1?Q?pBlBcSh+IEr8/Gdux0A2C3foLOR1bKARYqUF2pqYYJm/xiYzNnQOLT+EG4?=
 =?iso-8859-1?Q?t31gQ0Tqv4Htz7udm0yFrvHfg8z33nON8//fDPO2iY98/5TQHphPKS9k2y?=
 =?iso-8859-1?Q?LqZXBk56CUF/blvBpjLUhSLikGVfdbxemi0YtfjarP0Jjav7QogObFNIR9?=
 =?iso-8859-1?Q?wY+vb2PK29syuX5GIXbi8ZFeoqbM3Z+sxeGaQODlEhSbXVUuL2ZOBt5x1J?=
 =?iso-8859-1?Q?rR5kB8FNWUtkbk3SgXN2XFG22YV4yV+F203f7mWtDkaqwsQKVU0yE3OOK8?=
 =?iso-8859-1?Q?cFy1cG51H30duXfSWSz1u2IPoUeewUP5wCOP3MDLzPLtO0R/paVNIrAG+v?=
 =?iso-8859-1?Q?IPPjyIGZiBce49oN0AwLOb6nrW4qsFcCdnzzZrTE+thgB6oorWzKAAF4Jz?=
 =?iso-8859-1?Q?xDxIIgr73Fv7NRtIzYTFMwb4Emlms4SUsf3QJOzBXmJ/JqS9OXVqdAvdPL?=
 =?iso-8859-1?Q?eCxJmhT/hYWr/v7GDwTQMOZYrSi9wCOy86XCZBR0bL4HlVt8Xox5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96cd0122-6eca-4db2-3ad7-08df560d19a6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:57:17.7034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bLm0Jq6SnD0/BCsHAY0bUeOBVxWzyl7YI8XjPmB6fPNM7D7nQU9jf7bbZ2y1QdRvmGFv9rYvqVAwhZzd95ThhyE637X0ZM0iKTj1aXdS7Rk8w6xpUG7jtPPXi6p6bSK0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7881

On Wed, Dec 09, 2026 at 11:24:16AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through a nexus node")
> Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v4: Check against ARRAY_SIZE() and add a BUILD_BUG_ON() (Herve)
> v3: New patch (Uwe)
> ---
>  drivers/of/base.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/of/base.c b/drivers/of/base.c
> index f63a9486b130..b7c2a5440269 100644
> --- a/drivers/of/base.c
> +++ b/drivers/of/base.c
> @@ -1587,6 +1587,12 @@ int of_parse_phandle_with_args_map(const struct device_node *np,
>  	if (ret < 0)
>  		goto put;
>
> +	BUILD_BUG_ON(ARRAY_SIZE(initial_match_array) != ARRAY_SIZE(out_args->args));
> +	if (list_size > ARRAY_SIZE(initial_match_array)) {
> +		ret = -EINVAL;
> +		goto put;
> +	}
> +
>  	/* Precalculate the match array - this simplifies match loop */
>  	for (i = 0; i < list_size; i++)
>  		initial_match_array[i] = cpu_to_be32(out_args->args[i]);
>
> --
> 2.43.0
>

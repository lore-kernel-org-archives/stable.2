Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737314;
	b=WsOaLmoXwu8HNF/wfo0U9qXilOfc7hliouG3cC9Zlx7+FnBGHzI6TG1RW+eTQwuwjUTR
	 2kGVm/GYkHIiJLvURklwS9bNIST4s7QLK8nIM0ifk+FXbG2jWlDWSDBnlDNKLED4U1MdI
	 p/EJPYwG/rzN/UPXmLtSMGCsWeDRhEHimf5p961wum2m91sFx2Nmxv2ZeyEuO3P51cgTc
	 CoFvYam0fju0eCwfakJTAa78voeIAbHwKHGK9lpt8WRhE1yfYuCBSMEqD437Yhpcb+Pb+
	 EDmi4jjiBOlPQ9KVpG5k44ijEI7nOxoMReaYj8iy+HFT5CKbtd490fxdW3eHgLgMXKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737314;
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
	bh=84j+MjYFhlNdbDpa6glWDuYcI02t7FugZhjqtDRad/M=;
	b=KrfL2abSLz8YWebvz4+/oQ3HXJQC/vV59GGBcyHp+g5f1bHLWcjfpy9RirqB86Zm3PCH
	 RpslTv3l1wJGTkCIIiNM7hWetb5MRA/7vYxGcDFN5tnzZgsjvKcm+B0hf5uQIiTMGSyqX
	 mOxXM9zJ+Knz51rbRsKI4KqCzFqiDRH/dR0M0g3B+SdkKnw+rQr1C5c0Z372V4rdQgHLP
	 tLrqc3ci7U9oAb2tJwiqB4nBbUAQ05Z8aW9hz6PYwWHK0odstIFW6SO9eqlIY0RSsJyI/
	 8qlGwVmtTGMdUagcjMOYPKfxTUcIv1VCntepz2yXmthLfBhQr3s31P4L55a4NdiqItg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="MU/cEXnC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.45
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010045.outbound.protection.outlook.com [52.101.84.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69058606A31D;
	Tue,  8 Dec 2026 13:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69058606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=MU/cEXnC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRJiTA5duIcJJ3k/ISDxRMNefBTmlKI7OGLNWZ07FliFoJKaGHxRLBEFFpGPxOz1NPlqk/av6/1MwrPzKEK0y1SO9yuTJkWHt5NCRdQpFhZxJ9wIXsvMvS+SF7oePV4W959Ln7TmaxZmNrOnitogL9U/Rj9Caf2Hm2yjfViU9DxhHXgK/45SCxtrUIqL0AXZ2QRC5j3jiCnfEzdYx1O1a67LEzJ1aTB1WeLiKiUzQ/p6a6ZsffGB1oFsgozMa8tVNmvuNXgz9Qbvm7EBZeZOoYvyvrMlGluzDEE2OydYhwZPmkKHZ11/T4eOWfg/PbtzyLhzoEC2tIVFk/f2AbOkDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=84j+MjYFhlNdbDpa6glWDuYcI02t7FugZhjqtDRad/M=;
 b=pXu2uz6FD2Jev135sEtTzuYsZ5Vhmb/F987vNBp/tjP1C/ft131M80VXKlP7soRjpeiQpV5F+1lw5BG4sB6AjEK+yPq0Ox+pcvW9nfxmhEN8V4lCGw5ZDxkeQrEIr9rwCr+hLVUi1oGzumT7zmQXGVVtJdXGaYm/XQjkjpQMaiEidS2ZjK0b+B0zZ/YsoRz+e81EXdtn3aoQ/E5a3kFdoO/ypPqJM7bU3TJSWxyLvsW1D2MYAT3Nckj7+vFrsW5u7kH0MgYwWM0g9n2LuSSk/7wSpTPoH/e5kikbiztq+/sNIqTVmPV2i+tbrSTcEk70mwR5+qiXfW0pYQwUsm7kAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=84j+MjYFhlNdbDpa6glWDuYcI02t7FugZhjqtDRad/M=;
 b=MU/cEXnCGKhz44rg64g5Dp1wPvfxeYgNmsV3YWVlx9pZGO5rv6qFFOfJfTfak9YYeZtBXOp2SFKKBtFOWzXfAfV3dQ16xp1K/gMM1hqGA/Hcp/9Mhah9cIVIa0EjCANy/MhzswnRSw1bo4yJbk7At1w2MjhYUIutmms2aL9ui70u51kMECDhdpPh+EIjPchV2xL4pbKmM2parI7qIuSJzZ/Eb04+r/Y9q4jeVmU0t0EhD6suJX+A5yS5tKgBt/Hcv5OiGzvH2tfMscJ1JpqxRO8OaglrKUWd1/IR16yR5K6w6k6W/lm0L0S/JDZi6wvrcW+2peyXpG5c/6Sr8XsvfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by PA1PR04MB10263.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 13:41:50 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 13:41:49 +0000
Date: Tue, 8 Dec 2026 15:41:46 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Anthony Pighin <anthony.pighin@nokia.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Alexandra Groza <camelia.groza@nxp.com>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	lkml <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
X-ClientProxiedBy: AS4P195CA0033.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:65a::20) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|PA1PR04MB10263:EE_
X-MS-PublicTrafficType: Email
client-request-id: 53727ec5-ceca-4ecd-90d8-a3b138c971b3
request-id: b21ebc64-5b4c-4a46-aab7-08df553102a3
X-MS-Office365-Filtering-Correlation-Id: b21ebc64-5b4c-4a46-aab7-08df553102a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|10067099003|261022105027099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021135927099003|261021121427099003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	doDXxaUxyAYtKcxWitLsy63BKpanG0BSNQFdEIk75zOijKa8q1qJ6k49W0u4xlt7ayjWs4yBRoWwX4krduhjgr2EcBuVWLQcy53iWo8M/Z63gpV2PjRqljT4Dm4ZxGPXGKvcXNKZeeKvK/0I9G8kbBAgBH95IgMYnvwfJSIScWEoWFsGiuc06C0pw16sMe7OJmEzZmZguJPPahNYl1ysMZSpINU6hPTATn3oGQjZeD/vZ3gPZfYnOYdXM9kpoUIRUgmmigmaz/dt8F2EbVx3T1vvN7Y4Qh4EsNXNNGl1/GIPgNFlGVxNscGyGsdTpDmnvatM/+ocD83EBVs68Zv1OnE9FtQXIBys1U2kPQetNlOpfHV+Bu5A3yAfRYvESvHioZN+BKPY2dQ5lKlxV37/Ab4CmdAo+SerKZcs8PGzZUDvYSK5SLdC9LgjcSTdtZU4uSw1Euc/UIADq4FKy01aUMUItVkq33NZmgBtQR1fOFa4mFokPo+kMotB+0Wiyl0v13nPq7kAmGC5HiuDs9MDWZJM4ji+W5uIEdrr+67b/MGh/TAdcbJOyugIlYvMShazgaSsfvT7Ns9rmhygiECM45BwZKUedSk3onisUYzOygRQrta1p9ADNP26JPLDlV4ZTKqNe6FpTefUiu2E22wF20mCFIPb8lINx4B96lUEPRQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021135927099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5iUPSOqhKvlsz7rD+3zAxk40BIGELVfCkk+6MS/KQ6ATHswJA6aHojU7vdNI?=
 =?us-ascii?Q?QV5sCBBCLSixTeTqzsT6UGuN74iPDN4Z/pwtj0cr7kUzVzUFud5Tjy5YLP85?=
 =?us-ascii?Q?NaPEHiMN8+NYoJAVkKt3Rl/G6j3hgkzNXbh5qLEaRsSJ0w2AyeFS5v6IwLug?=
 =?us-ascii?Q?pEiUtb9ugnaZulY653kZLeHFLmtMoUqZ40Y1DONeJxy6qX2NN9Qq6zvwyI7/?=
 =?us-ascii?Q?K0WgAwHZw0WZfm2BpfiDCAWWe0EpHzYPVbHAmx+IQ2L3/KhDjdGkNVFP+g+F?=
 =?us-ascii?Q?aiitSMF4tAZgUd99gg8AVZRbMQbumObJEn9I+IXDCkkB4eqfhT4co0HXqLHI?=
 =?us-ascii?Q?/OzykwNH5a2xuUheKwmIM1wfxsDK3KMiAGG4e0JHvjyFkNFkjUi8V/VkfLsV?=
 =?us-ascii?Q?nl+fypZxQT6LqNdNV0RDobRDrt4GIT28p/E6iyvOlWMgbQi5ZCeaS/rmZp+v?=
 =?us-ascii?Q?7/SEQ4qla0kCDq83E8aqagPtfxYPrPwjN4U5XbKCL5VzRh4ZA3Ysvz2bcfBY?=
 =?us-ascii?Q?yj2jKdpN/SxHcztjXUsaDipAaIUZ2bMA7mv8rfhm4txbDcrrJphFIPBinbWv?=
 =?us-ascii?Q?izO5z4zswaLdxjedno7RHK1bvKaMtogUnPDd3V2OLfLaIC78HFvIi7KlukmD?=
 =?us-ascii?Q?Wz6SQ7WvDrHECC1J/n00w+kU1nCHBE0ShK4l14axMfXtw4WJjoHXz10P6ATn?=
 =?us-ascii?Q?guRYM4e9bW0MwOfiDlN8JUqTThZJpwNSaufyFHWtMwVruIzV1xCDl+hczhbc?=
 =?us-ascii?Q?duEp+rl7Q/VALoCP61RBrUt3D1cS8l6RYI3IlUSe/nnTKAP6VWb2cBjedh39?=
 =?us-ascii?Q?CyJ2K9EAJlg7LMCNwPiz5jHUIwODYxkxKgBIjaU0uBAWdIuWuv1yeHxrsvAJ?=
 =?us-ascii?Q?6g5RJ0q1a+r0BNt2YVFd6RGVP+62a/OMVVJijIIacW2pkDmBhAnsKAzh7dut?=
 =?us-ascii?Q?agMIroqgFfWY9cVFgwtOPgaXJP1EVw1OayMnDIC/Yv7AQQb4WtSvUNpD2niS?=
 =?us-ascii?Q?Q1uqEGpzk/V8QEJob/b3wPomHB/ttQCiBNpM797wkUNldkR2POhXo/DiX/T1?=
 =?us-ascii?Q?3CJaQ31whjIq+05ekvePnpv3VvRRB++Ak4Oz0FZ/+sMIoJm/LVSoWuiiTxsG?=
 =?us-ascii?Q?q6TSi+ZyGeB4ezvq+Z3pzJPAX/Svx9xwFt79p7BbOslEwbDIul/w6qK96khl?=
 =?us-ascii?Q?6uxcXIuavl0vgXaGQBUAzUgNFS7QEuJ82ljLqkxv7CBC1wTmWEtvVcCn0EMS?=
 =?us-ascii?Q?Own1zGiRkcCV3oN/KD1SCtF9DYZJQ74fU+++kLHtk2KL3CMV8F3UU+nYtUkq?=
 =?us-ascii?Q?yN9XqE7DL8K2iSRndSkESAzTqOgQ+rDguHEODuwqs/Veqe9aWIyorL/+RAnn?=
 =?us-ascii?Q?X1s74IYlm2pdbOrgEvahbFBIofK/lmSBvUHoe1B5eJAmrsIY97nRsdyXGvyo?=
 =?us-ascii?Q?lBBVvSa4Iw+dBehRyqTnWNxF2J2TgImxFFzvVofxgZZDhiPSxmQ8wHnkvYxb?=
 =?us-ascii?Q?IDXx8gkLZ99+nBf9GlAGUd/4/ierNTo9VMh8c62pVkOBBMUUCZQQda4Z7mrL?=
 =?us-ascii?Q?4n+0pJhqJFhpcJNNcaUxfYcyj3rndOVswcmPgFtYDwInK36pdg0uY3gCgb4w?=
 =?us-ascii?Q?xscCyFJQDh2+thtg99cRp4w9HcTFBjmOGL0MCu2GDiKGGvezCZKU2tokfgui?=
 =?us-ascii?Q?q4vavuqW1sVt3aZcKld29FGNYGi8UwRQdUUXK4d727HXPcqdGcGlJNf/hQPh?=
 =?us-ascii?Q?Zz4+ngOrJw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b21ebc64-5b4c-4a46-aab7-08df553102a3
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:41:49.8396
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ngqNSzio/DkNIDyLHqhWKDe4mLbAezxzLWyVH+87Yqy9GVJs/5jLqww6xAeuwzAR8DXIpWFL9e/7fwIWrS4J8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10263

On Thu, Dec 03, 2026 at 08:14:07PM +0100, Christophe Leroy (CS GROUP) wrote:
> > > > +/*
> > > > + * QMan and BMan access their private memory without snooping the CPU
> > > > + * caches, so no line of it may be held in a cache once the hardware is
> > > > + * given the region.
> > > > + */
> > > > +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
> > > > +{
> > > > +#if defined(CONFIG_PPC)
> > > > +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
> > > > +#elif defined(CONFIG_ARM64)
> > > > +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +
> > 
> > Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
> > is what we need, not necessarily invalidate (there are no subsequent reads).
> > 
> > Note that we already have this distinction in the existing dpaa_flush()
> > and dpaa_invalidate() macros. These are only implemented for PPC, however.
> > I am not requesting you to reuse these macros on arm64, because that
> > would create a larger change than the minimal fix for the issue.
> > But once cache maintenance operations are also implemented on arm64,
> > dpaa_flush_private_mem() should be replaced by dpaa_flush(), not by
> > dpaa_invalidate(). And while on PPC they map to the same primitives
> > (hence the latter being mapped to the former), on arm64 they don't.
> 
> On powerpc, shouldn't dpaa_invalidate() call invalidate_dcache_range()
> instead ?
> 
> Christophe
>

Good question. You've made me open some PowerPC manuals and look this up :-/

On PPC we have:

Instruction  Function                   write dirty line to mem?                              invalidate line from cache?    supervisor privileged?
dcbf         flush_dcache_range()       y                                                     y                              n
dcbi         invalidate_dcache_range()  only if Memory Coherence Required (WIMGE = 0bx01xx)   y                              y
dcbst        clean_dcache_range()       y                                                     implementation-defined         n

On e500v2, e500mc, e5500 and e6500, dcbst is implemented identically to dcbf.

On arm64 (A53, A72), we have:

instruction    function                   write dirty line to mem?             invalidate line from cache?    supervisor privileged?
dc ivac        dcache_inval_poc()         just surrounding areas of range      y                              y (EL1)
dc cvac        dcache_clean_poc()         y                                    n                              n if SCTLR_EL1.UCI=1
dc civac       dcache_clean_inval_poc()   y                                    y                              n if SCTLR_EL1.UCI=1

The dpaa_invalidate() and dpaa_flush() helpers are there to help us
annotate what kind of data cache maintenance operation is conceptually
required (without a clear 1:1 mapping to assembly). In particular, we
perform dpaa_invalidate() on those structures where HW is a producer
and SW is a consumer, and dpaa_flush() where SW is a producer and HW a
consumer:

                 CPU core
            read  ^    | write
                  |    v
                  Cache
 dpaa_invalidate()^    | dpaa_flush()
                  |    v
        QMan/BMan software portal

Note that the lines dpaa_invalidate() touches should by construction
never be dirty.

In practice, on ppc, flush_dcache_range() maps to dcbf which already
both flushes and invalidates, so it achieves both dpaa_invalidate() and
dpaa_flush() behaviours simultaneously. So there's no correctness issue.

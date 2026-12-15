Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367172;
	b=HPRQvtUUZ8ZWR5P7b7Jbn+IbcADt630YblbRftRQqA6KXm8VVX8lhLQmt/zIeSG7ZTOd
	 Sr4s2Hk0QXBXuqCjnCAPNwJdAaqTkRemdJyD/BOe1M1GlC7EPeQz/kPc/fw1EFTHCSzjD
	 9dsgAlWc1ORBqLms05TFAq04V0zU9TM/Hg2bm73y2f1QfpZhrmcvsNnG///RVCSES9I1G
	 I7/56oDV72CMcPV59UX7V0JVYb8npo/uP4Dy2f2IaYfiSLXx0S9jnqZv0lZBUsMh4E610
	 z+WAmuCm0Lh0UdmmjL/qZjOVHf+lkW+hHCaP/bzOFBKhyZ3alLGIP0MZ2gTgNx5874Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367172;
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
	bh=Z8rwRSRZ0jnIfju7SSC9tMZ6T9nLmVJKQIlDYZx4f1c=;
	b=oYZ4NCTZM0BcGScLDYFMixVIgUoqSYxyjTu0rbIcQTLUQ4Ckatt1EEXOZvDGrf5WAMou
	 1OtMZyI9rBuKfc6vNdN3az8KQRMwe0yT4fNp6b1GY2FG/AlFynEXx8ZBjRKo0Tq18CzJe
	 Mn6MxMg0J9DLIB2emQpRjFxik8rYLL6UbJO5RuCsnjhQgE7M1LoDpbz95qjYkN23M5o5a
	 OGooanpMl/oggJbJb2ZgpOdA78J7VQWq8Qwi+IgG9Uyg+pHz3kIugTuUJpisDwz4BEUx7
	 Sq83U9CHcTOZZwthjUOCYT8YPXkUjeqPNfyyEYHXtvL/pRTFngSB+c2l1u3/N7i9pew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vsVzAOOa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.30
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011030.outbound.protection.outlook.com [40.107.130.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A2A606A31D;
	Tue, 15 Dec 2026 20:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vsVzAOOa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KZgAdUXGHl4xSPJRKTAe0hiWvzzI/C78A1qBbtMVvzc4OfnmEs63pds9FMSXET+mc2Y/QdX9nl82dgVF9iPUTFLWXlVkZGXYO7rIILQa1PtZNIOaUw3CZmeFqwJ51C87hkw67XOiRgH8ebvh2WRkpp5MPEKyKkQB8kAbLdSlB8IUzPNZ85sbWRcipktFKaad3iRSVVyjOVXxFg+wIOPQVzjJ5yw/Gb9CnDWzv6g5QdHDYy0VfmMGkTMTmZVP5pa/E84b4fqb/KgxCX0kIWIQHseKsPHjQX4F0wsEDv9TMo8XNDlvzxyN3FGgwnO1xc0s3vuzEQMl9M5ZK8zXmSQ1Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z8rwRSRZ0jnIfju7SSC9tMZ6T9nLmVJKQIlDYZx4f1c=;
 b=iURjpcvAq+KYlrDTEbr5zlkiWtvGZ4lLDBZUzvrePKh+pfjxvOK1jlaiaZm+FOIP5ToBdixyEPvKtG35+hQFV+rWxpM3gNc7KPwLxRe5nzyW5KsEtwu857MUYfk526ck8AT+ZDcf17vr/zf1LEQRHklVe/HX4TTGb4zSRk0IH/Xy8MJNDjga+vgUaMkmizXcIp/xhNikbsUrVs18juq+MR+ccIEWv/Bqm1Js8ZoiUdzbV8J9nu/6rm7W+Gah5MFK/6xJ2K6XivRxl4hro6HfzFAtLQbLm1Ps2v9nxwaco5djMVsSIb7TTWDmC45yY0NAqUEyVtSSmDI7kWxrenO/EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z8rwRSRZ0jnIfju7SSC9tMZ6T9nLmVJKQIlDYZx4f1c=;
 b=vsVzAOOaJLylUwiBbO5S9aowt76/buORiH2PTju5m9ifHjr64TTo2COdL7UgPqd+VR4+ktyeuE2XGvF0+KAl97RGnELU8okKWKC49QeRk31fL0bFNfDxWy53F4d5n4Gk6XdiD9QHN6HXk/oq5K6bKpie5X+ByXVlzqUmgNX93oWgU8k4ITp2LXOWuZ4D02RW1i7mKRwU16yq+3iK6hnxO6wOGbVEjQJMtKP17JyEVCnJQNtQuJcPskSIRUvsv+0+dUm5GVb0g2JOIOGeJROE8WU4L9qb6bzf0Gj22TN02D6QUw0IthHybDWtMMtVLIUbCblSPNFAKbvpEWq0DNAclg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMZPR04MB397839.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:39:28 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:39:28 +0000
Date: Tue, 15 Dec 2026 15:39:20 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, Steve Wahl <steve.wahl@hpe.com>,
	stable@vger.kernel.org, Bogdan Codres <bogdan.codres@windriver.com>,
	Jingyi Li <jinli@purestorage.com>
Subject: Re: [PATCH v2 3/8] dmaengine: idxd: fix duplicate memory frees on
 initialization error path
Message-ID: <ayGleMQNVPyB6nXt@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-3-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-3-25a4691dfb9e@intel.com>
X-ClientProxiedBy: PH8P221CA0057.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMZPR04MB397839:EE_
X-MS-PublicTrafficType: Email
client-request-id: b6be8fc8-231b-4ec4-8260-09e7851cfb04
request-id: fc754244-9940-49a0-b4ff-08df5aeb83e9
X-MS-Office365-Filtering-Correlation-Id: fc754244-9940-49a0-b4ff-08df5aeb83e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|19092799006|18002099003|22082099003|10067099003|261026121527099003|261021135927099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	flSBGQYk/ipK5l4TURAYpP1+zelYxz7RvJVEQifiRHKogBJqnZ//kvsQ5zluGDjXfoUrJXLr1vlKX4YSvSdZQn+MhdHCjOCpAQg2HHoSMsEARIWmgDJftbK0tTBLgNjpZVTUqMin2owT4qcbgBR1RmBPJbOepYeYl9eVITXKQb7ZrWJYgXkpqY9jhdjV1n7XLCeEYRPRXzQ1vqKT46F7qxc6r7NBlSDS2NFwu6xmJVDiGC4o+hDX/aeKSVA8Z2o/EuvicrQ2m9T8LA5Nd7Bonj8sxlZQz/t+K0wuJs3h4d5wMuFaEcBW+rZ4dEHU3rjc/PusJTqw3U8d8ZVh8rS4rx9zpKjBv5ceycXq4qMzQYJgiT1i7EIPCH666ynoq70s2BcAD1m0hOmYz0CUzu5Lp3yh5EYDzTQVxdjwG3wfns6Q3HroUfJB5+wtdOQ0VrE4bZZ8WYm2fkzX+SlVC31gWALfVaJFTL6yj2tuMyiwQnIiGILmCg34H0/4GOBRfGnyyeAROrM7ggzQZnwKFaDqZ7epltCpuz1bF7XVZ4QmlxVc+TRpjGpHPrO0iAKwe3qwXywS+xKV1sPzk98YxNVltfdTpGuBuXq8/L8eBOXzEBWOAeETNW/kZMOvZNGbrW3q
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021135927099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?F7XX1+pi5Y19vaj/5nQPKPG1GCxZG2xAKh+m+Oipe9j1u6RQuCQx6hDwjENF?=
 =?us-ascii?Q?wLDwRhxPtd34hrQEsgXORiM49Cvjcuux3qdiWspt2YettoXWJJDW9uX1br2u?=
 =?us-ascii?Q?3REcZptUNNqY7XEUi0amcW3mTz2J9xemB+VIdApNdvFodR5WjGm8ndDlNJUi?=
 =?us-ascii?Q?hhIZYT+KTq7Lid/3bm3bmoQgADWXXHQMT14k7q+rcmRb8tXHNRRTCA8zrufc?=
 =?us-ascii?Q?/iIZh3HIRZqLrlDpZJGpNeQzS3A6CkFI8LV7jAVya+Y5tTg+IHVMpulSqe45?=
 =?us-ascii?Q?dCI8v58IbXGthm0L40JmkzV4vrc/IK444aUCxkoc2j/GK1Nf7pKgL0jg0mRb?=
 =?us-ascii?Q?z5xbnv4gI0Ho9CQoW+77HgMzBZRM49ySWZq059WB7tVScD1GU/bQSbxUEkdr?=
 =?us-ascii?Q?DiTHMXZAFNKcf7k7OPe86MYpvgbUTRzW/y78jERHMORTyZXe9UT3V2x6Zu04?=
 =?us-ascii?Q?rPrFHMlQm2e9WIzA1N/K3aZH+ly9MhMYAWWBG39HXEkQiEG9ZO1oghek2iVX?=
 =?us-ascii?Q?zxcyQedlWOgb/UteQ8fA5l6Wn1ug/dX+U+g9bO1eCpSbCzopE1O0aT20XTaE?=
 =?us-ascii?Q?OrsRDASe9W/h6dYlEHjoKo5Ydb6Wwykz1XXI5Ln5sNSe8OSW7ATb55l/Y+7k?=
 =?us-ascii?Q?c+MJqpuvbjS0c+4QUhGArSq5/ya34P/A7txzVk5l5Rxk7DkLB6ayATOgWtnh?=
 =?us-ascii?Q?xtDD6OvBxqcvcs4KUxvEHMrBmpj1CKiuFw+DiSrv8Cve1viQSnTW5vjIm+ld?=
 =?us-ascii?Q?y9JSkFYzCibqLCEQvGKyD4O7VOemqyo4o9IZZj6DcCCLjZKbDCUsPhLS/QF0?=
 =?us-ascii?Q?fcE9dHw2O1Ui8Yvyzl0EUjYyuflOZFBuNeq34Mw+CM6xIRoiYUhz0tbo15jZ?=
 =?us-ascii?Q?9kKJjhdl4oQ3AfYX1gDFQehTrUsWJ7SxfYFr5NybAdDKmLHxQqaYkj/QNkiS?=
 =?us-ascii?Q?CWsCgQCMh3dHxxh2wkczm4kMeqZ2GsTELmh83hZz/vuh/wTFX3iE68x55W75?=
 =?us-ascii?Q?nCKJFJRHE4vXAwAFYBJ92KrTMd7tlcjpaA+gpR3bXSUy21LZkM9C2Wgt24QM?=
 =?us-ascii?Q?UNKJ0lRGmfcb87sA8nFxEXEdWbQiWZqKs7L4xJ3md4HAUen87Cwh6VJd1JqS?=
 =?us-ascii?Q?RjmsIl4OTjAZuRqgPbU0Kf+R+SyqJATir/y1EbUvoyomvndYJe9AnmDqdonO?=
 =?us-ascii?Q?+MYoZ8b3aFkMeUPIodSHxoXTcnRnrzX+yRLw2/p2mSPsdxsVoaWmz9lThcKU?=
 =?us-ascii?Q?W9BxZXFuG+jgPSfeL/p36kzbMaZxRaYq8kGr0Z9O0rEVooUgd1eaIURxgGaG?=
 =?us-ascii?Q?d9FSzf/QGkDU5tMUTClGB1/hZmObZzd612Vn2VEsiTFhHGB+Ev0TJAF71m0n?=
 =?us-ascii?Q?K8WO98C1d2fJsMntMCZZzvykfNDGuiwb3fj11FyESMuQGEXcGlVW1x7rQSPd?=
 =?us-ascii?Q?3aEjkuQCoCjM2sEBW1SdgLkbWdIOya9Y3omk04NCs4rSMw7XLT8N5l00PAD0?=
 =?us-ascii?Q?j1+TfIQYHM7IlfGfuvZPggb9XpKUQYiPK1Pd6qsVY38X3thWeiUYXfbdPeFF?=
 =?us-ascii?Q?T0drRtHTMDlJIx7qgx47/c1sOubEu8QXAAm6cEf+mJHihoge4zRw6foVOQga?=
 =?us-ascii?Q?BBn6UTsc1bzjQCufM+25VbftlIPYKMonP2NzOPOVka/z1qD7OPI+yKCgSMxU?=
 =?us-ascii?Q?w2BY0j79ddmc7i3gN8L9IYnPkLluT/dV8xXUk3SNR6B1JmbUHDyEwj7k3HLt?=
 =?us-ascii?Q?hz8FDQCR828Swo2MfkX2o7RKTzq5oy28XZyDw/0+w9hs3+aCqI+N?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc754244-9940-49a0-b4ff-08df5aeb83e9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:39:28.7889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D59VkqPLURmoowvgQ+HLgB6T/wRkPadm/cSiLHoi0eMOhHVdke34G2FAc4e6TIdzFtmGyL0N6wxltTVTQQx8jPrKqKsXfD7VlaFEtzwnGKO2zRGalHAzE1ROGFkd1Wk9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB397839

On Wed, Nov 25, 2026 at 03:49:01PM -0800, Vinicius Costa Gomes wrote:
> From: Steve Wahl <steve.wahl@hpe.com>
>
> Error paths within idxd_pci_probe_alloc() and related functions end up
> attempting to free memory already freed from idxd_conf_device_release()
> via put_device().
>
> This was encountered running in a kexec'd kdump kernel with reduced
> resources, causing the "Device is HALTED!" branch in
> idxd_device_init_reset() to be taken.
>
> [   18.628791] idxd 0000:00:01.0: Device is HALTED!
> [   18.631447] idxd 0000:00:01.0: Intel(R) IDXD DMA Engine init failed
> [   18.631450] ------------[ cut here ]------------
> [   18.631451] ida_free called for id=0 which is not allocated.
> [   18.631462] WARNING: CPU: 0 PID: 11 at lib/idr.c:525 ida_free+0xd3/0x130
> [   18.631474] CPU: 0 UID: 0 PID: 11 Comm: kworker/0:1 Not tainted 6.12.0-1-rt-amd64 #1
> [   18.631477] Hardware name: Dell Inc. PowerEdge XR8720t/0J91KV, BIOS 1.1.3 02/03/2026
> [   18.631478] Workqueue: events work_for_cpu_fn
> [   18.631480] RIP: 0010:ida_free+0xd3/0x130
> [   18.631492] Call Trace:
> [   18.631494]  <TASK>
> [   18.631495]  idxd_pci_probe+0x1b0/0x1860 [idxd]
> [   18.631506]  local_pci_probe+0x43/0xa0
> [   18.631508]  work_for_cpu_fn+0x13/0x20
> [   18.631510]  process_one_work+0x179/0x390
> [   18.631512]  worker_thread+0x237/0x340
> [   18.631517]  kthread+0xc6/0x100
> [   18.631520]  ret_from_fork+0x2d/0x50
> [   18.631524]  ret_from_fork_asm+0x1a/0x30
> [   18.631526]  </TASK>
>
> In idxd_free() and idxd_alloc(), do not attempt to free allocations that
> will already have been freed.
>
> Fixes: 90022b3a6981 ("dmaengine: idxd: fix memory leak in error handling path of idxd_pci_probe")
> Fixes: 46a5cca76c76 ("dmaengine: idxd: fix memory leak in error handling path of idxd_alloc")
> Cc: stable@vger.kernel.org
> Reported-by: Bogdan Codres <bogdan.codres@windriver.com>
> Link: https://lore.kernel.org/all/akLBL7b2h73pK0AC@ilogsc-qemu.local/
> Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
> Tested-by: Jingyi Li <jinli@purestorage.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/init.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 9aab57a4b13e..9cfb165a1569 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -572,9 +572,6 @@ static void idxd_free(struct idxd_device *idxd)
>  		return;
>
>  	put_device(idxd_confdev(idxd));
> -	bitmap_free(idxd->opcap_bmap);
> -	ida_free(&idxd_ida, idxd->id);
> -	kfree(idxd);
>  }
>
>  static struct idxd_device *idxd_alloc(struct pci_dev *pdev, struct idxd_driver_data *data)
> @@ -614,8 +611,13 @@ static struct idxd_device *idxd_alloc(struct pci_dev *pdev, struct idxd_driver_d
>  	return idxd;
>
>  err_name:
> +	/*
> +	 * once device_initialize(conf_dev) is called,
> +	 * put_device(conf_dev) will end up calling
> +	 * idxd_conf_device_release() which will free the rest.
> +	 */
>  	put_device(conf_dev);
> -	bitmap_free(idxd->opcap_bmap);
> +	return NULL;
>  err_opcap:
>  	ida_free(&idxd_ida, idxd->id);
>  err_ida:
>
> --
> 2.56.1
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320041;
	b=etmrHpvkOoUdLDjsh0scLh8DQmSEO5dhl5pTWV4/RrstfsS8UUGlQMqVxMmQj3QKJKDi
	 FDXb7OwNnLh1VNY/8Hv5vuNFRWjyXKMFDCvHNWp17rQUhfguL+2R51kVKnzV+3iGpbMHv
	 cyl1Do7m5BhC/FdBl7epmuxTsA+VS6B0EOwhl7e2DcEqoMSauBxOX8sh7mtY//CmId5Ve
	 YaE1/ROR4e+Cu5ruWupTdwoTaboNhgC02Ta287c0vLCfhJws3CvXlaX0Lilx+DSzsHmls
	 P5fe/lAAeYo5e+BLcVYDEc6VbM57yaBf2/oaLth+/jxasZGge6EdD5+CIEUzXdlRmUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320041;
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
	bh=iO8drJIfnkb7GFG01etTwG9FdyWbcFfmGC+Kml9SwAc=;
	b=R9Ptn6ksQ0wZMm+Vog6FruEh1hqmLKnmSKB3TolThaTHuYJ+hJ7OlDU+L7faRfpJFWVL
	 255qKgxt0AKoN8jhn0XKAjsEiFNE0vR/9IL+p6/J0unllXT+975W1UneTCEiyXj2oZDBG
	 3da+9sibNnWiDm4YwgAoL3ZNACfbUI8wwZxgY0pWNTQHhEjBgc3RATKdOaTLHV7GeAVRh
	 D+TSBv4yZwJWTaI+oc7VPgM3rFgpr+fo54VOMvEmhK/XJVN871xY3BcEtxfiEMkqJOdDt
	 OOIsWXDZPDIpWLnvQvutzA6vciqBgw9RoO3wVsrq9rZMeRzcVf8eTwIuuP0S2jHkG7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dwvj39WS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.53
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013053.outbound.protection.outlook.com [52.101.83.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983F5606A322;
	Thu,  3 Dec 2026 17:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dwvj39WS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nxggzDhEc65gcFAeY7/k3ujP5OXDFxxGstYxl2CpA5fte/azBb7siKdfntvvG2otce9S+p/4VzZimqaLZss87DhH7ddEG65/SDGZXCIY0zSPtVqzd9fv/Fo+tqBX2Yk5GFfjIO+Tf+qEN2e4FyK8xeIQRSf1s4i9fsZscht4P3TBxA4uJT14tgPDB4QAm8gzXp5h9az32kKcoin2lKWxpyLBKAFvJqzkVQoxP9teHhSAT7KLecN3NBJ9XxdrkB/x9eZGMQfqRdRA7Yq3ijaDtnFuphxdXRz87DgpP3vnCdNGTAO4KdXx/DvixenjjNdwRqPoah888vE3AMXKjFXPAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iO8drJIfnkb7GFG01etTwG9FdyWbcFfmGC+Kml9SwAc=;
 b=gHNh2cJdVCAgJotSPewNgwB75pVHCFP/eB0Zl0TitqmB52Lkw1jYkrZ5EC1T+0bc2rbeAboW5GjEaWIE+nF8VosyFxz+W1JTF7ukaYQreu1+9tWmbtwooDPUfSY0hiNvdpTDQP97xdf5X46VrZTDHeTEkIWdgEdPDZ1hBEkrfp6m55Vgj8YKOuMAY0oePOmGBNYaijJED3k64S+PbIiUrxGrs5Sj0gcSMuXQVuQvWJKkW/oRQiU1L2UR2QC5Bh/UE804mzUt5SbjGH3sTY7iv1U5S/2VVCvEGTXaRkR7ztALsg8K69su1hja1dHMgS++MGIO6qDRhmE7PxAVT/7CgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iO8drJIfnkb7GFG01etTwG9FdyWbcFfmGC+Kml9SwAc=;
 b=dwvj39WSWkJC2pf8EOzI5e3gMIY9Y7dcFrDiQxzrPvN97GG0Phfz71faPrGZl7N1DfAkmmy9PGRwVBs1T6eKgY89CveHKlhfVO4koVtikavvOh4E2/JHDBOyBhIxK/PcD33SSAqCFdc7lOQ4ZXCu8K1CRjx8HlC7Kyv+C0YSnYaRdfgSbW+wmQzJBfJYhB1QG52VGlGf5Iz8Kk5mG2LM/omgOVvwtl5xrE0cP/7PeAENvB1eMRpYa+RFBB2mvmQJ4OcTpvxfC2npukh/Aua4x5Jz1Ff742Zqsx6MZ48KAveNKVrY9IWuvPvhI81y42a5Wks9ucG3o07pzW2Ok5URWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10764.eurprd04.prod.outlook.com (2603:10a6:800:271::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:47:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:47:12 +0000
Date: Thu, 3 Dec 2026 11:47:02 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 01/10] dmaengine: idxd: don't queue EVL fault work for
 kernel WQs
Message-ID: <axGrFlLFIRlSKOCy@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-2-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-2-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH0PR07CA0036.namprd07.prod.outlook.com
 (2603:10b6:510:e::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10764:EE_
X-MS-Office365-Filtering-Correlation-Id: e281fe41-c94b-4a75-13d8-08df516575b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|7416014|376014|4143699003|18002099003|22082099003|56012099006|5023799004|261022105027099003|11063799006|10067099003|261026130827099003|261022115727099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261026135527099003|261021123027099003|261021121427099003|261021130227099003|261021133027099003|261028144727099003|261022113327099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	8ZRT4Za8pwIeC07B4Y0rjWJgRCnaIu+/5UVR5SndTWnJYktAlXRudoTnJX47qC8KImGzf+5Xzmniru5mOB4uwQfWYzIQj/LEX+TlnTmQCuXozFgMdu+iW2UKKb+88kFkFjK0lYJtUH9UInqVe1whpWQMsdLH3eph5y52IMq/dVapiCNPAUo8syXDuvIICrqSYERLsHtv436ylzcGgeykOF32/9GAvgnJrvtMSKmjQYowI4ju9U/Hr1NrXjhcxug0jKkruOlWc875Ns54HGQ9TqrmkIkb31sBjqYs6S+KyGh421obTZS8sy5tEtYLwY9FXyLJRzWblwciwJGiVY2l9D1TdvqqPmjJXBPdy9lmkWa5zUvU+tOh3GNt42BV5MjI551/elK6td41aKIxDORhX3NTbThKrBKkDsbY7YODMHWNyImGwj/GkUQXuczTuOcZKCoteRDd14sMlB3pJGvnjhxeAMl0YqwJIUJHTaImSCGIVBGmOAHuGldJaHiA61CKe364XK7Yff42iJu3pMZrGIq4Mnri4B4Q/TEfi964WZ4OhduRvI99PtHSij9gOXpyLpqIkfgrQToFcrnwNRL8kBB54TIahi1umPLpqBqpiaL/Kuf6TuLHiZzXceRAxAZ/tdHX8uAlbdYSVTQU/VmDB6/06nCD3oar3Y9t6R2QXfI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(7416014)(376014)(4143699003)(18002099003)(22082099003)(56012099006)(5023799004)(261022105027099003)(11063799006)(10067099003)(261026130827099003)(261022115727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261026135527099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261028144727099003)(261022113327099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l1h6sGXG2frgDfKpTKHl9MXC/5oWwP5Cz8T2W3a+x7V/B/zP7bGC00JktGKf?=
 =?us-ascii?Q?/N0VQO5M5Qsvdr084+rR9MJfPqf6tL92qLy4BtswRdpNjHmC6GFzGmiEE8yt?=
 =?us-ascii?Q?lCcNuNG1CGLtT6ZmtN0QIXfAvq5akzVYFpuSO+oVayF9GeNl0SOexQWByrOU?=
 =?us-ascii?Q?C3wcpcLDPPwLa5mJ6QGXfNvBCYJqsB5DByFOHf7TVZfS4DryNqKUohSjv68/?=
 =?us-ascii?Q?kuQtEDmur8NWEE5PO1zqMAuCBwJWsLLMQ2+Ga4jlFvDYgfvpsR95ry/IfkWj?=
 =?us-ascii?Q?od594MIjYZzXqYlGk7DtaL0QPqwVqmB6R+9PvANH6V0o1eIqLhQwvRJ2Zndo?=
 =?us-ascii?Q?oxO87a/jr2uuHS2W10LdSAIecxjXY+T8v1zZ+IUN5yeevRiCeT41WE8Ts+aT?=
 =?us-ascii?Q?njsLOPczvSfKxoWyYwS+SdyzDvEWW8XF4mWP5pVdPtdaST+qWNJ6FYWR1MSJ?=
 =?us-ascii?Q?m+sIaKArXrycLcoljjhVabIhgWptKR26UGJQx1+iJTZk+EEb99yDYDhuboj4?=
 =?us-ascii?Q?bs0Uy9fpQ6a0adWqwaTd4izYJjYsgAPadrLy/adRAEswhGMKX1st7fPAGuB0?=
 =?us-ascii?Q?U7HNmvfvxdRfJUiOQjRXo7eUM0JLV2PymFkhng9wDCMzw1hmmyL7W1AuyfVm?=
 =?us-ascii?Q?4nMIoGV2HrFnrYAjWBpJlBleXNdVghPEBxHLd8sNI3vRf9SnAoUAXsJpZUkE?=
 =?us-ascii?Q?k+hGQuIySy2hm15ynHjtkZpqUlx1cDaX5jz+pfSdKmv98dR3gP3F88tvC6St?=
 =?us-ascii?Q?0xZrld6BYwlaziRYbxqOpzLgupPXFIvu2yertbDTKqTzszzKZjhf3TjIvm8m?=
 =?us-ascii?Q?CE1ZadQvfJU2G9HXGpK9S20dmSkLUbj7+FrWP1IArrmCI/fPgvWbVyrPprrs?=
 =?us-ascii?Q?AB3eJV2IlWQrmWgID8RvAYq1BL7m7BZr5PHtZ2H9DUECQjGl9vM+m1vtihZQ?=
 =?us-ascii?Q?XuptzlFSOHPBfoH2YyA2LS5cQjqy5M4jyz1MBNN9LxNvds/xpGPw0cDzM+IB?=
 =?us-ascii?Q?8/Zbe5rXPllWSHAYRFI8ZXW4rVtVcsp2d930MtzgzCSnRP67KMRcZ4IudUyv?=
 =?us-ascii?Q?EHmBo5ylBq8pkjfq7Wk1xcEhXWuGQ+nuEnbOLg5gEa01pSCXpb84psUyccCK?=
 =?us-ascii?Q?8XuhWzh9QEgWNyJiF8VQrydV5XFTxuWUlntID1i7mxYcLo4GrOEZDGquGom8?=
 =?us-ascii?Q?gr5f81NKh6eRcyABIZjEh7AIXHUXEFYfkqlQ/u9eRuE2oyOsiZCZumnpk+XD?=
 =?us-ascii?Q?tL2vEn34Bt5ksPFKlxupnu0qQGHtX0WaNIqgLmQih0VCn97EecYuCgsEUhCj?=
 =?us-ascii?Q?gaJJb0XaQLmvjGO3PwE1hYfj6+qZUDVVQNZNlRqV0xAch8RKvnO9Faip9Dul?=
 =?us-ascii?Q?dC3J3vVbWJRK/EzT45GR1b0+DaAQ1gXNieqpyOaAUp+doNG0uQaZfAC9q9CR?=
 =?us-ascii?Q?DMJQ1XejuJv/ZFH9lnzlE3l8totmcylZjSEveLa5S8qtifIU6s5lFZJvNbpw?=
 =?us-ascii?Q?6CiWSJuhjpnERfWo42/clT8LeFvO/Lhuy4CuV6xW53h/U+Ub+hwBh59HELVx?=
 =?us-ascii?Q?FYT0L7Suh1cJPUpC5G4qdwuWpxGJ6s1aWRLgwWj39jg2t0fnEGSMExcgD7+F?=
 =?us-ascii?Q?WLIsEth65IKNDYt6dnueoDFuSKf7OIvHrziMRLPD0FcaNL7G2mjmNpFNxh3Z?=
 =?us-ascii?Q?eVpnM8XrFH3DrmiOxxDulcqVVE0TVtaGn+t20ViQv627wEMhQfaKTK+rVWfE?=
 =?us-ascii?Q?eT931aZhvsrBG/1CUaoRxRqhvItoK8+hf7mr0lxKHjAYmNRUCMeG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e281fe41-c94b-4a75-13d8-08df516575b5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:47:12.0592
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EhvBflbpmMTv57Ou8qTXJhdxXVSFt5X/o6Omg28NxW+qUlqi0krbU8eqznTBTfJCL5O0vANzYsZc2898ftUBPv5WAz27VEeMBX/ZpAM73hCVShIXs8Sa6vrSVQ6mLUDJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10764

On Mon, Nov 30, 2026 at 11:47:12AM -0800, Daniel Byrne wrote:
> The event log fault path queues work on wq->wq, the workqueue that only
> the user (cdev) driver creates for its work queues. A completion record
> fault logged for a kernel work queue, a dmaengine or iaa_crypto queue,
> finds that pointer NULL and queue_work() dereferences it.
>
> The fault worker only serves user contexts. It copies the completion
> record through the PASID xarray that cdev opens populate. On a kernel
> work queue there is nothing to do, so log the entry rate-limited and
> drop it. Test the queue's type and not the pointer alone, since a user
> probe that failed leaves the pointer dangling. The warning names the
> queue's type, because the same test drops an entry for a queue whose
> user driver was unbound after the entry was logged, and for a queue
> retyped to user while disabled.
>
> Fixes: c40bd7d9737b ("dmaengine: idxd: process user page faults for completion record")
> Cc: stable@vger.kernel.org # 6.4+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v2: the test is unchanged. The warning no longer says "kernel wq" and
> prints the queue's type, since the same test also drops the record of a
> user queue whose cdev driver is not bound; the comment says so, and the
> message adds a queue retyped to user while disabled. The wq declaration
> moves to the top of the block.
>
>  drivers/dma/idxd/irq.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62..7ae73bb39548 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -322,6 +322,7 @@ static void process_evl_entry(struct idxd_device *idxd,
>
>  		if (status == DSA_COMP_CRA_XLAT || status == DSA_COMP_DRAIN_EVL ||
>  		    status == DSA_COMP_BATCH_EVL_ERR) {
> +			struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
>  			struct idxd_evl_fault *fault;
>  			int ent_size = evl_ent_size(idxd);
>
> @@ -331,10 +332,24 @@ static void process_evl_entry(struct idxd_device *idxd,
>  			if (!entry_head->rcr && status == DSA_COMP_DRAIN_EVL)
>  				return;
>
> +			/*
> +			 * The fault worker only does user-context work,
> +			 * copying the completion record through the wq's
> +			 * PASID xarray, which is populated by cdev opens
> +			 * alone. A kernel WQ, or a user WQ whose cdev driver
> +			 * is not bound, has no cdev workqueue and no user
> +			 * contexts, so queueing could only warn and drop the
> +			 * record. Note it and move on.
> +			 */
> +			if (!is_idxd_wq_user(wq) || !wq->wq) {
> +				dev_warn_ratelimited(dev,
> +						     "EVL fault on wq %d with no user fault workqueue (type %u), status %#x\n",
> +						     wq->id, wq->type, status);
> +				return;
> +			}
> +
>  			fault = kmem_cache_alloc(idxd->evl_cache, GFP_ATOMIC);
>  			if (fault) {
> -				struct idxd_wq *wq = idxd->wqs[entry_head->wq_idx];
> -
>  				fault->wq = wq;
>  				fault->status = status;
>  				memcpy(&fault->entry, entry_head, ent_size);
> --
> 2.43.0
>

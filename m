Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320164;
	b=BDBiNk/I/owjcD+xhUm3jYHRI9O+/5k883xwsjvM2ycPMklAhHU/vBB9sBkg8L5X/iDR
	 9bH4SCMJYtjkzaYp1c5EbOZwR0tZzeKG4HHGUmHf+m4oRQEHEMF9bbVCyq0O0atbbwN/a
	 jAhio1siKTC0ixFqsO8TdfRf6Tb0aCUQCRSki5lngzAMtEC4E372uIj+onU+K+NKYKGf+
	 rqbz29Bq6LCUVQyhuwHdO2MMorY+bC3fxJk/22E90J2uzoAEA2dWY2dHNVmiwK75cVKkf
	 kytrgw4q1BGh4HmX1ecNWfWhWgUJXjM7NNu8eeAqC4zpDIZQX+UXEsn3XeNbTgwgvqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320164;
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
	bh=NRymeZZFTiVtMWl4/e1eDUetAlJN2MoF1KZ014RfTzg=;
	b=pqQXEb4QuLJ1RQHKeET4HHU3o3u3NxqKTT48WQ2YmrGQoKfwWb1fndWjJcRHLpb6VaXu
	 7D0H8DR6GsMv4Xp3+IpV1NtNvxFTA+k+A40YXe9kmzMZ0xH7f4okaanhCNWv7uj4kV2i5
	 LlXQxNkglYNF3GOs4fRnHexiyqdHm8GIF8mtSo0Mx6sy6fKY+wD66tdmifJgAHF7L/5WP
	 rjOzgjEJIw79VLaUfK57yPObA9FE8EnOriRhJL4BKcynCMw9ta53+knsShUiIXXNVnFuz
	 vMyP/H+2OENjxWLx5h//w3VDBKSW0ysuXvt8IJuHG7/M/06kA8yOl6AKWs0K9IYUzsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E+WqWgnF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.65
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013065.outbound.protection.outlook.com [40.107.159.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C14F606A686;
	Thu,  3 Dec 2026 17:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C14F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E+WqWgnF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V8SwcPY2WffS1Z0AATOOS+vy0SOQlbePp2JwEyJZwiCVzI4XemhRFqwORIlP2e2kMmYwcGFdxnsElBoEegDOkTMNtcCRQvUbpqs+Ze5zQyoWY7/Fm1IQ44sk60bgd5L1ZaX9JO8c78wx/lFIj7iO9Ecuuo2g9FF9xabtzJItmbkq6Jha07hhOgdhiNyWeNmzdoKB2U/29m8o6cq2iiiwLgJXH1zj9mKUSbfmqmv0mU16rgj40mWIf87GXyyMefBWqU3mPSh1zVL0K2/d1ZEone8cauGRJbw3n5ovvU4GTjK74CtkIHubU/aCb9r/OcjqbH9WKDMnzfY+qOtGCZCE4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NRymeZZFTiVtMWl4/e1eDUetAlJN2MoF1KZ014RfTzg=;
 b=aPRm6r5aMuIsrR5PEPIVJPqSFtfxi1Dq+Jwz+38nbqxAyw+oA3TPj1NXZl6PdWsIRCJbKAKZ4ns7lZBj/TsJHN9dPd+DDxEd1fr9pyJf/aBNBpIOEknXOv5RClq3LvVcXhOG0MZG5yKctWiqVuZuIqVOaMy8obzjeeOeVwf0hdMjQ+79KxwLl8bGeLkQYeSKl54PES2xhBuHsmSXcz7F2mRxyka95AHcdlBdp4t+Ubq8PONISGpgIzp4T4dx3TiNI8HF0NJd/XxsOLbM4oiQtY2tVuduTqIeJIGx8In1KPEIXdppInrE4UJ4oedPYwOoZdKwA7rtrn/0/ET6iZzOMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRymeZZFTiVtMWl4/e1eDUetAlJN2MoF1KZ014RfTzg=;
 b=E+WqWgnFoxVKCXmbACt6+C/iInN6xSXWSIGEBNGW8+ZT0WknjmWP3S7iftRXUDxS8vJkxzqFEQAvkdwD1nJ4//7g+FexuW4HXhVhoK1FxNNUHNxKcx1Sw6dPVXIR5U2cnY714xHSYcfGONZdcQjjWa8Lf8aeyN3i618TfSU/3X6p7HAg45E9oiS/FWCGbAEKO0ROhDI/GzCQKWDZWj/MgjG1xGuYdAc4cjZNe5+KyJ0QkRd1xbYVKYNxi0gpx5CkJUYfcKW5EG2hkOmGytLkwHWEygXIvDBfJxULa+/Cax5YLgNZetsW552IxYgSgCURYRhRiabrVsSnryS3+ovRkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8626.eurprd04.prod.outlook.com (2603:10a6:20b:429::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:49:15 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:49:15 +0000
Date: Thu, 3 Dec 2026 11:49:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 05/10] dmaengine: idxd: take an mm_users reference for
 the completion record copy
Message-ID: <axGrlAjfoTldvsxc@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-6-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-6-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPBP307CA0022.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8626:EE_
X-MS-Office365-Filtering-Correlation-Id: 881de1bd-79fd-4da0-afb1-08df5165bf15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|19092799006|10067099003|56012099006|11063799006|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|7136999003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	ovTwybVaZTvqoEkIHbhRRyxOJ7BTx383Cfdg9favIJcpseoOHumj7MJYIoglQoIV2O43SlVLGcH0aATwIZvHcMmYtnm21V94uoQW5idb63QIhP922GULhxtTqzWL9YPUl1cObH1YNm/5OBkdzGp84zq+pgvNV7JIsIMxmHPhGWrWip7bgC92k40S1KvVGHoSlPzIw8awT1nBZR1cVjZjbevvJ8bo7gXWCqJeQ12PgbQbN60riczk3+xLt07NK8x1ZqPjUE7MnP/3FfwVO40Tip9MCqKS47Qg9xQ4seg5f0VnAqxAN2qM3k7q4lGm5PfNbAY7qxA5RtxeAw4A9avbCDBVnS1r7JvRHibQ39zXC44s721Nl/vXApzA2A86N81Am++ZLF09ZyeuwW9LDFEz3HOygz2P+fd5CRC2S1h/YXn6xI0PVCBQ586EuLJxHWuHOhkOor0vq5hOIBi4zkshf5tD92zoXBJdf/5KVUU7EQQOh8YlFKy4kWNeopqlnjetnIWEsgChJ5e+Yul64/oV+JhKHiuLSG1ZXQZGdbPbAfMUiOombK41Cnilu18RJRjofHR6n9lsYyYjb3Afefnknf9CzVyXJIY9dTyUXa30+LxxBjJv7iTTrN0tPRMKkXoyxYlvqd6m0f7jx7xnHLJNFjs1BzePIjncA4U9xRuPX1I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(7136999003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AlGdK6/9wYoYtqADBqCB4H53ReNO7rBw0SHi4oHmGDyDgbOjP1hT/3fC7qoO?=
 =?us-ascii?Q?Ozx+a+e479ACGzrkJ5r5Vj+SSiVuM2Rthsuk51KJH1q5s6FsikhjOhcWvp4x?=
 =?us-ascii?Q?13m0EXg1XaDZye92Itu486LBIyS1yx0u8ZIqAyRrRw9sbl0AbKZUlNSTcONu?=
 =?us-ascii?Q?3HpShJWHpdUbq0ca7dqaqO+UXwYdZC3qwcpr2I7CdPsNqUOD7J/Q5+M2aG03?=
 =?us-ascii?Q?/CB7AFMG1sFLfEOzLpesIrzD3JpnDD1naDx7Q/LjT0H//R5NqQNxSRNvsNcP?=
 =?us-ascii?Q?HmtkfVNPN5XdwvPuVLB8XyX8AEQmpLDMAvmxnz9X1Tm1h6Qn5kxh1J8uQy+L?=
 =?us-ascii?Q?vOQBcMXT+bONn5RAYW6UCPmKBrsT8ll1f0y+iVq9FOAcEQxXZ2m5WetF6+za?=
 =?us-ascii?Q?K9nedwA67D34oDLp1Z80xxC00U2/Iz+8sGusvKLQM7jHuWRLnPJXt81bbI9c?=
 =?us-ascii?Q?otEtcoEgbEC6xnXJ9vnEpVKFaUGDkzEcMQA+FlN3q/veZ0QJyS97+njzPaPO?=
 =?us-ascii?Q?rpA5Oly7TBXWiG76/Tf3PaxLQ782nZsQpW4FvzJhurh+HCzNHI/Ex81LT+QT?=
 =?us-ascii?Q?VkM3Zhmq3J+pRPemXBXaWjXcIOqVrQepYzXmwKxQme4X9RU7RjpYGR+cwD9B?=
 =?us-ascii?Q?xcoAK96UQIme/ad1JnHeYtwsDPpb3rtRViDrCHvh/oqVvaiQa2Y+SdrqlcAD?=
 =?us-ascii?Q?EM4Ob1xsLYR/ZVthZ37b2m1KG0I3SR2LDd2ta9PZDxqG9GuQPOvrxXArq4NW?=
 =?us-ascii?Q?U6WehBEsNyHePG+R9o5nYBaLZHDvXpGcByG7oGFG1BUvFprSRI/19elKAuMb?=
 =?us-ascii?Q?+z4NB+4+Aa28IlUdjtHuDIAzb7F7EFgCMVz/vrge0cDhS8wwYlNHNXL9EM1x?=
 =?us-ascii?Q?ehMuodXTf+TnXewD3ssa4Gcwbkz8QCCdYb/hwokE9/3Ydw9Th++RDHIa9OdK?=
 =?us-ascii?Q?LmOK+0hrqzaG/Gam4787uyc9ucrHEwzrpyu8AyEowbheqFN5jQtkr02zR5b7?=
 =?us-ascii?Q?uJnluVZu8tfChG9YCVWSY3cIf0sJYxv8/O+Ojp9EnuQBrFBs18JF6EijQ/8Y?=
 =?us-ascii?Q?4x9uhT5/qi6zbZVhK4mra50YDI3ypE99tawxiivm0j9uxsmubVyjThIEbNek?=
 =?us-ascii?Q?/2WYR5ZB2w2bKkd/HDYStSn05Tww1iQJwplwcQR4NVJXVQH6IPoqj1PEqd1l?=
 =?us-ascii?Q?vFXduxK8Lp0DWO4DTS6w54vtpJ+xJOV1e3GLaK3oq7ryYK/Df1Lblr/Nyj0J?=
 =?us-ascii?Q?I9d8Fo2ui98qAWP44FiKFNBpQawmu23N5RyMciP4mnXOtqwVglH9vU3sWQ04?=
 =?us-ascii?Q?jqG61mv4puiGtWg8KwDlU4MRj265ID4JCueDmtgF8OdL5+Pw+9QsOZvbLQT6?=
 =?us-ascii?Q?7HxBzEKA/x7hqRzAvIUL5gSJPCwaBOThRdLuttHxhG/P/PxDPOsYojUvQwY0?=
 =?us-ascii?Q?ejMSg+BTjdx90KZphm8lDOHKSuIPyXWo35ehXUOIe8kzY01J8rewYH8b6wu3?=
 =?us-ascii?Q?jbQnhqZj123Hq6apLH57SSp2bJDdzsU16sgualEU+3Ho01YXN5cG9EWrSlUC?=
 =?us-ascii?Q?3rh83qdoTRY9xNXaxeoqCrUj+dPNZpCmIOE5Bi1b76+meFetGs5Ysm7pc0DZ?=
 =?us-ascii?Q?1pDquTJqZDRZ+IWLphVCBx+qKrzlh2wF5piIUnFMDdK+3u3KH7mwV6pkSN4F?=
 =?us-ascii?Q?fp9hQxIQxjW8+g/3/McdCt8eiFgyE1g+GvF95IiJSWOnFt7tR1Ac/9EcgxSY?=
 =?us-ascii?Q?IPAE8zoEmu33uV7PUAXDwfnnu8D5smY0+k+igDwAFai/TFXzqP/Y?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 881de1bd-79fd-4da0-afb1-08df5165bf15
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:49:15.0205
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t2VPb1//lo3ph087kP/OrnYhSkYvY4pqKlWTohHkvjGWFLC/whGE0G/dhh8cn9s+S5kFYeYn0jnlNkyu7rlolQIZ7cEfQgGApJYc2iV86hXqHouiQO+O3344lxzD6g5X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8626

On Mon, Nov 30, 2026 at 11:47:16AM -0800, Daniel Byrne wrote:
> The user context records the opener's mm without a users reference. On
> exit, exit_mm() runs before the files are closed, so the context's
> release, which removes it from the work queue's PASID xarray, runs after
> the address space is torn down, and the drain the release issues
> completes the context's in-flight descriptors. A completion record write
> of one of them faults, and the event log fault work finds the context in
> the xarray and calls kthread_use_mm() on an mm whose users count is zero
> to copy the record into it. The mm_struct itself is kept by the SVA
> binding, but an address space in that state must not be used. The copy
> normally fails, and when it races with exit_mmap() it can install page
> table entries that free_pgtables() abandons.
>
> Take a users reference for the copy with mmget_not_zero(), and skip the
> copy when the address space is gone, which counts as a failed copy.
> Remove the context from the xarray before unbinding the SVA handle, so
> that the mm_struct is alive whenever the fault work can find the
> context.
>
> Fixes: b022f59725f0 ("dmaengine: idxd: add idxd_copy_cr() to copy user completion record during page fault handling")
> Cc: stable@vger.kernel.org # 6.4+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> New in v2.
>
>  drivers/dma/idxd/cdev.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/cdev.c b/drivers/dma/idxd/cdev.c
> index 50cd2e3f342d..542d0b275a71 100644
> --- a/drivers/dma/idxd/cdev.c
> +++ b/drivers/dma/idxd/cdev.c
> @@ -6,6 +6,7 @@
>  #include <linux/pci.h>
>  #include <linux/device.h>
>  #include <linux/sched/task.h>
> +#include <linux/sched/mm.h>
>  #include <linux/io-64-nonatomic-lo-hi.h>
>  #include <linux/cdev.h>
>  #include <linux/fs.h>
> @@ -140,8 +141,13 @@ static void idxd_file_dev_release(struct device *dev)
>
>  	if (ctx->sva) {
>  		idxd_cdev_evl_drain_pasid(wq, ctx->pasid);
> -		iommu_sva_unbind_device(ctx->sva);
> +		/*
> +		 * Once the context is no longer in the xarray no fault work
> +		 * can find it. The SVA binding keeps its mm_struct alive
> +		 * until then.
> +		 */
>  		idxd_xa_pasid_remove(ctx);
> +		iommu_sva_unbind_device(ctx->sva);
>  	}
>  	kfree(ctx);
>  	mutex_lock(&wq->wq_lock);
> @@ -774,7 +780,16 @@ int idxd_copy_cr(struct idxd_wq *wq, ioasid_t pasid, unsigned long addr,
>  		goto out;
>  	}
>
> +	/*
> +	 * The context records the opener's mm without a users reference of
> +	 * its own. The file's release, which removes the context from the
> +	 * xarray, runs after exit_mm() when the opener exits. Take one for
> +	 * the copy, and skip it if the address space is already gone.
> +	 */
>  	mm = ctx->mm;
> +	if (!mmget_not_zero(mm))
> +		goto out;
> +
>  	/*
>  	 * The completion record fault handling work is running in kernel
>  	 * thread context. It temporarily switches to the mm to copy cr
> @@ -805,6 +820,7 @@ int idxd_copy_cr(struct idxd_wq *wq, ioasid_t pasid, unsigned long addr,
>  		left += status_size;
>  	}
>  	kthread_unuse_mm(mm);
> +	mmput(mm);
>
>  out:
>  	mutex_unlock(&wq->uc_lock);
> --
> 2.43.0
>

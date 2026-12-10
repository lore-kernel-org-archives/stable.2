Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796945805;
	b=3zphXScjrCpGehZdu+6cd5YWNs+PE99I1nokuyJmt3laskh2afFLFx3HFOF/GYGjSxTU
	 KPrOkeFQ/X7IzuZ4yRkaPBC8fEiOwztbxEjbM+/MtIL9Hp1wJVh9qsrAEAGaxnQpT2oZu
	 c1gGl5bdDo/mqWVqtpG75A44LDC5c36+3qCLZMWO/pR3Wq3X4UYlHG73IuFs4q4e5CL5g
	 tkzNzShr4Bqx3TJACdPIY5c4pd1QUCXUwFc5AbZ5TSeql7s1q6Hs+LLRRHdF+dSpxeNQx
	 eqo/YnD22CmW//SMaHEWV1BdI4ax5ZRAmI1/6KNbJbYPHTl+melBJybC+fJr688frEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945805;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=AczktuMPAY/+uQkU1fgnbtxY1wbIe7G22lq7+djOwTc=;
	b=zIm1KghLkC772VwaIopqiJoNE1RpwWMCCa8jsLyby4sxSCvIlFVGntjIpsaQJ7z5Pfxg
	 c5LLsm3EvtxsMMruUSX2TOOpwa+l75gKbSWMIo1C5MTLJrSRD/sDHFbfnl2ngjgl+rB/d
	 GQE/IgGl47VMa9zfPGQProd6ook5dAqrbdeOxDyAAbinqNdwdTqg9fzhHae3Q5ZHuZpvu
	 YVJ526diUV+Pqx34vAclS8Bj6/CQxjyTvONUw3wtRvTblLeUECiDnxei+ydwwIpek7VfN
	 sm9LdaCWl+gGd9lre0r9/QjB8DZXQSqdFXQShb+49nwU2JzMMh9JHiOo7ECtLXP86rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LSNHSMKo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BDA606A6A6;
	Thu, 10 Dec 2026 23:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79BDA606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LSNHSMKo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lBJ9Ch8Vmeki1DmBS6exomFGfc5Pbh7Da4LSLibLPyt/HC4pLEHP2gXiI59ylh4iIp/1SEzEbpVyd7O1gQpSdg7orx0GgOWnmNlElvZmREfv2iPOJ72mlPqodPzl5t2fkrK0oGKGcdf8LC+by+Es7pa6e6IcB+m2bNQ1KYF6K5GRdQtoKNMrm+zoBGDpOT2wPj8wcHYU8rEVxVWovzX9VQW9LSBgLpgHPlr/rEVzXFlb9EtQUF4YqA0Xgfns7GBW2PViu8/BNmxPQJOP8uJstUz522jGlej7AiFICSs+F0c81F590AOgYnTWwKqriiXmcMlCmpDm4YRrvFE1EydaXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AczktuMPAY/+uQkU1fgnbtxY1wbIe7G22lq7+djOwTc=;
 b=hUAG+zDqSOYG9UM9gt0mYW6Q3fJqLyIcNQRMAkPjTE0x9kUADqryBQgm5npxmqF/VrDVhNyRtfKPh0c8+BJ3G/vzxnDdVozdnQN+wWIc5aMlN5VOC+157jVH71bHxLx0C3vCJtCpi1RHH00ucMF3GMZUrIg54z9fV2Tcsr32GT91WU/Y24ur5ytKoRflaWVhEYdAgZDHnHUwpD+gnSfvqYDm3AzOC0VF1XjjiJyT2vUfcD/2jUCnII5gs7LcdTZfN39+aIhjPCiRDBlbwk3fPpny3j0xANvlh4b+I7AN7c6ud0534S95kEDSPb7DyVEwE9d86Dect1AxDY2EC3P3Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AczktuMPAY/+uQkU1fgnbtxY1wbIe7G22lq7+djOwTc=;
 b=LSNHSMKo4MhEcvAFGJRWKqI0eGc0wW8P1UIXPYHB6xwEZe5nTlWnmQ4RF+nPK/Md8GGm2tuKnzZuGeEqtobjFmuZAPQrC84vSWvjfoa7YJkZS0xuw1ugv9wd9ZLWplvvMsJ5ub+/WLpCsVGZwGW76jAaB7YF2zVwiSBWMmPAmEb3SjPpJUNaLjFS4cxmk3/YWo4D2wELIPgwDHbz5znjq9i1xPuuKPOlQ1Fxdhbw0FpSi39/ZZijXws6vSYB5nCZ0KcvaZ8QrwyrGPMd5C9b/pTUSjboZWM1UhRfhH7V/KBoQR9/dutVne+O9jCp2ubtUoltq8mshxLq3PpjHSH17w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA0PR12MB7698.namprd12.prod.outlook.com (2603:10b6:208:432::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:36:41 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 23:36:41 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] mtd: mtdpstore: Set the MTD device before registering with pstore/blk
Date: Fri, 11 Dec 2026 00:36:23 +0100
Message-ID: <20261210233619.1830090-8-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
References: <20261210233619.1830090-5-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA0PR12MB7698:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c2b7b1b-196c-41b6-b64a-08df5716717c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Z6MhQLtGCrZCgcxONvXzU5vwBukGR9OFwoKdqYGbQDd1AgG4idH+VnD2hvbZmzJB2h51Kt2Zh/PFd52iZe9lBePLEbSfPhijAQJV2a42l546QVE6hLnhiTcr3KVUzy4DpbfkSsy51Kr7PgcEjx/uKz5BeFUJ9RwvyAEmiLsatQym3U8h1VWbpOfK3K9I1RLDSbCBTqtaqam3T7DIEbIdAJFkSSNNBETSM1Ua2g8WiJ0TMS+v6XoidhVJDsdH+m3pYzaD2V7FnI0HYwJnavY74nyaQ+Ur1C6P+pSbZxi+yGk7rPxjL/2xXKCeuL6Qkvzq3JXAavDZPTO/O2+FEyuDa7DsPKzMhYuLA7VMl/UtPH4vKGHzxr9Jkl6yPDwdmARxGdrWXN6ObgsqkKjjo3RBeJYu7KKP/YUV20AazwcflZ+RA9xGM0RLoPG2M61pBwZ8F4+NsLatknEkGampMW+FOdCjrlNXeQo5oVy1MRddj0QvvPMT05hGoEkZrR+Rc7bIt7d72+jjKs0t8g3ehD1aGWhGeTsiQWf18vO8HNZdS4LErTqCZUOnF1VM0jhtCJ99VwS88Im5zmoAWGIzJXh8AQwDK4GOcsvecbgMFaIaA5thC0iuRyz0LfwSS9FQw+D2Eo3r28Oo7LrEN4UCQfXpeuiDBrEJfedvxVdzbwmx+fk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WxvEKZ5XKtoID8aj2glqsHNMD8GBDp6ZOr4Ab+mvB+HMe/CVh/GLTEwqY+gJ?=
 =?us-ascii?Q?u80W9LDfENKCBLnzxePaXGzLPu8g0Fkr644aFRCjpyk6mCrZO0EpeuA3W1Nv?=
 =?us-ascii?Q?QHxsvkPiS1eTh4C3InYqIVcQ1m9de4tZkMa5E3oIlgPwI5YOpVsVnfUciS75?=
 =?us-ascii?Q?DrEJhVHE3DiSCr3caThpJanjO5KyJf1UEsEd/D7lrCwgMJbxSXqq6eoe/xUy?=
 =?us-ascii?Q?cv6IwGrvJkwUS5qOkjKEcf82fETYNMMSaEp74VTkwXjSpRMV7zfqOdnukx2w?=
 =?us-ascii?Q?ZogbIR86wBz+syrvAozOtiHc6UwrtlQO9lo3mVk0Vd/13jg6LHsBTIC02Q+9?=
 =?us-ascii?Q?n+NgIoy2ZUPmK0fighCe2ccbcX1DtE/5q0qwTd0rWPpwJWEi6fxsb56asSZv?=
 =?us-ascii?Q?AZOrqtzzVj0WKEBZERAOcVGNWxKX16MR77/eBLdo9kYelyijZvdST1vVkPEo?=
 =?us-ascii?Q?KiYkRAlU+2zk9bnGcwpZo1f7W5fQ+S3bmolt1Al5TQu0DaVB7x4eyMWoeHWT?=
 =?us-ascii?Q?nR3IZ4hVemGiJ8ze554o1Kwm/dWIyraeD7vlHjt80EXDIZXP8lYzHnlHOKgP?=
 =?us-ascii?Q?wWFBISiVRstKEAkcJrpx9XB31c1wyDaNrZxbRhjfHwBllb8kH5N5r47KXLLP?=
 =?us-ascii?Q?D1LvOeHUhOk4cYI7eLPTzSRKCRBoHON+pOVHUYmerK/X1JG4KccrEVudWy6h?=
 =?us-ascii?Q?nc31gonS6a6jnFb53BVHBRhyBCJnD9xXNogXB3xdy5yyCdeApB4k+PPdMIv7?=
 =?us-ascii?Q?T4OGvSvNcuCWnYmOXjR7Nka7C0nfRNBuPHtj1YH/a68i18LgQMBNf0LPi9sJ?=
 =?us-ascii?Q?iAgsxGiR2xfy/kGnavvsoFyJU4NUop6CqFZGExz8H7U74mu0rZJ0v7kIVk9r?=
 =?us-ascii?Q?H1KB0Pgiu1/vBnmdjBu3uPRuspPBuuBtWKjQrFE4GXqmrw0XQjLwkDwZge6A?=
 =?us-ascii?Q?EBAo3kOzpFzsNA+Lk07yhuAvJQw6TGtKm+hdTsQVeXJ44oA0YibXXti5PtEq?=
 =?us-ascii?Q?kdNXq/k/zJ9stiUR4HU3s1jz1KztWx1dEZA+l4c8nzNCclC4hQPo84aPlp7E?=
 =?us-ascii?Q?JAStw6z0OC1WwlcOb0krIger3ISh6q6dB3Bklicm1+FYy3xInBfp0altnOf+?=
 =?us-ascii?Q?AAgCwbFgZP8IN+pnGUPdWHKcM0KIBHFOO0vmBEn7nDmHKdXYw9mLDWBFI6dd?=
 =?us-ascii?Q?4Xpd8BYc5RuWHpT/VJxD71DYw6eTfivYKckMtx03kmF8LJJx43zbgZfV1InI?=
 =?us-ascii?Q?ysxWwcvV+F/XRg5gYFtXJ9bkkrHqMvFjCuPS/ieEm23JDRaXw9QJAWJ+vk3E?=
 =?us-ascii?Q?CjcSxzGd46O+lMjjQSSmCalA+lnCBjY0DdkzXt9TGDPPpplGMFzFZ6GIAJpH?=
 =?us-ascii?Q?gkqAds7LWTCztICcCkysiFSkOM46x+PIpdc7BcdStIynCheOdb0ilMj7wKCx?=
 =?us-ascii?Q?b9ncblno1Jz0Lspd5mVbxo8disRb/HQT8YCF1CUJe53R/ul90LtqbsCexFtZ?=
 =?us-ascii?Q?zzE+uVykoUpwtItH0kFSFpst0M0T4x/x8q5RjeOaCML6BJaQv24MZdsl7LSH?=
 =?us-ascii?Q?onPqkV7TrOe7sfjtiVMEG2a0mFlW+gABjX4kr1jCazJCq+QhDBu2osmM+cKL?=
 =?us-ascii?Q?fUcI5xacHjcdF4/1xPTcuhNwnHOlGBxCr754l7xoXEXJdLsNRDTF/Ht1oBUH?=
 =?us-ascii?Q?2MG2F296QZYETtrCfJoi5bWD16/tjpNuril6reoXH7MJaxWUEBp1zW5ZEUAf?=
 =?us-ascii?Q?bAEwCEBjkQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c2b7b1b-196c-41b6-b64a-08df5716717c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:36:41.7115
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +UTa8U0xVh0+6LOTV+nlUjchpvMsvzdDD8OFM3W7GFh3vK9oKeWxufvhC+O7/haUCx6/zVCAxUfHH+2Jdj9K/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7698

mtdpstore_notify_add() sets cxt->mtd only after register_pstore_device()
returns, but the registration can already call the zone callbacks:
pstore_register() reads the records when pstore is mounted, and an oops
dump can be written once the dumper is registered. The callbacks then
dereference the NULL cxt->mtd. Loading mtdpstore with pstore mounted:

  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:mtdpstore_block_isbad.constprop.0 [mtdpstore]
  Call Trace:
   mtdpstore_read [mtdpstore]
   pstore_get_records [pstore]
   pstore_register [pstore]
   register_pstore_device [pstore_blk]
   mtdpstore_notify_add [mtdpstore]

Set cxt->mtd before the registration, once the device has passed every
check and its maps are set up, and clear it when the registration fails,
so that only a registered device counts as attached.

Reproduced with mtdram under QEMU and KASAN; with this change the device
attaches, and an earlier dump is read back when mtdpstore is reloaded
with pstore mounted.

This patch depends on patch 1 of this series: without it, a second
matching device would set cxt->mtd and clear it on -EBUSY while the
first device stays registered.

The bug was found and reproduced with an AI coding assistant (Claude Code).

Fixes: 78c08247b9d3 ("mtd: Support kmsg dumper based on pstore/blk")
Cc: stable@vger.kernel.org
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
 drivers/mtd/mtdpstore.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpstore.c b/drivers/mtd/mtdpstore.c
index 4e09dc83711a..ddb128a75c41 100644
--- a/drivers/mtd/mtdpstore.c
+++ b/drivers/mtd/mtdpstore.c
@@ -437,13 +437,15 @@ static void mtdpstore_notify_add(struct mtd_info *mtd)
 	cxt->dev.zone.panic_write = mtdpstore_panic_write;
 	cxt->dev.zone.total_size = mtd->size;
 
+	/* pstore may read or write the device before registration returns */
+	cxt->mtd = mtd;
 	ret = register_pstore_device(&cxt->dev);
 	if (ret) {
+		cxt->mtd = NULL;
 		dev_err(&mtd->dev, "mtd%d register to psblk failed\n",
 				mtd->index);
 		return;
 	}
-	cxt->mtd = mtd;
 	dev_info(&mtd->dev, "Attached to MTD device %d\n", mtd->index);
 }
 
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617422;
	b=Ds0x2Z6lUVDJNzrka55M4ZwW4x//Moav/1/4OrkwqkQ25fYTEbgxIOD5IRWDbzHNn709
	 69o0m8m3ObUw0yhrrGhv2ClZrTTk+N4pNGgqlQsMtHdhg/vG9uCzu+orSe6moSI6qKxOT
	 DoygGatG3ygnrznwm+FOGEN8gk1lEc4VOeLwy7gUAYJ0JZV5GlyVfCW/U+o36IvHzG9C0
	 QY7jX5UDeKEj6S5fMDz330E+iNnW/s9m5UWzbrZZPDzIxyAfkX3oboI0TbyURCPfmBcDd
	 PoeZQIMYAHukMkVGMViRZ2oGTJLIYj+tdIFobsoD4Q+5jycsD861G08ArmKBmIyiOCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617422;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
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
	bh=68UuNg19n3XbsxvsW3eBqCdt0jfcd6RZKSRo2DkFyeA=;
	b=HtV/8PPhO0dlcaRLC12P656u6gsrvsCzbq6NWtgyNSQFblMp3VFyD2RWfD17WUv8ZnQQ
	 KltKC+yB8eNltfQZx2T2ANNitVFZ4MrZFXvOwEiFPHCf7BsDJtxWVnZYRfwfMpZoPkKS7
	 xB4J6RIKQu2NS8GkGVeFLKfI3C7aKhraAHgOdtQ/OZUgkPWrJXHy3SW1QUGzO8s/DQhdV
	 sjqTbwUdWpH8Imve2wBJk1wltt040RczDkrymKIjQXkRv5nlv6nL2O07vZgxrSRvDY1qT
	 ZB6C+atQw10W7OB41sER6NETPcHVJ1ybQ/I5A+ST0Z8F3Ns6gzccPcyvMhDuB33FgPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=G6bqpqqt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022137.outbound.protection.outlook.com [40.107.43.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D59C60A2609;
	Mon,  7 Dec 2026 04:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D59C60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=G6bqpqqt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PGSYwq3lMPrKWS43Nus1nhbnLJOOdkNGC413wrjTxo3MDIjbMXkIKVHHO0KFD1cEE0KtzwGkre9Rte+K7Rl4Gh0ZJptNFInxN0/F3UvSN92h2OJOsDOF8rXjd0ZjxONdmblp9pI9OWdU2cGQfqzyx0IGsDLquo+mEbrnPOcrIX7Hd9Uetkh5j0y5itLuQwn0m3YU2zqJd8z5VcIxVwu8goZJtYvu9/LiJjJKCGc2SjpbQnMJQGU/zqSZlbIcemIeL9aWpiC/+HxGLbNEcVY8DqVUELE/MdiK9JxFVaShKJ+vQzBneZBu66gCDsP7kcf7ldQzf0wxFuEpRN827SZ5rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=68UuNg19n3XbsxvsW3eBqCdt0jfcd6RZKSRo2DkFyeA=;
 b=AbaLNb5geV5Q0eFGfhdQya1JiKn7x05xPetmNp8Iamd5Az/ywQY8+oaOT+2Py4O91mm2wLFnh0J6pP1oFLGR/XisCwmSyCEx1qW7M1Iqnk1SnPjWnHGy+TDj2gI0n1kqlU7xCOQnQC+C4ojAhAk2Yh/qCQxIXzkD5q6wYBOYo0WqheF0HOpkCIb9MCnk/QG/aVHtJnyM4FbAHmALfvYrT07VMUW7huNA5PSz1ne6E5EYdTLCwtqszEOfqYGOpRQBwowjxoz7K0yi04Hg2s9LXXpGXGuWasTzwVMvBbJPf9zvqhqnL+FYv1v+DoqQQFfX/3nlHVYZlLYwpz7eDGRbAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=68UuNg19n3XbsxvsW3eBqCdt0jfcd6RZKSRo2DkFyeA=;
 b=G6bqpqqt3N17/JMVX/Pib6QgqRh8RXonB37+7OsANcDQ2jbNBDrP6NBxxP5jtNRLctIXo6nU5qhFw8LdT7GZ12e3thU47ExrE7VoxvB4//NnForLS7JP1fFJ5W9a6SA/HX60JXjomKhgoS7uJ5qwAsPr7PL9bvDeeB1p6f2/aesiVBSrkRuENB7r7IgtvllP8cfyKVh539YanuZDkq/RG8ZRREt/TpDDBwc4ELADqvvvAVgAaki5FDeU30XKCtohQo8KVTr2JRs+1HXfGMvrQ6U71RQP9K+x53IsHLnBL63N6/rMdg8Vp5rlBJ6wglR+HYsTICsc2e+nmbHXxceFVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 PU4P216MB1291.KORP216.PROD.OUTLOOK.COM (2603:1096:301:a2::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:38 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:38 +0000
From: "Jackson.lee" <jackson.lee@chipsnmedia.com>
To: mchehab@kernel.org,
	hverkuil-cisco@xs4all.nl,
	nicolas.dufresne@collabora.com,
	bob.beckett@collabora.com
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	jackson.lee@chipsnmedia.com,
	lafley.kim@chipsnmedia.com,
	b-brnich@ti.com,
	hverkuil@xs4all.nl,
	nas.chung@chipsnmedia.com,
	stable@vger.kernel.org
Subject: [PATCH v3 9/9] media: chips-media: wave5: Stop FrameBuf Reset During Seek
Date: Mon,  7 Dec 2026 13:23:23 +0900
Message-Id: <20261207042323.4374-10-jackson.lee@chipsnmedia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207042323.4374-1-jackson.lee@chipsnmedia.com>
References: <20261207042323.4374-1-jackson.lee@chipsnmedia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0148.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c1::14) To SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:f::14)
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
X-MS-TrafficTypeDiagnostic: SLXP216MB1148:EE_|PU4P216MB1291:EE_
X-MS-Office365-Filtering-Correlation-Id: 72e5a95d-6a2c-4101-c43a-08df5419dcef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|23010399003|366016|22082099003|18002099003|38350700014|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	vHu8aFRSIiVDU7A70im8YKyakHYC6AeuIt9wDa999MzcoNUjB7I1gG+GkFhbylW2VERMRguOq6DA/E8lViKf67TEwH+N1bOnxS8rnGjMfZGF6ygDnWktwtHuR3lfbLifb34W+82oLQmseWxVEYqn7ZSpiG1a19GwonmlDSucA1qNHeHBejJTV4OhVqVjj0L/LCFVOIcoeb3kL/oGmkaAV7y/6hLH9ROJkj6h6hgFHOTrI+KhSJyTjkW4LbOUKbBq7Wj95yGM/zOBCtsRI9atIWFwiOmDurwU8q8//BvhvvneBj8JtJLSJ3d8UusM9MWEmNuyALSs5pRbwv3aoXdycdBdfGKpJu8qHYYpOH5gzcEUVa+DNlqibM/ZgJGwxBDTdmN8UR4qsjSzZKVAzKvSSpFrvCiLiDo+zVCaq9JN5yAo+P0NZCkZ2y2UrRazNFOyVR1xSVhMqRBMpFcmf2zrAYUrE8WyENq+BpKGfPE5sxmU4DI07Ru98p4UYGwSbBhVOq2rIcwtnpOGLbgU3NTQPFQYH9s/UkeypK2UM+bkiPwa5pUwgZ087i2VXPuDkh2vq0AY5WssBHP28pM+QJ5hOrSnFMW6exa6Nb2oPUQCn18RDtSaUW/MdZm1Pg3LM7K8OK6RWvktSRkLMXNlpOe6rRmamZw85pv2TM+MSyV4rkZUshwVQ6xf//49s9sMc7NdH7KQ1dDsipQ8FeoBaD6YJFGlIT5YfdGoBMXhiBTmrJc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(23010399003)(366016)(22082099003)(18002099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dKUXxKwxCQMejjgECWqqlBDuwASBMw3mg28DWcCmGAnDwokUl/qc2uws/s1K?=
 =?us-ascii?Q?btZM4mjiswOZbn15K7JWXG9Gk6jvoEL1aCwdHxtAjEtWABFcCjVGONZ+sOIV?=
 =?us-ascii?Q?n3FZ0tR2ENPX4mEPyNydNgqJ6EL/GnKP/2VbKfJaoKFA1G7RJ1TUafYCJh/i?=
 =?us-ascii?Q?h5VNwRHFi1vXCZPIs7mMxZ+H/HF0/YhGSt6FFYtxWeQki7X0JmhRGQu2/UDO?=
 =?us-ascii?Q?u25xdYjKFUIXK4OCuqZ+81UquXzGPQz2M39XFBYSU0i+Rl9gI2kxsRiPhw0h?=
 =?us-ascii?Q?m1xvkH8U78tRhM09MW2L35pyPBIIgttnz3D53GzkOmH34nELXUzrkffsxtbF?=
 =?us-ascii?Q?uvdydtk/z1j2uDrABXNYJX6VItCoa0/nJZ69wpqgM5EVketHKZe9FhAbpyig?=
 =?us-ascii?Q?ZJ8nIxUv6DNaQmrIlCbrwGl+q2QMkbjyW8JSI3h/W9gApGtJ12HuxunJGCpj?=
 =?us-ascii?Q?MkaOGue5OJthPJACeYiS2MuVQ76drFANcw+cozYSxjekOudEz8rpO2En73vg?=
 =?us-ascii?Q?arW70evqLSAJ2dN9mosokmLF+HY+qyIBOwB4cigxGhFhCgL8KvaMWcI/4Ui9?=
 =?us-ascii?Q?Rzg7qa/5Up2H/6aynnQm7gyS/nRG+dzm7gFt6iUbSPtGGSf0EGaUyCtA6dMQ?=
 =?us-ascii?Q?HJMmiHq1kXLzFWPAaLV5lz8/3j4xBUFm7syrrTceIv/D+3KCGsozd0FcdCmr?=
 =?us-ascii?Q?zilg9eoT73ngG39mhYBKmKsrwWfZY+6V6cgAJDtxbRWMPLLKGleTIh8fR/E7?=
 =?us-ascii?Q?7i212zkBoqRSYXorbDVUvbXdq4tJQnLAm0sK1bZQkOIVAEWyldqu5nmAjJKv?=
 =?us-ascii?Q?LjdZXdwjaj8J4ZpO77WkB+wid0pV+L/IzKEQryiAom1ahTJfCTAxA+V8lzXi?=
 =?us-ascii?Q?VmB+e2+Hscm6xWojLZ/7z4EFDX9mBLrDM9R/4n7g7WHQrRz7vpMwiCDR8jxr?=
 =?us-ascii?Q?8ELiIfndaRh1pKUHkW/IbuXhFt3oJSfGIy59+dn4MOkJ6IFLzrz3MKKTDoJL?=
 =?us-ascii?Q?NdDG6szOT+wJVZ6apLJLtNbK7GaHvlzjRhVn4xdq8+wnqxPlLeZH0Eu+B9tk?=
 =?us-ascii?Q?XvMEIj0LkMFvcUKLaEEOkzArFZb//PwuIXJvbMSbphdKdFS5DaD4OHVHku3F?=
 =?us-ascii?Q?XlJB+PDZFa6usX0a+klz5gFnA76BdoNkuBRDvcHMejyKF1nZ95UIHhcCF8Zf?=
 =?us-ascii?Q?pCIIRz+K2XV2SOVoL6kx6FvuHyx2B+V7CYXMOZS7zL/DBJr1WoXgUo+UTJ+b?=
 =?us-ascii?Q?J3dWLVsMfvRUjeAmBL5ZS58VAjAEjy4kc8r25e2fctwhUKOkvu1CbXJAU95t?=
 =?us-ascii?Q?k49z7CIyInjegSfifp+xyjpH2y7ItqRLf4C5L5/cQVtDkR+vcdpSo6ax4Rjd?=
 =?us-ascii?Q?skdwoPfhSpO1xMhmakAztUX/LIivOBd7Uh9b1YNZHguEQPpiWfFTSUvuXNCW?=
 =?us-ascii?Q?P/0vIP9yRH6wWit8d0SHlQlE91QtK+NDMzm0PGYPTE+n6agNsZsKy7OO+EUv?=
 =?us-ascii?Q?uc05frkRkPWLKp05BJHSyMqYa5Ft4LLyI3s0MF7k518uPVs867fv85CpX0ES?=
 =?us-ascii?Q?lBonaSGxShDEvtAXnBRDQmGvrOHBGdF+4qXqf1i6yA4cEDtYzfNAztWlzrux?=
 =?us-ascii?Q?5y7r9AWjeQrnGYXUOeZWQJxthVZcatSsGz3dxf0i2RLIiaJIY4JLxaz93/ki?=
 =?us-ascii?Q?Vag4teh0t8ygKIUnVucRgu1Y6RneadeNNT3/TKmVLCHa1/rDN5jUmmXe4r1b?=
 =?us-ascii?Q?cRt0I4IuVW/CoTJ8qasA9gf3nIqjeAw=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72e5a95d-6a2c-4101-c43a-08df5419dcef
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:36.8495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BXU0YKDVYpHrMSgzAytleKcxOQ8PaQzJwDFsDgZpANrko/f6iVMpxpmDd+kJPWe4Ai0w02/82BQO94kC0NZs4b2vrC+bd3ZKk5hVwJr54UA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU4P216MB1291

From: Brandon Brnich <b-brnich@ti.com>

A seek drains the capture queue via stop_streaming without stopping the
m2m_ctx. streamoff_capture checks needs_reallocation which will always
be true after the first sequence initialization. This will trigger a
DEC_RESET_FRAMEBUF_INFO which will go through and deallocate all of the
frame and auxiliary buffers.

Video output can have corruption if the firmware is still referencing the
buffers that just got reset. Clear needs_reallocation in wave5_prepare_fb
once the new buffers are registered.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Brandon Brnich <b-brnich@ti.com>
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
---
 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 1fc61c6a4488..9dc1c3b75020 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1248,6 +1248,8 @@ static int wave5_prepare_fb(struct vpu_instance *inst)
 		return ret;
 	}
 
+	inst->needs_reallocation = false;
+
 	/*
 	 * Mark all frame buffers as out of display, to avoid using them before
 	 * the application have them queued.
-- 
2.43.0


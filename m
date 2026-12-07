Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617419;
	b=E037WcFy6RifjDqYkUPiur8wU5LZMA41wYB8WZkllLBMCOZllMqzCrT61F3fc4J5yvqD
	 DTsOQRSyE2joYdtmZocd8InzS7ZZSyXKCX44IKk+PQW6MAlhShI2lscapk6+wUmSJM48D
	 1qnP9tXy06H8YKqhvOIzf5vgAC/4HmYM4trAAYoDsHTEiAv86zii6g8KQswRPabNWrqV8
	 VU/umO1uB0hzMdj0JqPc5n9dcmXQrUUFrhBZTi+O7OZQa1oU12m0KgQZaOSjDJnpmohDB
	 rjrDuHkeUgfqMfwBNfVOOItL8UwayDb5H1dW0doD8xD+kZGdQZRGUuyztE2R9UO4lWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617419;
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
	bh=6ibSQB3LiM+l7PbjJYTI4tLPHaLNfGwoD8mbnTYeKpQ=;
	b=xCDIQdAM8Yzib0kMmcHW6vVkFkOzU8wRyEgYwyJzJ2pbryKH03i23EjyNYB0zCxKN9+m
	 kLa+Rl2GGsRofHRMsKMHsZoqLU0m9xQHg2/Q+qL5P56SurHf2vyAoxARS5CoQQgAmMdLf
	 a0asHO42Prxk2adP1374xA41irP01idjbL+SII9JUCs0RWks2mMEfdb/REdseRCT5BgJR
	 GdL3WGAQNDT8olu3Z1TLME8rYfZWYvLwhNx0gF3X2/yQz3drpwgsjTc/ygacnah3Rny7P
	 ecoULmuHAMuShGIRiM/EPKd6pDn56s21ltxCDN8tnjw2tIDWnkpw9Xy+wKyjtlDVMCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=IeWBazUh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021122.outbound.protection.outlook.com [40.107.42.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC581606A338;
	Mon,  7 Dec 2026 04:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC581606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=IeWBazUh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vlf8nczSsLSEx3wPUMEBenV00qmo0HY7jV2O7Vt2TNKv0s7Xz1tiEUTvTEphO75TUAfZ9ilJX1owJ0Zyp+AQlpNWQFp6lmtvcGvze9W1Ger8HorqJ9QS6GmgC4co2KK3ZcItZ5Wp6rk2yDaRC08YsNZ4v+1n4+9tXjlYx6BseqaBDiqDWj8+9owAbaCdZW8KnBNlBTyQnfWz1kwftNDZqcD5eZL9lg6evHn3wUY74yG3Js2JAfAffsTHxFnbT6MGYBNEa3vItPF7o6NVu2r2yxIFBbLayrnuazeZTgaKYxwyhgU6Zkl963sLKv70dSKQWb/DAaJeomQE9K5QaxK5aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ibSQB3LiM+l7PbjJYTI4tLPHaLNfGwoD8mbnTYeKpQ=;
 b=Xxu85lm8o2iLClzKLJbZ6ukV5CFLYJMTnfPDyqScKfxjRxEETXChtAyR3C6Il7P0O+wI7Vx33Ya8K/0TVkHxDUQc3XMD4xHsARFF3IjQjmnGXFv/nlUyNA9y2dWRNm8EVXON0eMdv/q+X1O4KqTMmSJJxTimhznw+91TmynFpDbPm8ud+f7BatA5gxsz5cb4XRQec7g5Sqk7xRWoQYDo8TYfWD8CUVV5//qRO6jOw/Wp9Ebjtts9ep6YVjaGNNPLXcHmn4iaPQddIQuinVn2gxSWrzha4xDSXFe+yaasyptAwr2ACfnzLXj7MiDULtoMvJnHfez/4KYnBAjCwB0ozQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ibSQB3LiM+l7PbjJYTI4tLPHaLNfGwoD8mbnTYeKpQ=;
 b=IeWBazUhtBzIXsiSTMXxHjm7MDcFmr+6IQ6XkJK9OItzmCydGq7BJQT6hNAilG9csvOFVItkhhI/JZ9b1Wqqp3WkZpceDJXALc503C26iGlbH5Jf4BNqh6seBoAgJvgDuHaFJAhwaC6vAlNJ97/vV3lFnDVt80RKKgbg89V6R9igEiUcDb2Mmsw18ltx1SO7QE3b/6toliNBzurErfONL//fWvDYwmSzBH2lFYQvTD8zaPecpfY67iRaIce0URWIG8tXsTSpo/8mVrWUldTZGIf3TNC1V4UP90eHe5q8YdYGFpgLXuyfrf6j6EABdWX4nBU00nIXGoos4xbXT98dVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 SEWP216MB2978.KORP216.PROD.OUTLOOK.COM (2603:1096:101:29a::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:33 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:33 +0000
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
Subject: [PATCH v3 2/9] media: chips-media: wave5: drop the consumed-byte tally on OUTPUT streamoff
Date: Mon,  7 Dec 2026 13:23:16 +0900
Message-Id: <20261207042323.4374-3-jackson.lee@chipsnmedia.com>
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
X-MS-TrafficTypeDiagnostic: SLXP216MB1148:EE_|SEWP216MB2978:EE_
X-MS-Office365-Filtering-Correlation-Id: fbcfd7ae-1edb-4cd4-7366-08df5419daa0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261026121527099003|261102123227099003|261021135927099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nKpKffs5tNBBmIstr9RKmrP8rAfeFYjdMrpRiGboYFbS0W1AlHXYxaTUC/LvI4uusyZt+ifA3EbhatXcZPfvWXdj/Lmxg4hIf322j+OuKA9GrW3tn3nlcAmJY/vdTPN0miMO15wyOzqLVttf6Ls/9hof2CUM/V9FvLTO1EuRkOIXm5IF+17hThqTLke2r6M8J4fdBOVLZNh7iM1iF6vfXLy/gprTjrWRfM5B3RmDBqtKYwMmBX7RsFFG7jxsJsRI+7+6OXuH0VAOoi46xfT1Bh645zUZ6VqmvAkPfCENqWKXx3+cvg+l4COZ7HlB5ise4EgeTUAWLtIVxyPVzPrV/op72mkRblAOEmtYX8PxL/Bk48p1ewK1OFgTAg8zpB0AHnGXJtBXZFAjxT/+Cy5FHd26dz/nFJJPNSEq4Ty26/Tm9e0lzMW1Q4UcW88R6HKes6YAgQkSiR7cQuv/3kQzWCeOGVAVAsTEEPzwTJwEdRqBtckFeeaW24eNJPUE5nVJzwJdmv8B4Htt35gp9Cigf8MQh/kL7QpfKwnNXJvWW8LBeJLXEhDPohHAUZfcWpf24o4/By9/J1Uz2zW1wVJ42rCvn6rBNDoIJAF6k3e2GaVesFxQD14TZdJ/HZgk3lX2/bMqnStphOIm5Xb1YfrDcQjXihWqyV9FFQ8W8OaMzQbxHBc/kfzA0dImxONaSMXIuqGJtmP0OcCCpTQw+Si43w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bl/cl9wF9LxGucizartYGI6t2ygsiMuJAUYj1NqypvwrPQ3oWFMK1zSsemPH?=
 =?us-ascii?Q?l0ajJFu7kDAixsOd96Um/uF5weqZ341iRuw8p6E+Lt8BhiywsEatrJeAkGsm?=
 =?us-ascii?Q?pCJZDPJ74lJemcFPMQ3IUaSrdUD3JSbYaokT4OzTS80hNK3Il/HSLF9udFIF?=
 =?us-ascii?Q?E21FoApRUXd3hTy0MqWJ6qBk19DShiJciGS0+L7ePZy9kidpdW9uQuHkrX0A?=
 =?us-ascii?Q?j9QhNRSQOHe5iyASVykzOBBGmNEUbYMd1SjRBDT/TNBGebTMDnNgmdWc9OOC?=
 =?us-ascii?Q?5uhY9nPb2XazB8xnizWzglJ17K9pV7PktPnY59mHEEJrw0lC9ugBQ9W6tsQF?=
 =?us-ascii?Q?5uizp6NFcYhx0rz7r6QzL0bmAt/+MEDxp/+YaUexTZTKEDuDkoDZKBD+JmSj?=
 =?us-ascii?Q?jUS3mFXyf+twmux9f+EMuKm10rRZtjQtdPyUQcNrCYLx5wz3JoIfPBB/vLt0?=
 =?us-ascii?Q?Y3ZoWBuzeBuU8VxnK3/XeE2Y0QxMRWuuA6avx9PH5CP2cmX2UPGgL6r/ziKG?=
 =?us-ascii?Q?qe4xTPMsOhPyWCD+xb5fZy9IqqSSyTR/Sw1yD/fTtrtpLFX4vtgEmMVdHd1J?=
 =?us-ascii?Q?T87333j0JdrDbKWYBpfMV+1jCb3VAzTZWO/9FW8ucoyy4IcxYUrnY+Ph5g52?=
 =?us-ascii?Q?4FiVwriWVNtctsBBYBT3q44QxrYkCAz1/9ma5D/2b809yTIPeLtcqFq6BMOq?=
 =?us-ascii?Q?gfj5n/N9mTeZmPz1Mbvu3MrX+LKRGIGpKFZetpC4hgx/ztMHd+dUMn/7ssAL?=
 =?us-ascii?Q?pTXv+myz6X6na8D9ps6tKTmF/zB0JhmIxsqqseJFQ+n2AMLmghL4SaGzAP+h?=
 =?us-ascii?Q?i5kIVgtKigc/nxFoq6ShyQBQ8dSQ6JweTDXmFtu0QTD+duQXt0KXmsWT2nL4?=
 =?us-ascii?Q?NRPyhF5JEGIycIwb3mo5mfjGL0xRNgCvH2fjNh9/MuRPFhG72450u6zob1Hz?=
 =?us-ascii?Q?EVX9GAkr9sjlj+RVr4xh0cq+TnJAh0/WFbga+hB8AmrzJS0C1nDN6vfUxD30?=
 =?us-ascii?Q?Jv42V+gt65ocgP7hWXkJ+fGO2K/sA5N4x6yOYT2lEghYSWbDgWwyOvF0yG9Q?=
 =?us-ascii?Q?lRY5/GjIYdmT20cyKw4seqi92+NwTkbUV+8TxiPE27D0KLt1cbGZseLnA+GR?=
 =?us-ascii?Q?uHahBotJWjB8OfsmdZQN/fuKaxo9cmVqVfjZ5WqNNYfpzLpskATZKN5Ve5DL?=
 =?us-ascii?Q?dZsiI0YAZbBfJxC+doSPoXuWeMtRkdLEYB4d8tCVIG7LGRtw+HdlHszoUNgc?=
 =?us-ascii?Q?cvQ/WSf9QfcP/2eBsjI1xo20vO3oxj9hIPGw1G8WhZq9O2Y4mxoArCKXYcLz?=
 =?us-ascii?Q?E1O7AEqIHUBSLSoqBtvRo0gDNE4EQQIoRNp1wSj7U2X3I2cR+G24ocKiwolZ?=
 =?us-ascii?Q?H/3xFLSj7XsDR430M1ofqmFJgECEOPOTnOVUePtm2+OZKtwQ+Pr9W55UK0sv?=
 =?us-ascii?Q?Iaumz8B4oKfKuP6874qiaWpUXejLVDYNV1t2JzIRtpq9eOF5qLV0DNKoXF03?=
 =?us-ascii?Q?egP1+ubnJfihDwVggdY5p8P3lCsKwd0UC3uJSmEla//HjF9kuTr3mYs3Wuzo?=
 =?us-ascii?Q?NvtABsxdHnp7xPNc+5eIK4z9IEZTl3viWYqNjfLjb15Ie7JbBJ/tyRYK64JU?=
 =?us-ascii?Q?XTMbt5XnY2Igu0eBhKoahQ/s8hkzDxoskbkqFte6Mf1ZBjEmLq2z6Lcr8/zo?=
 =?us-ascii?Q?LHBxDAOvCKx8JFLgFGYqEdfuvw+T+naAwDrG1ni6XW7mkGZVElNe51c/oWHp?=
 =?us-ascii?Q?5xzcS2ttI4Lcj+5FVUezRvY0itRMazU=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbcfd7ae-1edb-4cd4-7366-08df5419daa0
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:33.1382
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IpfXPMyTOml4QWVSL2gxJ5NKiNTR+7e3FrK4ZRbwyJuC75+ki3aytS1AfHdVkzY2jkZ2QSHpFN1Wppj+SdxorJFVJeXJ0J1OYWQ8yq4XZk0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB2978

From: Jackson Lee <jackson.lee@chipsnmedia.com>

remaining_consumed_bytes is never cleared. On a seek the OUTPUT buffers
it accounts for are returned with VB2_BUF_STATE_ERROR, but the tally
survives and is credited to the first buffers queued afterwards, which
are then completed before the VPU has read them.

Clear it where last_rd_ptr is already being rebased.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Tested-by: Brandon Brnich <b-brnich@ti.com>
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
---
 .../media/platform/chips-media/wave5/wave5-vpu-dec.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 79b4d1e90245..a9b3d8c38490 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1500,6 +1500,18 @@ static int streamoff_output(struct vb2_queue *q)
 	inst->codec_info->dec_info.stream_rd_ptr = new_rd_ptr;
 	inst->codec_info->dec_info.stream_wr_ptr = new_rd_ptr;
 
+	/*
+	 * remaining_consumed_bytes holds the consumed bytes that no source
+	 * buffer has claimed yet. The buffers it belongs to are returned with
+	 * VB2_BUF_STATE_ERROR just above, so the tally has to go with them --
+	 * last_rd_ptr is being rebased for the same reason.
+	 *
+	 * Left behind it is credit against buffers that no longer exist, and
+	 * wave5_handle_src_buffer() spends it on the first buffers queued after
+	 * the seek, completing them before the VPU has read their payload.
+	 */
+	inst->remaining_consumed_bytes = 0;
+
 	if (v4l2_m2m_has_stopped(m2m_ctx)) {
 		unsigned long flags;
 
-- 
2.43.0


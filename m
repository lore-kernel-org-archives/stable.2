Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617420;
	b=CQDilYDc5LXR444QTx7JkuBnGiUa6qqhfNMQhB7cqcNpgkPFo6E/EA7lF27nwGQyUeYU
	 v8FVmPclCobOd8yVfkx1ND2oqktkHB88jsbrNNgelgKvCDG+x9cmhLgiPnP5K1LFz6G9W
	 HsQTDHz8AtY+0hTTy3mVDVDuXJKvzwATo1LLdWXKWVWqqKRSX+CyENdiLTtFKbJVWQHu9
	 rrk0o/JI6eUyak5tGTijJUw2nJ6k0xFEpgp5lpQPjwVLRBet+oMizTIyWbZ1kmMT9J/pp
	 i6+ZAW3zucxw1vxOKICE5Cc47CECFhESguClurgrbewYNHi6AdWUKU/77K6ctZoL2Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617420;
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
	bh=2T3X5nFMmuo/LvFvQ2P6lOZ3tNuQjdH9E49JBhgME/g=;
	b=y24MLKa/i041mGwHMxxbK2NDBYFgdXu4puRDY9C+gafxaItbpFYwFy1rb4/1+Kb5NBrV
	 Fw5Cn9vgzRDUAQXm9oAAADR4CcFpAIKWDZJjXuH8zin7iNDfmCmJF5jewr+/KVEXhV7IV
	 uCCKrCOuGU3YXjthXM+owzXvAzKgpWsfuBKW0sW5P9+ORFJc55k2DwVFVDNobQZ+sZuZr
	 rfRHhpxC9+Tym2irg0mZzLXZSk54EhmOsn8izxulgNQdVOFh9qGd6t1hiISfkYbfngIUO
	 5oZ/W6KcfH5Acc1Tgi9eW7joEXbM5o5n6d8GTbtjTL3OpG7yjXOX3fWGRrur/4RZzkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=ZTNQNVI2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021122.outbound.protection.outlook.com [40.107.42.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18395606A69A;
	Mon,  7 Dec 2026 04:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18395606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=ZTNQNVI2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CGI0vlng8gaY4Gba9etAB9QYcQz8oZievw4PBeXmO3qG+zT/naF8YxrgGU/3k3zD9V6UR9GPvqrjp9wXJxFR2y5XZ81COp/n2XkD6mK/nckOasyBgfaCd6lfgVHWBcTcav+ZPG1zQoTEZfXcCYNXiiE15zdRfa7CCr2eJpCFjkFNIJkjUBhBB6WEXcUCodXC5a6YqnTxtas/e5aDeID7WajoostYeYdsICwSv6VZyEQFgrU6a5t13MasSMFXjy16ecs76J5+5nZlb+Le7C5fgQ/CuB3q6b02ELW7wtTw1GTce9unOFFe4xHro7NLubualqdIrQk/dYh8TAqeJ6PdYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2T3X5nFMmuo/LvFvQ2P6lOZ3tNuQjdH9E49JBhgME/g=;
 b=H4fRkLdFztR1k7Qs5XS3CHiNo0BEUdURAFBDTTLeC4z2jQBo+oHvTrUZatoBD1fFf52ClPl1hkRY0m4Ft5CyxHVqySQJSoXOJwLO6Ncf+FMs3E0g4CbHfnRW5JvzIwfBoo5rfyvZ/CcqNzt5mj2Z3col+FPpso1kJaxlj4+pBbvsfxV6ZH7DHeDusjbFod85WSbBoQOVXMOlgva0BED96hFLo+2gS4FeZ75wtKFmaahiuyl4HQdOJQGC4jPw387aEm9V9OOr5EggviV1cio3qnwTKjdUK1h6aEHIHYv2SDPrvBBnGuwo+XSOyMNKxA35dbrhdQyL428DtJ4RACMWFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2T3X5nFMmuo/LvFvQ2P6lOZ3tNuQjdH9E49JBhgME/g=;
 b=ZTNQNVI2/NqAAXNCoGcbViBRLVTdgreSfuiCdZJF1KWCOQopohYGmhKUySaLpYl1/cppFKXSvtQTbNZPxGF7nHhbbtv+R8kAQ/1wni3BAdskzFqmybHup2yTHVf/SG4nL0IzrHB5hO6P9xpOqWrtWfZDd7hTrVo9D/tt7uYm+Qs0h/WN5Aq78fUTruttMV4IA4vkWDJGDYlWKiu+HDRQTYmgEWY1S6O0Z8orrpeqp1KmHLxRlPXVwiyZhcCWEo5Br6ki6fZmnIbrATgo1OqiKoqtZgUK0HAB9RjRTR5gYuDCckSsWKxW/c/x6ujgABCmP1HeuNs+8CvRU5LPPNO/pA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 SEWP216MB2978.KORP216.PROD.OUTLOOK.COM (2603:1096:101:29a::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:34 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:34 +0000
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
Subject: [PATCH v3 4/9] media: chips-media: wave5: ack the interrupt after dispatching it
Date: Mon,  7 Dec 2026 13:23:18 +0900
Message-Id: <20261207042323.4374-5-jackson.lee@chipsnmedia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 86055a5c-fcd0-4fa5-426f-08df5419db31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261021135927099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	U5XICdG2RMA271a38TJGdEtYaU1Q73WH7pFGvFsx+wCXdmRpENRfquo4U90E01kIk0au0hVLt3cy+lPGRvpT25iM+oEcH61T9pJVg0vwCMGzvPX1r7s5YHWAybhdox4PkztZBW6hTCMFk1XEncy0Bk63toD1ZDf8C0ux/8DyTbNww0gPEKiJWXGtg3x9hA1KoIvG+VCb1P+7OSiJLqlvE6u6i9Iq8+G0QVHe6arIZ8oCEvgmXBDT22bUIkSgkVdxgESdoMdWuFpeRddZ1EKvKxGc/jhqe1duDIRcntUU6s804BZ6PpQhjpJnf0ggip7fCw1euAcPWgIFnQ2E46ksQlrcucxRRZaGzaYK0w+0l9M9AB91gWXG6uFp+rPr1fjGYj0xdOi5nuBDApq0WMPsLTYB5vcAOsNZqb4mPJbCPmkfoWJnLxSjeMD0uyGxJET/kwmshQB1imnSPf70VCimR1LEx6REbY8uas3DdUGU+Xh89sik1LF9dUtTbSWGSn8w3G+ZIZNGpHv3g3yWKng3NThDts/U602S7roDUwvglmQOILQvKdasOHcBa0kKPv63qAh1b6yBPpx6ZQL0dpmcOZ57S29JKRBmavfhzL0dBKyaEJm9yfLbuApZllSvxUzmlk4j4II2Fa0HgMEsbKOleuL5blDB/5ek6JvQ0lR1PM2Inb3CZ2gcY9Cpa+axEXaTgxBLhA6pkl1tizLur5otudfRhb+WAJY+iKj6xuIMBnA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zo+mkdqouGYqKE3u/8auOa5GNPHC/6E6kTiz63FQ1GVJNQiXSxUDKjIoMf/O?=
 =?us-ascii?Q?Lnol6eKb3tH0v+Bw/jP1k11XRLvhXw4/oztHloGLMdffdQYOKJtGt+7ga8gb?=
 =?us-ascii?Q?8+a7iZ4VA1X0MXqz7vjRp8WSyUuDKx5kqm+fbN0EHbLgDIojwH4PgOEaAm5B?=
 =?us-ascii?Q?Rpa05b9DoP0Tc/68/0shGOfi5eETjlyObIKDgCUjlCftYg1wxb/oWWCUmehF?=
 =?us-ascii?Q?XOnv9JgnG0qx1c4kLjGliFwOI5IOno1+55fMsclgh08XPfdjFD2SXMw0da3e?=
 =?us-ascii?Q?p3vP4nCBrhe/qG7vAo1/nWFOQDgiNkeiYWNNZX6H0WLIe7JofBRrdYtcDjVm?=
 =?us-ascii?Q?mvzM1e3Ds/c2iQI3QT6+D39iTUxn3e5zj8y05wrMzMqYuj0NbpyYAjVaEGHc?=
 =?us-ascii?Q?n550p1lLEDjxbOI7WzO/vqpeD5E0z9BVfkILYc8Tc0aFM280Gl4dp2xtE8C4?=
 =?us-ascii?Q?oWUjYzMKH1Xe7SeMvQduDxgU9pE7AaJh7yoS/mRktnbPFAEBXazk3z52LQCn?=
 =?us-ascii?Q?L0MbDJARqL5KiLDSkDlsQepJhly1F6T6Qz2e/lsyXu4X5yt57TaVzrrfz4js?=
 =?us-ascii?Q?uEnQh7elARefnPTQRw6LuV5fp9c+S/2KF4MBzBSk62+Q7KGwnAXO0IUCBTZm?=
 =?us-ascii?Q?+Iat2MAZrssFCHpHWZBN05RVejCevSXZIgNeo7FBsccQ+liCgW2UvGNIi9j2?=
 =?us-ascii?Q?kpp6EyYLxErvWrP5EPIGMfaAtq/JfP6ldNsmfjfIk7MDlhAH+6DkcDdyTIhB?=
 =?us-ascii?Q?CxeLTJZk/SEKDGc8gpRUall9SIH0N8O0iVQeLPW+oI3ZViIh7igcT3h95l+/?=
 =?us-ascii?Q?cR+Q9dJyeT67IjuLrU7rHIgK5divlZQ9c99Bjtd+w67Z3PL2yhNODskJFpy5?=
 =?us-ascii?Q?670xAXolvcR433ajIPvm6nquUeL63aMpBU4Dw0AeN1khr/fks3gE2GEbRS93?=
 =?us-ascii?Q?y0oA8O5A3ItTrxM7cpNlYB3TzRs1+wkGngH8xWvGhjeULzCqP494WX5QFyB1?=
 =?us-ascii?Q?T5ayZT/1zOASM+p/01lU79vNn8G8GVRKw3QYrLA+x3B1NWuUGxnHgp/MzUJi?=
 =?us-ascii?Q?D7GEArhHXwU3DFd9yIwO+kFtbMRPBdauBDGpU/QJicXIr/ErVHVZSaZX8vWV?=
 =?us-ascii?Q?L7h4WoSUP33Qd9JRJT2u12hAx4BOzuEB2QaAhf5sghhacGYa0BUb/DtY0kcC?=
 =?us-ascii?Q?BIWLAey6pmdkZX83LFpcTh7mx98FBSY4hNmhoqCpLsDaf8MZBwsFJUYp6Rra?=
 =?us-ascii?Q?N8tWWuiSNbHPrh5nCwkfrl/5v0avMH6LlEwYdAvGv9adWRvIl7ESkdY3JIV4?=
 =?us-ascii?Q?b11A1DIl0pKMy/i8q+VxCup1Vi2iW/ymcWWtSCEohJg4m/43770+q3Y9R/rw?=
 =?us-ascii?Q?aXqfbdZxQskUQyxXDTQrEgs41JvvX9g3EDaC9a3dQPH5vIZTd1SghnV4cs+c?=
 =?us-ascii?Q?CcpUA1//rutC25Sz1zwaRceUCOpchC+5dfd3Eze1XOmXQbOw9j7MSbtVd5Dh?=
 =?us-ascii?Q?DcjbKs7V448f3sbzfzEv71XDdM+5YRq97PgOpk3gYIRWxuGxe9Hppfy7nh/O?=
 =?us-ascii?Q?+ATuc/jfRg8AoBkpVcKHB8JPD7SfljI7ns3+N5kiferyCJNHhTUZNOI2BxQa?=
 =?us-ascii?Q?/rXhyg+rWAmAQL5lUKWe5c5KK3Rp+5+ZaxlAb2BvpdllEVvtF32DcEBMFNUz?=
 =?us-ascii?Q?1PMmz7r1xL9ka6EyAGUlGJzdaxH5hk31X4MlX2y03w6UKBp/DOG4I6lFjaFu?=
 =?us-ascii?Q?zYJt3u/p6uU/m5+LGdEjIohgC7TyJlA=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86055a5c-fcd0-4fa5-426f-08df5419db31
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:33.9766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zGyb8rLYVSvIN+GcDnIDeYxjNmE8blCZqMArScOSji7yoHU6t9ku+8hgkCZyzfBzN64AKlc9BUZQJcykibfVpdeEHiSxcGs+IboumBuZCUs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB2978

From: Jackson Lee <jackson.lee@chipsnmedia.com>

W5_RET_QUEUE_CMD_DONE_INST is written by both the driver and the VPU:
the VPU sets the bit of every instance whose command completed, and the
driver clears the bits it has consumed. The driver does that as a
read-modify-write over a snapshot taken at the top of the handler, so
any bit the VPU adds in between is erased.

The firmware does not update that register, for any reason, until the
host acknowledges the interrupt through W5_VPU_VINT_REASON_CLR and
W5_VPU_VINT_CLEAR, so leaving the interrupt unacknowledged for the whole
dispatch is what keeps the register still. Acknowledging first opened
the race instead: the firmware could rewrite the register, and the
write-back then dropped the instance it had just added. That instance is
never reported again -- its queue count stays non-zero and no further
completion arrives, so it stops decoding for good while the others keep
running.

Move both acknowledge writes past the dispatch loop. The re-read of
W5_VPU_VINT_REASON that tried to narrow the window is no longer needed.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Tested-by: Brandon Brnich <b-brnich@ti.com>
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
---
 .../platform/chips-media/wave5/wave5-vpu.c    | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu.c b/drivers/media/platform/chips-media/wave5/wave5-vpu.c
index 37df270b5f99..a3297c12ea41 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu.c
@@ -51,7 +51,6 @@ static void wave5_vpu_handle_irq(void *dev_id)
 	u32 seq_done;
 	u32 cmd_done;
 	u32 irq_reason;
-	u32 irq_subreason;
 	struct vpu_instance *inst, *tmp;
 	struct vpu_device *dev = dev_id;
 	int val;
@@ -60,8 +59,6 @@ static void wave5_vpu_handle_irq(void *dev_id)
 	irq_reason = wave5_vdi_read_register(dev, W5_VPU_VINT_REASON);
 	seq_done = wave5_vdi_read_register(dev, W5_RET_SEQ_DONE_INSTANCE_INFO);
 	cmd_done = wave5_vdi_read_register(dev, W5_RET_QUEUE_CMD_DONE_INST);
-	wave5_vdi_write_register(dev, W5_VPU_VINT_REASON_CLR, irq_reason);
-	wave5_vdi_write_register(dev, W5_VPU_VINT_CLEAR, 0x1);
 
 	spin_lock_irqsave(&dev->irq_spinlock, flags);
 	list_for_each_entry_safe(inst, tmp, &dev->instances, list) {
@@ -86,14 +83,10 @@ static void wave5_vpu_handle_irq(void *dev_id)
 		    irq_reason & BIT(INT_WAVE5_ENC_PIC)) {
 			if (cmd_done & BIT(inst->id)) {
 				cmd_done &= ~BIT(inst->id);
-				if (dev->irq >= 0) {
-					irq_subreason =
-						wave5_vdi_read_register(dev, W5_VPU_VINT_REASON);
-					if (!(irq_subreason & BIT(INT_WAVE5_DEC_PIC)))
-						wave5_vdi_write_register(dev,
-									 W5_RET_QUEUE_CMD_DONE_INST,
-									 cmd_done);
-				}
+				if (dev->irq >= 0)
+					wave5_vdi_write_register(dev,
+								 W5_RET_QUEUE_CMD_DONE_INST,
+								 cmd_done);
 				val = BIT(INT_WAVE5_DEC_PIC);
 				kfifo_in(&inst->irq_status, &val, sizeof(int));
 			}
@@ -101,6 +94,20 @@ static void wave5_vpu_handle_irq(void *dev_id)
 	}
 	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
 
+	/*
+	 * Acknowledge only now that every instance bit this interrupt carried
+	 * has been consumed. W5_RET_QUEUE_CMD_DONE_INST is written by both
+	 * sides, but the firmware does not update it, for any reason, until
+	 * the interrupt is acknowledged through W5_VPU_VINT_REASON_CLR and
+	 * W5_VPU_VINT_CLEAR. Until then the snapshot taken above stays exact
+	 * and the read-modify-write in the loop cannot lose a bit.
+	 * Acknowledging first would let the firmware add an instance bit
+	 * underneath that snapshot, and the write-back would then drop it --
+	 * an instance whose completion is never reported again.
+	 */
+	wave5_vdi_write_register(dev, W5_VPU_VINT_REASON_CLR, irq_reason);
+	wave5_vdi_write_register(dev, W5_VPU_VINT_CLEAR, 0x1);
+
 	if (dev->irq < 0)
 		up(&dev->irq_sem);
 }
-- 
2.43.0


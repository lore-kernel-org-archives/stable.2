Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853760;
	b=m3O36yyH1MgLcWrqZjz4mtbBGkWgD2vY0KdfSxSiCste1MNuOgP5gxKe4/hCSF/Si28l
	 Ytj2w3+45QNRBCktLyT5xnU7zGWxKPQ7oPhHVe0KopzISCCwUbmfyxJVeqDWFjH4g06qE
	 RChcN3op3AUTXFiJncHMjBYrF+88HRSLA02boqzgmmw+12VL1dXzu348iS+gyKWIttFfI
	 ukbjcNG3E/PA76XM/TQtyc7FxjHxPmG1w+nxXIb7DCM2ByEAiWuOyv1LXQdk6iiOXFyJT
	 D1feaFTsd+EE6+DnE8or5vr5IlNEkiMm4MwyFANvQT114Gr55SUuUFlT1F17VQK7SYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853760;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=A1Sa0KQfLqq5BLbcnYOlUwouZeaOF9WHX+yTKYuKWT4=;
	b=ychOOcTEbJ6dLwz47FnYfaTlhFIwfNuqrcZP09ZgYtCsWJBE7z1DmwZTpM1uESaxJSYJ
	 Lf1NsCSKsr016gFwQjewFXyh2Bios81OFHiu8auxZLFO8PxmLPwmEEmWLCvIwyE9LNNyi
	 PJAmoUwNjYlkd/P1QZM/qbheA8XUIuP3xdwscDBshyA3noOPMmb8BfLSkS1uWwO1iPX5n
	 gROepJ7EOhYQqTHbssEB0ujRbfGLoXGaTyEzF8ouPRJ7rOsz7nMLL56MtJOC5/UT6PINj
	 6rL/hXQrJ+OAHULKjUzr0c6rQ++87qCtHClFJwyopFQODBYl9Vk4DUKO8Yyr/iU6PRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HfL1ubsI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.49
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011049.outbound.protection.outlook.com [40.107.130.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0294D606A31A;
	Mon, 21 Dec 2026 11:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0294D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HfL1ubsI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkvJogi3CmsiUk6k510KvLiYfwqv1dGyggbTzuLQ4drB6uEs9vf49LkFT7Px5trHTKoKcNkleEvurlzSwPPHQvLY5UP+SuaWaSzurHgat51Vykr3hYb0FXAg0mU2+AejhY34ENbeekKH2AiWZbu6oGDKCPCQcsUBWwVUHAkEooiwXkHjmHwatNj2mKCEGABmGgE20yvWDubinvmfyxw/ipFyaD2UqbC2A327QXTeP+Xe3cALA0j61OdNhY+12V9ixMwGs3fczczkKCnL3D/n/UfBNout3A1tnUMX9dIwO6qYJdBJSasrk/zXWmzCXWBIeoXpKWj0U5m/XDXw+Og2Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A1Sa0KQfLqq5BLbcnYOlUwouZeaOF9WHX+yTKYuKWT4=;
 b=LCAtHBdwxq0Y+t2R7A2mqVM3xtpqcZPaHr8Fh8S13kM4ioqpVr/QNTqU22dV1wxD5tvdRFdML4sihbVbhFmnl+gkPf6oKDsdr1MCswXjdiSrqJeF7ARU0EpTzlwHkvePfhRfnMpgmYKS0owYH+mfID16lcmt0mNCGb445Z4RmJFJRj3CmYPCO2ofavQ6U0JgRzpWCzMfynZBqXD3e3P+2owCt+rgcQ6a8cz7DPV1DoS2gVBQSRnWlLxslphbaMmE4V2vjNVb9avFhNHMuTVtRFexsG9cklhiYD6T/POs9mei6swhG6M1oEj+xjxh+bRx3aUfMTE3NzCiX43J/dqoiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A1Sa0KQfLqq5BLbcnYOlUwouZeaOF9WHX+yTKYuKWT4=;
 b=HfL1ubsIZKcSEK5oJyViXMOYhIZkFNVvEImTYX/NSSKe50lnv+S/QxUoU8rIL2ZHUdU/B2ZWJgGRa6Yf0QRzTwAywB4RzC5dSOjIlcs6ohUKrLgnlL89gXxIZWion6X+VBR6tF3W1QHdUfaMQlC1qCBDDqjqc2BjGvGaaXWYvTqUpuQyTrT40Ghyq+5VXlWWCjqg0IZx07ijqne70VtSOBE1uKDCHJe1ltIJhxGWZZxAYIPgNZb4XAM4i2eket/hvgtZpQMwkdcJ4bL8yL7COd1oq8kbrwI0OMYm9vpW9tDDkVlJtIH5V+qs7ONZ+gSIqmMxQ7uJqY2s68QzGcpxcQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by PA4PR04MB9343.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 11:49:17 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:49:17 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: nxpwifi: fix SDIO card reset deadlock
Date: Mon, 21 Dec 2026 19:48:10 +0800
Message-Id: <20261221114811.42407-2-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
References: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0009.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:9::8)
 To VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|PA4PR04MB9343:EE_
X-MS-PublicTrafficType: Email
client-request-id: b4ae125b-4b05-4bca-befb-652cedd8c79d
request-id: 1456b4a7-2ebe-4ca6-2883-08df5f5870e0
X-MS-Office365-Filtering-Correlation-Id: 1456b4a7-2ebe-4ca6-2883-08df5f5870e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|19092799006|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	vXgkYVMlBKumiqlbZqKTgyFYR8Q0udIt+BeWPpYpUl26v9raz30diYK1dDEsiKIuHmK9I+k9xorBiaUS9E1jAc0/lnZ4aKsgpqF8kc/onaXoJx5+JDv5r58QnryNXksKnEkDNpbKJ/ZXEK9grR5DCKFUi3UFrpn5d9/P/rZVVnCzz28KQ6wX4Fe8xJgtMzOyW2PrjYTKOeiG+1/KNtaxAzk+/5esar4dVNKzc/5UsH6/iSnrMIK1mt535aXMoB8UFk0NHj8Zqvz9GKiUuRbR/4RVEIKeIfHKOYR0x4NE+WGAn9Fv/PnvQPsQ/e/eWl3S31wy3tlW4hpyyBcqHF4Z/waaK3z6ThdfCqvl0kmAJnJzOmr+orFMIvfRPR5lF6AMxxyKLuu/+5xF1pa+MVJmGLC7ssgvB/cYezCASyMhDoOXzVMqUU9PF6mcl7dXM6lo0hiutUXdaotG5jwqJGLoRtvNtKEd79+uu8zSeQrN81OAsQvPqHomMacssJ8n0UnFzaPoj8NyeuFkijxe4fbpkWIr7FJ3OZMPLHzfh7thwxDBZj0IzbPgQs8my7gN4u+0yyT57C+npuqFNsdHim4WSlE7rIZBFE0OvN1udAEw9DNh1+PR4CkCcayC7G+n2qS73MsnvarFcZ6PZBDr/mhgwa4sFeTM1UKVULFUxUXIQgg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(19092799006)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?53SZl9LBUxVi9BYXGRoa2j+AtuwHQULVTEcxuufuRalC67MURbRwwdayQGpJ?=
 =?us-ascii?Q?sQSyc8Lj+MYefzAfCV3pLaqzknOa/Bj7VzKDkvik3uTVzJMOpA912U1qnnb+?=
 =?us-ascii?Q?JQzdApMvna9IyfqJt3Xq6F1KtBh4xyOYnTwaCKGjok5wosGbwzMp30oH17qs?=
 =?us-ascii?Q?2hJFrN96lKirssicv9XmKMzKdO9i47VoQf4/YKXvistcfCNS9zQpM65CWGwb?=
 =?us-ascii?Q?SwvSmZqVH5+rC0WnndiYSHWBNj8UGSpHT4pnYtvg4gy+rH1GFyw/rOOqAPcq?=
 =?us-ascii?Q?vxl2fRquuZxPrIPauJUBCTv/fXXB1BIg0odwCYd0qlK2/IPq8Gt8K+tP34Q8?=
 =?us-ascii?Q?yutDM/28R7NPvcLa4S/uJYfNC7wsL/nnXWUWT1ed54fDSkj4LZDKypDkz85w?=
 =?us-ascii?Q?DQNENlFENZEQal5CJ72ps0VydT7fN9dxRLwBTHP+A5kd5zmzmRM9o4SCMqF2?=
 =?us-ascii?Q?tt3IDKGei4LPYHP5GC3c0/ngK+VSoTu1eayio6eyoBb3GkpGRJuA7Qm6X79c?=
 =?us-ascii?Q?BZ1oGowAW/5NyqIabnkjlq8mDSWJiQnuwduomQA9kEa2NbdCYybuWn1W1YrN?=
 =?us-ascii?Q?mNtaGwJuoRW1BxO6Fd5+lOWEgNBcb1uZGGzk5IASC1BlD672HpHgbdj0wwh3?=
 =?us-ascii?Q?Cw2GihuHpiDRl51ArPLgv+0unPn0MY5J0OZ8pkRYH24fqP1ZvDnf4ztplToa?=
 =?us-ascii?Q?gDGRVldpktsY7ERFe8OnWdAldy/lNGGNwbx3EtbVIYkH6SpKJRMjoXp1mDP9?=
 =?us-ascii?Q?HVeq3NVEXjs/0/UN09lKYEmBTfaPQ5kWY2Dz8XPs4Ku0eveTVMsCHAcJ2wXp?=
 =?us-ascii?Q?jSg0YNlvB91xg9LkaDdYMFixsiYy2FXj9B/jclZj9pVPiEePKs4yrUkCMVv5?=
 =?us-ascii?Q?jKDKX/B/dUvMHshoqbN1g0ydA40PlqX06ZrQ57q8Hers9EOYXMbMRpALo8cx?=
 =?us-ascii?Q?iH8a79/WqZH+RY8WmoMzTaZ0nW9w801a7WNxv9YZFpljGh7j5k8Y/l6T0b97?=
 =?us-ascii?Q?v32ZS5OASaVLb0DEur40gzyop1YXh6Pa03a/OOaUq5snT+nspJn7mhuKJ6/D?=
 =?us-ascii?Q?5WK44aA/FbLoQ9ieV36DuMIcbr82MW06QkDG2bGL//Q+2n1ifYidRHdovfIz?=
 =?us-ascii?Q?gJbL4FOjKf6RJsqWKCOD4ueqQnRG1I9FRhJVFvnQYG/OUK7NyqeetFLuzAQ4?=
 =?us-ascii?Q?HG+diK7tV94AQoGT1v+tkY2XjiefLnlRNwwm8qQt/80XYBSP7HWLe5kCm9LD?=
 =?us-ascii?Q?c/juCORRFKCcD/a5KrnRYLkAKJuISQ+rjJxeZ6QKW3u1SkKgmnQCdUrznxQu?=
 =?us-ascii?Q?nxjTL9fx6TB77eOlvpO0OI77spKbAjMKG/UbGQGeq/d4YhYQTdO7Ye1s0X78?=
 =?us-ascii?Q?7dTw8AHds7ZxsUJ2CbQymQgGPPnYrDbuGcpKcvaO8bRqEsLhuB9Jv/t4a/Pw?=
 =?us-ascii?Q?95meIcjDGfC7zvgcOlXG1sIZOEg9evzZy9sqi+kmo2/BW+MPVkV9uHFbtX8I?=
 =?us-ascii?Q?8xY5MCTZwe/jxLEkeqi3s4ZskKAZZJX+3zW/sG5psMQ6KFigc7zI6i4/SvAf?=
 =?us-ascii?Q?gSonKckj1SMiRx5fvOQNvtvUdHLiPOIhZxiOs5hgZV+sdxNS9p8Mn0p0PJFH?=
 =?us-ascii?Q?aI5zYa2NbZCZsAmkzn8/md1aFLfNii8xSrEf/ZMAa69pzVC77cEAxXFVdrUX?=
 =?us-ascii?Q?epS5Ka7GaKLET37AD3hrN+Qteq24HFp1VYjJAviTiZTa700H65c3n0X0XeTM?=
 =?us-ascii?Q?bgcKcDJg4eLnFVhKRWIDs+zUJcTdUUERu8i0zHGb93v8cGIqflLj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1456b4a7-2ebe-4ca6-2883-08df5f5870e0
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:49:16.9867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OgRCQRL9ZSj9yOStQggXHV9s1diGcBCrqfS0ezrSRAHcLm9Tr+0SGqjurrg8/G9f6TStUkfpapZQMcee6T4EMc9cDjRGhFB34fr7/+J2BxK5WsqPyQzNUzWODDcW9QS3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9343

From: Jeff Chen <jeff.chen_1@nxp.com>

The SDIO card reset work runs on adapter->workqueue and calls
nxpwifi_shutdown_sw(), which destroys that workqueue. This deadlocks
because destroy_workqueue() waits for the running work.

Queue the SDIO work on the system workqueue instead. As
destroy_workqueue() no longer waits for it on removal, call
disable_work_sync() at the start of nxpwifi_sdio_remove().

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/sdio.c | 34 ++++++++++++++++---------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/sdio.c b/drivers/net/wireless/nxp/nxpwifi/sdio.c
index bdc8834fe428..9d7929ead9bb 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sdio.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sdio.c
@@ -383,6 +383,9 @@ nxpwifi_sdio_remove(struct sdio_func *func)
 	if (!card)
 		return;
 
+	/* Wait for a running reset or dump and block new ones */
+	disable_work_sync(&card->work);
+
 	wait_for_completion(&card->fw_done);
 
 	adapter = card->adapter;
@@ -456,15 +459,29 @@ static int nxpwifi_sdio_suspend(struct device *dev)
 	return ret;
 }
 
+/* card->work may destroy adapter->workqueue, so it must not run on it. */
+static void nxpwifi_sdio_queue_work(struct sdio_mmc_card *card, int bit)
+{
+	unsigned long *flags = &card->adapter->work_flags;
+
+	if (test_and_set_bit(bit, &card->work_flags))
+		return;
+
+	if (test_bit(NXPWIFI_SURPRISE_REMOVED, flags) ||
+	    test_bit(NXPWIFI_IS_CMD_TIMEDOUT, flags) ||
+	    test_bit(NXPWIFI_IS_SUSPENDED, flags))
+		return;
+
+	schedule_work(&card->work);
+}
+
 static void nxpwifi_sdio_coredump(struct device *dev)
 {
 	struct sdio_func *func = dev_to_sdio_func(dev);
 	struct sdio_mmc_card *card;
 
 	card = sdio_get_drvdata(func);
-	if (!test_and_set_bit(NXPWIFI_IFACE_WORK_DEVICE_DUMP,
-			      &card->work_flags))
-		nxpwifi_queue_work(card->adapter, &card->work);
+	nxpwifi_sdio_queue_work(card, NXPWIFI_IFACE_WORK_DEVICE_DUMP);
 }
 
 /* WLAN IDs */
@@ -2162,19 +2179,12 @@ static void nxpwifi_sdio_work(struct work_struct *work)
 /* Schedule SDIO card reset. */
 static void nxpwifi_sdio_card_reset(struct nxpwifi_adapter *adapter)
 {
-	struct sdio_mmc_card *card = adapter->card;
-
-	if (!test_and_set_bit(NXPWIFI_IFACE_WORK_CARD_RESET, &card->work_flags))
-		nxpwifi_queue_work(adapter, &card->work);
+	nxpwifi_sdio_queue_work(adapter->card, NXPWIFI_IFACE_WORK_CARD_RESET);
 }
 
 static void nxpwifi_sdio_device_dump(struct nxpwifi_adapter *adapter)
 {
-	struct sdio_mmc_card *card = adapter->card;
-
-	if (!test_and_set_bit(NXPWIFI_IFACE_WORK_DEVICE_DUMP,
-			      &card->work_flags))
-		nxpwifi_queue_work(adapter, &card->work);
+	nxpwifi_sdio_queue_work(adapter->card, NXPWIFI_IFACE_WORK_DEVICE_DUMP);
 }
 
 /* Dump SDIO function and scratch registers into drv_buf. */
-- 
2.34.1


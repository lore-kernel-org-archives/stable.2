Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617417;
	b=vK1ghinIlETiQbiPVMQx/ZbagObjSEb1qr4ImBnA4E1s446vzB39QmHyhPv0OAHzeZ6U
	 QqjWSNPCxLywksBob21MvVvhJvDCftoKkxD5tCrjBkid80Agfn9PPqr79Wak5lmH61mio
	 1z4sEs8aIyyCsrOaksAi8gdv32Ri1MLyB37g4Efp5emfOle/yO3kCoHJiXOTksnoKHwtp
	 BaO41WaFrejsHIYZNUMeeNiUrfa/tNp5u1qU0y3fGuGBPTddelyXSeLX61i4oPIv3h0w3
	 IHylubTu1lttf6R4XumQ6PC3VhDvXGQgEHZRDiFjI/JoYQc7ThnxqnzXxtu0Z1gIrBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617417;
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
	bh=lOTz/G8BLYMkqvs2b42Vr9CsIxsZUJQ/5PCkTusLekQ=;
	b=CJiDm3kYgv+PdldLTobvN56/ZjeIbBUfS0ihtozA1BqYViySuuuarDBrTNO1jOpXLGv9
	 Wf4/f3aJAmT87WOKBw1fMjDVSDcNCBoYsdErXgT5Aya6kZZcPS5WQImIxu+hqXKtdfAEk
	 PBZpY/8q5WFcT9LwStbUfF6JE80NMrmWbUKTRegbPUZBGxf0jURBm2HkHBZtZ+mDAaUtH
	 MSlWLeKWqYmz39ual0665gVWknKV+bScGqIuQChkb8xssHFhuYaidXCDWg/GAo043HAYt
	 nmLLnSFMFWLaHGyPTg2meR9a8m8LGepwHlrHQvWoEzZY82R/Wm3zLj7hvsJVJiixAww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=gFq0ytPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021122.outbound.protection.outlook.com [40.107.42.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298E1606A31D;
	Mon,  7 Dec 2026 04:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=gFq0ytPI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ssocir2pcOCP0efGsKJEo92A3toxeOKYtR1s2ymyxixPT1MDNBbDjW6+DL19+AGdnTl2l2nT0hI/fDqLtZFItTUivRyAb+qCJpnmQNNb+Dz44wRxUPxWUyGL8CYO7Wx5Qnns3bdEGQ4jGHhlEI43hZPMYJTOqmrbPE32/hz8mclskBCINDYKqlf1e0rfefsagAPL10Yr8mhiHUUDidHXbHBw20TYBRws9qKlVDwBqrsanQCVxRnDyrTpwXZnUcEiIFcp/kQ7ziD/n2IWedsS8rNb6Orz0DyOVdOmSAiKfE7e9w2DyVu0ufkZoyy7tn3GWhvMuxnhS4Quc0oqizyqkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lOTz/G8BLYMkqvs2b42Vr9CsIxsZUJQ/5PCkTusLekQ=;
 b=aHWAIgzidVqjXSkcwbbPqJsz4E1XPNxNDs44oJD7uxMs14pmv8inUj5M+CYzkEYn44hIUqvzkM9rdgfvzTwW5UfQtOT/N+xk56ofceVk4V+ev+rdM0UxbyJLvtR0YC3GQkxWl/eCM9+hTHIfC2fOXETWeLaS7BzBSsM6yk2BntWky16ZJTuVVL6wgjMG5SknAVJ50k70+N/8hYZwXWBzVbdMjjB8Ybx/a6u/m5eJHdmQO0VKRYzcrFBMKISC+mid0VZffM8wKZQsPeq5OWiQ/8m4Y+6TzUj6e2c4Hk003iEaGIY8JGM8kZs6PTwV+ZPdtsJ/v7n0QniA9lZQf5IG4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lOTz/G8BLYMkqvs2b42Vr9CsIxsZUJQ/5PCkTusLekQ=;
 b=gFq0ytPIHrpmIeiYAe6U4vbCgwsuTHd34Z7dGR27SORFTufMQcaiKkf7rZ6LDhfdoYRht74thVHS0VPIP7jittBM8SJ8Ms/jxmp6OYMf9kXrpJkgOklqC2Gmj86J0vz1uyGvyPUx60SA74tD+QMlFP+AZbvKvf+DglhgI9Al0GYT3Zvv/LDXdwDmNAWKTpqHIds5HtwMkh1ZfoitrS+/GJWqsuVg1y64mqhOsW1eGDN/ScA4cjKsMFekCvazxalukWYyS93tT81OboL02GipAyYEmzR1AnDWLR8YesFJNUyC8/hascHC57bMLjQeZpeMOjZ5pVUWKExceufVtTEyhQ==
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
Subject: [PATCH v3 1/9] media: chips-media: wave5: Ensure Atomic Access to src_buf list
Date: Mon,  7 Dec 2026 13:23:15 +0900
Message-Id: <20261207042323.4374-2-jackson.lee@chipsnmedia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 83c10836-48fc-4236-20e3-08df5419da41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261021135927099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	0UPPqr9lH0Hg5Dl4fbsDwERdp8IH3lnzOjjmb08mMvOCaM1SFRtIiHUKfxMr5CNQ/Aw6K/Tk/J88TMJ0fBlh55IpKtnCoT+Jxvy/SBRB5H+MAkmPyu+guyHFzgN6rbDSTJV24zh23VMW02diQlFwMOg59Aaq4Opyxz2GzlRlRJeigdGWajzl77zAF3Ql7caKjboYq4BdrZpljX+hibCpdlV7x1+24gBUSC5beKN5795p2hxuCDm3VWEabP9F7CxqliLgB5TJRBFSMAgpHX4n8ZF3/BMJr43GE/2yuzaBtvsc1gsK28SWEPRXUSXBzhQoOP3WsXtXphqbdw0m0gjk891Txk3ZvTofl1uHb0He7eqRUMrXcg3wxs1V3dVYugknmtKueLCLzn3Il5KUJNA7ogFvHxtDE5iMf3sQxBg72FQAUS0aRJ97FUulK9qfLFi8I9qp3L8JbR0pkVTeltF+C1KG0WtoLZKHctBiHFXxbK9f7Z+AffdGI8x2/y/1Kg5oIFjSLe4KjDae3MwEAeC9b+sM0AiMgSrVMxwX8TTVETNv2YEmkNgx1IfBfonihuiXMFRMmucaJ1HvXLbQTWkBkDLGc1o/KQPHYhpBk32l7zChEOYmraLwD2B1uzDzywrDfyEon3LgFi15Ndb756O9xVKYdFfjPVjBzNSwtWHN3unDO3PgD9MRLATyDhkySZ+JMCLFn7/yg7SdJ+rCLI7J4Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oXQWCHDkZKjNPBJOBAW0eAO4dLsoBIWFldI2Jg/GyafIw2IhZzbl2mQZZmqL?=
 =?us-ascii?Q?xKRibD1B4FbiD/mIIv6MckiI1q11OSVzK+Y98bspgqBLujez0E3xZ6r28ua1?=
 =?us-ascii?Q?ZLmXS4FE48GyuEJfvc/2r7KhS+J0zwmkAWsDLittLJCquhEq+Tc5z0vdXMhy?=
 =?us-ascii?Q?hAHG5Aq53WPfn1JfeHV0xjbNo2V79ZA/RNm/VIvbxHsm6ANVbA2fQ6nqEVN/?=
 =?us-ascii?Q?nKqeZc4d2JH5/S+cr+ajXNPKdgAqwEsquoacMy1eHSTNOnlG4+XC0yy3Xyvq?=
 =?us-ascii?Q?TR5NJccA20uKB2xPImk4Zoo6tQBbdhogkLf8pu8QXmmhE6meW+vOG3C/MuRG?=
 =?us-ascii?Q?Y3rjrOjL+KOvFBMgtI3W4BwFbhNIpqCdkgvs+dN2XX0T9/cV8y3TSoYuSqXD?=
 =?us-ascii?Q?EUwiN6LbKOLH5t8BgnCHhuVfIZ98Xr1xITeO913J+6xNBDa/j+FAuvf/CyK2?=
 =?us-ascii?Q?NEtnusrNGQiwzbUTXxVVsvUQi+V899UjIATRbolmMs0Lts0n8vUV+cKRriy7?=
 =?us-ascii?Q?T8ID0/6w3t9gND2zGTUL8ZjjUPN49CryT/Q20aeMUN5NnIGY4F4WGsJGDeV+?=
 =?us-ascii?Q?iZoZ6LEz/EETHsG5HScwd1r/K5/g5+jx32EroVOM7QYXauLEkkFoLj4gclnl?=
 =?us-ascii?Q?IX8svcFxq7krGe1+ilyfSjCcFSrIy+UckKG0WdaGrDcqakpYdLUffSZwiR7F?=
 =?us-ascii?Q?4Q7I3zQFaUq/klTAbLt2sSbphRV7ZoNPh1SYh8ZxGNKMBp7Q+gZcIsYhRy19?=
 =?us-ascii?Q?/B4q9JRN21O3EqdGIlF1x2emT62TFkUt7gzFzkYMUMnKOrJSqg1Bs27BBlcN?=
 =?us-ascii?Q?G8mbZ1opMvUXbTFCqK/rOsSUEWkVAlBiVkYxUxAM26yHfYpo6isX7TeMvswl?=
 =?us-ascii?Q?F/GzEqeLmKlPOIIAn4CA4fmnJxNtVjlxqG2IAjTGyitRsA7sMh4y85eUTgFH?=
 =?us-ascii?Q?HZJ25rFzUdOUKp17v3brHoVPLMZMnPTC6TxYkSXTO9O2a3+OuME2WZOrn1uY?=
 =?us-ascii?Q?j+WhrKrHWaXkIkl95oUIPjnxdYwXbnDFkxcF8NJdxgqFLGSPUOBYHz4J83dv?=
 =?us-ascii?Q?MZV65THjjdWCN2rPI5B3FEmt4AXz7onVmNWVOAwCjya05nAb/SQdN74pPsdx?=
 =?us-ascii?Q?NFXbqYJl/sHXSnGuwjO9O6W96qmeeFQUuTq91DMHsZA4Uz7zPCl1j9FaETRE?=
 =?us-ascii?Q?enPJMFsDfeKR1zxvFY2Zz+FCmT8+IjHuXUK/23z3tG/z1sH8d85ipZETn7rp?=
 =?us-ascii?Q?NPNQQYXrrSFYpGnZevzY4j22ZgGndCTx3tByQ3p3iYVTyKckXmO0AJ9s+PtU?=
 =?us-ascii?Q?/p9b39IYD55U+Ni1Oc+7BHs6AkhYXWWAUk8GvomSDgaV0R6VDGLLqcq8PlFW?=
 =?us-ascii?Q?4J4GlgOH9RH+luSi7V5gLSBOkrFCLwdwOBqcVqKWlCqspYFfdyoyeqQNjd+V?=
 =?us-ascii?Q?+3C5+IiWLkRrq6f+MoLMfsVRfNjxhWe0hTG79T2KgW2sWwOpbTmmPKYLYgFH?=
 =?us-ascii?Q?2O2M5mngS5Ft7SjoEMxiG7G7HExPGFBf8U1FNMODDYo3AKB/PE1d7KTzdZnJ?=
 =?us-ascii?Q?YZWTA9kGuUWNWw2OPdz/sLLNO1xOgQlbTsgOx0HEPAolF5YRlRxevDbAnkMU?=
 =?us-ascii?Q?DKpn/rqJT97RAJrGMyTA1YKn4AWmYTjLiDiEsrjNhfSSJt8fPrG3qP9lwp5d?=
 =?us-ascii?Q?K2ZNL6JxkUtXOPY+CnkSkmRF+fhN00awDYavrgtRSj8mhOG4z64gXi8ssCWE?=
 =?us-ascii?Q?ZhE/n4vke8BDHspa9qxe7YRk0XByWxo=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83c10836-48fc-4236-20e3-08df5419da41
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:32.5675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QgbRy/qPkyhX2qrCEvhabMx1icTFz1DjCk+T8vKQc+z8M82U8qjpddRN9uKRHqKOopfePUBbIIrDwaANvgZuhpaIcQtnHFgkhewt0fCQEGw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB2978

From: Brandon Brnich <b-brnich@ti.com>

feed_lock was introduced in decoder performance improvements. This was
used to ensure atomic access to the driver's avail_src_buf list during
fill_ringbuffer, streamoff_output, and buf_queue. While this protected
the drivers available src bufs, the v4l2_m2m_src_bufs were not being
protected at driver level. Three separate threads have access to remove
buffers: start_decode fail path, streamoff_output, and finish_decode.

In streamoff_output(), replace the inst_src_buf_remove() loop with
list_for_each_entry_safe(). inst_src_buf_remove() takes feed_lock
itself, so calling it while streamoff_output() holds feed_lock would
take the same mutex twice and deadlock. Unlink each entry with
list_del_init() directly instead.

In wave5_handle_src_buffer(), feed_lock does not serialize against
v4l2_m2m_buf_queue(), which buf_queue calls after dropping feed_lock and
which adds to the ready queue under rdy_spinlock only. Walking the ready
queue with v4l2_m2m_for_each_src_buf_safe() therefore races with
VIDIOC_QBUF. The loop only ever looks at the head of the queue, so peek
it with v4l2_m2m_next_src_buf(), which takes rdy_spinlock, instead.

Fixes: a176ac5e701f ("media: chips-media: wave5: Improve performance of decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Brandon Brnich <b-brnich@ti.com>
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
---
 .../platform/chips-media/wave5/wave5-vpu-dec.c  | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 86bc36ee17fd..79b4d1e90245 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -180,7 +180,7 @@ static bool wave5_last_src_buffer_consumed(struct v4l2_m2m_ctx *m2m_ctx)
 static void wave5_handle_src_buffer(struct vpu_instance *inst, dma_addr_t rd_ptr)
 {
 	struct v4l2_m2m_ctx *m2m_ctx = inst->v4l2_fh.m2m_ctx;
-	struct v4l2_m2m_buffer *buf, *n;
+	struct vb2_v4l2_buffer *src_buf;
 	size_t consumed_bytes = 0;
 
 	if (rd_ptr >= inst->last_rd_ptr) {
@@ -198,8 +198,8 @@ static void wave5_handle_src_buffer(struct vpu_instance *inst, dma_addr_t rd_ptr
 	dev_dbg(inst->dev->dev, "%s: %zu bytes of bitstream was consumed", __func__,
 		consumed_bytes);
 
-	v4l2_m2m_for_each_src_buf_safe(m2m_ctx, buf, n) {
-		struct vb2_v4l2_buffer *src_buf = &buf->vb;
+	mutex_lock(&inst->feed_lock);
+	while ((src_buf = v4l2_m2m_next_src_buf(m2m_ctx))) {
 		size_t src_size = vb2_get_plane_payload(&src_buf->vb2_buf, 0);
 
 		if (src_size > consumed_bytes)
@@ -224,6 +224,7 @@ static void wave5_handle_src_buffer(struct vpu_instance *inst, dma_addr_t rd_ptr
 			break;
 		}
 	}
+	mutex_unlock(&inst->feed_lock);
 
 	inst->remaining_consumed_bytes = consumed_bytes;
 }
@@ -237,9 +238,11 @@ static int start_decode(struct vpu_instance *inst, u32 *fail_res)
 	if (ret) {
 		struct vb2_v4l2_buffer *src_buf;
 
+		mutex_lock(&inst->feed_lock);
 		src_buf = v4l2_m2m_src_buf_remove(m2m_ctx);
 		if (src_buf)
 			v4l2_m2m_buf_done(src_buf, VB2_BUF_STATE_ERROR);
+		mutex_unlock(&inst->feed_lock);
 		set_instance_state(inst, VPU_INST_STATE_STOP);
 
 		dev_dbg(inst->dev->dev, "%s: pic run failed / finish job", __func__);
@@ -1459,12 +1462,13 @@ static int streamoff_output(struct vb2_queue *q)
 	dma_addr_t new_rd_ptr;
 	struct dec_output_info dec_info;
 	unsigned int i;
-	struct vpu_src_buffer *vpu_buf;
+	struct vpu_src_buffer *vpu_buf, *tmp;
 
 	inst->retry = false;
 	inst->queuing_num = 0;
-	while ((vpu_buf = inst_src_buf_remove(inst)) != NULL)
-		;
+	mutex_lock(&inst->feed_lock);
+	list_for_each_entry_safe(vpu_buf, tmp, &inst->avail_src_bufs, list)
+		list_del_init(&vpu_buf->list);
 
 	for (i = 0; i < v4l2_m2m_num_dst_bufs_ready(m2m_ctx); i++) {
 		ret = wave5_vpu_dec_set_disp_flag(inst, i);
@@ -1479,6 +1483,7 @@ static int streamoff_output(struct vb2_queue *q)
 			__func__, buf->vb2_buf.type, buf->vb2_buf.index);
 		v4l2_m2m_buf_done(buf, VB2_BUF_STATE_ERROR);
 	}
+	mutex_unlock(&inst->feed_lock);
 
 	while (wave5_vpu_dec_get_output_info(inst, &dec_info) == 0) {
 		if (dec_info.index_frame_display >= 0)
-- 
2.43.0


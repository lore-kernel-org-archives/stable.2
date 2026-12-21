Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842818;
	b=qMg1+A/Kei8jqY4MTFuaglnPxppmahdmqSt/G3ju4qLiC4QuO27oaD2XzUtqze4u+C4Q
	 xvktePm83KQw9Cnz+M0MttQTPmoNE/KgdiPBbMqLYJ0LWYP+PoOaq2u/y/sfFbZUWMCjl
	 4KlZU6ImXi8ucMneTNLJX4lLyvrRi0iCca5lz5fuUikfoYL5jnGBFL+tTMw8lr7o2esdD
	 7q/9gBAQ1B/6WHTqaHBIw+56wOF3MF/67tfUk0ybN77LKwmBmA1tN5Xo2gNOlWyxyFOqB
	 wkRTkM+2CvUqe/QrLlN2CtG/XVW2Yb/GUZAIMmEirLdVAv3cVr9YuH3UgxJD+fObLIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842818;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lVxMlOKm+NnxQAFM5Y8YnNVN82OOs4VFkJqe67bCiqk=;
	b=USKU8nVH4rmNU15s/b9GZwp4rtTulke95jaLMAmFzt/Jd5Rd4p27fvzuYmWDzL38u4y/
	 CX5FcTcocL+dqNxJxFlPtCsXet2q5XOae+biNHniNx0ggh9LntGQPJEU5dfzGBRjSuPc2
	 8l3hDH7Aq9WHjXNm4dEoyy0jkYBOa7Wd1ut0w2Wwvp/1I98gd0e+u563aqHMdkonQE8P2
	 z+9zT8+wCG1UTlTiJN6jNxxCVjpO/EvHXf1YDThAMsxZyht2KmjmEJUsXMpBaZzoSrSVu
	 tZhmPcR98CbnQo0GkehOV/ms1ZyiEe+fX6Ze3tCDbG5MLiT8Cl8T/i4NFWgFDDeDmvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hsxn4Ioq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010038.outbound.protection.outlook.com [52.101.46.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C5F606A31A;
	Mon, 21 Dec 2026 08:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hsxn4Ioq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UOzSNQIGODOFQAK3uVNSG516a4aIJ+yxMf4xGH5R5m0S0BhNaQKyIw/cBN14wMwvMzhgyi48CF8e2gQrQRpJeGJ0BJRiH8ze91L0jv/BdIAgocOyH78nngA240hb7kMJhO3/dr+J49WHGbhva7CkJVNpBjn9ttVJJexJXVBHKelknk7tlEgjjPK0nEcP6jefcOicOP2RMH/DCmtTNXAhdnZjrQchs1uhdo+LB+l93eoCdBWcQGL5C8jgNZLd4IOYnaa1XMAJGx6tZK1lUs02NUEEWFa1y2ZlbW1zc7WrstlaxzbPheQPwHgBskbA2Hmi5E6csnK6ebHe1iK7J1wzvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lVxMlOKm+NnxQAFM5Y8YnNVN82OOs4VFkJqe67bCiqk=;
 b=TXzI2GgpUoxz1H3FynnKBTd7BzNdu2pN4SEAlm3BYoMLM5RazyjLaRFWCQXTSfvoZtjCWF1F0h5S9Yf/SK0/7+Po0GZCWGPmKCNxotYsDbSa93IK+yHrb2bBObvWsZKPZNCbQva+PkGhMGhM0AMnRpfGaNEj8SjqQ4uAtFFwXRww1iUnbKZL3wzDw8TTPRs6SGa6RlaKB/QeGJ50C+92SxdxkSpeqCTDtM3E15O/pdmcvY2OYAR3MKYVmERxsHXdH8bobjVneg6njoiUzNxDNZH35efVGKJXwmISffiRLDnXfGn9FPOPw/t/AIJhjQVMBNNr/qLoINRHrqHG4Zem0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lVxMlOKm+NnxQAFM5Y8YnNVN82OOs4VFkJqe67bCiqk=;
 b=Hsxn4IoqGuNldyfGMMtA3GfE0VclU5y+xNsDXcRcv29WrNd9HDw7XHpO9vHVtJR4JsqXQN1cTy7Y8hTwdU+E4Q334s3fU16fiIbd4E+/EOHRh2GH4qx5+1dcsRugqcLDtuIJad6CEtnP08wc4mv1KxebU/4XWdS8u2Fx3YLS5f4=
Received: from PH2PEPF00003859.namprd17.prod.outlook.com (2603:10b6:518:1::7b)
 by IA3PR12MB707400.namprd12.prod.outlook.com (2603:10b6:208:715::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:46:54 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2a01:111:f403:f910::) by PH2PEPF00003859.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:46:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:46:53 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 02:46:51 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v4 3/6] thunderbolt: Do not complete DPRX work while the domain is frozen
Date: Mon, 21 Dec 2026 14:16:26 +0530
Message-ID: <20261221084645.3177287-3-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|IA3PR12MB707400:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e2df6af-3b51-4c28-a5cd-08df5f3ef69e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|5023799004|56012099006|22082099003|18002099003|6133799003|10067099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	npKn1bz4Q3Nbeg8zk1R1GIRU43ogq9jQ1RQj4SPcUIzP4Rx6NTWzFp+obm6pg57Ir1B2u1si4u9sQHhe6iBCR8Z4M/tqd44mzdgBMFhAqHoEnHn1I78pQHU+mHUCQUzLjRBTe7k6crP8gK4yJxolCPRX1JQXif3Lh3e9FJ5ffMetS50ffiUJ0WAJ5cFgoWeGGJ3SorbGx16DEyMKDUVm/noF0L+uE0GiWH4PtxiCivTS6q6jr4afQgTCzt1Et1OlL3bU9yjVnwACEgDSeCY4znVbPy0UNRMskcUim5wbVzzJ1hN06r1jViCd934pV1ey0CRGm2Njwa9EimwIT6B5az6+fCduEUVZP3QedbCnmTv6Fv3DQTDDYI+owrrAKZ4xsih4qzzNguleOPieJbgexPoMb+rQm68QeqAI933SvMPFcRI+y0OpADEj3OwCPfEej6ceQc6+dlPceMgWT4X3fuFlLMzHIX91UodghmjnoNvhTfljvBAAE2RoTPPZBcu0Cee8RT7QSAvp5Dchwa9Q1HmkmkJDRmsVPKJiUU349Ox9+GkXvxc4Afznk2UlCMbeBRqZMwS+nLVUASWuaepo86ZweaE1VV1n/yAbzmlE4GZnHM0UNPV/ZV68KcdFDNCO20MBl7DYPIpcnjAL9eeIK5a9C+Vhf/G0Hw2n3jvT7p35EeR9GN3zRrLKA6Ld39kRe044LYO8IuyQmxS5Cpl2nw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rBI0jUjJI+dDDTVu2EvWF00tgrvSOPB7mzUFv3MmD/uFLmr6O9LLfJZ06hDwVtzOpmdotqORgK3no9/v9aN4an2VA+kbk6Noe/SkmawV1HeBao0ndDi7W9Sbw4MHyhE4cYQhnmPIctOADGDr5RLiX+/Lbl7lQtgUgZjkSOeZ7Tte63CTYgA+3fVNCtS5PrJVVMcTBXywsq8OtSzBB+iSRz+mXEUmrGuCNRfcvV8gkI4Ko2Sl5rlIKftYCFVOZG/gmjkvDdM/1gwgBfAfyBR9r1iBpFGsSzYcSi9enF1degVcapZpcUUph24LTu4qSWRK7Agq1E5uVtZJ9Z+1MaHZXJSCRYzq0TZb77uN+z6Jjb0L9QbgcO1qiSu3f7oTdEjQvgMGsa2ClHv3b3xYL9MuAwVHt2KVPwQuEtGZNfhJadXtMyZio/VbDd5HX2wUVi64
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:46:53.9190
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e2df6af-3b51-4c28-a5cd-08df5f3ef69e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB707400

When the domain is frozen for hibernation tb_domain_freeze_noirq() stops
the control channel until tb_domain_thaw_noirq() starts it again. The
hardware is still accessible but tb_port_read() and tb_port_write()
return -ESHUTDOWN during that time. The DPRX work of a DisplayPort
tunnel is not canceled so it can run in this window.

Commit 2794d3a2040e ("thunderbolt: Reset topology after
suspend-to-disk") put DPRX polling on hold while the control channel is
stopped. However, this only covers the routers we poll, that is USB4 and
Titan Ridge. For the rest the work marks the tunnel active and calls
tb_dp_tunnel_active() right away. With Thunderbolt 2 and Thunderbolt 3
routers before Titan Ridge reading the consumed bandwidth then fails
and we tear down a tunnel that works fine.

Fix this by calling tb_dp_dprx_poll() for all DisplayPort tunnels. For
the routers that are not USB4 or Titan Ridge it reads the DP IN adapter
with tb_dp_read_cap() instead of waiting for DPRX. This returns
-ESHUTDOWN while the control channel is stopped so these tunnels are
put on hold the same way. Other errors are handled the same way as with
USB4 and Titan Ridge. With Thunderbolt 1 routers the tunnel is already
established and there is nothing to read so they are left as is.

tb_dp_read_cap() is moved up for this, no changes to it.

Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
Cc: stable@vger.kernel.org
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/tunnel.c | 99 ++++++++++++++++++++----------------
 1 file changed, 56 insertions(+), 43 deletions(-)

diff --git a/drivers/thunderbolt/tunnel.c b/drivers/thunderbolt/tunnel.c
index 787ff53be5f4f..b76683ff32d1e 100644
--- a/drivers/thunderbolt/tunnel.c
+++ b/drivers/thunderbolt/tunnel.c
@@ -979,6 +979,38 @@ static void tb_dp_post_deactivate(struct tb_tunnel *tunnel)
 	}
 }
 
+/* Read cap from tunnel DP IN */
+static int tb_dp_read_cap(struct tb_tunnel *tunnel, unsigned int cap, u32 *rate,
+			  u32 *lanes)
+{
+	struct tb_port *in = tunnel->src_port;
+	u32 val;
+	int ret;
+
+	switch (cap) {
+	case DP_LOCAL_CAP:
+	case DP_REMOTE_CAP:
+	case DP_COMMON_CAP:
+		break;
+
+	default:
+		tb_tunnel_WARN(tunnel, "invalid capability index %#x\n", cap);
+		return -EINVAL;
+	}
+
+	/*
+	 * Read from the copied remote cap so that we take into account
+	 * if capabilities were reduced during exchange.
+	 */
+	ret = tb_port_read(in, &val, TB_CFG_PORT, in->cap_adap + cap, 1);
+	if (ret)
+		return ret;
+
+	*rate = tb_dp_cap_get_rate(val);
+	*lanes = tb_dp_cap_get_lanes(val);
+	return 0;
+}
+
 static ktime_t dprx_timeout_to_ktime(int timeout_msec)
 {
 	return timeout_msec >= 0 ?
@@ -1015,9 +1047,24 @@ static int tb_dp_wait_dprx(struct tb_tunnel *tunnel, int timeout_msec)
 
 static int tb_dp_dprx_poll(struct tb_tunnel *tunnel)
 {
+	const struct tb_switch *sw = tunnel->src_port->sw;
 	int ret;
 
-	ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
+	if (tb_dp_is_usb4(sw)) {
+		ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
+	} else if (sw->generation >= 2) {
+		u32 rate, lanes;
+
+		/*
+		 * No DPRX done to wait for but this tells us if the
+		 * control channel is stopped.
+		 */
+		ret = tb_dp_read_cap(tunnel, DP_REMOTE_CAP, &rate, &lanes);
+	} else {
+		/* Thunderbolt 1, the tunnel is already established */
+		return 0;
+	}
+
 	switch (ret) {
 	case 0:
 		return 0;
@@ -1044,16 +1091,14 @@ static void tb_dp_dprx_work(struct work_struct *work)
 	 */
 	mutex_lock(&tb->lock);
 	if (!tunnel->dprx_canceled) {
-		int ret = 0;
-
-		if (tb_dp_is_usb4(tunnel->src_port->sw)) {
-			ret = tb_dp_dprx_poll(tunnel);
-			if (ret == -EINPROGRESS) {
-				queue_delayed_work(tb->wq, &tunnel->dprx_work,
-					msecs_to_jiffies(TB_DPRX_POLL_DELAY));
-				mutex_unlock(&tb->lock);
-				return;
-			}
+		int ret;
+
+		ret = tb_dp_dprx_poll(tunnel);
+		if (ret == -EINPROGRESS) {
+			queue_delayed_work(tb->wq, &tunnel->dprx_work,
+					   msecs_to_jiffies(TB_DPRX_POLL_DELAY));
+			mutex_unlock(&tb->lock);
+			return;
 		}
 		if (!ret)
 			tb_tunnel_set_active(tunnel, true);
@@ -1287,38 +1332,6 @@ static int tb_dp_alloc_bandwidth(struct tb_tunnel *tunnel, int *alloc_up,
 	return 0;
 }
 
-/* Read cap from tunnel DP IN */
-static int tb_dp_read_cap(struct tb_tunnel *tunnel, unsigned int cap, u32 *rate,
-			  u32 *lanes)
-{
-	struct tb_port *in = tunnel->src_port;
-	u32 val;
-	int ret;
-
-	switch (cap) {
-	case DP_LOCAL_CAP:
-	case DP_REMOTE_CAP:
-	case DP_COMMON_CAP:
-		break;
-
-	default:
-		tb_tunnel_WARN(tunnel, "invalid capability index %#x\n", cap);
-		return -EINVAL;
-	}
-
-	/*
-	 * Read from the copied remote cap so that we take into account
-	 * if capabilities were reduced during exchange.
-	 */
-	ret = tb_port_read(in, &val, TB_CFG_PORT, in->cap_adap + cap, 1);
-	if (ret)
-		return ret;
-
-	*rate = tb_dp_cap_get_rate(val);
-	*lanes = tb_dp_cap_get_lanes(val);
-	return 0;
-}
-
 static int tb_dp_maximum_bandwidth(struct tb_tunnel *tunnel, int *max_up,
 				   int *max_down)
 {
-- 
2.34.1


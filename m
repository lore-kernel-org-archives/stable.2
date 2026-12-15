Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331092;
	b=sIqEBhAx92eBehNb4q/QVmFcmjr8Cv0Dw++f4p03fZPErRurpmP7J0aL0J1xPGhuUz1b
	 L+HH2xqzeBTc3tQK7dZ5tfy+/yfigwjgmOziqa5x8VqUXuMHX4v3HTaCcovWLDBL14TOH
	 9BP/QJFEoVmY8cky/Ha5LoW+zxrv/5oOL5dDblJ3U6KZ4EyfsPDUckOaW7ho5H202KajD
	 TSpwkUXObzOisx4ALPApQWe/ySICI2rIlZbUeaVKFvKgcsTiM3gA7MIx4oIB3JbHkpNEK
	 FYV8hXEOcBVH9agPuosUr73Rpi1Mp6+GtSliOsef3OZ+BebT6n1pYYIZegtraFIG0Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331092;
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
	bh=t9J9PPGEwh8JD123Bdiots4phhHLD6j+A8KGLk5lixQ=;
	b=r3z/dQ+s2/fU3iiNgZbvK86kZoi652N3TgDMm08UjwJyCOLA39r7aaxq6YacOK6Vc7Uk
	 YeQeEHV0czHNRsZf0/O8CIAG53BVWff4ZQM2RO5cEKMvBumpeDcj4gvwZPYiPJUjEgnDq
	 z/skykUzLD9FpFjgHJRVsrWdiz+PesO21vwYmTdhP6b8kSE/QexgpUVdU9wRpvlUfmUjt
	 U+P4TrUl/ZkrkoE2e7Ok6gEMg6iFXfm4zlx4FCih0Fmz23LsGvKj9r0S+ayIqU3PEK1n0
	 ZhixlX5jQdO/W848Mwk/7yNMJAbEznepgbLTVdbh3tHOiwt9aQ72pkESsR7R1FsP3ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uVXJ8543;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.25
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013025.outbound.protection.outlook.com [40.93.196.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F33606A31D;
	Tue, 15 Dec 2026 10:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uVXJ8543
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=odRcns5J37PGkO87Qj5mo/Ko2oyPzM0OxCQ1NyCUy4e5StRUHDPP1Xd+5GVg1+D/A1c78xeK2PkTpXjvV3x+yDtx0lACMGm5SK7uspSPzfCYQVjGo0uJxbjckekGR8/P2KMN7NOWfxEP6Hm6jkgQcXNt47UdDf7W4bxgutmSkTl8FYlSY6Qrw3R+2koecbeZCrBWvI2LY4FTTRU1cLeFjCRYGOde/qs3E/npwSHJrX1kw8/naQxxTBFFkJfGMzNMfkpuSMDFiSPainRxmrbbh741U1nU7ZgGqinBXyfOjmsPSFLMQeI1uVoWRKrV1HTlCfND2Gp/e22ZI73iTS16TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t9J9PPGEwh8JD123Bdiots4phhHLD6j+A8KGLk5lixQ=;
 b=gdWUlgp9t4toxe0uE1SuJq9YzBgTLYte5M9a0gL5QTRDK1BQLHwgsPEKhh1HL5riscqCvPKxusBuHrWHfoz0+OOqFGHOSuZTy8HEz3pFyP8KwrxC9JisgDFaItxd9RlIWeuNWQExjyBDQIKLbCWy7PZuWP2aGVjYTb6dNjoyD+aWodsEAaCh4kKufyYtrPNtGtAgiO7MQI0b5f/Y8j4M1QkM5Ex7UrAgCRgvBvPunNMjwE6E2WLJ0eu4jbSlPe0LFoWy6BkCBeQ7tOVe+Kjw1XE2+375DVhTYmlMslZ3dNKB67MqjH2kl3VXCq70VYUCNG/V/tD+Dv8pn76PRk0FWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t9J9PPGEwh8JD123Bdiots4phhHLD6j+A8KGLk5lixQ=;
 b=uVXJ85430G03LsoTrkLZQb5G4sWnVw3PqblHZVGcJWNbf7PdiJ7nV003XhrIGHDEdlD9iZ1bw5aGO1YtzRLvfyiWh4CdJqrOUnvPqHI4lf31G00v5IMBNSaBjk7/8qnc5euXtm6HvtMxuTsQma7Cj/LoA1ZM/U8rN6lWWg+WvW0=
Received: from MW4PR03CA0001.namprd03.prod.outlook.com (2603:10b6:303:8f::6)
 by DS0PR12MB7826.namprd12.prod.outlook.com (2603:10b6:8:148::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 10:38:08 +0000
Received: from BY1PEPF00026957.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::1a) by MW4PR03CA0001.outlook.office365.com
 (2603:10b6:303:8f::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 10:38:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF00026957.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:38:07 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:38:04 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v3 3/5] thunderbolt: Do not complete DPRX work while the domain is frozen
Date: Tue, 15 Dec 2026 16:07:26 +0530
Message-ID: <20261215103728.2585571-4-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026957:EE_|DS0PR12MB7826:EE_
X-MS-Office365-Filtering-Correlation-Id: e55fd1db-7a21-4bdf-1686-08df5a978210
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|56012099006|11063799006|5023799004|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ji2TCLEcYWGX5Z6T6NISvqZZoZps6FEMmVZ0NFNeS9SXiQ/5ClJJRX5Pe9UoJU+7Cbql2uHWIwUUnw3zYZetmBv1xszil4uXwbI8ptnCiuPlyeyfmdIEquCN19U1eZqz+hH2XdNEg0WMwfkrHGtBPFL6T2ZwciFceII0kdEpWBR7AEgHma77etBnCIXt1H038j2hpKTV7L1TBVnc9al5fYxKRZVyVpxuWJRIp1xW7hFnmgv97rvr9A+B4rJ1eLWganvV624NK64J+ARzg08bEvlNPwc/ycQNzZih/H6IxnqjhySAd4zZF7Flz8DpaTRG6ggpXfuhz+6k5GI4nb6z/EqxmIrGpxDqvx0ljyLdbey5352jjCXXMS4CT7asK7rdJyH2rzqt7IixwJAqEmDicxwKX5bbXog/P/PtElZ5ZKWW/cGJfn5qGt5d8CAMYzsuu15mKUsCDJtDbJLJlXmKWhvBjzaGyK+4C4On92fLAFBfJWRwJlQY4/jY9Ly0mlJEUJuZp5qZ7dp2NtfLGz5oAlB+TKmBJsy9YjlkqNXV7NpfGgXBmAvTz5QXSnFRR7k2wLVZfGJN+cLofrPcuPlQeeLrtCzGRh6TAigTeDe97pt5J67+Qj35W7xaQV6EIXeRbWdSlD+fhqXpGfu3SqvutoraOvuZr8FeD4NhVj/qeJIOGtLn/eZJOSr4noZd9uSvHwoXm8EJAMM+SyohxR4img==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(56012099006)(11063799006)(5023799004)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tuBl+Do+XK1pXT8rdk1QXvrB5AC1k3BLv66OH88hDFrhrIvEy516RxgklTJRq0NuwsIZHI9mVOLnCGT6u68m8eNJvxn3SkD8Bh6T3B7A00uhO5jNfaDo0xSlohufxrpNDb8w/ACbAPEkbzYQn9NSFAkyGvXLOtlaEYsRTwdkG21kp76919xqPCjoBMej+2sWRR/3ZMzTN3bKzlz1mPlxW8fmOxrX5YOrQX2MjuWsLANk3W5aJEy0X/LvMxD9qGZWds2qYmxE4/qg+J5TqVd20RKDq9GnFd7ClnW/FjVztnc78ZjpjODGjg2G6a2AbaPQ8Eqi41Gqr2BzwXq687X0z+a9UuE8R7uOX7Jz8L3CMhYgU3Oej3eQgL/T7NzLCGr+OXo5G08VHNNgotMnhR+tmu41D9SuLyfQ/uhJ2iwsu6/8nHPHfohk/qtx1wH/2cXG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:38:07.7508
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e55fd1db-7a21-4bdf-1686-08df5a978210
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026957.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7826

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
put on hold the same way. If the read fails for any other reason
nothing changes, the tunnel is marked active and tb_dp_tunnel_active()
deals with the failure as before. With Thunderbolt 1 routers the tunnel
is already established and there is nothing to read so they are left as
is.

tb_dp_read_cap() is moved up for this, no changes to it.

Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
Cc: stable@vger.kernel.org
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
---
 drivers/thunderbolt/tunnel.c | 101 ++++++++++++++++++++---------------
 1 file changed, 58 insertions(+), 43 deletions(-)

diff --git a/drivers/thunderbolt/tunnel.c b/drivers/thunderbolt/tunnel.c
index 787ff53be5f4..8f60c349cea7 100644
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
@@ -1015,9 +1047,26 @@ static int tb_dp_wait_dprx(struct tb_tunnel *tunnel, int timeout_msec)
 
 static int tb_dp_dprx_poll(struct tb_tunnel *tunnel)
 {
+	const struct tb_switch *sw = tunnel->src_port->sw;
+	u32 rate, lanes;
 	int ret;
 
-	ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
+	if (tb_dp_is_usb4(sw)) {
+		ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
+	} else if (sw->generation >= 2) {
+		/*
+		 * No DPRX done to wait for but this tells us if the
+		 * control channel is stopped. Any other failure is left
+		 * to tb_dp_tunnel_active() as before.
+		 */
+		ret = tb_dp_read_cap(tunnel, DP_REMOTE_CAP, &rate, &lanes);
+		if (ret != -ESHUTDOWN)
+			return 0;
+	} else {
+		/* Thunderbolt 1, the tunnel is already established */
+		return 0;
+	}
+
 	switch (ret) {
 	case 0:
 		return 0;
@@ -1044,16 +1093,14 @@ static void tb_dp_dprx_work(struct work_struct *work)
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
@@ -1287,38 +1334,6 @@ static int tb_dp_alloc_bandwidth(struct tb_tunnel *tunnel, int *alloc_up,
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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798697062;
	b=TnL/p9usbwFKRCsZSCtOqnnYBywEFkDIsTTUkFPCJA8yZc8zdbXIoK30XPdkUQFuLVcX
	 Rq2DLnvnFxhVYE1B39TmWEY4RcCGfDIrJRCLiT2ePmOtYq0tCc+qWN+krcExSfrQ2zGC3
	 LZ8jFZyMgkz2cfTC3bOeDBHaFfXGA+y7zIkvsfdNtSWEPldBQdqz74boeVbv7GWSnbnAc
	 0rgDGLdFG5QP4Lih6TJ7DpLVf9oaZ9wN/6PtCe6cHY31xl9SpiMrFj4nVeBAdMYGmbLT0
	 v4AVNGEouug5hSddESpZunH3lsbX5RfHNUk0Vh4Axr4/lM9OCTVTbJXOtYflxH3zHxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697062;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=hx8ik1ZcdFxTJ+U2O+9o5MU1UaJ3rGLaWAX9ALsiol0=;
	b=saOSwpCxkKLTEC1Xi38uaoCFutQ/fD9ZqyVPUQ1/sxjItH6kdXco8nTHFBDbOxLMO+H/
	 4mo9hPLDnduzFriusTZxnvWC2Iuh32jjWGNnYTNyBO93Ksyh2nvL+KnvXG3e22qV/0DDG
	 HlC39/vU5VhYeoRTW9onVb0XOLE1OUZk+BeA0joJjp77Sz0oH8qlrPjr8MA2aID6fcztm
	 wmeidQtJOynSGJl93LPfRXEAwvHwdQzsMprquvTdei4HkQrPijFreATpoUq1PMhr5Qw5X
	 eIe2XBVwGEF7oPcaJpwSzr7fO1G4SGI8uhFRD3A+dcf54NngdlkGHHsAfwY4QLBI/fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="byU6J/VA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.59
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013059.outbound.protection.outlook.com [40.107.201.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E27D606A31F;
	Thu, 31 Dec 2026 06:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E27D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=byU6J/VA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wl1sA3/O6RQpitwxBnVAWO/6t/4pRiqBjE5BdFx8DE7uc21jrpadACg2B9nQ21VTx3aGowYQjjOhzXQFkXOMIUYvjtZfjddIKCLiNQta8ZA2R5NFCmOaw7uudrXQvXaWtISeahrQSv0fPzApexbH04zfhFgMCjI2ZcjRdVE01KmMgad5IPmNn5jyglOmFHy3l+7pJuaLE/DZdJ/KUpISUWLxKRadW7yOSuIVEJUqiOCdEkhhOOoS+zeu8k8fJf9ATSx8tBWymouyDVzJkOUmiqFJ/mSPd5nUIFJqDjvL3s6BTusrKd8uvG9kkvIldcLPT3lzIlE7cnFrQjbjmsZF/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hx8ik1ZcdFxTJ+U2O+9o5MU1UaJ3rGLaWAX9ALsiol0=;
 b=HhTOqURp/vdVwEGi73ntLF9Zf8slq1KmkHte3e8Dd83yTv2wnxMPuqNxgLuS3IrhvS7pQf42aOalJ22iuiwP0D9rn7BjYE6Do6mmalJ6RWHVMZWVkn1/s9hkVOa9BFm5xlDTf72jlhWj16HWGi34tAwemnlPHntPvnfp6PYfkCaLEA8sFla9e9iSfOJi5C3o5Q2vtQnUc7FFlUJPcE3WAky/Y76GFVsd2TYXXTgoWlUYMQ4W4zbksRots8y+gRnz17uzpkv3yyL0H9LlfCAYlEeGstUvBwzPa/gC/SRdGC3+AuxMu/ZANv3Bo18A1Psfzfrqe0IzLWnhZyVCYd8WSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hx8ik1ZcdFxTJ+U2O+9o5MU1UaJ3rGLaWAX9ALsiol0=;
 b=byU6J/VA6NxpGypOW+QzdkIcuecC2f2zwIhuK9JdoNQmNPTNQqxzOWWO/Kn33CG6mXHcsbJObWCIpIs7mD+EisOID1IVipR9KwaxkTAHg/X6/aBrcvlXYAw4GPnjfTPo39za29vAgT7n9xNkUWqQX0a/Yf6dY3tiYj5FO/NoBQc=
Received: from CYXPR03CA0030.namprd03.prod.outlook.com (2603:10b6:930:d2::16)
 by LV2PR12MB5822.namprd12.prod.outlook.com (2603:10b6:408:179::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 31 Dec
 2026 06:04:18 +0000
Received: from CY5PEPF00000E74.namprd02.prod.outlook.com
 (2603:10b6:930:d2:cafe::58) by CYXPR03CA0030.outlook.office365.com
 (2603:10b6:930:d2::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 06:04:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY5PEPF00000E74.mail.protection.outlook.com (10.167.247.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 06:04:17 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 00:04:14 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 22:04:10 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 31 Dec 2026 00:04:08 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Subject: [PATCH v2 0/2] i3c: dw: handle responses that do not belong to the
 current transfer
Date: Thu, 31 Dec 2026 11:34:03 +0530
Message-ID: <20261231-msft_tid_crash-v2-0-4c8d21d81b7d@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFPwNWsC/13MQQ7CIBCF4as0sxYDo5LGlfdommYEKrOgNUCIp
 uHuYuPK5f+S922QXGSX4NptEF3hxOvSAg8dGE/Lwwm2rQElaoVKi5DmPGW2k4mUvLjo3vbufDf
 SaGinZ3Qzv3ZwGFt7TnmN790v6rv+KFT/VFFCClKkkSSdDNobBXs0a4Cx1voBulJXo6oAAAA=
X-Change-ID: 20261216-msft_tid_crash-568d8e4bc0c6
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>,
	<meaganlloyd@linux.microsoft.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E74:EE_|LV2PR12MB5822:EE_
X-MS-Office365-Filtering-Correlation-Id: 86d35e3b-bdde-4224-9201-08df6703e7b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|261223233116899003|82310400026|23010399003|18002099003|261026121527099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261009223327099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	SnaiPQBSBEe39yOn6225d5ykdabz4yKTkB/m18ZUq+T0PiEfb5u4gHfh9pnq/eMxym0DmzHchFdtrLOnUhPD4jqddnUbjCCghYn7JpNVkDitWrpYJRgl0F35QjbFtYAx6h0J6+05pnCfPe+NscmNCIhiau9D0fdD1peRxqyvb6mateyhi1iLUutr4HiebKusOh+wAiV+U+LTrraHP+d2OPMWjmjMKLCoMb3A0M0i/h8poNtLDyCPbKrAGdxdfLsyFglScB0Pp6B5mJkN10pO+ls+7itE8iVgB6vxL4eBDsiAdpoehk4/mxHl6OQ6Nup8blQG0yDpN2KawHjtnnX1MK3V6TyUbasiQUGOYd8ubxE6VkeLGl34hQbmca5RZ5ISusjg1Zkwvf+6q4F03KU+u7HVIcRS4MgAq/l/s8IkxFDNYeEXSG0StuTS5moCJezOnseBieq1Xn94E1KsIfhO22ht269Cf5x7YK5bN5M0C6IBssvY2CWRAvuMaw6towWcx65Zv2uAowSJ048Umn8YTBAjHEYJaxQ15SMn4MhvFjVuWGq5DvBpjBTRL95QquyVtakxO7794UHdJkQ0q8sifL1C9ruy//LzXfXa1CO+SaBzv4whM2brE03qns9NAmSrZ9iQhR2Ry/FfgJGsWzOVmA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(261223233116899003)(82310400026)(23010399003)(18002099003)(261026121527099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223327099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6S26ligtEP9+FUMfafQTrMdzIKeCMwOgQJnq2c+HrdXmJe62NIyTsnacJkXgRIKhzs5+kyDZOkJg7m3PbbxsTTjk5xQbKMSuIGCVgNlRKndFZcTmms0fG3i0zUAVWEQ8BxYxv3vidrxJs2/aih21pAMGiMjo29FB6SZcLYBVgqVC1pnxYnHyhLMM9msM9MvdLy9Ffr0p1ew0jPUmongsA8yaHXXU/ExXEDecx+x6zrYHGQutU7QpdHnbP8sukNrn1FbPzU90A0xo8WxaMfnH9Rq02T23k9TcCuWgNCL3RhVcn2WA2LS5iyHcp7v9TZc4NtSBnmTn87w9dZeMIKEc6wmKHAotm918c9lk4KfGJq1SHXmGtmUYoyFtwK/mzAv3MMO/5nb9XonkecyRlPBA3/TM4eNFQTiXG5nZK62iJbZqHS5EM7cX7Igu6lVsmcLz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:04:17.9152
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86d35e3b-bdde-4224-9201-08df6703e7b3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E74.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5822

The DesignWare I3C master driver uses the TID of each response to find
the command it belongs to. A transfer abandoned by the timeout path can
leave a response behind, and the driver then handles that response as
part of a later transfer. On an affected system this caused an
out-of-bounds access in the interrupt handler.

Maoyi Xie's recent fixes reject responses with an out-of-range TID or
length. This series builds on commit c117307d6000 ("i3c: dw: check the
response TID against the command count") [1] and commit 054cf01295ea
("i3c: dw: check the response data length against the receive buffer") [2].

Patch 1 stops processing the response batch when a response has an
out-of-range TID. The existing error path resets the RX FIFO and
response queue before the next transfer starts.

Patch 2 handles responses left by an abandoned transfer. It discards
responses already queued when a transfer starts, and responses that
arrive while no transfer is running. Without the second part, the
response-ready interrupt stays asserted and the handler runs in a loop.
It also resumes the controller after the queue reset on the timeout
path, as the interrupt error path already does.

[1]
https://lore.kernel.org/all/20261124081839.3890375-1-maoyixie.tju@gmail.com/

[2]
https://lore.kernel.org/all/20261124081839.3890375-2-maoyixie.tju@gmail.com/

To: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Cc: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: meaganlloyd@linux.microsoft.com
Cc: git@amd.com

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Changes in v2:
- Patch 1: Stop processing the response batch on an out-of-range TID
  and let the existing error path reset the RX FIFO and response queue.
- Patch 2: Reset the RX FIFO and response queue to discard stale
  responses and their payloads without relying on the reported length.
- Patch 2: Read INTR_STATUS under xferqueue.lock to serialize the IRQ
  status read with stale-response cleanup and transfer submission.
- Patch 2: Log stale responses against the platform device that owns
  the IRQ so the warning is safe during I3C bus device teardown.
- Patch 2: Wait for controller idle before submitting new commands
  after an active transfer times out. Keep normal IRQ error recovery
  outside this wait.
- Link to v1: https://lore.kernel.org/r/20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com

---
Shubham Patil (2):
      i3c: dw: abort transfers on out-of-range response TIDs
      i3c: dw: discard stale responses left by an abandoned transfer

 drivers/i3c/master/dw-i3c-master.c | 64 +++++++++++++++++++++++++++++++++-----
 drivers/i3c/master/dw-i3c-master.h |  1 +
 2 files changed, 57 insertions(+), 8 deletions(-)
---
base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
change-id: 20261216-msft_tid_crash-568d8e4bc0c6

Best regards,
-- 
Shubham Patil <shubhamsanjay.patil@amd.com>


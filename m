Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796425780;
	b=YBii4LuxplcslpmmmDxRDdrVufAxnH4sV/jmwLQ2yuJBn/Do28NmPxw22nRI8+usw172
	 SluXnnCpFZNnq9y++npykK4yZ7MwuLoO/dnVlj39Fkwv8YE2sD9U8sInigWTuxdFzFRU0
	 dys8dDrIo4yrzCLUXz+a8NgkWknhkv6DpxI+IAKFJjNGwgoquzLBfs/TEGdR2gKvRH5fs
	 lDnTDI+1iMMbTqLEwOve9vEE73P9xMorS5JZ68CJ6FtX3cLEH1frDNGwmIxaAh4U4CmXK
	 yJ9RWlA5JmtuJwcU01Y64drSez/clJCe8iOwGiaeFI0+GIaiAGYjeYeI5ZV+X02KN/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425780;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SmdqjvojWPVIwvZhIBy3Ss+kNIecxpG2hqdkDJh21S0=;
	b=HzzjHzjnhFtW4WisAxLYHRZRMNsfSrXd77Y1isSIp0ocMEBo49D1M8plwHxxXcjhxlP9
	 pq2NqYYqXdcbKfAieISC1i9D32pDdFzZT6qqQhsWfUPKbTN5P0ko9BZWQKfIh9pnOThcP
	 mrWJUWC3s3VEXyNoPWSyk0bjm6XIPiiTz08jf+chNIenYAEpBFHIUzu3m66qQiOgOGdyB
	 kpydS3yobE9U2cPqwtC1LwENlQfVuKzUyl8va3hVMbCGQUPTNoOUeu4Imbm94Dx/2YqkH
	 md1K30xv60t6JTPmN9FGJb31U0Xkjq+hl9fG9dEF+vEg/w9CoI3tNhwi+J6lfKX8yCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gG0aHmn0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011036.outbound.protection.outlook.com [40.93.194.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F230E606A322;
	Fri,  4 Dec 2026 23:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F230E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gG0aHmn0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GGbftK1s5R8E+HF935l0X/m6cnnOE+ieApjCwqSIxNdRrF2pvKzyTnj28w940uESNazZzn83txu5aBmuNEhwQ5Ij/KHJzX5MgeH3WMkbYb6jJLwFhMaiz2knI9CDJDCjJJZ1L69G7UW/Eb8yhjxaNruj4pn87O4FzWXS5iPfzkcCOPh43lddhert3roQUW3chT3EyxHgmNEKVz+XqRGRlYS0mASHV5swM2U5sTUaalQpTihz0X+MxzV6Ovi+uXWiZhZ+EzFE0VyaHCRm47apeFfeZILO24Wif6sJ/uu0P+/XfaE0MUfYc+/2fPY5KZv0/t/oJYSzZaLGZ7fIzJOMdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SmdqjvojWPVIwvZhIBy3Ss+kNIecxpG2hqdkDJh21S0=;
 b=MdJxtlRODKJegdJCxwguAT1aetZ3B3Djl3smvb9ff/NZwPNACgSEvNUiXULePTL2feMMHMgchFx6DW/CelZS4+aXRLJa76lz7M+5biGEi7SLUCICwT2LLAuIpG+Suou8goNaivhfrNO9747rqO6faz5qm66aEz647O0NH4qApkLHpHK72S9foDxgsDX3xuDzpJV+UUdltzh6N7EzFGWa5STsv2Nx8fR8bla3xfd2DJ6PnyKPklbQObNqYBhiV8gn3AgbOyy5dxzmqo0ykN0CFy6eDaSqLqk9o0T650cI/BR8LaGuvhHpCq0hZc61HTlc8/UhyB6f2Z+wZA3YelyR+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=163.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SmdqjvojWPVIwvZhIBy3Ss+kNIecxpG2hqdkDJh21S0=;
 b=gG0aHmn0Vt/+5sEfq3/jYN6C/YAAMzHZYkNLkR9PUEaTNxn4HcnA0CPDGFRtRYXDRZnEXmx2rR9mAUSf1yIghFz2li4BF9yT+Sfi7VcqWYJiUCnFFZOqmmOTBq1IkiVFRa10HZwi5X1Pr1ScZ7Ya1Xq61WtoDUsnzENTZI3gf2+VWgJj6KQITRhlmFgI2NeEqGQ6JgFl4Za5c6WSX/NkHq5VTfilO4yL5ijgqpXJxIBk/+5sMg4HEYyRhl5dtS8Gh7sJ/EZpcn5faF/QHF31VKjAz8xWcU5Jld+ux+VB7yGltTQY/JP/IZathlk+SalxJ+n3TPSX48o+4ULhC/TnJg==
Received: from MW4PR04CA0257.namprd04.prod.outlook.com (2603:10b6:303:88::22)
 by MW3PR12MB4491.namprd12.prod.outlook.com (2603:10b6:303:5c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 23:09:36 +0000
Received: from MW1PEPF0001888F.namprd03.prod.outlook.com
 (2603:10b6:303:88:cafe::5c) by MW4PR04CA0257.outlook.office365.com
 (2603:10b6:303:88::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 23:09:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 MW1PEPF0001888F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 23:09:36 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 15:09:13 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 15:09:12 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 15:09:11 -0800
From: David Thompson <davthompson@nvidia.com>
To: <zihengw03@163.com>
CC: <andi.shyti@kernel.org>, <asmaa@nvidia.com>, <kblaiech@nvidia.com>,
	<linux-i2c@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, <cbabroski@nvidia.com>, David Thompson
	<davthompson@nvidia.com>
Subject: Re: [PATCH] i2c: mlxbf: return error code from mlxbf_i2c_reg_slave()
Date: Fri, 4 Dec 2026 18:09:08 -0500
Message-ID: <20261204230908.27695-1-davthompson@nvidia.com>
X-Mailer: git-send-email 2.30.1
In-Reply-To: <20261202110348.1641432-1-zihengw03@163.com>
References: <20261202110348.1641432-1-zihengw03@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888F:EE_|MW3PR12MB4491:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a87dbf3-16f2-4bbd-2f3b-08df525baa72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	BbNz843GkA19h5IKF6fkSL0I9eMz2DkG6zXGU7yDuecvxSPpNVtF5H46Uj64tTLrSEbCnBxaYDN+3R5M1x1+48IQUZQaMV24urOb3rnCjIwzrOTLpEjGCC8ZMSXPXh059Xyx+x5u3atw5em4+zKA3iP096DSIf6/v5SJozcbOmJa8PrC2/rXQl0Th5dsYd9rsHgMPp4hko6EfsLANGxg/+46I3cgVJx61FbAD56AQKtcG/NfqHzFSEoowJ8fD/htIjNvUOzahqKYtREjQnS16FmHKrJdifjf/gtzLSA95c0UWtbgN/eMNZy41DlHgIFYsnN+R/RKj4Rz+g9PBDL56fikjER18mbcoEIOu5gzjDmhQqe56QRMj+6Qvzp8ShZxFw4MgQG0p9Bw0RucaXT+FBXfku2qWVuge4lwIgNDd22Fnd75OREWue4GIKfRf7aPyK7Pg9TWj16KTISJt7ibeCuvqIDREeZrotGkE1s7GP0OWqdceNL3AXUlpJRwDw/14UiNj5sra1DIVuf9cR3IMfi4aX8mjYbmwZnzKZdYp5JY2WyiyFT+D3mVYk5+tUqv+uR75qtl6T8Pbc2rVf3WKINdeJeldTDjbZTzzoaC2A9rx+NKRsLlrK95T9MebtGD4CwGErMhB9ab6b27uA0vfJh6GSUJ+MXkKx68cP4P8AH2ib3T1RW0Shzb2ZfcAWlHGFeyZrihqYY4LeyrHPS3uA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nu/mWtlYJ/h41UnUPyu34N5cOtblc3VAa4X7yoJmpLrA/PdwnSh5exbd/cYQGmiQu/tD3Ykce5ZM46oECFKlvi8Ueg+JRpg9oQnJxShT50Agk3u/qmGBQ9LC31nXva5uaD27LQ8di3ycSbKAFsDv/PWFJlP5sVBBqq6dHLi/zPp8v0Mg33OrZc8aMBXtkfpokXdAjR1nb5lhtTVNjQNARDJv8/eMGJnuI17nZxht4If5usCa9BoApVm91eaY3NoMEWvqVvLm91kxyELyge/+nIj9S2m2uWStjFlgO/XYZVy5TX1fBKsUvEqntBalhQSmNZK6rh6LSbPKzZT8iGRSkHt16/Oes7Wz4xH2aFwBxEPGe0ZNig/kAe2tcl1ZhT97Uqe9JxpicOc4lWwHPxonxdMh00s3r0na6fkbV1yGbOWBoK4/oJQGXlU0KbdsRjPb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 23:09:36.4042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a87dbf3-16f2-4bbd-2f3b-08df525baa72
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4491

Thanks for the patch. Looks good to me.=0D
=0D
Reviewed-by: David Thompson <davthompson@nvidia.com>=0D

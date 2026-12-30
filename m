Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798672478;
	b=q822YmhdcQTleJQm7CsvTDa76KoiJeciiuo5F+hR9FDbuQiIfj6HIbRrrfLjkskwkbsY
	 1t5pQ3bvg9JdD3hVMdaQXKW85RpIttj3VpXLllGFF7nid0S/R9RnPye1uH4Bu3eeJf/T0
	 7uC8oiaQty8m4TSUZw3jfmzXb5c9it4DayaghS5ODWdZ6UlTAb+RxUNX46pXSnZRPw9NA
	 ldZYANdG5Oc17UAQkma0YSX+s/eRs9DjmBSADy5IQvwc+z500EBECLDfB+lNwxBdQNset
	 WUBg/3nKrIqs1Ho3mRh2sR4BDgvsKfinVmto1loLO5G0SH0TQtMwv9LxqUDdH47wdhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672478;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=6xyycY3XxQ4b/dmdNIokMlckelbUMVXP87B1WSxkqso=;
	b=VgIS2vdvtXVbMZlHiSfSv+gZRoGuz2MWJGER0Rm0Ac4AhkvQ72fq4R/mW9jdFlMOyW83
	 YNccvxnqdPiVdYBbdrapHI1TwWyH+YHREqqBRktui1FoO+kKASfnakdI/cRwgp/RCVL/t
	 TXHFwOf+CB6SXb+VjdFsODARcH1P0aW0iqrIjGZgmgQGAZ4se7tAflS2lg7pfMW1dBUbK
	 QLrDPmDffSrZCQvIamldUSew6mkOif9uYbLz0FyjGV/06Sz8rHyFnjEXa0K4MU+EZnQwl
	 8fPSuVUbMlLHKW3yXGnSjvMWsMkP+2q0usKnCHpcxSzvmtdrZbzVToMAblvlgBeGaIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="odDFWN/K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.70
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013070.outbound.protection.outlook.com [40.107.201.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8B2606A31F;
	Wed, 30 Dec 2026 23:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=odDFWN/K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TXuZ+KvGVSRYDYskAX/u3Nq8uSPqx5Wuf7O90TEKlaBGrDFTWLEcUfaUCQxeuLUYmdXWofbhwWXu6B9aIZs/yeq8jUKHfJsuYaNn0jHy/zEU1+fC4VbHF21M9YFoIFpao0cIo5EndC248gEmfiRsz7+KQJIrcH7WvuDfC6XN+Hi2yqBuF2U798RZEpZS8S1Q9CXbK/sTE2tmXGZT56cQni8OdwJgTqa/NRJ/H4jy1sbP2hznnM5eLfQ6iPUudEGeW7Gohem0eNeXGdjqoT4IIFhI1U9P6Py19VUSRAvI9N4B/m1pxqZ3OYyYt6SB6PS4Sb79VUo589DE28mEUt0ewA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xyycY3XxQ4b/dmdNIokMlckelbUMVXP87B1WSxkqso=;
 b=sxeP1dwJKAhLLYqwQz/D88SAHpl+weRXaTpp0N6s3VTIDe4EK4tYK3v3/rKwxpv4Q8PP+gE7SDbcuFPHFb40oZiIOFHcLYIbKMJw8JXO2tzGnaC0NyVJYqmnF6wLwaMl7UXXNewumSf4ObLZDsJuiX758gB1VK4Pu3kkRSdTqAYmnozCs4LBnIOOFsaacwHzl/iJDzRFvSDhccMHcoEMkN6nP5apTIM6RoXx/DodnHphZS9qszGINf0eR0rsIkStmP3UEVCogjsM2r0tPCT8rDSqsMP7plakcorXIj3UU1QSVzG/sBLLHvYhnEL5OBsyK6kgOV9p591WYj6VKQGzIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=eltavine.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6xyycY3XxQ4b/dmdNIokMlckelbUMVXP87B1WSxkqso=;
 b=odDFWN/Kke9jXGwmSA3Zw8HIzvxH5F1O47Yb8eCwStjen2C8c2a8j/5RNkyI6aGjwAtcmyClrFo+V8i7ufd2nE7bjHI8BGfdml7gKD7TGfUxZvJ+gP7yi1elUWeQVRpb2kV+BDVmEeCvmliC+fHkWHMlk3fT//d7Mw57/jJYbud5qiMWU4neMftQZkk8ZGkzzNTlXj/uw+MRItmHZIdKWAEWjYNzwNf83xE9++N20WkeCRnKnvg61ys9XX+Aj+pSLFC2y2j3V3NSg4wKfaXCcZd6BZqRH3Fj8c7aKA7KuSNW7u53YlmG6CzZgcOl+JXxrdrpt6yZ//FgIkmF5fM8Pg==
Received: from BN0PR04CA0052.namprd04.prod.outlook.com (2603:10b6:408:e8::27)
 by LY0PR12MB888806.namprd12.prod.outlook.com (2603:10b6:404:234::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Wed, 30 Dec
 2026 23:14:33 +0000
Received: from BN2PEPF0000A994.namprd04.prod.outlook.com
 (2603:10b6:408:e8:cafe::15) by BN0PR04CA0052.outlook.office365.com
 (2603:10b6:408:e8::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 23:14:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN2PEPF0000A994.mail.protection.outlook.com (10.167.248.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 23:14:33 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 15:14:20 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 15:14:19 -0800
Received: from nvidia.com (10.127.8.11) by mail.nvidia.com (10.126.190.181)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 30 Dec 2026 15:14:18 -0800
Date: Wed, 30 Dec 2026 15:14:16 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: eltavine <me@eltavine.com>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, "Joerg
 Roedel" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Lu Baolu <baolu.lu@linux.intel.com>,
	<iommu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] iommufd: Drop viommu refcount after unlocking in veventq
 destroy
Message-ID: <azWQSNf4QgJvJU/J@nvidia.com>
References: <20261213150706.13536-1-me@eltavine.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261213150706.13536-1-me@eltavine.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A994:EE_|LY0PR12MB888806:EE_
X-MS-Office365-Filtering-Correlation-Id: 06686f31-1e46-40fa-96bb-08df66caaa5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|7416014|82310400026|23010399003|376014|36860700016|1800799024|11063799006|56012099006|22082099003|18002099003|261026140227099003|261028144727099003|261021135927099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	szE+pTdoMxNX8BO2LnxLeOk5jsVpxDmqUZuTNJiKQWYm1E1qxlYbwRJXIehKRACaWz0UpNO6DyJ9YgRyCAx94qNweJu9RjaAfzUxXtjkSyHAJURa70u1jWh0tQVIIbU7LKXGT5mcU/h9bSHFS0d1ymz8wNcVlo/4+33EbpWoAuQOz1844gk/vxlvQ9vSQKC1RnaVVjkMDJ5aFC1/VYEWlW1Xkofb7YUXmZXIiaJDjqPzW8ZTGpo0S4Yti/xA0WkuP1TztkFXQnQMRYP4RNe8Fpyp2PHBgPFYVaoU21povncBxXnMIUQP4lgVVzNw6vmFW0lah/jPrwDuOHCV/hb2bIAc6ZgvfM/OFz81zQtovhtSA/YMbWMS+WQDB7M4kRc/RDyfJWwSQFn90/O9iZO9HdFOM8FS7F+O2B+UPdp1CyL8DwVoJmp164UnUf6PI62YTdoc4QjAfpqswTRZtkw5gNjhNhKqnWm2q2qAtd1N/VTYRBzXg+925h8mUYdbCnzQKNz69u9+88PODAyX5kWyrlWlESnJshbsHhmmVHZap8+QnAQnB7uD2xfPnvzo/YpEWCiprW+9kt8949VOk7CL9CvJI7QqJsY0FGGh/JTNaY12HgRMbK2b9wP9iBj52YHeNLiFeYhND8pBCt4VUUjvnwl4BJ5JMDA1iSlzLQIeBC2Ty0BUSNcmGr5dOxwuWChWHKhvXI7OJnUFDU5GS2p8xA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(7416014)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021135927099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ifpHTIVGQeW6AlG/nSr1hkuBnEo1DZcLCETuSAGuOnAmCqXMdf1PLvUfr0RQcNn9AinXwkzH4FeI4cQISGgSpXW2AZOc3hCdpkQ6wQOxpgRmgMRRUGcFmg9+LCGW5S4SNFGuqG4X66f5kLd7cgEEMOlL0YKka4nOvLD+V8WgUPF9GdVMnIrezmz3H96BYhY2QtGjMXax1lf4r5+rcc0K3eKkCsbyuKbWffuSrDCk1L4pay7fK0SNESwtkvpqEqJFUA+kvNd7UEWb8egnakjB5e5dbwaP2qWmL6lfa6Aoq13kdwqFuiuq9hEbseTO8yk2ouRVAFW1gNpPZ4sqGh/YN8bRaKSA25MeVjvlNpEcAqK5bHzhOkqC502XI00bplme7A6ONmQZKAGrVWPY+HcCa+DtcVda149QfrGEcOgytEr3HeAu677T63rruIqD86Ba
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 23:14:33.5730
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 06686f31-1e46-40fa-96bb-08df66caaa5c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A994.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB888806

On Sun, Dec 13, 2026 at 11:07:06PM +0800, eltavine wrote:
> +void iommufd_veventq_abort(struct iommufd_object *obj)
> +{
> +	struct iommufd_eventq *eventq =
> +		container_of(obj, struct iommufd_eventq, obj);
> +	struct iommufd_veventq *veventq = eventq_to_veventq(eventq);

I'd keep a shorter one since eventq isn't needed:
	struct iommufd_veventq *veventq = eventq_to_veventq(
		container_of(obj, struct iommufd_eventq, obj));

>  void iommufd_veventq_destroy(struct iommufd_object *obj)
>  {
> -	struct iommufd_veventq *veventq = eventq_to_veventq(
> -		container_of(obj, struct iommufd_eventq, obj));
> +	struct iommufd_eventq *eventq =
> +		container_of(obj, struct iommufd_eventq, obj);
> +	struct iommufd_veventq *veventq = eventq_to_veventq(eventq);

Ditto. eventq isn't needed here, so this seems unnecessary.

Otherwise,

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>

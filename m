Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014717;
	b=NdOpj6QLm0RN7N+PVTwRmuIwpvacncx/NXjWP0UqbsnurDHEdOdYtrYW/ZTLJe5KHU2m
	 v50pMwtu2eR1Nj0+wLFIKU+wlbRs9nMwGwqf+BBDhJaMFbOaDT14xWtsYNctoN+uFtXZn
	 UdVkPc7JxXQmb2EUonKszwTCH0k9SzplN4J46IgqEUi08suAXRfCSOeb8VrWaTzpvCLBY
	 i2OLNVoOYYplwxrRTc0iv19Zwob1eksZ7ipwsUCW/NZ7I80UbFu4QEFWF8qlY9/A0gU66
	 ffZ8/CBYvn8yrrI3+4xifNrAQMFiYlhD0SGpRRgRDQUeyUiQMrMsaFbdM0diYHYz+aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ajvJbjoNkmtPD0MYBlRADV5ARC2yOkC2MNv0NTz871E=;
	b=ToXRVji/wn13hNin2gOV0tEiVQivp0PQePKHbIUxBtPVr202N4VjnH677eKHrx2gve06
	 mZb1up3nJXPpxtLb8gPtiI1ey33VgoRMxaKwuCqYFJKQhecmn8TQq/IIwnj9YfwSxHEe8
	 M/9MpMTyY7QYD3yFsldw2qyetYQHIkX7W2N8oni4Yor6HgzXqpGyeSgfNZdPXhkmw+8lP
	 yHsJg9P/wzG1FqoRYyV8Z+zPetBFkXVRdKR0fMW4M82epDLOWF/AYUXWqBICmNERjcOtM
	 FZgw60Jvn5vKar+VstMhtiQijm2iJfwHVFe2TiIzSVmc3jRu5oWywPTZWnSwrW5wPaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=GG4i6FJQ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ZuO71foA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA596606A31A;
	Wed, 23 Dec 2026 08:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA596606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=GG4i6FJQ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ZuO71foA
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pNBA1251090;
	Wed, 23 Dec 2026 02:31:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ajvJbjoNkmtPD0MYBlRADV5ARC2yOkC2MNv0NTz87
	1E=; b=GG4i6FJQo3fNZYjWWekD18ub8b9v0tQSxjAY9RDKUXcGuXDvz5pSQanur
	S95CGM3z4uVjtZpI304fa3oTOMUrgaTCCB+7/ymK+XbpuGtX9J7Jw9XtHH3X8I4m
	P7WwrHpgtM/cERzD3swc0qyosX6ZAyNs0F3KR9FG60xee7pkRIGjQCHG1pp9Qu2h
	LtdQfJ+J3Sp46kxwbBvuMzWeqlUzRPec7r/mznv+olYUKl1TmXrI361l7Dn3QcXY
	GNfi9jksfWewXnXe1/yGntqP6pSfK3mLm2xEDD42nhlCr+MP47RCAozqXu/mx3m3
	n6hNwceePCSm6Pqoy9wDZtOXwKC5w==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010067.outbound.protection.outlook.com [40.93.198.67])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj6933-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 02:31:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UehJtjgZtocMU0Kk3cJ0iCAcOu8EaUceLMa9dGpkl4CiBddDcPrMojEYdFxRWYhtwsHqnxl8zvjTz/BaGwxlSGRJrwJIiXQHdB+5B45rLs3snaqM9iiscH3Z+kx8NCdL1x8GSbqtHd/0CHPwaG6Hyy8w/mCEk7wawuRPYGzRy1JNg7puDbMrHkDhgL/cu91/Ckj6sazn3Vj04Lv1USalglhmZNxGc8CnH2bDaQ+Jee7sSWbf/g77pgE32/8rUu0croVr5UbiYg2FIYyzT33fzmXFRZ6p6zGtPqb5aIcOFfArW7YMpHxFJAfuhOFEzNhsPd/+7nMK1XNNCk1DCROsHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ajvJbjoNkmtPD0MYBlRADV5ARC2yOkC2MNv0NTz871E=;
 b=OD6OmQxWIKN1SrgopUfDQMpTkPP5Q3CHq4WWzzzvhv8eQI14+qyTlYahTltIkJC3YmGF8m2eC2abUVKsRHbrOheoO6j7gDHcdVcOmDVR/6oqchPPF61lvHQtY7GWx3T/NYvR4Ocs9nid7ijORF/aQ96bmeDoRkpP7i9pOA/5TgwDNePFZoodUhjTpoLcWlmzO/u7dgSc+78mxOqU+Uct+i9kt0HSKsthYVhxq4wB0PlS4BtLf+VuYDLky/hrOeFZfcrKEAWVFqVudWttETTrfGQV+WDMeibWfuCl7kKaEbGd9GOy6nMhShZJT1xvlrXASaVlzCf2POYDrq7b/5dVaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ajvJbjoNkmtPD0MYBlRADV5ARC2yOkC2MNv0NTz871E=;
 b=ZuO71foAxRIELPVSs6jL2jPmvMqbQuW1JzOWCFHvdN72yMIxMjOlGgzugnKW8oqc1Pyshrce49I/ooXVhkQjDEwkfjd6nvS3XAl2Mp0xINpo/1vrIj2NkHQJybLIvlRuCgc3c9ijcEyIDZl91OAaK7uM+k6afbiXQI0Owwy4xyA=
Received: from CH5P221CA0021.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::8)
 by CH3PR10MB7806.namprd10.prod.outlook.com (2603:10b6:610:1ae::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:31:46 +0000
Received: from CH2PEPF000166C4.namprd04.prod.outlook.com
 (2603:10b6:610:1f2:cafe::28) by CH5P221CA0021.outlook.office365.com
 (2603:10b6:610:1f2::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 08:31:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C4.mail.protection.outlook.com (10.167.244.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:31:46 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 02:31:35 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 02:31:34 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 02:31:34 -0600
Received: from [10.24.51.219] (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BN8VW3v620749;
	Wed, 23 Dec 2026 02:31:33 -0600
Message-ID: <19a95154-fbcc-46b8-9cab-f1b34b4291a2@ti.com>
Date: Wed, 23 Dec 2026 14:01:32 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: ti: vpe: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
        Mauro Carvalho Chehab
	<mchehab@kernel.org>,
        <linux-media@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <3AE7D118-7E8B-4E0D-81DD-32AD6D23FCC7@stu.pku.edu.cn>
Content-Language: en-US
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
In-Reply-To: <3AE7D118-7E8B-4E0D-81DD-32AD6D23FCC7@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C4:EE_|CH3PR10MB7806:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d054e42-e753-437f-96c0-08df60cf2ec9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261022115727099003|261021121427099003|261022075727099003|261028144727099003|261022105027099003|261009223027099003|6133799003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	FgbfW3nIAMJf44oXMtUalE6AH1/PJEplR4KQOfLMg2Skv/nSNeUj8qMvu8jNVnnVtINivrNKzLsl35tvSYsPfdeVOF2D4/VxX5N9OnrbZ8SC7Z5oYuBKTwoRjAWwacktYdM5dBq6R7yo3v2wg8ulO334KfDQm8vORvCt65nT8VBLdBUgD5dAMXH3byQI4Kg1VNvRhafTAiFXvQKTshHtQXdMiUI1C5/7rlizIsM7SISZ4mesfu0zUeVoHTUwAyvIBDv8arBCYbOcowbEobg+kig5IQuvxcFdJQedxcoz3HsI7prH5lucK6jw270IQotCSjsdftuRmSWi1hD1waFLxMfEkceOc2IQ86zNz7Bg8Hdy0uYx1RrIkrH0MFl7EPYQOhAqcfVEdXsUqdBDMig2mNal9lfrg8q3gJY+5O04S5O7+UvQkzL62dwpWBrTfZY9L/vq1bF63fqCcw+hIWmuPYOxp024Db5jwBO9x1sQrhd9p4Tj8JvED7GlqpA3ZYIlMdLbfLVz7Y4ObC9Ls95f9h33ADHWERDqRMQZ7C0REgVzOGB/M5Ro5JItVZeGSo2+I/rp4pYwctP9IJHcAlNOCFWGBQLePhn53EQF/EFgTBl847a/YlF4SHCWNWTHarnkxcW8XRTnaqfgvayrzCLEAA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022115727099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rityD8Z5bv4CGssQzm8+O9iJ5a7BwrqMRF3nPGxeb9/TF6H/WrxmdqEYJks8IlUGrNBozBV6T4xRB8thbzXrCf/VSEme6B/8z5G2I/MH8BrUC1LAaMuN7ePC7DO+bGEOKDf3sHmIrRwVMm4b1FryT2Fw+u/nIdhg9hNX1gEAagwEpILORvxWLIsmW13HZWmZXxlAyA0uwoeQ7/qVYP2ShQ6N+kZR+URR3CuuRGnUsF4JTQnOFEMImyvuR2BRUlSx0e50qWGL0l9j+U2TPGMDqssQ/We8M1NFmy08XLl2PKdFWK4LSVmwrr/vX2gO0ccgQJ0Nx+nHaIEWfqZ4VY3orqezTsrfvxTX4Wt+Az9gOLVb3euMaymgkoZy6V+u0lmXwJT+Fysun1TAnotv2CLvG4RTZgJ04IW+XQFDRJ2NkdFN8Dl6TgMVmmQN6FsIU1yd
X-Exchange-RoutingPolicyChecked:
	BZkQibzz0sxK9t6uhbTZgcKhUx2+qojXBKsiZz71I5tnTuUSGXMBO4rhf+p26eC5jcKBZ1u0mWcIa6Z1sV277RVuJ22bFhrlhkGgAEFW9ISpAwvOE+H4+XXUmTfA2jRsQfs+DBtc/ieO16rESRNzTocMG8znH5zQezwCsa7OyF+m4rXZoWeivunmIT6RLUZaVd9UfagFPh4iQuNg2mrmaynn7xCIE4wEDdS5qitC3XfuxE94JVDXwiic0n7CWwhCFYRftf8vveSM3qgNponYqpKYeCIb6RLFPZv+OgKaTLPWrYT++xs9l5vrhU20zE1INSMlY1M2b7UTKWYgYhfRvA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:31:46.8370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d054e42-e753-437f-96c0-08df60cf2ec9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7806
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMSBTYWx0ZWRfX4opkf/iwID0I
 TFBKt9kUiz2N/+kmxAS2qyFvRUZE0Xuxi1SPPV7bYxoGX1idpRjk/1xBipIWh+cyhCsmSwZqk5S
 u4cl/9zT3vl6bSRaZJPQo36AgL8VHXD7Xoz3kc+uVXkmMFMViYEzmYCBLgECMNTWJ0u4RoMOgv8
 oR1L48YhPYF8RgD7IXxM2IzTWvC7lUNxQSFNnghBdTyjwpycrTi08QNY1+dZowZ/GmDKFH4agSn
 3Ka1KeuOGNjMVeA5uPqoVZXVc5O6MCX7zIJ9PlfXU8hfdMb9o2Cdjy9Z1zk9L/WunJgUviAxcmM
 s5XbWMtDwtJgFR5Mb5LCwArYchdVSLePW4Ck32Uxv0IQu3rN7YnXnJSnRIofn8y7RXW35SMJ6sr
 ZMMXWyzgFeeaD8meJLFc1WpjCZIkS5RP/uluYoVBwWKYKranhAUiDR6J5TnqX5g+2jGQSMZvYMw
 Jk7cJL+QPrmJ9vwB7Pg==
X-Proofpoint-ORIG-GUID: upb_-HbNz8RZOUrCRZ5PmlQEweK-A4Zj
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2b86f5 cx=c_pps
 a=wCygq6uL5kGpubmeL3zaNA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=jdqZI58ohR7fTBcQa5IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: upb_-HbNz8RZOUrCRZ5PmlQEweK-A4Zj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMSBTYWx0ZWRfX5hlm/zLZ+VO0
 sX/iQtlCp+B8MbOdImNPcHVYSugUuu656aRH9RHq3fVID25qb/7t84qNFuNU3OgF72zUDc/8YIb
 3H8mFX4hgpZQekz5v4o3SQprUqduZ7g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1011
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230031

On 08/12/26 21:32, Yuanfu Xie wrote:
> vpe_fw_cb() registers the video device before it stores the driver data:
> video_register_device() is at drivers/media/platform/ti/vpe/vpe.c:2495,
> video_set_drvdata() at :2508.  vpe_fw_cb() runs on the firmware-loading
> path: vpe_probe() hands it to vpdma_create() (vpe.c:2603), which ends in
> a request_firmware_nowait() call
> (drivers/media/platform/ti/vpe/vpdma.c:1143), and vpdma_firmware_cb()
> (:1082) invokes it once the firmware is ready, so the registration is
> asynchronous to userspace.
> 
> Once video_register_device() has returned, /dev/video0 can be opened and
> vpe_open() runs with video_drvdata(file) still NULL
> (drivers/media/platform/ti/vpe/vpe.c:2266).  It then evaluates
> &dev->dev_mutex for mutex_lock_interruptible() (:2281); with dev == NULL
> the address is offsetof(struct vpe_dev, dev_mutex) past NULL.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified ti_vpe module.
> The open() came from a second CPU while the firmware callback was held
> for 3 s right after __video_register_device() by a kretprobe test
> module:
> 
>  BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>  Read of size 8 at addr 00000000000007c0 by task cat/97
>  CPU: 1 UID: 0 PID: 97 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   __mutex_lock+0x109/0x1500
>   vpe_open+0x90/0x960 [ti_vpe]
>   v4l2_open+0x11a/0x250
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_file_open+0x17c/0x2a0
>   do_sys_openat2+0xbe/0x160
>   __x64_sys_openat+0xd0/0x140
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000007c0
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x7c0 is 0x768 past NULL, the offset of dev_mutex in struct vpe_dev,
> plus 0x58, the offset of the mutex's magic field that __mutex_lock()
> checks first.  On a kernel without these debug options the same open()
> still dereferences the NULL-derived lock address in
> mutex_lock_interruptible() and the opening task is killed by an Oops.
> 
> Store the driver data before the video device is registered, so that an
> open() always finds a set up vpe_dev.  The register-failure branch needs
> no matching change: on that path the device was never registered, so
> nothing consumes the driver data.
> 
> Fixes: 4571912743ac ("[media] v4l: ti-vpe: Add VPE mem to mem driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/ti/vpe/vpe.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> ti_vpe module built from an unmodified v7.3 source with
> CONFIG_VIDEO_TI_VPE=m enabled in the build tree: an open() of
> /dev/video0 from a second CPU while the firmware callback was held for 3
> s right after __video_register_device() by a kretprobe test module
> produced the report above in 3/3 runs.  With this patch applied the same
> test gave no KASAN report or Oops in 1/1 run, the opens in the window
> returned cleanly, and the device registered normally once the callback
> continued.  The module builds with this patch and checkpatch --strict is
> clean.  The vpe_fw_cb() order is the same on master 292ac9b693fa, where
> the patch applies.
> 

While the change looks correct, I also see many individual patches being posted
by you to different drivers with the same fix [1], this makes it hard to review
and track for the maintainers.

Could you group these in to a patch-set with cover a letter? Also read[2]

[1]: https://lore.kernel.org/linux-media/?q=set+drvdata+before
[2]: https://lore.kernel.org/linux-media/20261214-brawny-precise-locust-0beef7@quoll/

You could also shorten the commit message by removing unnecessary details or may be
put them below the tear line if those are required.

Thanks and Regards,
Yemike Abhilash Chandra

> A reproducer is available privately on request.
> 
> diff --git a/drivers/media/platform/ti/vpe/vpe.c b/drivers/media/platform/ti/vpe/vpe.c
> index 81bd1f9cee30..a0e9d45a66e7 100644
> --- a/drivers/media/platform/ti/vpe/vpe.c
> +++ b/drivers/media/platform/ti/vpe/vpe.c
> @@ -2492,6 +2492,8 @@ static void vpe_fw_cb(struct platform_device *pdev)
>  	vfd->lock = &dev->dev_mutex;
>  	vfd->v4l2_dev = &dev->v4l2_dev;
>  
> +	video_set_drvdata(vfd, dev);
> +
>  	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		vpe_err(dev, "Failed to register video device\n");
> @@ -2505,7 +2507,6 @@ static void vpe_fw_cb(struct platform_device *pdev)
>  		return;
>  	}
>  
> -	video_set_drvdata(vfd, dev);
>  	dev_info(dev->v4l2_dev.dev, "Device registered as /dev/video%d\n",
>  		vfd->num);
>  }
> 


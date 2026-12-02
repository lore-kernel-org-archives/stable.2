Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225354;
	b=z+Re8FzmgEH6lfQYUBtQkMNYYfZA0281UbVoB6I06Yo5yLQ1PX4o0fwIK+el0VO5GCnl
	 CMbeIeV3VW6PZnaSLYiCDNGo3K4PgP5ZEED/3hce1ljFif/1gsmmKCdb9rXJezNr/n08L
	 3NHDAc0avjNUrmoPoO0ETEzJKVMwji+B2U/aV6++CGM9dbI9BOXiUtKa99YWmDEtw0qco
	 M4NPw869A0diGps6COPcwdwjRZV1U24YZ0jp/IqWOin0GpljlxV4QBn1oqXldnJdFEEo/
	 T0DokxWqoUXyjSbgSfSJ/rrt2lnsbvfxFzrQvmUU5Lujn598sJucIgbNJ8RCSy115zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225354;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=a+7IQvAMQiv1Vgv5CsvXGHIwpcuHty5iqXsTQ6SVMt4=;
	b=zvHgE5BSnKPBPibJ0fcAFdaKGssuUR0rzHoILo8bDxSVUrC52Xog5ziXh6RKSSk4wCrl
	 D3VEf2TGF9BWOafnT1EzydP4jFItJ0VUABLQvfus8R7+KoISExY/wjUSxRdl5SU27CoAU
	 dE2PVQMyAipdYRHYDHNdZPUHgQShFK6ali0rZQOpWvxbwklycRT0LzyLMUgbBRuGoLNwF
	 jOAGcS+puxRjZEB8PYBLuzTmc+HiAgS+nk49WWlHbDb+0gxpmLl0JrmLTVFuex45JVjKh
	 L25OnWelO4sEpPsydmxmyC/bCGbXr2yrWzOlCJpRCoI6fLCn/vHpIP0kHQrmriwS0wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MqX4r3Ak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.40
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012040.outbound.protection.outlook.com [52.101.66.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456EF606A32A;
	Wed,  2 Dec 2026 15:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456EF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MqX4r3Ak
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tb3W8TmsTo9yTliN70SNkuB3WpgibRYLF+Trf++ckWP/Wrk40KxGh6A85dkF+h/Kn55BHUD36HrX75rJGLBI5dx9lMvu5uX0Jod3k1r65JbHIWGwzlF9bP+bveV3VcPjU16/cULMYDURDcB19l0Mr+uQLCXrnFtPSt+rXb/UJ/gGoAu9ddtMKP9N49ItHK7kWFD8GlBi+xmDgIH4dHgzAlarScvpUiMdo4xN3IsfR67zdzo9KaIb0dKTSWXFd/EL240NeojVT+7R6uWC6NYr+Qc48d5FQch7ed92VUCvIUy63bhBM7EjSbeOUbJE11jLxmllNz0vhyP6Q0Yv6hg6Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a+7IQvAMQiv1Vgv5CsvXGHIwpcuHty5iqXsTQ6SVMt4=;
 b=SEI86jGcOZiXbGAfmz55erFfd936wqAAKlRu5qEbIHOQ4ElVlrtxcnSSkOlxv3DTNoiu0uFzUyDcTpI5g0pxMjBPXsJqRXF9aFMD9TyiHUGaFYOKNVK7Ek6umob/slm70s5wi2gdcP/eLEHUHVz7lfC/0V6AJNwRfpdM5h0/7XlZ3ns/KDsVSa+rFR40CeWvLaZr68+PHwftYq2Bq0KPdxeX/GQt3yrg2CGWWOhRjmk9FnXTFZR/hWXTHB7TJsbpmV9JZ4A+4L05ZMhGaR9mkgcAYfp2k0Ye1obExAMe5Hc5TzOZeYgnAlHNvjv17yUtGAUEftTTrcFivTVnuqOrEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a+7IQvAMQiv1Vgv5CsvXGHIwpcuHty5iqXsTQ6SVMt4=;
 b=MqX4r3Akuj4Qmjd4Q+mqR1jBRLFW2tXTfLrhmOhfcCOdbPW+Rgxh6242BH43wdfY9/nkFn0jn3lpUDOXw72wbO6RiCJD119kL8cCwvSjUqOqTIcH3WQw/gbWLqb8HIr+rpsW4aN3ajYAldCBMRHxPJ5MGqkALTgXVlkTEZLNqUWWrzVuekZl+uZjkR0Nm+g9wEJL7H29uRk4H4u28ZoJ/hR14hIUcwrxOqvR654EMV710zd72QyBawXFla9ECfsHaWxOmHf+/YhmhRuKgWiAJ91dQ0GVAedn/r8gONKMCaklXwf7yzxJGSJG/sPcKytlv6WY+GRisK6OYjDaBeSRUA==
Received: from DU2P250CA0009.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:231::14)
 by DB9PR10MB7594.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3d1::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:29:10 +0000
Received: from MAD0EPF000008AC.eurprd04.prod.outlook.com
 (2603:10a6:10:231:cafe::26) by DU2P250CA0009.outlook.office365.com
 (2603:10a6:10:231::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 15:29:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008AC.mail.protection.outlook.com (10.167.241.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:29:07 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:30:00 +0100
Received: from [192.168.8.15] (10.48.87.124) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:28:53 +0100
Message-ID: <9540e09856b48bfbaceee190736eb1308adab88e.camel@foss.st.com>
Subject: Re: [PATCH 11/12] pinctrl: stm32: Protect irqmux restore with
 hwspinlock during resume
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Ju Nan <junan76@163.com>,
	<linux-gpio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <stable@vger.kernel.org>
Date: Wed, 2 Dec 2026 16:28:53 +0100
In-Reply-To: <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
	 <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
User-Agent: Evolution 3.48.4 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AC:EE_|DB9PR10MB7594:EE_
X-MS-Office365-Filtering-Correlation-Id: 13cb0a81-31dd-4c0e-8157-08df5089019c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|4143699003|18002099003|22082099003|10067099003|11063799006|261022105027099003|56012099006|261022075727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	CU38PkGGUS0hWRmrPoaDBUu1JVLhNwM7nP37L4T/MwOku03dtV+kpIQyIbEYV4yKw2ff0G/waw2tC2J/7dsxmaytWTR1bTGFB7AiZJQz5LxA+PNGbyj79A7QGobpRjEQRPtgJgagOOXdPv0GXB+sfZv/kpZTOQIdoeXLVxgxtF60dEZMo0u9GMvbKIVTRiyBgxAjPIvPaMCllFiLmh/lVrwRVLqoKUZhzZ3o5TzydH5SYZWjpMChAjbW59Votinnr0IXos7cWsUO+M0v8LhDiL7fUhTRhbc6dLAZm31vHDaH7ViyhLNG8dpIc+D7HGj14p7FOpunrpmLfO+etzDC837YlJnQTXLGs+S0TqMkhPLuQBemjAKCimBpthPPeE7jL8mU6uYg3mxdBNCiKeF7p8EP5ubvEbfmHVdPDSt55NKQJ8QQnib3aCy4+FCpF/K2Uadg2SsTf/7Vy+K4NLFTUY4HeRYhM4iGfLqvdUClqqmW37JnimTSJczrWHiq2groGjj3s31Dwf/CBVN71/DrxA0Ipfx4hseD3iGQ+EJtJLWYv+oB4BOLb4qJP/0i2VuxiAQfYWOjl42hVNugPEHGZl0a5aN2jI4AAfuPE//OCv9WEKMM528khGzdIYUi1bngpBq3gmB01wqs9qh3Ww9CDw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(4143699003)(18002099003)(22082099003)(10067099003)(11063799006)(261022105027099003)(56012099006)(261022075727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aowVdNDUkjE4vff+5zkFhfaIuIWZwy9EbqFAQCrG01XTF1JNEBYuw++3WH6RlRVVB47ylRz7YzA9XUcMMJXFF37ULET5SySS+5YijVVzXn9/yKGlGij9ajHmA8Knp7BcfxKZcEhjRmhrvypmZY3jH5UhAuuTmgngZbE8oHK/gm4Bc9zs8BeOUD+kL1ayQ4vHem2bydFAK9X2Gek3H0dg6Cw7Pp6cto55lj0G5icfWjSyfjLKCRfpaj0nl+OoVNP47w6udPnbHk83WOk7KVumB9AZ5KT4ZobQm16WrHQX/f8NkXkIN28HB6jRXI0DOXtHboUbw+ZoDZa4Kc7NFVVrzm/SOl8K7hvTrsHkCNx8nHvD7Ditu4OKeoez7iUGOsbUaIGvy7p3PtohU8qegLeb2rf8pD5YuRggXnKdiAxJH51KPFzOFSNm6OhMSzx6CKck
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:29:07.6487
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13cb0a81-31dd-4c0e-8157-08df5089019c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008AC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7594

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDA5OjMwICswMDAwLCBMZWUgSm9uZXMgd3JvdGU6Cj4gRm91
ciBJUlEgbGluZXMgc2hhcmUgZWFjaCAzMi1iaXQgRVhUSSBtdXggcmVnaXN0ZXIgaW4gU1lTQ0ZH
LCBhbmQgb24KPiBoZXRlcm9nZW5lb3VzIG11bHRpLWNvcmUgU29DcyAoc3VjaCBhcyBTVE0zMk1Q
MSkgdGhvc2UgcmVnaXN0ZXJzIGFyZQo+IHNoYXJlZCB3aXRoIGEgcmVtb3RlIGNvcHJvY2Vzc29y
LsKgIFdoaWxlIHN0bTMyX2dwaW9fZG9tYWluX2FsbG9jKCkKPiBzZXJpYWxpc2VzIHJlZ21hcF9m
aWVsZF93cml0ZShwY3RsLT5pcnFtdXhbLi4uXSkgd2l0aCBib3RoCj4gcGN0bC0+aXJxbXV4X2xv
Y2sgYW5kIHBjdGwtPmh3bG9jaywgc3RtMzJfcGluY3RybF9yZXN0b3JlX2dwaW9fcmVncygpCj4g
dXBkYXRlcyBwY3RsLT5pcnFtdXhbb2Zmc2V0XSBkdXJpbmcgcmVzdW1lIHdpdGhvdXQgYWNxdWly
aW5nIGVpdGhlcgo+IGxvY2ssIHJpc2tpbmcgYSByZWFkLW1vZGlmeS13cml0ZSByYWNlIHdpdGgg
dGhlIGNvcHJvY2Vzc29yLgo+IAo+IEFjcXVpcmUgcGN0bC0+aXJxbXV4X2xvY2sgYW5kIHBjdGwt
Pmh3bG9jayBhcm91bmQgdGhlIGlycW11eCByZWdpc3Rlcgo+IHJlc3RvcmUgaW4gc3RtMzJfcGlu
Y3RybF9yZXN0b3JlX2dwaW9fcmVncygpLgo+IAo+IEZpeGVzOiBlMmYzY2YxOGMzZTIgKCJwaW5j
dHJsOiBzdG0zMjogYWRkIHN1c3BlbmQvcmVzdW1lIG1hbmFnZW1lbnQiKQo+IENsb3NlczogaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL2J1Zy9saW51eC1mNDI4YTI1ZS0zNDJkLTRlODEtYmRiYS0wOTQ4
Y2ZmNmMyMmQKPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IExl
ZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+Cj4gLS0tCj4gwqBkcml2ZXJzL3BpbmN0cmwvc3RtMzIv
cGluY3RybC1zdG0zMi5jIHwgMjAgKysrKysrKysrKysrKysrKysrKy0KPiDCoDEgZmlsZSBjaGFu
Z2VkLCAxOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvcGluY3RybC9zdG0zMi9waW5jdHJsLXN0bTMyLmMgYi9kcml2ZXJzL3BpbmN0cmwvc3Rt
MzIvcGluY3RybC1zdG0zMi5jCj4gaW5kZXggMDFjOGE2NDZkOWEwLi44OTdkYTVmYWZhZjQgMTAw
NjQ0Cj4gLS0tIGEvZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYwo+ICsrKyBi
L2RyaXZlcnMvcGluY3RybC9zdG0zMi9waW5jdHJsLXN0bTMyLmMKPiBAQCAtMjA5NCw5ICsyMDk0
LDI3IEBAIHN0YXRpYyBpbnQgX19tYXliZV91bnVzZWQgc3RtMzJfcGluY3RybF9yZXN0b3JlX2dw
aW9fcmVncygKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqByZXR1cm4gcmV0Owo+IMKgwqDCoMKgwqDCoMKgwqB9Cj4gwqAKPiAtwqDCoMKgwqDCoMKgwqBp
ZiAocGluX2lzX2lycSkKPiArwqDCoMKgwqDCoMKgwqBpZiAocGluX2lzX2lycSkgewo+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB1bnNpZ25lZCBsb25nIGZsYWdzOwo+ICsKPiArwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgc3Bpbl9sb2NrX2lycXNhdmUoJnBjdGwtPmlycW11
eF9sb2NrLCBmbGFncyk7Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmIChwY3Rs
LT5od2xvY2spIHsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoHJldCA9IGh3c3Bpbl9sb2NrX3RpbWVvdXRfaW5fYXRvbWljKHBjdGwtPmh3bG9jaywKPiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgSFdTUE5MQ0tfVElNRU9VVF9NUyk7Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqBpZiAocmV0KSB7Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZGV2X2VycihwY3RsLT5kZXYsICJD
YW4ndCBnZXQgaHdzcGlubG9ja1xuIik7Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgm
cGN0bC0+aXJxbXV4X2xvY2ssIGZsYWdzKTsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gcmV0Owo+ICvCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgfQo+ICvCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqB9Cj4gKwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
cmVnbWFwX2ZpZWxkX3dyaXRlKHBjdGwtPmlycW11eFtvZmZzZXRdLCBiYW5rLT5iYW5rX2lvcG9y
dF9ucik7Cj4gwqAKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgaWYgKHBjdGwtPmh3
bG9jaykKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGh3
c3Bpbl91bmxvY2tfaW5fYXRvbWljKHBjdGwtPmh3bG9jayk7Cj4gK8KgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoHNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJnBjdGwtPmlycW11eF9sb2NrLCBm
bGFncyk7Cj4gK8KgwqDCoMKgwqDCoMKgfQo+ICsKPiDCoMKgwqDCoMKgwqDCoMKgcmV0dXJuIDA7
Cj4gwqB9Cj4gwqAKClJldmlld2VkLWJ5OiBBbnRvbmlvIEJvcm5lbyA8YW50b25pby5ib3JuZW9A
Zm9zcy5zdC5jb20+CgpUaGFua3MsCkFudG9uaW8K


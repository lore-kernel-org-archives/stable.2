Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228040;
	b=gpo61O5AkpbHnCc/SJ0/aYgriI4FQLfW8flIvFtKX1tCk93xTfKrXUB2f9GDTsmZPFpA
	 lw69igsXA6TRkWo5DYPfeejspAi2v5dMB8Bc6cowuylMq2ryMff+aSv2K3NDRsxmKv1xX
	 wGbiAZrAvxNbOwJztbPp4PUdNrDY33zO24LASj+RUv27kjpqHu/OSJXnFQfrdp16uWLTV
	 Dnu9VzkDlt/C8oSv6SpqyTARfODxQFjXPDPwhH18hqpMdPZO4n/hHkSWsdxmzO2LqasYS
	 QSxWTcmNHF0x8GZNX56s0JFEEyg5psGUFc5vnB60NBI7+V8HmIrxr5AW1b4psvSspYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228040;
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
	bh=pYikvEN+VeuLgr6NtAUo1UF7LPe9+L8T7qdDY184u+E=;
	b=JNlpkjK4haQ8PU/g1NBaFh6xmhLwIh1XbrdTsxEkH1z/I9QZcXaCaB5C2OCezupCoryq
	 CCK/U4trVrO8ZB5oBT+/nnHfwMY1X4F4iLKeJ/YCMxBdKy+U3YfrWUAx3eXBjALOkKsTa
	 hADe3uzLXWvffN3iNc1srkuaXHKMVyb+ACUAj2jSIynip9Bh1kDLfW7+/uFlM6dJphfVP
	 qHvoj4qnhfrLkdnYrCQzee8gZmHHIMpA/jiicMzog/CzBcV5RykWYhEszpx780uh7llqB
	 a07vFT780FH+OFh4lKVs1dKubtNbWYc4vtM28flEVJlatB8QHzO2yKD9AqpCecyVrDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DuafKe2X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.70
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010070.outbound.protection.outlook.com [52.101.69.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD62606A31A;
	Wed,  2 Dec 2026 16:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DuafKe2X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C8byVRu4yvf7t/OjfD3os57NSnSbe2fu2zy3KmkHT3glmLnVFRzjPEbs/vXIxJM2XJT1a4SgozfvOfY0QYni3wKHNAUenWjjkszZ2kEqqUY1yPmWrDcgOkKD7OHXutE2Z4uxKSlLT4YCqarou/nimwN/KldCF11WhD95EMqAW4Rz1PPYXtSX/bO51FAQjcCE0WhRTvk3BbnaL+Ex8eWrXxwC9UQwjkY4R+SOXTgxB5TB9KeqOC74/iqIONhsIg/eAD4kmZwTiWf2rxwe0WAYm+nQpjRxIBSLv/uvV711tPyIWvcyw6qq6Li6qsBdkdc/UhH2TTv/I+7PWTtVw66mKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYikvEN+VeuLgr6NtAUo1UF7LPe9+L8T7qdDY184u+E=;
 b=NKjcVpiylFlD/tnPv7Z4UV8jr9Q4u1hftvhJRAs9BpLqXOlrbadY3rHbE3/HbRLpP136810wrRU6VCuOCuCPaqOia//zM65g82FkdP9onn8ZCwYVo5QyMJC2324IT9N6axqunpQp8O6XZYuE/W8F5c9fd9ExuD6EaL+3bHCubESrI35/BxIahdx+jDeFM5KoiQNDv3TDLMoex0nqQTWvr8g3E3MtCk88BjMGwSBh+r+rnjdaDdeQB3Ow/4sFzXBM588Hob6sflRuULdzM6AADINTew+7I+kDEVQCG5Cl6v7NR1JsWVdbUiOy2WnnM02Z9ibhitMeM/s+8NYwH4cbNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYikvEN+VeuLgr6NtAUo1UF7LPe9+L8T7qdDY184u+E=;
 b=DuafKe2XyvkXZk5d6rpkUIsLwgKpiC5DVF4XpMvN8+l4WGDWlIulVmUqWkqHO+L+QUe187khvlgM5/mRhxEXYnK4PHuUMwWwp30Uc4nyeWWp5p2kT7Ag5nWaIzAD9mDmtgSgxQpOV3mQOE5WCElR05A1mMne6gqaTX9FaQ7cQu3ofY9s+5jycZIJgSeJOQa1eCzYiw8+03zjYhVwIpJHhBdQDSIfx52zQYa0plGz63p+V+5XW+jt1IQkyjuwrL9BgcqkZtgHmjctvhaCQbKjrF3jXhwIMsWeB2scfmzIRLdew6z0R93OKSRAp1vDTuS4kgRXTWx2HME3M94etau7YA==
Received: from GV3P280CA0043.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:9::7) by
 AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Wed, 2 Dec 2026
 16:13:55 +0000
Received: from WA1PEPF000099D2.eurprd04.prod.outlook.com
 (2603:10a6:150:9:cafe::aa) by GV3P280CA0043.outlook.office365.com
 (2603:10a6:150:9::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 16:13:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF000099D2.mail.protection.outlook.com (10.167.242.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 16:13:54 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 17:14:59 +0100
Received: from [192.168.8.15] (10.48.87.124) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 17:13:52 +0100
Message-ID: <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
Subject: Re: [PATCH 01/12] pinctrl: stm32: Validate npins against
 STM32_GPIO_PINS_PER_BANK
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Ju Nan <junan76@163.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, <linux-gpio@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <stable@vger.kernel.org>
Date: Wed, 2 Dec 2026 17:13:52 +0100
In-Reply-To: <f9d705abea198f76ecff99e40577e7de5a984f1f.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
	 <f9d705abea198f76ecff99e40577e7de5a984f1f.1796203691.git.lee@kernel.org>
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
X-MS-TrafficTypeDiagnostic: WA1PEPF000099D2:EE_|AS8PR10MB6867:EE_
X-MS-Office365-Filtering-Correlation-Id: 45f25fd9-0ff2-466a-1649-08df508f42cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|4143699003|6133799003|18002099003|22082099003|13003099007|921020|11063799006|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	t+FnsNu8cREcff1M/B8SS3GzMoC7oZJ/SOg0k0IAh6wAmilC2ok4mUpVoa0TgQrvygSlQoZYs0zdBQVv57MgUnarI/rgY5vmnDJt81sWT4KA0sTqVHdbYkS7M33OptWDBjTb0GeUn314N53A4JvRERti9LLNgNEdvomd57LrMWLUfGTvkOdK9FRounYxVqcxtRqLhIzzS2Gc3DRI509QIQIuvp0hEY+qj9E8tBVjV5Z46EgtR0k9gxjGMhkCZkEUazYgj6ZxNZcMbl/1+hbZsZwvLJPFFqUyJ0NMqoRLycU/qJSD2hAWzakEMGinICxviW4GodHFPcpagKxlWnzX23x4ikQ2RL44bnC2xwJkJuJ0YLCO813UZP8+ExxS/DooYA8dLJJ/hI6+WEkyFvRgtopeHATRkWTcE0Y03z7V7K7z4sv3ZAguGNdBW7iZn/jrEsSv13pJ8APwHct8IWcdhHMBR76wpG/yAWiPGHejfdcuY131I1OjXYTYfyYbWgYdovYwrbFUYRPcbnBayiT+56ZBfbojtwbaD86Kcr/l6njwGJwCDEUCfPOhNy1RX7KbWKxTd9mfsdsoO5exaBrBifraq0MploqnbJhwnXo9BtmQ9bYlTea9xzD5s1p/IPrs1U1ZtG8qnd4ehKsfQDnbSa55gbqpzsMpo7eYSi9J3KX4Y78Gx0coVceDDdUDHyuk
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(13003099007)(921020)(11063799006)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WslZb2biAIdHb0tbRxEDunWYvXiibU6C/3mDgWKSjlamcEwevV8a0TzNWMtyzO0nl+jEMKFd83oiSMDPcmGeMXVNbrC+NB2yZOF4E3YXMEGS2CIGYyDyyNXyPLXl0PgAago/3omDOlwLuR774Q8ABskjacLA9zjojgcxxwGH/AbSpNG9q3mTabJ1Qqd9ZPXuRWrvzG0fdRSb3m1GYV7gcpSmqnKJ6Pd9xXuVPloSxQhyzWLupbpSB8RqMkb60EkTARKPmFoeJYqCkszPhoIs8nT2OVa0vvca+f91D250XPzPhUy8adqaI65NFQ7fTKpf1UJxrn89Pq+PlnODoafGOEjNdP5Gr5XtIIpZTlqNcuCByPJvzqsOjsFrRosPxUP0DrVrUE84sLP2b2CO8jYKEn2uQGu5jLHl10cYolssCRvPD+Qgo6mCKD8qbYLVa65C
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:13:54.0106
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 45f25fd9-0ff2-466a-1649-08df508f42cc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	WA1PEPF000099D2.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6867

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDA5OjI5ICswMDAwLCBMZWUgSm9uZXMgd3JvdGU6Cj4gc3Rt
MzJfZ3Bpb2xpYl9yZWdpc3Rlcl9iYW5rKCkgY29tcHV0ZXMgbnBpbnMgZnJvbSB0aGUgZGV2aWNl
IHRyZWUKPiAiZ3Bpby1yYW5nZXMiIHByb3BlcnR5IGFzIGFyZ3MuYXJnc1swXSArIGFyZ3MuYXJn
c1syXSB3aXRob3V0IGNoZWNraW5nCj4gdGhhdCB0aGUgcmVzdWx0aW5nIHZhbHVlIGZpdHMgd2l0
aGluIFNUTTMyX0dQSU9fUElOU19QRVJfQkFOSyAoMTYpLgo+IEJlY2F1c2UgYmFuay0+cGluX2Jh
Y2t1cFtdIGlzIGEgZml4ZWQtc2l6ZSBhcnJheSBvZgo+IFNUTTMyX0dQSU9fUElOU19QRVJfQkFO
SyBlbGVtZW50cyBhbmQgdGhlIGhhcmR3YXJlIHJlZ2lzdGVycyBvbmx5IGhhdmUKPiAxNiBsaW5l
cyBwZXIgYmFuaywgYSBsYXJnZXIgbnBpbnMgdmFsdWUgbGVhZHMgdG8gb3V0LW9mLWJvdW5kcyBh
cnJheQo+IGFjY2Vzc2VzIGFuZCBzaGlmdCBvdmVyZmxvd3MuCj4gCj4gVmFsaWRhdGUgdGhhdCBu
cGlucyBpcyB3aXRoaW4gMS4uU1RNMzJfR1BJT19QSU5TX1BFUl9CQU5LLgo+IAo+IEZpeGVzOiBi
NjcyMTBjYzIxN2YgKCJwaW5jdHJsOiBzdG0zMjogY29uc2lkZXIgdGhlIEdQSU8gb2Zmc2V0IHRv
IGV4cG9zZSBhbGwgdGhlIEdQSU8gbGluZXMiKQo+IENsb3NlczogaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL2J1Zy9saW51eC1lZmRmNmRhMS03MGIwLTRjNTYtYWRkOS0yYmM5N2E0YzE0MGQKPiBDYzog
c3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IExlZSBKb25lcyA8bGVlQGtl
cm5lbC5vcmc+Cj4gLS0tCj4gwqBkcml2ZXJzL3BpbmN0cmwvc3RtMzIvcGluY3RybC1zdG0zMi5j
IHwgMTMgKysrKysrKysrKysrKwo+IMKgMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKykK
PiAKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYyBi
L2RyaXZlcnMvcGluY3RybC9zdG0zMi9waW5jdHJsLXN0bTMyLmMKPiBpbmRleCBiZjE2ZTU4MTRi
ZjguLjAxYzhhNjQ2ZDlhMCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BpbmN0cmwvc3RtMzIvcGlu
Y3RybC1zdG0zMi5jCj4gKysrIGIvZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIu
Ywo+IEBAIC0xNjU3LDEzICsxNjU3LDI2IEBAIHN0YXRpYyBpbnQgc3RtMzJfZ3Bpb2xpYl9yZWdp
c3Rlcl9iYW5rKHN0cnVjdCBzdG0zMl9waW5jdHJsICpwY3RsLCBzdHJ1Y3QgZndub2RlCj4gwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBiYW5rLT5ncGlvX2NoaXAuYmFzZSA9IGFyZ3Mu
YXJnc1sxXTsKPiDCoAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgLyogZ2V0IHRo
ZSBsYXN0IGRlZmluZWQgZ3BpbyBsaW5lIChvZmZzZXQgKyBuYiBvZiBwaW5zKSAqLwo+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAoYXJncy5hcmdzWzBdID49IFNUTTMyX0dQSU9f
UElOU19QRVJfQkFOSyB8fAo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
YXJncy5hcmdzWzJdID4gU1RNMzJfR1BJT19QSU5TX1BFUl9CQU5LIC0gYXJncy5hcmdzWzBdKSB7
Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBmd25vZGVf
aGFuZGxlX3B1dChhcmdzLmZ3bm9kZSk7Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gLUVJTlZBTDsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgfQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgbnBpbnMgPSBhcmdz
LmFyZ3NbMF0gKyBhcmdzLmFyZ3NbMl07Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqBmd25vZGVfaGFuZGxlX3B1dChhcmdzLmZ3bm9kZSk7Cj4gwqAKPiDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoHdoaWxlICghZndub2RlX3Byb3BlcnR5X2dldF9yZWZlcmVuY2VfYXJn
cyhmd25vZGUsICJncGlvLXJhbmdlcyIsIE5VTEwsIDMsICsraSwgJmFyZ3MpKSB7Cj4gK8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAoYXJncy5hcmdzWzBd
ID49IFNUTTMyX0dQSU9fUElOU19QRVJfQkFOSyB8fAo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGFyZ3MuYXJnc1syXSA+IFNUTTMyX0dQSU9f
UElOU19QRVJfQkFOSyAtIGFyZ3MuYXJnc1swXSkgewo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGZ3bm9kZV9oYW5kbGVfcHV0
KGFyZ3MuZndub2RlKTsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gLUVJTlZBTDsKPiArwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBucGlucyA9IG1heChucGlucywgKGludCkoYXJncy5h
cmdzWzBdICsgYXJncy5hcmdzWzJdKSk7Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgZndub2RlX2hhbmRsZV9wdXQoYXJncy5md25vZGUpOwo+IMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgfQo+ICsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgaWYgKCFucGlucykKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoHJldHVybiAtRUlOVkFMOwo+IMKgwqDCoMKgwqDCoMKgwqB9IGVsc2Ugewo+
IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgYmFua19uciA9IHBjdGwtPm5iYW5rczsK
PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGJhbmstPmdwaW9fY2hpcC5iYXNlID0g
YmFua19uciAqIFNUTTMyX0dQSU9fUElOU19QRVJfQkFOSzsKCkhpIExlZSwKCkkgYWdyZWUsIHRo
aXMgY2hhbmdlIGZpeGVzIHRoZSBjYXNlIG9mIGluY29ycmVjdCB2YWx1ZXMgZm9yIHRoZSBEVCBw
cm9wZXJ0eQoiZ3Bpby1yYW5nZXMiLCB2YWx1ZXMgbm90IGNoZWNrZWQgYnkgJ21ha2UgZHRic19j
aGVjaycuCgpJIHRob3VnaHQgd2Ugc2hvdWxkIHRydXN0IHRoZSBEVCBhcyBjb3JyZWN0LCBhdm9p
ZGluZyB0b28gbWFueSBjaGVja3MgaW4gdGhlIGRyaXZlcnMuCklzIHRoZXJlIGFueSBuZXdzIEkg
aGF2ZSBtaXNzZWQ/Ck9yIGlzIHRoaXMgYSBzcGVjaWFsIGNhc2UsIGFzIGl0IGludm9sdmVzIGEg
cG90ZW50aWFsIG91dC1vZi1ib3VuZHMgYXJyYXkgYWNjZXNzPwoKQW55d2F5LApSZXZpZXdlZC1i
eTogQW50b25pbyBCb3JuZW8gPGFudG9uaW8uYm9ybmVvQGZvc3Muc3QuY29tPgoKVGhhbmtzLApB
bnRvbmlvCg==


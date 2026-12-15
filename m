Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339082;
	b=SVLR3SsZURzbGJEyfjd/mzCl4LqkITORXCiYmmjdGGk941rohCDSpJLjtsvThPuHsLB+
	 3GJGPbOiPgEM7jlZp2bM2WXmCILwG2Klq9Njsji8gvQQfgp8GVNmcHHD4FWIxMFBN9j0h
	 4ZzPUcuQ8Rdq49BCcttXMW6zvRPxdF8mwZd9uMc3UxvUl871VgvAja7WV3+ika8La9UwG
	 qhVMh4bdTV0H13eimEYAfhdxR2PrWD65JEJYnJhXYStqK+PiBsLqIyIgkvYZDk9PTb1XC
	 p08KFlj5B16wAt0mOLrqkt8U0apLTHaHl9zifKnc6rUSQYHv2M8LHmYng/w9ZUsrRqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339082;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GJZFGxY3bJK7eTZ0Im/qwlmOgG3O3rjSa4i2l23JuK0=;
	b=hMF1xmuMNWNGkNn975qoajb6Z5JL/EhKg1ve1B2jtLIkzxcIdqz8nTBFuOSy+hMoK/6P
	 tsEOoKpn4yMA2mOIU5YK2etfIYG2zgcuag3bGmTXui0Zbn3NI/lh2VRvVDinGtuXWG/dh
	 BvFlbpPGbgWaV+0hkeAV0RIHEDPEz6d3SrVf67FtS2DvkpQ3gJ0Y8tiYzo13ptfj0w/x7
	 pS8i1sZJtL2XaJJnlR9FJd3Nk/ParcUz4GXYqlyX/CzRcjsx8pafFTdNGBqPdR9GetKlx
	 ODBDKLOPm3gKuSKzjZf94sMp0YUbmj7Eo5GbYOTJH+rOSGS5Z4g34wHUfQou3GNS9uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=QGf41sMG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.131
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020131.outbound.protection.outlook.com [52.101.84.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0A7606A31D;
	Tue, 15 Dec 2026 12:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=QGf41sMG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YZke/+oznXHK0SWV7gKeupoQq+48GF10snjwBhZHacFXOchqfhszm/8ZPCMTUUmcfVdQ7oH+CGmkFQt+oFN7QHKbaHsrIINnoFTiNtG87AfsIoPB8L9xrQcIk+CVCubUPwqB0ORIitOhdtMAm9KDeo0+j2OtYzjEhpQI5JCfBotLIXIiLqddqJWVTlp4huiknGZnAn0YMeP6tIO2OKYu38FncIFVpOl2J34zIYbjb+ObNu9VVmdw+Qv6+iB9t8HlggmwQ6xmjGeQiOvYZYqJH4LOUgwwTgWTm+lDmNx2coJd7UBlxxaoVVpx2Fgli5uoAQ5Ub29z6jzNpZ162kFkCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJZFGxY3bJK7eTZ0Im/qwlmOgG3O3rjSa4i2l23JuK0=;
 b=UVrm5squFrQJxtdrzSR89YmT2UkNK7+I/w+0LUtT4WSOvmC0dHx8+9UeHfFjtXt2FhtkTBudPWxItPGvoWWrpsBkTYcfvZwfLM0Wp7eyVEGtnT1RbHSae7FAnG0Z6QRV2vVvCFYP1+HoBqFy+ZkzyL2CyN2dNHF4HsiMK8JlgWemZ8xDrZul5PY10xwMP84ZYb6C5znn7ONpor5Zsdf1wQzFwAwPkz3lBI03qKEgESxQsiXA3dVIyyhA0dfjb6FE4cnd/V8VvEXW45Tbsyo/uLPM3pVhpeCDtdxCB7bfv6hBiF1CPV8j8aA5IswpB1rBFmHRL833nQqhmXuAXzG2tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GJZFGxY3bJK7eTZ0Im/qwlmOgG3O3rjSa4i2l23JuK0=;
 b=QGf41sMGc7X1QLrJ0qaDVYr04wjEFwwoIFAQdN7misXt4MWpXz3W/2+RhruJ6X1aIYKxE4/QbniAuQ7hnAAK+XeVKCim3fJylYg/lOqY0sVXcSTPD7XRfxVCju7SL2CXLKSQKthXXoXsuQR+xLSHeqhLAJcECNs6TsgqYitLMTQ=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by GV1PR83MB0675.EURPRD83.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:51:16 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Tue, 15 Dec 2026
 12:51:16 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Tommy Huang <tommy_huang@aspeedtech.com>, Andi Shyti
	<andi.shyti@kernel.org>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Benjamin Herrenschmidt
	<benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>,
	Brendan Higgins <brendan.higgins@linux.dev>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "openbmc@lists.ozlabs.org"
	<openbmc@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Thread-Topic: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Thread-Index: AQHdi/DfmMGmbTNzeUGnvmXq+xDPu7dd+dwAgAAUHC0=
Date: Tue, 15 Dec 2026 12:51:16 +0000
Message-ID:
 <VI0PR83MB05905BCCF0086DCB1B3E56A4F25F2@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
 <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
 <ax_1-cCbG4Oddk1A@zenone.zhora.eu>
 <VI0PR83MB0590B936E1549AEE195C222CF2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
 <PSAPR06MB421674674C929F842959CEC2E15F2@PSAPR06MB4216.apcprd06.prod.outlook.com>
In-Reply-To:
 <PSAPR06MB421674674C929F842959CEC2E15F2@PSAPR06MB4216.apcprd06.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|GV1PR83MB0675:EE_
x-ms-publictraffictype: Email
client-request-id: 9bf86357-2de8-4ffa-878b-f3ed9fdd9301
request-id: de7389b0-6e3c-4c00-ce84-08df5aaa1ba9
x-ms-office365-filtering-correlation-id: de7389b0-6e3c-4c00-ce84-08df5aaa1ba9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|56012099006|4143699003|6133799003|38070700021|22082099003|18002099003|7146999003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 shC011Z2lyG9UAoSBJFBcTQBVHJCRuGGTDjZDjRYG3yP7zrsw4YdxtG8piCNOGflTE0uGpTfy1h/U4awBCCfuFmd3ucszRQLrDby/Ik6KuYSf2XYWlbDyh81KZJbNLES/HGtYZSStJTAE0aLa0CbPWfBCMbwQJo61u5wV0YTX5YgS03slvuhw7W/yWyU87V4u/gJEWzA40DQrNkT4a8KWHqtzZSfsxGqsrDitrbdKPbj8iyzsHqGhPbTdp47onis3Sa8IgMuT99xUAgeyVeAm0CZhHh5KNJ6VksnYXKiPhizhroLX2hIK6tEWgwn+auCERIwJEQ7D7xJQ2XIiV+EyNAxfR+LZI0K73P9lvqGRy1d1wNlqyDeLimiUONCqlns23oT7PzGahyM441f2+21KLjPAM1k4Psv0ijnTcUcHVeKNv1d+h1Qjvgt1B6wKfa1lBbVTiCh1Pewq7gOakoXmK1oh9/winP4rhwIfQE/TxvTbj8B+4YNcFG3tR5nrXti1glvvxCBg9dMbQyYD6Ue5FLdwTK6yzEz4sqtlH65KpgmKSioERrQ/3K3JCcKDru2O4Ou7McFzsOk4v26FlN2jhWZ2OK1SB/CfU/wTd95TBaxYcxWjJ+1k5evWGi/9PHiWa+VGKmtdLu1yZyVpq8bNdTCLp+an5OF6Pbk7SCJrwvxq68OB3YUcLQb9Tk9EW4RFJh2cPMCl9XGivanljDKMGcyZbmfHUXwwu4ZBHRoisE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(38070700021)(22082099003)(18002099003)(7146999003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?1ge6gaxjQZYsB4G7nnYx7j6+62jiRRxT5s01Zl5KLogDIJYu2Ea1Fj3gOBpo?=
 =?us-ascii?Q?F3ulS4r8PhDqB9Q7jHLKwe40b85Z2vAXTVUTaNByiB4Pwt131io8Ldazm2Av?=
 =?us-ascii?Q?6fRRFhIiwmgZHSyffwGJ1LzTqbCPke61q9dS1uMbXTL4fUUiOXoXeRZ9/0+S?=
 =?us-ascii?Q?jTt4IUAwa6A/6QVBX+L3CpXHEiDiPODNJ9ZEIM/1ET/y/Dn5UKlbxgiq/BKV?=
 =?us-ascii?Q?jllDX//ZGv8rQL6Eu5j0aPlrUEfnD9rqiRX/DzZhKWP90HR408T0s2Kqd3VR?=
 =?us-ascii?Q?39x0iNQoFuSQ4RpIljon5uM7ARP3hI9CZC5jC3mTU7UJ7J1JZ7gQRWoWUHo+?=
 =?us-ascii?Q?00YIEV4NP9+BzWd7qINlVhNHJeFmMAjwDTlEoQqm14zaCkQFEN36mTsRnyLZ?=
 =?us-ascii?Q?Pp8HgCcF9pMi/EX6vmU/Tc1+3vejLh8RwcX8OcD7OP8LAA/NFLXwZjxaCloQ?=
 =?us-ascii?Q?G6R8Oe9j3wmM40wnTDGwbtdJ343e4nPxEKC9e5qlHvELFvX2zf0MDYvD2pck?=
 =?us-ascii?Q?x1kb1emq+fBYTjLfO3Ghb8Wwf/qczAkPeHy+LIAw9ABpT9hnVnIEnToc88TD?=
 =?us-ascii?Q?z6Uvzg1wP46Fln0Jq76fx3upZWGg/dp2lkiAM5LbJ2pgikjuB/Nn5UlsHXxk?=
 =?us-ascii?Q?RUHyUw45socmcbeEJYhnBDIovxOqiIsgK7l1tvJZ0W0eeYdVDilUbx6P73yW?=
 =?us-ascii?Q?y+7yTonB8IA+JNhXA5sEhJtyvkPxcBu89srtlRj7MkNmvaShnGJCfnXfTal+?=
 =?us-ascii?Q?5bjx40YNxdolLSMvG74E8LYqAobV/bfZS79KqexGEv0ed7QFfQe3yat5u8Qu?=
 =?us-ascii?Q?q8vVA4JUhQ2WjlgEEcKZ6FY+CnNjdEC1iQFmFwLzKmO1F3zV4Vy3dWw/MVf0?=
 =?us-ascii?Q?VZHfeq+uSxH5OBgNmWS7eFmI1+d9wo4HhzjuraAZlIjBDKpqw0iEh5DENmTM?=
 =?us-ascii?Q?YWnrfZdWzB+KZN7wP/R2ABRVLU001SNrGQVX0aa9Y8+QmGLW+HzAXROQCp7q?=
 =?us-ascii?Q?On1ihtCpalL8PmmdG8seSf+HKW7f+oX3454Z4e5ZtXH+NdqVD+Fp5pyYse82?=
 =?us-ascii?Q?99rWzCH7DEeqSvwNA46zN5k/mjRqFYHUK36WbUMtkcD3sa+oTzt0nNLqGorb?=
 =?us-ascii?Q?IDVx4ct+bR9znfM8rr4xkIC8hTdMoUrcBwjyhjOpWxFK0plcxgIPki3M31Zb?=
 =?us-ascii?Q?DpOLJ1hbYqr3cB2afczs85YAQhy079+tDUtIlc1df5tKM1wX6JRUUKBd+SrF?=
 =?us-ascii?Q?j4D/ASVy27iR610fhpN9sqpDyeIYN+VeVdtQIIBgpO5+4MAm0ujrKLv7gxE5?=
 =?us-ascii?Q?c/y2HYV6LS/2CwN8Id63UwiKmLZ6Frhn+D3N+PMkXb+px+JHiJZ0S3ETzB9s?=
 =?us-ascii?Q?PrzpRV7xNVTja/3+Zu7OG0/aCo1skL696X50nr1cOi5ksqNGx0DERsqskh7G?=
 =?us-ascii?Q?nzEngLSxJi4VKoL7zLyvZ0Bq6rfemXaX/0AlH58iIcskINPpj1vUMy/DZrWO?=
 =?us-ascii?Q?pUkgXw/wZI1ZdBmLpZah79+l8V89vZcD0AZkzBrSbvEWLsLjra9Q7XppgnEK?=
 =?us-ascii?Q?iL+0Mtnf34MIXhx0viDzrypETjoW9DYccCJNf3tRI51DGnMGjirPFfOMzaKT?=
 =?us-ascii?Q?6mWoKLHrtzH+gmA4/aN937eIeeUg3URSisytURk3W3W4G1rKhtwC9eREbWky?=
 =?us-ascii?Q?CWkNoA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de7389b0-6e3c-4c00-ce84-08df5aaa1ba9
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 12:51:16.4034
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LKN5o1QJ/eT9jzTRqrof7Lzfz9J9kVKSgGjD7QwWHhgOg3EkhWrtpzK7qmq9SNrcWhBl18wpUS2RJoFi8AMr7EUaSf78oZkfye1MzUbQrdo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR83MB0675

Hi Tommy,=0A=
=0A=
Thanks for looking at this.=0A=
=0A=
You're right. Reset masks and acknowledges interrupts under the same=0A=
lock the ISR takes before reading status. If the ISR gets the lock=0A=
first, its message accesses finish while the caller's messages are=0A=
still live. If reset gets the lock first, the ISR reads status after=0A=
reset. The commit message is wrong about that window. I have not=0A=
reproduced a use-after-free in QEMU or seen one in a field trace.=0A=
=0A=
What reset does not do is clear the software state: bus->msgs and=0A=
master_state are left as they were, and after reset the timeout path=0A=
only changes PENDING to INACTIVE. The caller may then free the=0A=
messages; for example, i2c-dev frees its kernel copies of the=0A=
messages and buffers after i2c_transfer() returns.=0A=
=0A=
I have a separate question about slave mode. Reset re-enables a=0A=
registered slave without changing master_state. In RX_FIRST the=0A=
master handler gets the status first. What status bits should we=0A=
expect for the first slave address after reinitialization? I have=0A=
no trace showing that the driver accessed a freed message.=0A=
=0A=
The retained pointer is not specific to recovery. For example,=0A=
recovery returns without clearing it if both lines are high.=0A=
I can't show a use-after-free on either path.=0A=
=0A=
I'll drop patch 1/2.=0A=
=0A=
Thanks,=0A=
Felix=0A=

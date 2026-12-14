Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259815;
	b=j02rHHx07wW7FkxdH4PsIKt/0dJhDQZIs0gFJ4E2vd0CUIfEyHcK8ohB968Aavwovo3H
	 PoDNCFDF62mYk3Y24mNcV0Es9gRlYR07Dp+RQmdCf9EzHOIbFHoTW9tbw6DiNx+fikmOj
	 Wuu6xYudH2ds2ffbKbUugCzEqJ/lIUAwCzB/xWjaHkEdk61bRtBEx0VLxfl2ZaD7hLhNh
	 dTNfk10V+b345xonamJ7CGxB3eozHYfY3B++o077dJDk4aW1iQHTEmF6rlzjqEmk3u709
	 jmtfA+UNlH6knN5Aewd13AHlfq4SOSYhbu0tbqp6tF4JuRa7IBUhtQp7U7aegRSO46Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259815;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=K192i0ipEx8ymwuk7ahvCegPNp0iLKmojBOv1ht64D4=;
	b=nMRF+OqEGEDwOU4S+Kt3Z/bRfZTBIAnakkV4+K/cIBtfdOWmE7XX8bgZCxh0PsdPn9z7
	 0H2InSH1krfwsQPlI19Pygex3md4kQb1UeHH2V/CaYY/cHX40fT0YyuMJVN3kyqCV5Bcj
	 b31apX7TdIHB+iLCzGRQr2RwLtJJMGExIJAnjxrCrJXQcz6kjNl0vhTd55YvKn7rjgd0X
	 wkbSCOptFAOUa5Amy+1HZELHyapF7Cpfsg/GJdheOrUg2vCzK5iZ6Kra2tWPxvok+QKFg
	 9zcwYciXgQpw2uj6FaBHNtHt+AvpRJoIthFF75yjzIunCmabpWogzSGfZmsXTOKLNeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Y938sPW4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.19
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013019.outbound.protection.outlook.com [52.101.72.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8D6606A68E;
	Mon, 14 Dec 2026 14:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8D6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Y938sPW4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZkcXDfvgQFOoT/V0ivXk0dBePEvxhEMoGVZiwne5lNaA5F2U2jcBzjlhjf9cpK8/yIf3LAcKM9yHY10QrwK1WGcdQo+5/1dOZmSkQzl4UDXTupD8T2DR7/l5bsKKdsRAPtlq3ak2l8yfvL7Z1wibOoIzSEagb2WhSGxUin+Lbph31kMro8yMfVn+18daCOvPgRKFg+nmH4RztNgiOYI6rlv9zAB1nreSM7nHGJ+zKHWAPh28grPk4IH3gAc6yxx2HIVcIZuQuWejnL4s7yhY16OvK/3Wewqp0M2q0h3xusExd7Edemele22RDqnq8DNl2VJy7BZa/AitaTt73iik3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K192i0ipEx8ymwuk7ahvCegPNp0iLKmojBOv1ht64D4=;
 b=kwDLscsxvdu+OVou2UML09SkSVAFQyVjdz+9GUhGsYMSQjQVoQUefCLTpC4EBY2pYTxIF0jV88mH2+rkGPNtT9Pxh802fhZTeD02Oec8S5LlSRZ737vYZJOP4jXm/HaC9H8n/CuzESXtHUwos8hPwK1dDgbtZslzc2IRtTI0bRYVFRePAHYNuvjjU1n8eCuLr3H57BGGGZuAfE7zVvu81WUeAboJghsNZEV/Eu9mEoGVxID+2pN3FlmO++Bf008KeSGgl8HYfl4cabVA3kIb5LdbpnkRRMh9+6e+y4p9V4vY1Hrr1f9dTXWYxtG4bv9rwCnACtWQl5uHa/ZjXHWagQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K192i0ipEx8ymwuk7ahvCegPNp0iLKmojBOv1ht64D4=;
 b=Y938sPW4KCrfl/heKr0hcNHufI0mUspAh9Ag3b9hRhBB7TO/HTh1nDJD6akthqZx09rkV11AU9T/J6gRx+Q7pEQ5JPMEDUT8FOoSXYVtzceoK0gcD57RrzShxVxYZMwYc6wQ23nDZfX5Q046IlIsOpp7TmA60hPv0Nctjh+D7VFeDMlr50rt3JGbIznHJF7Na4OUhHn1ZQiwOkf0zfSNHO38x3ookZtaplTUn7ZFMjHV55MnBUQieE4iNzgj6gLTSqZIcCrbOcoLJrf4vv8ueLWA42Wryg1WShd8PsscqQxBa5FO7mFcMFjW37zvc4pYHGw+Bxcq04hM6dH18Y3ukg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by AMZPR04MB835998.eurprd04.prod.outlook.com with
 HTTP via P2P; Mon, 14 Dec 2026 14:49:47 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:49:47 +0000
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] clk: imx95-blk-ctl: Don't take prepare_lock in runtime PM callbacks
Date: Mon, 14 Dec 2026 14:49:27 +0000
Message-ID: <20261214-imx95-blk-ctl-fixes-v1-2-7470d3fd7879@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM5PR01CA0002.eurprd01.prod.exchangelabs.com
 (2603:10a6:206:16::36) To GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|AMZPR04MB835998:EE_
X-MS-PublicTrafficType: Email
client-request-id: 09e439ee-75f5-41b8-b7ef-7197f9f75b43
request-id: 8bf1bfc8-248b-43ca-e151-08df59f17f5b
X-MS-Office365-Filtering-Correlation-Id: 8bf1bfc8-248b-43ca-e151-08df59f17f5b
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|19092799006|7416014|10067099003|3023799007|6133799003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|11063799006|5023799004|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	nPnKYHxf8nJHtafzEIWSKC80K5DXT9Pdj7ioKcQP7VS9z+WfDgqSErFX7KTV5m/HLVqv3zePmak40DAfJJP6aO4GPaFOnSK6OI3MJ/epkNAauhfBcchQtGwksp0nJzWLa5+LhzARAI3FHtCnIMyvYs1w4PftpkfWEg8iCy8aWduTpuB7O14zupdqUdcFbj4zCUW/t9gQ9EI6MUDwU+Isc8Fdg5490ZFoejHTt/rMN/SWUzF2c6XK2ciiy+2ya+AG8rNeE0ZFXdUtxAfvhnR9UbG3uElexd+DWTeX/i+Mf31qKsrAuWp0LUoj+lHa1ec0X2QK9l3jGZYLIzcL53tSH9PafLaHXuzdespXA+EQPsHMUOYWLJ4pBOQM8NTi1JvuhiJIqwTm5sdoYFk5T51KHOGX8/VgXkdUQqDmG6sv0Eaw7J/Yj4B4ZY4HKJnAvwaYdySaPmmvKe4TpuY6o/y8mBUYZh42DT/d8LLLPg2CfJqdC0wEf2KRea0//QvFtagPPNUM0Gl4zF0Z5UYjShLWCbcOlRtQGGUsACrCb0gV5y/32uvg9lsWdkdh3xJSjyTgeAJMn87u4ZsL6n6mDuPSs9uKZmD7zL3pun2GIZEpjsXVnjJqcM1ta9k8YSMplfMP
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(19092799006)(7416014)(10067099003)(3023799007)(6133799003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bW5XS0JENFhKRTZBSmVKeTBrcXNpRUh6MmxPZE1FZCtzVElZeEl2OVg4MVF1?=
 =?utf-8?B?clNiUWdkM1RibDYycVJyYXJDUS82M2RMZzZOekliMytCeUJBT3kxYzFyMktw?=
 =?utf-8?B?N3FhL1BLSzduT0NWZUV0ckd0NjFVUVhycEdHdmlhTFJQWlI5NXdMSlloaXhC?=
 =?utf-8?B?SzZCTWZYSmc0dC82Y2dHZ3UzWWRTOXI0MG9GaVQ3dTU4V3RkcCtUdmo0eU15?=
 =?utf-8?B?c3kyVGVac25BVndKdmJJbzdmeUpvbXRxbTloY2VHM2RpdXRFWWxzN0k4Vi93?=
 =?utf-8?B?YW0vK3dmSDF3T0FCdTR6OWI3Z0xEMlRCc2hKbVo4Mmp3Nnl4UjFiZnduSDVM?=
 =?utf-8?B?VzZkLzd3WVkrRXhyK2RlaGJZTmRLZjd5SEc2MVJsM1d4b2w1NjU2TkQ2R1p5?=
 =?utf-8?B?KzRxT0ozZ2JxbkkvMzkxNlFnMm8xNzlhdlJJNnJsS0hDcndLQ1BUcHBMYitl?=
 =?utf-8?B?RDQ0cmU2Q1g5bVJuWnlWY2tpMXoyN0M2dUtxS09tWHFhd3RTKzZNcEJwY3p4?=
 =?utf-8?B?V2VPTGpQQU9MUkxsV3dkWmt5YW1GMW5JUmlJdXBsMitmRFlQaWZEZDlQMm5k?=
 =?utf-8?B?MXh6RCtseUVnd25Ec1M4THdOV1hqNWR1TW90cGJ6SWxFRTlCWkhscXBHT0Fh?=
 =?utf-8?B?U2E3NXNZajZpM0NTc3Z2cVBCdklENzAyK3UxTUxQbjUrc09KdnJ3akNhSm1w?=
 =?utf-8?B?VTFiV2FwQ1lKTFBHSS9vQ0FEOEpoemVBRkZTcWU5T29kYzJTMWZVK2ZDdG5P?=
 =?utf-8?B?amYzNWlzZ1oxQk9LdVFVWWx3RUFDQVlvblJjZit0dC9FZmZ5NzFGOFFVNlRx?=
 =?utf-8?B?aFVnREFXWGVXVmxqMmFiQisxdkQxZWV1QXBmUnVNaHpxZlhCWTE2akZZMVRv?=
 =?utf-8?B?cndqcnU2OWE1V3pHNDJvSVRXR2E0U2hnczgxRncwOTNpWlJiRitYeEJzK1I2?=
 =?utf-8?B?aTJNaXZJcnh0YnFWMmdHcEt2cDdFcWNKbUNKWWlRcnEwVzdXemN5WDJIV0NK?=
 =?utf-8?B?MDc2YTh2MzhkZUlkZTlUTzZjUktvTVMvRUx3aDN0RVBSaDQ4WlllQnRrVVhr?=
 =?utf-8?B?VlBBa2ZpSWZ3RHJlZTgvbXpsTWlyWTA1VUxET05KU1dyRUZiL0RZeUNSTlVY?=
 =?utf-8?B?ZGtEWXBzTnUzSWtJdU9vUkxDRmZ0VDdtdGhnSVlDenZSbXE4YklvYkF1dytz?=
 =?utf-8?B?c2EwZXc1VE15bWZXcUNsOWllckFnREFLV3I5Wi9wb1QxM2svUi9vanh3ODBN?=
 =?utf-8?B?cUFvR0VRTlRISzB6V1d1QlRQVVlXR2Z4ai9udE5QREtmbG5ZazVXb3ltUWxT?=
 =?utf-8?B?SjdNTXowNHlFN2s4cFFzcUg3NFl2amhIRzBhaUlqOVlTbWN0MTlRaFFaSHBt?=
 =?utf-8?B?YXVkMmxOTnVyYkNaUUdrUnlwWERMbmE1UFl4Smh0aUZhblp4TTdJb0pnanND?=
 =?utf-8?B?bDIzM2labGZieDI0MkJJeU5yL0lsNTA0RkhBdUJ0MExxbGhrdGRFcDg3VGRn?=
 =?utf-8?B?SmZvZ3JmemlwaHVEYUFTYnFHOXNMTkJjTy9rY2tOd1FOVGo2UG5wRldmM1E5?=
 =?utf-8?B?akNvQW5wSG5sd1NWNjNLQWZmTlZoSFg2Nk1OUVB5ZTBNNkswdXVlUC9BUjlB?=
 =?utf-8?B?OFdtYURJUUZLMEpBUmhFd2FVYnljNGZSWXl4clFpdXZuUCtqSFFSeW9CMTZP?=
 =?utf-8?B?WnBzdi9XaS93eXVGNWR6UFVMcEVrd3JXSEkzRnFFMHVaY1ZsTExXOHVBTWNL?=
 =?utf-8?B?OENCY0phNmdqU2w2SkxKT3l3MHJCYzFqOVo4aWo1VjYxVHZjQ0pza1U5RkZ2?=
 =?utf-8?B?bFNwVFZYTzdzSFlmUi9MRjk5UkllcWxISWZEWHNUUnY1dnZBZmVFRXlaSXFr?=
 =?utf-8?B?NTlBTGhFNmlnMjFZM1pHSC8zVDdKU1RGMHFUaGsvRkpNVDlDeHQvdHBsMU5D?=
 =?utf-8?B?b0J0ZkQ5N2FTVTlJRmJlY3ZJV0xwTTRMWmtqYmxwV2VNd2pyU0dnakt6UmFW?=
 =?utf-8?B?VmZ6MFlaMjE1L3dpZ3J3RmtMSlFPdDZNUXVPQkZuVlpSblVqZFRQRjJERmNR?=
 =?utf-8?B?UXFlMmROejFaWmxMVHd6dmNuUW1CYy9UZmJWNzJVbkkwc0NvOFdUaEpkMHB1?=
 =?utf-8?B?SHE1Mk90ejJBeTdveCtCWkU2eVdkcjFNcXBJbkNKVzFyS0NLeDliVFF4TWZH?=
 =?utf-8?B?dHRiU1pDTHFiL1R4TWxOcVhMTFYzSVlBcDFhcmlBNVNMR1ZUemNGTUxJMUVv?=
 =?utf-8?B?Z2NLaEtGdndPa0VrTWRhcUhwU1FMZ1FocVhmTFFWUDV2eVpNVVNVTmtwbXNy?=
 =?utf-8?B?cEx1S20rYzdhK29mVHNDam85dEx0R0s0WWFWNU1aaWk0M0FReUcrUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8bf1bfc8-248b-43ca-e151-08df59f17f5b
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:49:47.0055
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qc8DF0O3LqRyNCbr4gRBeVhm4bl+pYdwkbksj6KP/21JOFmeKNxmqikp4ji7v6Me94kFkodxEcIHzzAVOjJz3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB835998

The clk core runtime resumes clock provider devices with the global
prepare_lock held (clk_core_prepare(), clk_core_set_rate_nolock(),
clk_change_rate(), ...), and rpm_resume() waits for a transition of the
device that is already in progress. The runtime PM callbacks of this
driver call clk_prepare_enable() and clk_disable_unprepare() on the APB
clock, so they need prepare_lock too. When such a transition runs in
another task than the one holding prepare_lock, the two tasks deadlock.
Any path that changes the runtime PM state of the CSR without holding
prepare_lock can be that other task: clk_disable_unused() and the
clk_summary and clk_dump debugfs files (clk_pm_runtime_get_all() and
clk_pm_runtime_put_all()), or the power/control sysfs file.

On i.MX94 the LDB is a child of the LVDS CSR, so no device link resumes
the CSR before fsl_ldb_atomic_enable() prepares the LDB clock. Unblanking
fbcon while reading clk_summary hangs on i.MX943 EVK:

  cat clk_summary                       echo 0 > fb0/blank
  clk_summary_show()                    drm_fb_helper_blank()
    clk_pm_runtime_get_all()              ...
      rpm_resume(LVDS CSR)                fsl_ldb_atomic_enable()
        imx95_bc_runtime_resume()           clk_prepare(ldb)
          clk_prepare(clk_apb)                clk_core_prepare()
            clk_prepare_lock()                  clk_pm_runtime_get()
                                                  rpm_resume(LVDS CSR)
                                                    waits for RPM_RESUMING

clk_disable_unused() takes the same path at boot. Toggling power/control
of the LVDS CSR instead hangs the suspend side, with pm_wq blocked on
prepare_lock in imx95_bc_runtime_suspend().

The clk core can't avoid calling into runtime PM with prepare_lock held as
long as the lock is global, see [1]. Prepare the APB clock once at probe
and only enable/disable it in the runtime PM callbacks, as done in
commit 048bbbdbf85e ("i2c: stm32f7: Do not prepare/unprepare clock
during runtime suspend/resume").

With the SCMI mailbox transport, clk-scmi implements gating in
.prepare/.unprepare only. To still release the clock during system sleep,
instances using runtime PM now unprepare it in .suspend_late and prepare it
again in .resume_early, around pm_runtime_force_suspend() and
pm_runtime_force_resume(). Runtime PM is disabled in these phases, so the
runtime PM callbacks can't run on an unprepared clock. If the clock can't
be prepared in .resume_early, still call pm_runtime_force_resume() to
enable runtime PM again, and fail runtime resume until a later system
resume prepares the clock. Instances without runtime PM keep the existing
.suspend/.resume handling. The sleep callbacks tell the two apart by
pdata->rpm_enabled, which relies on probe failing if runtime PM can't be
enabled, as done by "clk: imx95-blk-ctl: Fix runtime PM and APB clock
handling on probe errors".

At runtime the APB clock now stays prepared while the CSR is runtime
suspended; its power domain is still turned off. With the current System
Manager firmware this changes nothing on i.MX94 and i.MX95: the agent is
not granted state control of the APB bus clocks (DISPAPB, VPUAPB, ...), so
clk-scmi has no .prepare/.unprepare for them and the firmware keeps them
on. With a firmware that grants control, the clock is still released
during system sleep.

[1] https://lore.kernel.org/all/20240325184204.745706-1-sboyd@kernel.org/

Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
Fixes: 9678bc7661cb ("clk: imx95-blk-ctl: Add clock for i.MX94 LVDS/Display CSR")
Cc: stable@vger.kernel.org
Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
---
 drivers/clk/imx/clk-imx95-blk-ctl.c | 67 ++++++++++++++++++++++++++++++++++---
 1 file changed, 62 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
index d377273f2b6d2..8b859930c0849 100644
--- a/drivers/clk/imx/clk-imx95-blk-ctl.c
+++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
@@ -32,6 +32,7 @@ struct imx95_blk_ctl {
 	struct device *dev;
 	spinlock_t lock;
 	struct clk *clk_apb;
+	bool apb_prepared;
 
 	void __iomem *base;
 	/* clock gate register */
@@ -392,6 +393,7 @@ static int imx95_bc_probe(struct platform_device *pdev)
 		dev_err(dev, "failed to enable apb clock: %d\n", ret);
 		return ret;
 	}
+	bc->apb_prepared = true;
 
 	bc->pdata = of_device_get_match_data(dev);
 	if (!bc->pdata) {
@@ -461,7 +463,7 @@ static int imx95_bc_probe(struct platform_device *pdev)
 
 	if (pm_runtime_enabled(bc->dev)) {
 		pm_runtime_put_sync(&pdev->dev);
-		clk_disable_unprepare(bc->clk_apb);
+		clk_disable(bc->clk_apb);
 	}
 
 	return 0;
@@ -482,12 +484,17 @@ static int imx95_bc_probe(struct platform_device *pdev)
 }
 
 #ifdef CONFIG_PM
+/*
+ * Don't take prepare_lock here: the clk core waits for runtime PM transitions
+ * of this device with prepare_lock held. The APB clock is prepared at probe and
+ * only unprepared during system sleep.
+ */
 static int imx95_bc_runtime_suspend(struct device *dev)
 {
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 
 	bc->clk_reg_restore = readl(bc->base + bc->pdata->clk_reg_offset);
-	clk_disable_unprepare(bc->clk_apb);
+	clk_disable(bc->clk_apb);
 
 	return 0;
 }
@@ -497,7 +504,10 @@ static int imx95_bc_runtime_resume(struct device *dev)
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 	int ret;
 
-	ret = clk_prepare_enable(bc->clk_apb);
+	if (!bc->apb_prepared)
+		return -EAGAIN;
+
+	ret = clk_enable(bc->clk_apb);
 	if (ret)
 		return ret;
 
@@ -508,11 +518,16 @@ static int imx95_bc_runtime_resume(struct device *dev)
 #endif
 
 #ifdef CONFIG_PM_SLEEP
+static bool imx95_bc_rpm_enabled(struct imx95_blk_ctl *bc)
+{
+	return bc->pdata && bc->pdata->rpm_enabled;
+}
+
 static int imx95_bc_suspend(struct device *dev)
 {
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 
-	if (pm_runtime_suspended(dev))
+	if (imx95_bc_rpm_enabled(bc))
 		return 0;
 
 	bc->clk_reg_restore = readl(bc->base + bc->pdata->clk_reg_offset);
@@ -526,7 +541,7 @@ static int imx95_bc_resume(struct device *dev)
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 	int ret;
 
-	if (pm_runtime_suspended(dev))
+	if (imx95_bc_rpm_enabled(bc))
 		return 0;
 
 	ret = clk_prepare_enable(bc->clk_apb);
@@ -537,11 +552,53 @@ static int imx95_bc_resume(struct device *dev)
 
 	return 0;
 }
+
+/*
+ * Unprepare the APB clock only here, where runtime PM is disabled and the
+ * runtime PM callbacks can't run on the unprepared clock.
+ */
+static int imx95_bc_suspend_late(struct device *dev)
+{
+	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
+	int ret;
+
+	if (!imx95_bc_rpm_enabled(bc))
+		return 0;
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	if (bc->apb_prepared) {
+		clk_unprepare(bc->clk_apb);
+		bc->apb_prepared = false;
+	}
+
+	return 0;
+}
+
+static int imx95_bc_resume_early(struct device *dev)
+{
+	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
+	int ret, rpm_ret;
+
+	if (!imx95_bc_rpm_enabled(bc))
+		return 0;
+
+	ret = clk_prepare(bc->clk_apb);
+	bc->apb_prepared = !ret;
+
+	/* Only this re-enables runtime PM after pm_runtime_force_suspend() */
+	rpm_ret = pm_runtime_force_resume(dev);
+
+	return ret ? ret : rpm_ret;
+}
 #endif
 
 static const struct dev_pm_ops imx95_bc_pm_ops = {
 	SET_RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
 	SET_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
+	SET_LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
 };
 
 static const struct of_device_id imx95_bc_of_match[] = {

-- 
2.53.0

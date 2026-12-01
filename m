Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110032;
	b=sn1vW4MrcgdgBduqwNjMwHdDOT7I2X6h09XrRqjWWm2jF5dkUq8jsGNSUgKxwtN4NNQv
	 xOTjmqpSRzEJa4dx+pFtn5ImdckpYCQyF2AwKVcXE+taq8F3hQe8CptXIZZZd5tmMbVk3
	 Jj0FjUCK5+Ej8ihpuAAzac2sDRnX8sKBLq0lyV+4vF05cXEZKkMgQO5geZQQ39hQCIZaj
	 mQ1yjlwP8Et7BgNCNoJLp4bbTNVoczuuorRKn6Za7o01MtGowVwhrQT8fHhefNqTDgJ4u
	 wT+q9wTsSo8wWwU8NYL0MJcZW00tsGyMlwp6UTV7uSo3Q8s14LSP+vxAStSHwvqQGqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110032;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=78n6aVsCi8EH/R/3qI4vZL/ZkITgGtN8yXfKB1PIbXQ=;
	b=q1DoYO603ZkFjmSDc8HHfWm/23rapcloJQquaHvdHYUU+BlVCuYzcasUtSZDkWOHXALw
	 00Om06p6W5oAk7lKhDHeX/Du49aBchaz/InFh1ZzrseozOL2d2FEsTzjSfp8HCYlUOKIa
	 A6USehszsPmiw9c99X4um7nCjMPMYuI7eIJKO2pLpCowHOGvdLzra25SVuAx37Qz0bA6p
	 /QbLTIkhYqMqyM7fmkMPrqGdjWyrjKjC8c/Yw3ZMtSDIeAa/IyJaOVibAVDKDaGbgSVGA
	 TeLkhc+/ct5Oozd7kAJ+eJ2z/5X2KJD7tiDR1l35WTYMQNYbszO1SvxTQ/KMFEB5RSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=UcBWF+qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.27
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011027.outbound.protection.outlook.com [52.103.66.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2FE606A68C;
	Tue,  1 Dec 2026 07:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2FE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=UcBWF+qj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qnrh/Pbq51Q/0oe60Ek3j1PA/IMhGDj9zNAdPDhLfrcoDAqbB3W/VXA7mCpvUrqhY1ytKgNRPO9c8oHUk8jzpK8GdQE1EUHUpSqaAnP+Z+7+b3Lx9x96Jn+qB2Rk9Bcwa2ves9oef5aqXV0sTF4oLjgCiVqO7Zu5UWoZJ2tXnc3ftjYLsJU1S/3exkwJ5ZX/36xQttiROGTeRNxDKF3wzZ0y6OXgV/uurUqv/434ms3RDDwsDY7uvMRrnKmtBDa44MNCDR1mmJtiGCkPDeHC1QmUkmhFdt6qP8sc0m5iZx8EoSLx6YZ6ctEblaRMZo93mMJu0yyqW2ZrhFdRq1eyDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=78n6aVsCi8EH/R/3qI4vZL/ZkITgGtN8yXfKB1PIbXQ=;
 b=UXQnfLcS26BqFem1A67JoS2sfSz+XmfZn0H/O+n/oJIM2YQTQLRoAQC13wlLmauND0CQXk/Xgj50xyLTzRbtz0ZIWMfZLJgbK7b5JK+95sDjNAvE7/6Q8Mwhsv2+ZjgWmdMdDd5FymaN1doR2o3BVSd4BePZiipE+BHL+SDrwLFclDLu5rV7wiVvWcZOkI3wJBuBT0bASjN/8ZUCoqCXFeZLnfMrQLbZ9IbECQD04LY+Hhgx5epMZGhKDV1CxI87sLyB3TRgPRTT8uX6CJWcOTO2lxq3KbZdVvv1iq6aYIbqQ1/IWpseVjc5/gNT1sSqgCpsBCDJqSscBuA2A1dWEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=78n6aVsCi8EH/R/3qI4vZL/ZkITgGtN8yXfKB1PIbXQ=;
 b=UcBWF+qjjRNfZQYVXt7y/q3L5O21IlYVuiEgaT84v8X3cJPDx2Bs/7EdYxcArxuZ5p8sKbQNPabaVU67dYUbEvnawx/dHzYW2KprbumhwdrMuqxrW9ZtjmM3aZDtIxel15X+1logeUKJficxaneh6qW/oAn57mW9LItiEsZdDTpE+dIdEepPZBOiD1q30jKxk0NwU8rsc6t1vYHYKDtFqTBH854oQ2E3fPkqlz5BZP+omeeNEgm0mcEUBiCjy9nS4e833nHEILifteDnVEoyJ+9QVLYuN6FBPq9YqkVZTlLENMI6Gw1B72MzUU9qOpLqjoO7BwgL/K0vEgS3EqSvSw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB11925.jpnprd01.prod.outlook.com
 (2603:1096:604:239::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 07:27:01 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:27:01 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "nkapron@google.com" <nkapron@google.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"xu.yang_2@nxp.com" <xu.yang_2@nxp.com>, "mgr@kernel.org" <mgr@kernel.org>,
	"Frank.Li@nxp.com" <Frank.Li@nxp.com>, "farhad.alemi@berkeley.edu"
	<farhad.alemi@berkeley.edu>, Keisuke Tsukuda <tkdkei@outlook.jp>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH] usb: gadget: uvc: cap isoc payload at request size
Thread-Topic: [PATCH] usb: gadget: uvc: cap isoc payload at request size
Thread-Index: AQHdgWVbb1ttCbLMD06k9o+5pzmv2g==
Date: Tue, 1 Dec 2026 07:27:01 +0000
Message-ID: <20261201072659.94982-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OS7PR01MB11925:EE_
x-ms-office365-filtering-correlation-id: a21e1f7d-807b-43d2-0743-08df4f7c7dc3
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|4140399003|13031999006|38102599003|19110799012|31061999003|8062599012|8060799015|24021099003|25031999004|15080799012|5062599005|1602099012|10035399007|40105399003|52005399003|102099032|26104999009|4302099013|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?elcrY0RldmNEU3VxTGU3VFhLeVNvVi9xcVZheXN2TFArTytBWmFYMnJ5MU9n?=
 =?utf-8?B?M1lsUWdQSU96dlJIZGhaY0Z2VDE5elcvYzZOdFlReUlENElYUmowd0R5Z3hW?=
 =?utf-8?B?c042V1piMklhWUdlQWx0SExWNlFXcGZ4MEZxR3dLSFlEdTVzSnNFWlNjNVFP?=
 =?utf-8?B?eVNwaWt6TW0wVGtvRldUUFlpb3VUeWN5U2I0MHdLMjM2cDd2eWREbWRDRmJB?=
 =?utf-8?B?NzlTQzFNdmpGMUNoWloxZ2NLT2d5RUdhSEM1N3lWazhpcUp5MlhoT3FqT3BW?=
 =?utf-8?B?WE44WVRKVExvZGlIbzMvbjFDNGFNTkVsYkJrV3pmR0JERkRDQVBYUS9LN29h?=
 =?utf-8?B?ZkQ4eFlFSXcyOXMzYVh1b0NiUkxwYU56U2NoeGgzdk9nM2pBN1hMMktQVjFF?=
 =?utf-8?B?L0FYbjVUTVBCVU0vTWR3NnVQTmZieGI5MHZ5dlhPUVArVzJtVEVXTU9rbEht?=
 =?utf-8?B?OU5lcnMwbWFiQ0s3RXZQRU5yd0Fsc0FsUGlwWjJIU3ZwQ0tVc0hFS3dGRE14?=
 =?utf-8?B?SWZ6Y0RqQ1ZvS3A2cEUwTXVmY0VFM0E0a1ZuclEvckRnVnhXenpaRjV0ZGNp?=
 =?utf-8?B?VW5KdnpFL0pIa29CeStLbVBHenZBV1ZVcHpzWWZwa3hsYTRaWGN1ZHFnajg5?=
 =?utf-8?B?UWhFaGF4SHBCQmNWZ1BqOEk3ckZIbGgrQzM4OWx5V3o1MnhkRGQxdHBSMGJy?=
 =?utf-8?B?ODZtc0ZlWHMra1hodGRtN2hmSVVaZUlQd21XNnpNZGhmZ01YWEZRNVo2L0Y5?=
 =?utf-8?B?ZHlUTTBRM1JGekJ3R3lKMmNWYjl3YjdRbFhtajIzQWdLL1pHVEQ5Nzd0ajhn?=
 =?utf-8?B?bDZJQlZaaDhJZUNtZDRpUFEwNVo1WjBxV0pxOVMxMGMzc3Z6aHJHanM1WkZM?=
 =?utf-8?B?UG10Q2hJYU13cko3eXlVMC9ZbjI3N2ZLUmFpRUFiOG92UVd5UXJtbXVOREww?=
 =?utf-8?B?NXZiUm5rbVFaRDArcURIUGRzUUJUWFpiMXhWK2dSOFRrcHdSalp0aGpMUXJY?=
 =?utf-8?B?cDdtaDNYZHFVN0NVOHQ0K2NBeXg2R0xCZVBMWk9pWlB0RkxoMFBNaFIrV1Ba?=
 =?utf-8?B?MTlnZHJvK2RIU09nMHlrVnhRUVpwQ3kxanFVWVQ5ZmpQelQ2bDFOa1pyRU96?=
 =?utf-8?B?WUEwMG05TjZkVzFZeE5NMDJwRlRtbExKNXlPU1VISW5Ja3dYdEE3MVJKZzZp?=
 =?utf-8?B?Z0JUeDJsem55ZkZrR09tcFFTQjF6dW03QWxzdGpVakVlV05HMUxxOGZ6VjJR?=
 =?utf-8?B?MXJweHFwZEdnK0JSbG83bXRkN1RSWHNTY0daTUJNWDUySG5HMk5LZE14T0to?=
 =?utf-8?B?RHRZa2RPWUxmOXFNY2lBc1ZldDN6OUZWdjlRUW9pNklnR1lxVEtOTFphVkdU?=
 =?utf-8?B?U2c5RWFyaUl4bTlmMUNtZVJZRU0xNEd0d08vVHNpNUNPaXJ2cVZ0K0poWmdN?=
 =?utf-8?B?WE4zVUZEcCtjMlZhempEMTNtR2hreGEweG1OVFVwamFsNE9MUnNwL2RkM2dU?=
 =?utf-8?Q?PoubAALCCzak/TdmV4wRDjIqpKC?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SGQxcy9sSGpIdzB1cU41WFp3SHdQU2JpQnVrcEhaNGg3RXRBUHlGNGJuK2NR?=
 =?utf-8?B?dkRvcWtNdHRaYVNXd2wyRnRYaGszNGZlVk9DVW1ia0tsck5qYmp4UXh1M2dX?=
 =?utf-8?B?bW1ZZVZycWZoRkFtazFpQ2FOLzJtaS9zamlweE02OUhaZkZVL3FkVnpud1c3?=
 =?utf-8?B?d0ExUDlXUzVaakRiMWVDQklGalJhUzlwTDRsRzQ3N2g4STJDZzR2aDhTOG9W?=
 =?utf-8?B?ZFZsZXZtdWpMOW9jZDhHZ3hTak9TNG1sSFhUQzlBVUZrRWY4Z3lTR2Z0U09B?=
 =?utf-8?B?V01ONmdwRXdSS2l1Sm9UdVU1Z2ZVOFFxdDJWMGdUNmp3ZXJkeXBOSU5WL3Nz?=
 =?utf-8?B?cHRsQ1NmVnJocHJNNFNZeE5Hb2U2QmZReWRkREtvNVVnSThGWTFPTnNKTmRa?=
 =?utf-8?B?QUxpODdXWUF3QmdZUk8rOVVQOU9wUGR2dkFxeDdGZVBxRWNtSjg5NEJTcTh6?=
 =?utf-8?B?ZGdDMUM0VmxqeFQ0K3ZoMEF3ZGFpdHljYlpuVU5seWl3OE5pZy9raSsvd1ZD?=
 =?utf-8?B?dk9BZDdkMDBiN2p1OE55clJjdWJSdTZCRE5rWHhIRFRGVHg3Ui9uT2FGbUJM?=
 =?utf-8?B?L3lCSlVkUzlacXVaN2FGMUhzYlZpMCtPaHBabFJNSi9OanVzQmZHem1GOFRq?=
 =?utf-8?B?b2tDUFNtd1ZKdzdpK3ducGZkeEpQU0pVTFNCSWludlg3a0NYcnpLNEZuVXV0?=
 =?utf-8?B?VTJiNkpzT2VieVo2anRPazl0ei93VFlWeTNaeWlIMHRnZjNYK1BCcndCc0dT?=
 =?utf-8?B?N2pHNFl1SXgyYzB6MUhNVnB1Ri9pbCs5OEVKUlROWVpWZGYyU21tejNma2FG?=
 =?utf-8?B?L2JTc1lzQy9QOEFncHhZeFc4VUZsc3pZeXZNU3ZkaGpxcjZzOTZwbkU5Umk1?=
 =?utf-8?B?c0JNdzJJR3Z4L2E2YUVuRVdRc3dqRFhzdzN4RlljUUtwWXpBUFR0S04vbzlJ?=
 =?utf-8?B?K251eWRYZUI0bUZLeG5ERGJWczVGajhoa1ljczVxRWJKam9lVko2VXRFNXB2?=
 =?utf-8?B?OXBEUXMxRCt6L2R6SnYrQys3SE5BcSsxcDI5eFlWTzVLZjhLVjc2QU1FVDRC?=
 =?utf-8?B?alRJQ2ZyaHJZbSttb2dlZnZZbVFUbXcrRVdPenFxOGpicE1UbUhNLzZ2R1Vk?=
 =?utf-8?B?UkhhR20xQm9NeTFUZFNhZGhnSDNwdmx5Um1PUC9ra2JpN3Y1RTBKNWlqaW80?=
 =?utf-8?B?S2drN3BnSWF3dkphY1FIZ25zazVOQ3JnL1RvN2QvU2JRM09lV1JWVHl2b3VY?=
 =?utf-8?B?NUF3TU9KMENYUGJwdFpjVEVRZTUxUjQvbU53Nk0yVkhCdG0xNkxWRWgrWmox?=
 =?utf-8?B?b1hhRXBuM0hYMlpvUDVlVmRHalRzSU0xZXRzcXF0SkhwZnFuVk1CTHRLRGtW?=
 =?utf-8?B?djhsNWRCSjd1bTA2THdEUi8wYjRURm5SbDNKYlE4bkxoZ2ttMmh5NEluOVN6?=
 =?utf-8?B?d0FUNlo0N0ZTdG9ZejRMdWQ4YUVJNVdQMjJCRFpjU08wQnRmVWErS2NjRnph?=
 =?utf-8?B?cEVLd1dlNGpqK0Z6bEh2U0JIUEliYzhaYWJxbW5iNzdrVzZjcnlFdVdjbEZn?=
 =?utf-8?B?M3ZzYkFhSG9jMUxEdVRjMmlwS2pZY0pFMXFFWXJ5R3FLdG54bndyZCsydTVB?=
 =?utf-8?B?VkFZUk1QVDJoMlpndUI0UnRoZG9OSWR1dnRNbzJ0MmR5Rm5CYlpLbkllWTcz?=
 =?utf-8?B?R29IQkN4Mi9HeUI5WE5Yc0kxekZmWTVxNjExZ25nY1R1YUV2NGIyRmNIMDVP?=
 =?utf-8?B?Z2JKNXJ0OFl6YSsrV1NQbnpoYkNERlBmVURHS28zTjVzWkQ2anV5K21sSng5?=
 =?utf-8?Q?18PUI0v0MEovbXwGBehT+VeQitl21FOBKIf6c=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: a21e1f7d-807b-43d2-0743-08df4f7c7dc3
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:27:01.3447
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11925

dXZjX2J1ZmZlcl9wcmVwYXJlKCkgcmVjb3JkcyBhIHBheWxvYWQgc2l6ZSB3aGVuIHVzZXJzcGFj
ZSBxdWV1ZXMgYQpmcmFtZS4gSWYgUUJVRiBwcmVjZWRlcyB0aGUgZmlyc3QgU1RSRUFNT04sIHJl
cXNfcGVyX2ZyYW1lIGlzIHplcm8KYW5kIHRoZSBwYXlsb2FkIHNpemUgaXMgc2V0IHRvIG1heF9y
ZXFfc2l6ZS4gVGhhdCBmYWxsYmFjayBhdm9pZHMKdGhlIGVhcmxpZXIgemVyby1kaXZpc29yIGNh
bGN1bGF0aW9uLCBidXQgU1RSRUFNT04gY2FuIHN1YnNlcXVlbnRseQphbGxvY2F0ZSBzbWFsbGVy
IGlzb2Nocm9ub3VzIHJlcXVlc3RzLgpBZnRlciBTVFJFQU1PRkYsIHJlcXNfcGVyX2ZyYW1lIGFu
ZCByZXFfc2l6ZSBhcmUgbm90IHJlc2V0LCBzbyBhCmJ1ZmZlciBxdWV1ZWQgZm9yIHRoZSBuZXh0
IHN0cmVhbSBjYW4gYWxzbyB1c2UgdGhlIHByZXZpb3VzIHN0cmVhbSdzCnJlcXVlc3Qgc2l6ZS4K
ClRoZSBjb3B5aW5nIGlzb2Nocm9ub3VzIGVuY29kZXIgdXNlcyB0aGUgc3RvcmVkIHBheWxvYWQg
c2l6ZSBhcyBpdHMKd3JpdGUgbGltaXQsIHdoaWxlIGl0cyByZXF1ZXN0IGJ1ZmZlciBpcyBhbGxv
Y2F0ZWQgd2l0aCB2aWRlby0+cmVxX3NpemUuCkZvciBleGFtcGxlLCBhIDMyMHgxODAgWVVZMiBm
cmFtZSBhdCBhIDY2NjY2NiAoMTAwIG5zKSBpbnRlcnZhbCB3aXRoCm1heF9yZXFfc2l6ZSBvZiA1
MTIgYnl0ZXMgY2FuIGxlYXZlIGEgcHJlLVNUUkVBTU9OIGJ1ZmZlciBhdCA1MTIgd2hpbGUKU1RS
RUFNT04gYWxsb2NhdGVzIDIyOC1ieXRlIHJlcXVlc3RzLiBUaGUgZW5jb2RlciBjYW4gdGhlbiB3
cml0ZSBwYXN0CnRoZSBhbGxvY2F0aW9uLiBPbiB0aGUgb2JzZXJ2ZWQgZGV2aWNlLCBzdHJlYW0g
c3RhcnR1cCBwcm9kdWNlZApsaXN0X2RlbCB3YXJuaW5ncyBpbiB1dmNnX3ZpZGVvX3B1bXAgYW5k
IHV2Y2dfdmlkZW9faHdfc3VibWl0LCBmb2xsb3dlZApieSBhbiBPb3BzLgoKQ2FwIHRoZSBwYXls
b2FkIHNpemUgYXQgdGhlIGN1cnJlbnQgdmlkZW8tPnJlcV9zaXplIGluIHRoZSBwdW1wLCBhZnRl
cgpyZXF1ZXN0IHNpemluZyBhbmQgaW1tZWRpYXRlbHkgYmVmb3JlIGVuY29kaW5nLiBUaGlzIHBy
ZXZlbnRzIHRoZQpjb3B5aW5nIGVuY29kZXIgZnJvbSBleGNlZWRpbmcgaXRzIGFsbG9jYXRpb24u
IFRoZSBjb21tb24gcHVtcCBhbHNvCmFwcGxpZXMgdGhlIGJvdW5kIHRvIHNjYXR0ZXItZ2F0aGVy
IHJlcXVlc3QgbGVuZ3Rocy4KCkZpeGVzOiAyZWRjMWFjYjFhMjUgKCJ1c2I6IGdhZGdldDogdXZj
OiBmaXggcmVxX3BheWxvYWRfc2l6ZSBjYWxjdWxhdGlvbiIpClJlcG9ydGVkLWJ5OiBGYXJoYWQg
QWxlbWkgPGZhcmhhZC5hbGVtaUBiZXJrZWxleS5lZHU+CkNsb3NlczogaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvci9DQSswb3ZDaDV1T2dCNUNRbTVlcVpGb1dFMTFVcXM0PXQ0eUVTLTdFMV9vSDYw
SHRhS3dAbWFpbC5nbWFpbC5jb20KQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKU2lnbmVkLW9m
Zi1ieTogS2Vpc3VrZSBUc3VrdWRhIDx0a2RrZWlAb3V0bG9vay5qcD4KLS0tCkhhcmR3YXJlIHZh
bGlkYXRpb246IFJhc3BiZXJyeSBQaSBDTTQgKGR3YzIpIHRvIGEgTGludXggVVNCIGhvc3QsCjMy
MHgxODAgWVVZMi4gVGhlIHVubW9kaWZpZWQgbW9kdWxlIHByb2R1Y2VkIGxpc3RfZGVsIGNvcnJ1
cHRpb24gYW5kCmFuIE9vcHMgYXQgc3RyZWFtIHN0YXJ0OyB0aGUgcGF0Y2hlZCBtb2R1bGUgZGVs
aXZlcmVkIDEyIGZyYW1lcyB3aXRob3V0CmFuIE9vcHMuIFRoZSBmaXJzdCBjYXB0dXJlZCBmcmFt
ZSB3YXMgZGlzcGxhY2VkIGluIGl0cyBsb3dlciBwb3J0aW9uOwpsYXRlciBmcmFtZXMgd2VyZSBp
bnRhY3QuCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2Y192aWRl
by5jIGIvZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2Y192aWRlby5jCi0tLSBhL2RyaXZl
cnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdmlkZW8uYworKysgYi9kcml2ZXJzL3VzYi9nYWRn
ZXQvZnVuY3Rpb24vdXZjX3ZpZGVvLmMKQEAgLTY1MSw2ICs2NTEsMTEgQEAKIAkJCWJyZWFrOwog
CQl9CiAKKwkJLyogQnVmZmVyIHBheWxvYWQgc2l6ZSBtYXkgcHJlZGF0ZSB0aGUgY3VycmVudCBy
ZXF1ZXN0IHNpemUuICovCisJCWlmICghaXNfYnVsaykKKwkJCWJ1Zi0+cmVxX3BheWxvYWRfc2l6
ZSA9IG1pbihidWYtPnJlcV9wYXlsb2FkX3NpemUsCisJCQkJCQl2aWRlby0+cmVxX3NpemUpOwor
CiAJCXZpZGVvLT5lbmNvZGUocmVxLCB2aWRlbywgYnVmKTsKIAogCQlzcGluX3VubG9ja19pcnFy
ZXN0b3JlKCZxdWV1ZS0+aXJxbG9jaywgZmxhZ3MpOwo=

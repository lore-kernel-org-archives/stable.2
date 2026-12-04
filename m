Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796367778;
	b=R8FvPrAEXiuzPnnTtFQPd0d8K+0xnUoC9qRLPPKTM4SaWdAvPfvyM09k+TayVTlJggaM
	 P7GYe5JOyuCI85pUJIKCQVZD8yIqfs6MAdI7kvX9SZqXAoyU0lpkcL8d0uiXKobrQjXSP
	 4t/0apV8mvIekCEr0soXdYJBTC7DN5kNakOEdDDm4NFUASpAKUqRIllyrNke6KnbLEb+3
	 AUBHvRfwGKBVzD9SD95zkFeGTKAbvkV7LqPiNOAHcVgFoozFITNHR5nlSl87us9jwhYM8
	 n/8XJeN5ACiFvuAK9HlSZdZex8S7lge1Y6z2YXqNhY6pDF33qVs+lVfFkt3g7uLCyUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367778;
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
	bh=gIyiizYtvMJ2DS/pEZ+Zgw+CgAfL4D5LSftrUfiqAT0=;
	b=S+w1OZY4w7rj6k0wn+rOXaooHTjnu19MeoQuZrQMSr+lQ2itB1QI82WjM704u54d86Hq
	 iclC7/8jOO5JUaOPAmzf5li0q8XDYAqChac1hXF6TZH/BeHuXu30SSn1egsTgvWFuXYYJ
	 lFVagCDhFLThpHsGf5mVgUOEj85/JRo7BE+76OguqzociSR9iHUYxhJOLYrkYyGNonGAq
	 eq4qTa39y2q8yOcLKbfqgXLYOUk/H4Q6RZPynVob+I5SrWpjQNO9Qq4qvKhudpq7Gs/KP
	 C/0vDGuleRnPOi0C5qQVBQufTah7VH2X3Gn6Y/LHm7i8TxLqPDYa66+1XvtbQwJhQlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=oAB3527q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.25
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011025.outbound.protection.outlook.com [52.103.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A641A606A322;
	Fri,  4 Dec 2026 07:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A641A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=oAB3527q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UDaLfTXd1gh0LVwry5xsUT7rpP9xWQ+7wi07TQNA/oyl/2I6ntQAXOHpjW7nSxXHz5iV7D060W6BmzRK6PfASvfNV5UHrfCOFGrfCIz8fLF9W4/ANp7GhMfMcfvh7DUwN0SOKI/7GxNHU/IrphtuEUFGMM2grLu47QUliQWgg3O33yQ2h34LuaICEDOMijMQMNJ+X4pinKMQl/+xd8VIoXBlgHk9vsUWO3PqX+qr3FZH24mOsJFdJ2UW15eahhh1YY//nat+EKBfEKRrq4XCRlD1xhnwRCYokfAl2MJFTGcHc4hqXr5ZBRMQpfIKpVybkHD3B3ThYUYRqCuNZtNv5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gIyiizYtvMJ2DS/pEZ+Zgw+CgAfL4D5LSftrUfiqAT0=;
 b=dQhqz4g+tMl0QIAuu06Az/nuEICgaLGwLqwRz9aQ9LWWTWTmqNSpEC46heusN3wk1FLD+DMZ2XQto7Geu50/2LKiHfSkbwtQEHN1CKuRBQnYGt0R/eXmB24PcE93JZrmM+LRTOZ4AJJumm/atqSCbfEepwDWOJjCiX0v5dDQjakx17if6AwYcnrRe14PxPJ6kusRvP3YoWzIM77E3O5EwN470JgOolGeXq6HkX2l7iwHvWzzApe7T0MHoI1C+KIkfoASValpPHv5Z7rq6PCJFUsxP0t7rIlF7WT2cSf1COK49f499oNfUf+14b2cMakDx0TxM352zWPTmuAUl9XS9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gIyiizYtvMJ2DS/pEZ+Zgw+CgAfL4D5LSftrUfiqAT0=;
 b=oAB3527quyGC8f8m8h6z4/vqklN4V77LHOEBxemB9BTHI2JrLVN9g/G6vz3T+o/L6uU1eHcgWzFwPqbuXwN/GkUX7LCK95B58x8XqvhAhgHbNEiw2lR9Gjr/xXtAv+TM4xMwD7Kgoj2RBlU4q4NwU9dSQx6/THu62NjFKipOFXoOV/aRxLIUFO72TcliEKca9MTjVsmR0tvZwlP/zID7RyIl4HH16heEmFt2BCyqRZ+ha251nEXCkCzM2cvDe/J9cQ1Z5gZz3iwc8IJOERo+PqYw0D4iUtrDvZqPb8mNRqrLRT/3JFe9WdsBl1gSnczrRL2vK+6cyfdYJGhDtu+plQ==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TY7PR01MB15796.jpnprd01.prod.outlook.com
 (2603:1096:405:2c4::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:02:47 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 07:02:45 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "nkapron@google.com" <nkapron@google.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"liuc63@xiaopeng.com" <liuc63@xiaopeng.com>, "mgr@kernel.org"
	<mgr@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH] usb: gadget: uvc: preserve the interval on rejected S_PARM
Thread-Topic: [PATCH] usb: gadget: uvc: preserve the interval on rejected
 S_PARM
Thread-Index: AQHdg712n627ZEsRAkiIur0G6KObtw==
Date: Fri, 4 Dec 2026 07:02:45 +0000
Message-ID: <20261204070239.61791-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TY7PR01MB15796:EE_
x-ms-office365-filtering-correlation-id: 77aa47a9-d137-48f3-90e3-08df51d49929
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|51005399006|5062599005|15080799012|25031999004|55001999006|24021099003|12121999013|31061999003|4140399003|38102599003|8060799015|8062599012|19110799012|25010399006|440099028|26104999009|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?dFVjY0hOKzhKNWVUMUp6NUsyWkVrejkwZUZVRXFqcVpXeHV3YWJtaW9mMkYv?=
 =?utf-8?B?RnJMdU1IeC92cElLQU44RUpkbERrQnB2b0VSUjc5QXl3MGdOWHNNbDE0SW84?=
 =?utf-8?B?cDY1bS9RcnIyTG5FSmo4aGpEMzNwZUVNSmlOSW5JNTRzdnZxNnMwSXdZOXc0?=
 =?utf-8?B?YWtwaGRjcjN3MjE2UmpoSEtDSjI3WFp0VGxoREY2NHZVbjJPK3BCUWpTVmRK?=
 =?utf-8?B?c3dRbFdoUTJTMWZxVi9hbGdRT0ljanRiUUZseEtPd1N2NVQwSTZtRFFJUngx?=
 =?utf-8?B?UmFudzJaUllnU2lmSXpuczMxNzFid2p5Q1JGeGUrVDczZEppb1ZHZ05UMmtQ?=
 =?utf-8?B?UWJYd0pTSWc0M2FyY0Ywb05VZjlpYzlaVnJUQzUyd0p3aDUvTVA2ekZmUzR4?=
 =?utf-8?B?QUkrSXV6WFlKT3IxZlUrOUxCWnQxbHI0bGNDY0VJYkdrVytLTW5KM2I0dVJ3?=
 =?utf-8?B?SEV6Vnd0QnlTRWRaV0RNUyt5RUF1bUNKT1A2WFFvMjFsUGFJa2NheFJKN253?=
 =?utf-8?B?MGEwVEYyWTJlQlZFOWxndWpCdEJTajNXODRvekdjVklMcGZLeUk4Ti9OdXR1?=
 =?utf-8?B?UjZCa2dkNng0N0JSb2p2WCt1UllnZVpsOStmY3M4TVdyaVl6YkxqNjIxMjh2?=
 =?utf-8?B?ZzZNeFhtNm8vcXpvQWlkUzU4L0pMZ2xWcTlZYWRKM3VmejNWbzhoQ1VYa2Jx?=
 =?utf-8?B?MW5ENnVaM1ROSkZpVmN5cFpncWdLZ0lycjhOZlNnbVZQdzd0b3VtU0t3R3d1?=
 =?utf-8?B?ZjZ1Q2JlR0c0UVVFMEhtNGlZYlhweVJkbkh4NUpHRnczaFVJVGF0cWxWS3lN?=
 =?utf-8?B?RyszS3lVUEZrQWtTVUw4VGVMbklnVitueitOeDFqTG9lTXk1UmZ0YUFnbDJS?=
 =?utf-8?B?Z1o3aVpPOHh1MXViZGtOb2I1WWV3eXdBNVh5YWpMY1JYa0ZoaTZRWHUrY3ov?=
 =?utf-8?B?VzhXa2pzdWg2NjNCWklFZ2p6V2JyZlk1QkZqelFRMlRWTllJcmJpVXlWeHdi?=
 =?utf-8?B?R0sxOFRoaFZya0M4TW9CSVMrTTh3dGtITW1yckNZK0N5aXdTVVREdWRqcFcz?=
 =?utf-8?B?ekJPVmlQN1Y4N0g5czdnR28yMUxDTmFZdnVXNTNNM1lqZ3BwYWJRUC9NMWE5?=
 =?utf-8?B?aytBT2xETWtJeEdzUEZIU2d5YXBRYU0xUmpLTzhKOEdURGRLSCtEWUFqR2Ux?=
 =?utf-8?B?YXJWQU45R1FMdHI5ZmhLSlNWN1RHb2hOWTJHRmluMFlDYWV6UW9nTVZTS2Rx?=
 =?utf-8?B?MnBwUVU1Q1pEaEdReEVTNnNraU5hWHFZTFVEay95ZVdFdlZLUXdQSWlMa1FZ?=
 =?utf-8?B?SXh0ODhVSmlCak51dEpBbkYyRjUrTUc1SXF1ek5Zcm1Ta2M3anJ6anpJQVl1?=
 =?utf-8?B?am5LYTN6RW9KSG1YcjFJMXZGQlRnNmlBOTBpZklyS1ZPRHJvUS9hNVlvSTdG?=
 =?utf-8?B?eVRxRFJDcFg1RGplejN5SHhiamFQOUNYMmFwOW5EaS9EVmptOVFHRU9BMTJr?=
 =?utf-8?Q?EvK95A3lmoySCbAKDkJn4TkkANm?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SmNPdW4xRmppd2VwNWJMWUpCVFRPUWNDMUR1dS9TRkNhWHFZMktpbUx2cyt1?=
 =?utf-8?B?NjUvMUxzYkplSXpWUmJVbjR0THl2ci9GcVpuM01WN3o0bHZFRTg4blRkSyt1?=
 =?utf-8?B?dHlOb252WFp2ZlAzTjJ2Tmhyaysxb1pXeTAwbm9tRW5UZW5pcUsxVHlqcitH?=
 =?utf-8?B?cXV0a2ZlNmR5Qy8rNFJzUkRCam9oK3lVdm9nMXZvVnZoYklJZ1I0TUxJOUNF?=
 =?utf-8?B?YzV6TENiNmh3WHBKTzlkby9zVHRQMU80bDVEUVBBdUUreWtTNW03VVlKUklx?=
 =?utf-8?B?RlMxWjNRRHhscW1BamdzZjZ5SjBOZnVZcExwaWdkcTczOHhEa1dKR08rbVF3?=
 =?utf-8?B?N2thdW84YTdCY1lrMGpuS3ZIZzdJUmFybVRwekNIZ2lrd3ppeUZlaUIyd3ha?=
 =?utf-8?B?SDAwVUl4V2tRZnVTNW9RSmlNRm1wUFZ0aDNlZTVJbmQzUHlYR20wT1hjMzY5?=
 =?utf-8?B?M0RvcUw2cUlNUWRzMTNOUHNLaDEvMHczdXk0RExRZEl5MDV3MEQ1Y0FjcU5E?=
 =?utf-8?B?c1BjWm5xVW5QbUhoVEpZaVhSMGtPVDQyNUNvdjF1S3BubCtTbmdrY29hN2xy?=
 =?utf-8?B?WWhEVys5M00wTXBOZjlEU3ZKVWh3WkR4bC90U3NSbFR5NjRrMWd5TldBNzZM?=
 =?utf-8?B?dGIvM0k3TFpzcmFSNmZnckgycC9VZmxaU2U5MFhVYXpOdlI1OTBoTjlBOER0?=
 =?utf-8?B?REVsNzROU0Mxd3ZuOWJRWUdZNkhUQjIzeklaR2FjZjdZbHNlVnFHa0puZ3Ix?=
 =?utf-8?B?QzNHZE1iVUEyQlNzd2hjSVkyaW50VGhUOVNSZ3U1cnpRTzUvSTRhNFliUXhG?=
 =?utf-8?B?NnVlUEVyNTI4cW5LU3VLM2lnL2RLZGlmemRpNVVQUUx5ZU1zK0dRM003Nm1z?=
 =?utf-8?B?c1A0QjkvMVRGa0JSclU1ZENWdE95M3p4c2VEYXJWeW05ZDBHNG9ybFAxbVJB?=
 =?utf-8?B?NkJIS09SQVBhc3ZkNXFQRjRHY1lyaUowS3ZJU1llZWtkdnpsOXFYVll5Qnp4?=
 =?utf-8?B?c29vR3lJMWZPTE56Ry9yVStkVlc0K0VlMVpVdkxaTXd2OCtEQmNmOFNJVS9K?=
 =?utf-8?B?aWV2TFRwUTBmc0NLNTI3S2JEMDZzMXJuQU5WbDdtSm4wSXhldGNDSHlGRk5D?=
 =?utf-8?B?QU5wS25XMXdTRTFPOTFaVVFmWUhGdmVNSkJOdTY5Y2dyeW9iZG5Sd3NEVUVW?=
 =?utf-8?B?OFJzT241Y1N5VlByTHdhRzFvbzNIMXdCV2NBWmJQYTFqb1laSzdDR3JDdFFq?=
 =?utf-8?B?RHM2ajhtcmNReW5UZSt1Z2h5aWtoTmoxaHEzM3V0UnE1WkxpVFg0K013TFBl?=
 =?utf-8?B?TXJvMWE3MFAyVVNiNEorVmo2QWIva1RQeUNoMGMrcGZJWmRnemJPZjlrU0Nu?=
 =?utf-8?B?WWQwdE5CRjU3d3BuRk1XM0dmQ2tMdkRQVnJGKzNpclRRM1BRR3YrcEI0aFRZ?=
 =?utf-8?B?L1l5SmFCbTUxdlU0eEhXMHlNOTh4NVZNZGk4VkhyQVhQRG1xZ1FyRUlYQ2Vj?=
 =?utf-8?B?enBNNE1GeEsyV2lFc0wyNUhNZG1iQnZRZjIwTUNMaU40V2J6b09zd1laTnJX?=
 =?utf-8?B?UUE5Z3BtKy9TQmxMZ05EVWtYWTZJQmVrMHNCRjk0Y0x6ZzNTOXFVK3Zjd3Jx?=
 =?utf-8?B?UXl6NGFsSjRaYkRKczBCbElhYXlPNXJZK2N0WWRWOVJPbnN1bmxWYmZTbEtK?=
 =?utf-8?B?UWhqNGQrQlFNYjkzUGNFSWdLSTdCWWZDNTBZMzcybUJsdTNGOXRnUWxaYm1q?=
 =?utf-8?B?bmQxRjlIRk90N1pURlpXV2ZjUyszZngwdGM4cklXQnJDWUIxdGRGT3VScGNt?=
 =?utf-8?Q?lDqeHLB9Q0E2N9DY5FeQ8RXZ5Fc5XNMZaPoq8=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 77aa47a9-d137-48f3-90e3-08df51d49929
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 07:02:45.3477
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB15796

Q29tbWl0IDA4N2VkMDgxNDVlNCAoInVzYjogZ2FkZ2V0OiB1dmM6IHJlamVjdCB6ZXJvIGludGVy
dmFsIGluCnV2Y192NGwyX3NfcGFybSgpIikgYWRkZWQgYSBjaGVjayBmb3IgYSB6ZXJvIGZyYW1l
IGludGVydmFsLCBidXQgdGhlCmZ1bmN0aW9uIHN0b3JlcyB0aGUgY29udmVydGVkIGludGVydmFs
IGJlZm9yZSB0aGF0IGNoZWNrLiBTX1BBUk0gd2l0aAp0aW1lcGVyZnJhbWUgMC8xIHRoZXJlZm9y
ZSByZXR1cm5zIC1FSU5WQUwgd2hpbGUgbGVhdmluZwp2aWRlby0+aW50ZXJ2YWwgYXQgemVyby4g
QSBsYXRlciBpc29jaHJvbm91cyBTVFJFQU1PTiBjb21wdXRlcyB6ZXJvCnJlcXVlc3RzIGFuZCBk
aXZpZGVzIGJ5IHplcm8gd2hlbiBzaXppbmcgdGhlbS4KCkNoZWNrIHRoZSBjb252ZXJ0ZWQgaW50
ZXJ2YWwgYmVmb3JlIHN0b3JpbmcgaXQsIHNvIGEgcmVqZWN0ZWQgcmVxdWVzdApsZWF2ZXMgdGhl
IHByZXZpb3VzIGludGVydmFsIHVuY2hhbmdlZC4KCkZpeGVzOiAwODdlZDA4MTQ1ZTQgKCJ1c2I6
IGdhZGdldDogdXZjOiByZWplY3QgemVybyBpbnRlcnZhbCBpbiB1dmNfdjRsMl9zX3Bhcm0oKSIp
CkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25lZC1vZmYtYnk6IEtlaXN1a2UgVHN1a3Vk
YSA8dGtka2VpQG91dGxvb2suanA+CgotLS0KVGVzdGVkIG9uIGEgVGlua2VyIEJvYXJkIDNOIChE
V0MzKSBhdCBTdXBlclNwZWVkLiBCZWZvcmUgdGhlIGNoYW5nZSwKU19QQVJNKDAvMSkgcmV0dXJu
ZWQgRUlOVkFMIGJ1dCBHX1BBUk0gY2hhbmdlZCBmcm9tIDEvNjAgdG8gMC8xLgpXaXRoIHRoZSBj
aGFuZ2UsIFNfUEFSTSBzdGlsbCByZXR1cm5lZCBFSU5WQUwgYW5kIEdfUEFSTSByZW1haW5lZAph
dCAxLzYwLiBBIHN1YnNlcXVlbnQgMTYweDEyMCBZVVlWIHN0cmVhbSByZWFjaGVkIHRoZSBob3N0
LgoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdjRsMi5jIGIv
ZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2Y192NGwyLmMKaW5kZXggZTliOTI4OGM1Li5j
YWQ4NmMzNTYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdjRs
Mi5jCisrKyBiL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdjRsMi5jCkBAIC0zNTks
MTkgKzM1OSwyMSBAQCBzdGF0aWMgaW50IHV2Y192NGwyX3NfcGFybShzdHJ1Y3QgZmlsZSAqZmls
ZSwgdm9pZCAqZmgsCiAJc3RydWN0IHV2Y19kZXZpY2UgKnV2YyA9IHZpZGVvX2dldF9kcnZkYXRh
KHZkZXYpOwogCXN0cnVjdCB1dmNfdmlkZW8gKnZpZGVvID0gJnV2Yy0+dmlkZW87CiAJc3RydWN0
IHY0bDJfZnJhY3QgdGltZXBlcmZyYW1lOworCXUzMiBpbnRlcnZhbDsKIAogCWlmICghVjRMMl9U
WVBFX0lTX09VVFBVVChwYXJtLT50eXBlKSkKIAkJcmV0dXJuIC1FSU5WQUw7CiAKIAl0aW1lcGVy
ZnJhbWUgPSBwYXJtLT5wYXJtLm91dHB1dC50aW1lcGVyZnJhbWU7CiAKLQl2aWRlby0+aW50ZXJ2
YWwgPSB2NGwyX2ZyYWN0aW9uX3RvX2ludGVydmFsKHRpbWVwZXJmcmFtZS5udW1lcmF0b3IsCi0J
CQkJCQkgICAgdGltZXBlcmZyYW1lLmRlbm9taW5hdG9yKTsKKwlpbnRlcnZhbCA9IHY0bDJfZnJh
Y3Rpb25fdG9faW50ZXJ2YWwodGltZXBlcmZyYW1lLm51bWVyYXRvciwKKwkJCQkJICAgICB0aW1l
cGVyZnJhbWUuZGVub21pbmF0b3IpOwogCi0JaWYgKCF2aWRlby0+aW50ZXJ2YWwpIHsKKwlpZiAo
IWludGVydmFsKSB7CiAJCXV2Y2dfZGJnKCZ1dmMtPmZ1bmMsICJJbnZhbGlkIHplcm8gaW50ZXJ2
YWwsIHJlamVjdGluZ1xuIik7CiAJCXJldHVybiAtRUlOVkFMOwogCX0KKwl2aWRlby0+aW50ZXJ2
YWwgPSBpbnRlcnZhbDsKIAogCXV2Y2dfZGJnKCZ1dmMtPmZ1bmMsICJTZXR0aW5nIGZyYW1lIGlu
dGVydmFsIHRvICV1LyV1ICgldSlcbiIsCiAJCSB0aW1lcGVyZnJhbWUubnVtZXJhdG9yLCB0aW1l
cGVyZnJhbWUuZGVub21pbmF0b3IsCg==

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797296437;
	b=pnl4fbN3RusJb04wthmLS52Vb6Cz6OEGEL1xV24EGSCCihEyqVBZhK/B2d9GhF7jzcOC
	 K6/f80IE1/BktVk3+GCvByUygaUyv+4sgGNidprky3v9rfJQBwI7HgeyQL3N5wEMelQUC
	 YnNB5XhZ3bEE9K53PzhsBJ29EWMfBLWwjlqttHAt28bIA1k200fK6jGXJttnh38d8Yyll
	 nnnrTiRHMP86k/X64L9chyNy2Ck+k8niwQR/cNoLIqcdE21Zch/WV9qxnNPEhOOfRWo4d
	 IDRE0SYYH7dTVDcvJYYdQTA5YpZ7VEQLYQV2ZIZE19kIY3mfI83k0pVexEelRUV4frA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296437;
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
	bh=IoUTfErlkCxlTZyRc4+asNbv5YHptarVBurmdBerg6k=;
	b=HWquJKO+muWmyeNui3FC2ACTCh4MhF5JTikWJF4ybTW51tSMbd8zh+GM+jbSLSmTDnz8
	 xvnyfvHKh922DuVqWLltdPtwFd4ykEBjUvP0gEZyRWfLVnkk6CQuO+kv0hZvCqB4iH5IJ
	 k9YBXtDZ7PtTKcyuAdpy0oIVjpW5P4CK9UdwLp+HoH0u6c2oyMB+X/IIFxI1XHAoYkplz
	 NJxErhyZl3odQy+gh7QKiQaaYAUSK3o8cSfmutlPQfKlmjx+d5ilgbzXXxMfcpQXF2sFY
	 eWB3x/xNkTq+0/d81moFkDkXQVYihuJhTcIRm4/TX+vZSj1LKi6S9th6LzRbleiTX4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=UywE48by;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.5
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010005.outbound.protection.outlook.com [52.103.66.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127DD606A31D;
	Tue, 15 Dec 2026 01:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=UywE48by
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WGk8AKgsylSf9Fp19a29oVYbBwbz3SfE4geWs2XDlxHQkzGC1Y5wT269vw36pVjyGl9EU0VnWHWGgE2lX24fKsmes2d4aAob0xhsaZ8K5RaQlB7lo4IZ2viOwOdLPn8phj0TKmXzza3rK0Ms67XbxCXrFXhMDQF/L9TQ7IpGvEfpkp5IZdLZ2H8LXOislHyvZKCjRSAPQ7AQuI8K4i/ZH8zdmI6E9cl1VbD3WUISA6a2qEccY/rFgQX2qOvUAzFl7pTVBOEpyxLAxIzYIdjG5Tk1U2c8bFpe0/yfgR1TrKF2WoEJ8McYDNCH6iCeP4MbGjl13LEZ9RoVWSb5SCxRMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IoUTfErlkCxlTZyRc4+asNbv5YHptarVBurmdBerg6k=;
 b=Ms39OriPQXqhKZW6kYpc6ZWD7JE+rGxDeNRMIR79uS/IEyIQQvxxR6sk+c6Cm9fYuIOnVLKgHg5gH59CsnZ4PdwxW+zdmxCzq170U4L0W5EoMqZLW18HaU8D9f2y8TjkphngcWnpAQQrth//L5oZzF202Euac9yNiNuH0+10uDQ46CXCzIPgnWsy7hb1GW+ddL0jYnUoIlNPm1F/WU26soK/lt9s+UMq4FX/okFApvzOim0517S08QIUlY6V9r3/PousTLdhDWG7IO2BkHLHYIKh9o2ZrJPoOaJU/MEQqsmXmdL3pqlyamVqB4oBOLBHm9l0Ovj45dZf30H2nE/oog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IoUTfErlkCxlTZyRc4+asNbv5YHptarVBurmdBerg6k=;
 b=UywE48byEtvauis9pO7i4sQZFEyQJ+ye7uisRxFh8jsV17HXHz9oZ8Bdp2QHQS+H7r+zNB8acjPHbhjRqkhnKDJVqb7N/skU+zARYCmhi3l/fhF8dlFzvTVDhhUqAKT7OtsAf7QFszP+3F6lWYOJTjeH2MvRjsMAqXmb/wtYPSEu2006eyd0LA5vky4/A1W5Wp8dQL0mapFKliR5ut5RCfHeF5FZ8QpC7ny1N3lyd6xD211DLQYx0S/U+/obl+V1IWqK0eg3MIzU62yDmZPF9q6vL2svtiyuUKuaXOiXWQZlknxQplI73S0M64YgA0FrIpnVqEvhS9pPDk3IlnmSnw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OSOPR01MB12346.jpnprd01.prod.outlook.com
 (2603:1096:604:2dc::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 01:00:32 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 01:00:32 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"nkapron@google.com" <nkapron@google.com>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Dan Scally
	<dan.scally@ideasonboard.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Thread-Topic: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Thread-Index: AQHdjC+vklkG4xRckU6ua1JyCzVITw==
Date: Tue, 15 Dec 2026 01:00:32 +0000
Message-ID: <20261215010028.65069-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OSOPR01MB12346:EE_
x-ms-office365-filtering-correlation-id: 0de20a4c-0006-4485-70eb-08df5a46d1de
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|5062599005|25031999004|15080799012|51005399006|25010399006|24021099003|8062599012|31061999003|38102599003|8060799015|19110799012|55001999006|26104999009|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZGFualdoUHVoc0JhdENpNktzMWxGSmtFNW1DQ2wxaHZTOUdHWTBFRXg0MitN?=
 =?utf-8?B?bmpVbVNXcldmdzI4THNLa2RZWXBXaGVLcEhCaEVoQ3E2cHlibVFkb29pdlJT?=
 =?utf-8?B?b20wczFKNHcyVVpGMXZzOExYQ0FLRW43S3VHWjlzV0NTNHczTkJlQmMxQkNF?=
 =?utf-8?B?NDNBWjEvYVVpRDlWREJZOEo5azdHWkI2N1lOTlZUQ0M5bXh5RHVNUDQxUmlD?=
 =?utf-8?B?YXd2UHRaWVhIbEJ5WnFieFVjVFF0em5oRmlDcmhOWUZyQy9iU29aYkJHeTA5?=
 =?utf-8?B?VEZReHRCYmNuUE1ucElnWDEvSG9nQWs0dGlteFp5RG5sOTA5Ym5CS21ZZWV6?=
 =?utf-8?B?a3N4VFR2eDF0MTBSd25kTDluSGoxRThWWjRHTTI2SHordnZtUjFrQnpCR0RU?=
 =?utf-8?B?RzJHR3JSejhmbWxqakVRcWdVZU81V1A0bFY4ZDZiZzhEVTZpZWNZZGNDNm8z?=
 =?utf-8?B?Z2xCNG5URlVidkRqRVdDTHZjNE1HY3R0Q09pcWFKbmgrbWl4U1dPTVNXSlpQ?=
 =?utf-8?B?L0k3VVV3VVRkUFlGbFdYSWJJU3h2aURNemVQQ2ZWNWZiTDJkMXpYWE5TUDcz?=
 =?utf-8?B?SzNWbG1VZFVBRGEzdnJMWDkvQ2c1VjhmZitiT1owT2g3UjQ0WE8vMkhnQjJ0?=
 =?utf-8?B?MEVXbkovTFoyUHA2UHFEYWJFbDM1MDdyY0tkQmkwd0g1T3kvQWE2VC83SlZy?=
 =?utf-8?B?NDBMa1RzVjMrTkdtOExtVlJGR01uM1ltcjg1RlB3VVIvZkVrMnk0QWhNdUFN?=
 =?utf-8?B?UG5iYldtcncweUFYdlJFTkV0eHIvVkRTU04vYlUvUGdTaGNtT0dQYXpNQXVP?=
 =?utf-8?B?Rk1UaVd4QkZIUCtRbVR4RmZhdnFFSVlQN3ZXNWM1UndxQXFlZDhoUk5xL3RP?=
 =?utf-8?B?TXBaV294TzM0ZmJXa1l2OUgvbHFtVDZjOWJRS2s0RFZqOTJEaHVtemFtbVlx?=
 =?utf-8?B?SlNnR1R1YWJIRThlTkZiZkRBbnM2dTNNbzBGaFJCVGw4d1ZtOGhCV2U2OTBR?=
 =?utf-8?B?Y2c1cU9nd3VOTHZuYnVlL2JVUEM2Z1ZSeEVvR295NldhcEpWZXhvaWlCVERl?=
 =?utf-8?B?ZnZNZ1N3TWNxcExJeFV6VmxlR2dSM3pMZGJWQjZCQTF3TlYvY3dLbEFTQ2pM?=
 =?utf-8?B?NDR5UndrS0ZlMEdHWXU3SStUQUdnNk9HS3k4QzhxcHZUZTRwZThFNHhtV0xC?=
 =?utf-8?B?YmFETXZ3ZmlVMGpmelBFaVpPT0VWSVV4NTZLK0Faa1NrQ3JGTlF6dWh1cXhm?=
 =?utf-8?B?UVlJV0paVmIxdzVYK04vemd5M0Y5MXE0Z1MyTmZLa2lCZUo0OS9HZWttMEl6?=
 =?utf-8?B?YTR3WWQ0QnJXRUNFcURlYklMWTc4bTNUdFllS1hFbE9DVnlLRXgzbU1aVkc3?=
 =?utf-8?B?OVhITEtyREZRdlQzOEgvK1RFNGIvOEx1Nmp1eTNUNFF2K3dsMEZQNnJCN0tB?=
 =?utf-8?B?dXhiSk4zbkdZVTBtOGZndkVxSzZ1RzhwRlY3N21RPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VTZvdHBOZk1XQXpBVHhZVU0wQ0hvM3FhUXNIai9GSDhENXRTMWEwVDM0TEtR?=
 =?utf-8?B?VGo1ZkNhZER1RXk3SFduMkc2bW1NaTVqREN1MyttaTNYeXlhN0ZpL3ZDY1FD?=
 =?utf-8?B?eC9ndlNYeURnc3RScENURmVNaEY0WlJzRzZYNmdkUzlxSXdzYktEUDJ0SXJU?=
 =?utf-8?B?TDdXVkdCU3Z6Wks3azZYaUd6VExwa2t2YTM5SnBBSFdoUkVzRS8rY1FjVEow?=
 =?utf-8?B?QVExdXBmSW1Ba0VQSTNnVE8wZStLWDZ5WHpEYkFMZ2RmVGpseXIvRGtCdnR1?=
 =?utf-8?B?clo0K0lnbmxLTnhMRkZIS0hPTEh0UUpHekNWdzVINTlqNHg1cGxWcjdwSVVN?=
 =?utf-8?B?TEZFUVZnUDhZR3N6SGJJY3lUMzFXRm5IWWFscHRicTZ4NFZMaEpzS3hEYTJC?=
 =?utf-8?B?V2ROMnFSUG5QakYxVWVOMTU4dHpPOVZZRUNEL3UvRlN6SVJ0R3BlMVErWFBQ?=
 =?utf-8?B?S3dCa21DUEZtdXgwRlMrbThYcEJvT2wydzE4MyszQS9UalpXd1VVeUREb2JR?=
 =?utf-8?B?cmQveldMSE5STHdVQjJkakRFMzg2Vi84MHYyYytLTHlsT3lKaVBaSmtUZ2Ns?=
 =?utf-8?B?VHB3RXJIYks4UnVGeWVVQWxQc0JpUVpUaElXbTNyNG5Fdm9OVTAyR3ZXVnNZ?=
 =?utf-8?B?cnBRcFNEaG82WUxlZUFuUlFhNzArSUpzMlJYMXg4ZHh6ZUhoemdhSm5abUVI?=
 =?utf-8?B?Q2ZoWmlUSkJTVDc3RVN1bTlHU0JPOVh0eE5TcVBmNGh6a3VoUnR4T29KNEw1?=
 =?utf-8?B?bEw1dEVWZkM3OHFuUjhyb1Z2dUdrakZienVpc2R4ZWRPOU5IQWxrVFFnVm9y?=
 =?utf-8?B?QUhNL2U5K0gram96OVpTZ3R0czlvUm1LQ2xiV2kyUFRKRGRCamR2MFB3TEk3?=
 =?utf-8?B?YzF4dCtMZ0N2ZUFhcktlM3gyQVVFTldPTUl0a1ZyOHlRVzZjNFd4TWtzTmZJ?=
 =?utf-8?B?dW5NcVlPcU5EY1ZDMUhMQkhKNzdUVjJ3U3lpdXZwNnFIOVFUVGdSYUlmQWt6?=
 =?utf-8?B?U1FqOTQ5Z1BZNUFpanR0aExJSzF6SC9CRU1qLzAzbEIybitmNzc4dnc3a1M1?=
 =?utf-8?B?amE0cHBVN3ZoWm1xcldmNnJLQ21TM0dSOUpXNnBKNVozRG5yQjlUWXFvQ3M3?=
 =?utf-8?B?ZDlnN3Rtc1kvcTM5amJaRDhHYzlzTEkvWGtYc0hYQnU4V21RMnd4RlF0ZTJW?=
 =?utf-8?B?b0V6ZDVLeERBZ3JUUTUzVndVclJuUXBobnZwZGdHOWpPdy9ZK3FLK2tJTEZt?=
 =?utf-8?B?UTdicVlwZXRkQm9CK3JWTmwydHp0Z0RaMXlWd1NFcVZSOHQrZ2sxZEZ1OXhw?=
 =?utf-8?B?aFk3dy9KbWZKU0ViL2VFQWxIMW9GNnZVSVNkMkpJSWNUb0pmTWMvZFIyQW95?=
 =?utf-8?B?b0s1S3dGZXBJSU04TFdWcW5GMlhsNHVsYjA2aWFMelBEMUdvWnRhend1UWxt?=
 =?utf-8?B?aSs5M1lrSFFYZ1BuRHZraEFMQ1Mza1BGWVRON3d2MkN5Q2ttbFRmS2h2OWdx?=
 =?utf-8?B?dUlTaWJkVTZZU0NOUUZUMTdsTy9ieEdzeFVJOGlXVk4vODV0QUNWTEZFY0xD?=
 =?utf-8?B?QTJFZ2VIUnBWSndrazNva1paZ2N4MTEvOEwwNDIxaXg1VDJOcmwzby96UnUx?=
 =?utf-8?B?L2htNEsxNXorN3hFSUNYUkpNNHFvdnVra3RPelo0VHVGcDh3KzlqWGd4cUJW?=
 =?utf-8?B?UWVNdU9FUklIQ1l6MExGNlhNNlNyaHdzcEg0NUVMWVYvK2h6dHZIWG81Rmpr?=
 =?utf-8?B?dFlMRDVyTDRHNTlqdENwTGZwakkvWHhzbmdoWUcyRE9rcGlVRU5WRE9rZkw5?=
 =?utf-8?Q?AFGzTIcV2Q7zDFAmV5uv87Mmv/0bQPGjdi0gI=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0de20a4c-0006-4485-70eb-08df5a46d1de
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:00:32.4537
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12346

VVZDSU9DX1NFTkRfUkVTUE9OU0UgdXNlcyBpb2N0bCB0eXBlICdVJy4gV2hlbiBhIDMyLWJpdCB0
YXNrIGNhbGxzIGl0IG9uCmEgNjQtYml0IGtlcm5lbCwgdjRsMl9jb21wYXRfaW9jdGwzMigpIGZv
cndhcmRzIHRoZSBjb21tYW5kIHRvIHRoZQpkcml2ZXIncyBjb21wYXRfaW9jdGwzMiBjYWxsYmFj
ay4gVGhlIFVWQyBnYWRnZXQgaGFzIG5vIHN1Y2ggY2FsbGJhY2ssCnNvIHRoZSBpb2N0bCBmYWls
cyB3aXRoIC1FTk9UVFkgYW5kIHVzZXJzcGFjZSBjYW5ub3QgYW5zd2VyIGNvbnRyb2wKcmVxdWVz
dHMuCgpBZGQgYSBjb21wYXQgY2FsbGJhY2sgZm9yIFVWQ0lPQ19TRU5EX1JFU1BPTlNFLiBzdHJ1
Y3QgdXZjX3JlcXVlc3RfZGF0YQpjb250YWlucyBhIDMyLWJpdCBsZW5ndGggYW5kIGEgNjAtYnl0
ZSBhcnJheSwgc28gaXQgaGFzIHRoZSBzYW1lCjY0LWJ5dGUgbGF5b3V0IGluIGJvdGggQUJJcy4g
VGhlIGlvY3RsIGNvbW1hbmQgdmFsdWUgaXMgdGhlcmVmb3JlCnVuY2hhbmdlZCwgYW5kIHRoZSBj
b21wYXQgcG9pbnRlciBjYW4gYmUgcGFzc2VkIHRvIHZpZGVvX2lvY3RsMigpLgoKT24gYSBSYXNw
YmVycnkgUGkgQ29tcHV0ZSBNb2R1bGUgNCAoZHdjMikgd2l0aCBhbiBhcm02NCBrZXJuZWwsIGEK
MzItYml0IHV2Yy1nYWRnZXQgcHJvY2VzcyBhbnN3ZXJlZCBhIExpbnV4IGhvc3QncyBHRVRfQ1VS
IHJlcXVlc3QuIEEKMzItYml0IGNhbGwgd2l0aCBhbiBpbnZhbGlkIHBvaW50ZXIgcmV0dXJuZWQg
LUVOT1RUWSBiZWZvcmUgdGhlIGNoYW5nZQphbmQgLUVGQVVMVCBhZnRlcndhcmQuCgpGaXhlczog
Y2RkYTQ3OWYxNWNkICgiVVNCIGdhZGdldDogdmlkZW8gY2xhc3MgZnVuY3Rpb24gZHJpdmVyIikK
Q2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTogS2Vpc3VrZSBUc3VrdWRh
IDx0a2RrZWlAb3V0bG9vay5qcD4KLS0tCiBkcml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZj
X3Y0bDIuYyB8IDE1ICsrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlv
bnMoKykKCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZjX3Y0bDIu
YyBiL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdjRsMi5jCmluZGV4IGNhZDg2YzM1
NmYyMS4uMjYyM2U3YzkxYjkwIDEwMDY0NAotLS0gYS9kcml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rp
b24vdXZjX3Y0bDIuYworKysgYi9kcml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZjX3Y0bDIu
YwpAQCAtNiw2ICs2LDcgQEAKICAqCSAgICBMYXVyZW50IFBpbmNoYXJ0IChsYXVyZW50LnBpbmNo
YXJ0QGlkZWFzb25ib2FyZC5jb20pCiAgKi8KIAorI2luY2x1ZGUgPGxpbnV4L2NvbXBhdC5oPgog
I2luY2x1ZGUgPGxpbnV4L2RldmljZS5oPgogI2luY2x1ZGUgPGxpbnV4L2Vycm5vLmg+CiAjaW5j
bHVkZSA8bGludXgva2VybmVsLmg+CkBAIC03NDEsMTEgKzc0MiwyNSBAQAogfQogI2VuZGlmCiAK
KyNpZmRlZiBDT05GSUdfQ09NUEFUCitzdGF0aWMgbG9uZyB1dmNfdjRsMl9jb21wYXRfaW9jdGwz
MihzdHJ1Y3QgZmlsZSAqZmlsZSwgdW5zaWduZWQgaW50IGNtZCwKKwkJCQkgICAgdW5zaWduZWQg
bG9uZyBhcmcpCit7CisJaWYgKGNtZCAhPSBVVkNJT0NfU0VORF9SRVNQT05TRSkKKwkJcmV0dXJu
IC1FTk9JT0NUTENNRDsKKworCXJldHVybiB2aWRlb19pb2N0bDIoZmlsZSwgY21kLCAodW5zaWdu
ZWQgbG9uZyljb21wYXRfcHRyKGFyZykpOworfQorI2VuZGlmCisKIGNvbnN0IHN0cnVjdCB2NGwy
X2ZpbGVfb3BlcmF0aW9ucyB1dmNfdjRsMl9mb3BzID0gewogCS5vd25lcgkJPSBUSElTX01PRFVM
RSwKIAkub3BlbgkJPSB1dmNfdjRsMl9vcGVuLAogCS5yZWxlYXNlCT0gdXZjX3Y0bDJfcmVsZWFz
ZSwKIAkudW5sb2NrZWRfaW9jdGwJPSB2aWRlb19pb2N0bDIsCisjaWZkZWYgQ09ORklHX0NPTVBB
VAorCS5jb21wYXRfaW9jdGwzMgk9IHV2Y192NGwyX2NvbXBhdF9pb2N0bDMyLAorI2VuZGlmCiAJ
Lm1tYXAJCT0gdXZjX3Y0bDJfbW1hcCwKIAkucG9sbAkJPSB1dmNfdjRsMl9wb2xsLAogI2lmbmRl
ZiBDT05GSUdfTU1VCg==

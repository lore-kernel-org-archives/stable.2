Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260854;
	b=smlzs7EIwkKahMxjDKanexYp95w6EjVnTwdwUvd2TFAROIZyD6oGZ2pY91Ahsq9pjqsj
	 mhAySphAy2Lm0IRgcO/xbiDUKJ6d8pRfhydpcUw2DGCwdVyMlbJ7BKwCwVfSplJ358BCK
	 yvL8TbUkOlXXxAZj+XvHIg91ueRyvn2OBBywnzwZyLdm2GdwSn5ij3AnrdiktdRhUIftP
	 SG1vZ9ZO0vb3yB7xEECcaQrzAzaPS7sO93rYMpVT3nb9TvpgxNQicXn1PuDXGy1ECdk4n
	 KOMRJXQ+Zcv3D+LsjbTV+u6Qhi24wVNHvnf5UXAinoTFNBst1QyxVdaT4N0iCNrpIgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260854;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Jqa9scY/DTpl8Yaomw0XNW9fULDJXvP4C7nhERqyTDI=;
	b=Q9kypHn6aToPLNCANiuD5wZyLbHp4xeR/zHbAWndrrBqDFUXMmZ7D10M8pvL9V+zHbOG
	 OEuWW8ALAgVqVPlXGRQbvcqwzisEC+UZbeOTX7dj5Y+s1PcztU0DeN1EeJ1/27/FAmzgh
	 DFb0OTMv4XDHjXCSpwi333ZwPbOHXJbloOt+Z1zVRsh+50dkw8IYlQXiIg1xQRyvnZkJ5
	 ZGzXu/Te3zWIXvHBM87xhQdzWTf5O2kfWewukHCb8UPYL0l2QN14q5wL6QRp44l3p3eyo
	 26YNybsiqv8MDp4aQBXmKUMi/HJfnHQ28mVUn7g2pieNQUXoAwgPQIjHeIM7Obu5/7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b="DNPv/yyb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.19
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010019.outbound.protection.outlook.com [52.101.84.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5BE606A32F;
	Mon, 14 Dec 2026 15:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=DNPv/yyb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rdoFMtCeuzjsLJ7fJRS5CzVIBOSK4KIUpKTJZThPPrtBXrLkOofs94E7o3PCIILnVdzMVI1ehkbCBKQm+0lixP5LlMqXlvwQKboQM4eqwLVBXWCaBvSVPOprUAQQEzBxd3lS4VFQqAvcLwYkSnsW3kFLUDPOynsswnJiei0/QCNhuSWpF+XNCVN1t/0B3lNd+rVWCTJQxUnJe5nzwG/bzTSWt4cQJ2EJMM3wFmbMQUX2G0GO+UY6cR0iP9czR/V7b/KJyjAW/7g2sOeeh4Qe8RFWia7B58BqZMg02SKFN3ghD9AnDVWv8iU8Ivxs/OeF8DPHdbcGJZ2lvlq5BRqX9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jqa9scY/DTpl8Yaomw0XNW9fULDJXvP4C7nhERqyTDI=;
 b=Udrl2wmKTQkv4d2z0hLJjhsAV7CLXhen7U2m6cx8zU9lLHE3k6zOhJz6Ij/tQ7MybRqmzBhdR2StkX2wgC5osl1ouQmzjR2CsBAFbZ6+kANH95k02hrw3B2B2gHMArYRNeKBsHsbutRCkAegs7O0Z17x5okc8G4w5hTEP0B8Tkm1wGctEdM90bffIFCesMj1P/PZqXF1MY5VcWsggsv/6bX9CGA/X6JJuTIKTXMBPcOEhIJZ6QIvbwdfpLS3H3mxzOTL9UmQkQYECAtTmpJ2G1rgsXGeEz7/DKVoAhI9Qp775TTGuL7YGEABptIhPTF5E60JxPydIwGGEMWrhEcV4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jqa9scY/DTpl8Yaomw0XNW9fULDJXvP4C7nhERqyTDI=;
 b=DNPv/yybyLMK+F435QPfpDHd7KmXCAPOysOJ4jlsixcZe+1Vek0k3xDNRlZqlU73Q73G76ac7zp45MzcVk673r+WrD9zPyy4t1X0nuUZl87jBqcA20/Y51zZuQyXY8wcFq5/3/OIoxEaLO2tWKV1lLK7bK3pTGwva1J9zjK/5aZd0Hlikx4kTt/wQhQO5y1BtvP4Fh8Oga7UbFxssVHAglhHYJj14tMNBffRcEYz34rvl8Yo0fI3DqqkWd1HWryDaJrX6cCwYw60u+uBjjdi7CqOYYg0g07ND9sHwbVYqn0ixLhJiNVUH08TKOgP0MfD435XE72eqHRHOqm21aA1rQ==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 MARP189MB890107.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 15:07:30 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:07:30 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: =?iso-8859-1?Q?J=E9r=E9my_Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: RE: [PATCH net] tipc: reject plaintext packets while crypto is active
Thread-Topic: [PATCH net] tipc: reject plaintext packets while crypto is
 active
Thread-Index: AQHdi0ko4eclean6PE+L4FQSUgwGabdcW27A
Date: Mon, 14 Dec 2026 15:07:30 +0000
Message-ID:
 <DU0P189MB236995F58D9A40F7F5F2E10FC6502@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
In-Reply-To: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|MARP189MB890107:EE_
x-ms-publictraffictype: Email
client-request-id: a0b44e2c-981a-4569-86db-13da8031f9a8
request-id: 973ab803-229a-47fb-85b6-08df59f3f949
x-ms-office365-filtering-correlation-id: 973ab803-229a-47fb-85b6-08df59f3f949
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10070799003|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|261009223327099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 QLTatrOoERBddOfhzqZIZ1IMkKI48NmteXJXU93clg/FWWDbbueA2Ex15sBRZXUXENTTzloc/W9TS8ig+TiT6Vs4I3bjj6TbAwlW1DNVGt9qrNvO9u+MVuLbxk7Ydcx70QY92Vday5vHzLMEVauz6adHa4j0dm8zsDeqpnXkjWZfP99Hqphq7OTYbmPd1+JHk8TaSbWWy8bjVnITijwz+DgIKFl+kdMou4D1L7CCkpLxvvOW/jVVsf9Wncty3UC+an5SKyBUkmt7dlc2TFR0nw90dHqCNWBQet2asMDDejFMAn52DITCIGoxns6svlYxeJsMwwmDVIDw2O/IuwsbC1dGHtLw/bohlBdKHBT52GObP4Vw4M9mi0F9D/lSU9rCOJSf1fzHkxnJUcNwTvDFu+tFw5julcMymFrg9lOwbKPgc6biCa5o2yP0B9ra3K3LRv6r/ag41533B4Xpx29jGUlFos2QqHQOV7/Z1OgGnIy5sWqFBC6GOK1/KxtIvDeVh5TI+aTt/mdQdeoUM+Rhlxwjn1TlmjpkMALLvGzT7w5lms13xM3Yc5b1K4l88ZDMbzaTeTvjsjLmVSTHNO7+Cg+8qcUo3RpKjKC4q0SA73g4xxMoOCLVM9RD+9us2PxTar4H/M/Gh0UxHLhrkFzVTd3hBob9CrdaQhimDAF6wHIuCN9aFzLS/itUUmDAjRAIt1aV9O38r60Tm9z9qc2Xff+z5jUW7BDJHf0SK21XoEk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10070799003)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(261009223327099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?BGycxt73vNO4MDmKsMe8tUQkuTi3gl4PeKdhDWK0ZMsYpifnPRRISEeh8U?=
 =?iso-8859-1?Q?mIj059iFAEuY74LnQorbEaeedykvSxhTtNPxjdJBeRXAPgqsGaplBD2FrA?=
 =?iso-8859-1?Q?9A0yPtFVwMfJT99UxPohYijbmqYywt07hhCxIsCaQidS+y/wTtWTIr6r12?=
 =?iso-8859-1?Q?o1nJTtk1o7PfjkJgEhx6HrVF/UnkQPc9Q94jRi0GonyLj3f3rNRyOC7Bmh?=
 =?iso-8859-1?Q?h1YTCN69CWO9MsoeXgFiCZAqdQRPqNXPXoRBAKAwU0c9/zfq4KAMPd+poX?=
 =?iso-8859-1?Q?D1Ik5N7Ybdyk7JpTXRpEQqgc5nR5LEg98EByJs6LK/N1LYFILsLDA8COKm?=
 =?iso-8859-1?Q?bdBc9vjsZCoDWaQzoCqzefB0q/p512PKZ+7GFbSY7JiePtANC5kBhCKRfL?=
 =?iso-8859-1?Q?/yufiSHwj+apsD8NVbRh7jSVJUni7YfvDPj4UW/0nfR+fPoEKXolPPZkO6?=
 =?iso-8859-1?Q?6R8FvjN5VZfyRguIuLWgFRw/KKUk0DvotSeMeggcjADOriBvW5P/nU5J1M?=
 =?iso-8859-1?Q?VN359ipkjJnY+/mMtRlA1DBR9Wmrtu+P3L+meo8ib4RTbCs0T+2JUrQz4P?=
 =?iso-8859-1?Q?deluuPTWBLouXogfPuGOqyvaL/W7Lyu15Hj3l3w2tUmPEOT/mRgq7ZZsnX?=
 =?iso-8859-1?Q?KVqszpWE8Rj6UrX4vKuh/jnlk0v1cGzyQQvVrMGN2eiMDN5vnZA+oj5ZYz?=
 =?iso-8859-1?Q?YLzpnf04ddmp8edd8s7/qGVqcy6NbL0pLIxXEL7MVZYgSJu3tT/k8sccw6?=
 =?iso-8859-1?Q?KO2G0WH/q9UGUGaqynroZHAE5nb1emdoQWV7rMmUZZxgt7JQ2/BUEwT5Yo?=
 =?iso-8859-1?Q?9xSQFoeAudwDNGKLKUHDZQNEHf/+5jBgzz044qAO6nfkvZAghrE9Em4r7W?=
 =?iso-8859-1?Q?Q1RPB5ZUTRbJw/0u/2qGxY9CQrSSGNLdM32YAt+Sj3vJnIH7lvc3AuXsC6?=
 =?iso-8859-1?Q?QcvDJBhGNCL0/4dsVHm0/8AT+LrKjm+gGsGpw3It05pEBS+yRz/vKPqyz/?=
 =?iso-8859-1?Q?735JUqlxfb9ewZLoNbPf6iuHd4wOCayNmPxpExZVpz3K/JlmD7JP2NQ3cn?=
 =?iso-8859-1?Q?NB34uBiihlb+st7LwI4FSTxoFM0O1umwCmkxb0pu3IRZPktFNo19TQuHyB?=
 =?iso-8859-1?Q?Klr4avRKhSaeQyOX76/bOlR1AroXs9+kOy2d3WY2kuseWk4bPDhUGcYeNg?=
 =?iso-8859-1?Q?B55dihSJ31T5+zdLPhrlgqJXAtnvv+WIe8Hap2Q7ytNkLICvKNW6E/AiCg?=
 =?iso-8859-1?Q?mSPlL3uSpirf0Tx65KDt4Wtp0zSBgtnusk8ecgKs7EWdvUqFIkMZcaNUm1?=
 =?iso-8859-1?Q?xD75oqSJwwDW8hiLcUC65MmUCRmLIsYn4EYzUwzgaS+0VwbJ1QMsFjaSpc?=
 =?iso-8859-1?Q?jf8pV4rzZba8woxk92qoibLFab4DGCbHVFzQlJkcWgaaJuE6v64Q19lNIr?=
 =?iso-8859-1?Q?zWPSO/WKWbFgn/BabTr3z1zCJJ4LUtYPeCbYnvd8XkCklDcYAabw72zU+2?=
 =?iso-8859-1?Q?tCSoEozkipqjDMxsBaoUn5yfY9q4ZdpaR2LoJzfxp7z7jFALY69Je7NcDj?=
 =?iso-8859-1?Q?DmnJXX9N6Lv4vHNLRwO9ONfr3iqQZTuHKnZz2oLwhN/0ZFGLDesZuXA11W?=
 =?iso-8859-1?Q?oQjqi3Q0HhrhiAlgp3ZrXsQokOt7rkES/hg09rr6wogXx8w5LYCycKobKs?=
 =?iso-8859-1?Q?weJfuN8zRHpcLQtnrCUpK4lz6754tcOxfMxJ/Ygr7OWpnkNC6MACjahMqQ?=
 =?iso-8859-1?Q?wrKDFLawz2/VNI3JkgvDIIN8bELrQ5uGk9455gKAa/+LLqCvt1vm0jzhLk?=
 =?iso-8859-1?Q?jO+/NcW9A3A+8j19i+YnPRKd6EjSpQgkbh+aTePyj/p7JUUiuRrlgU9ph3?=
 =?iso-8859-1?Q?q4?=
x-ms-exchange-antispam-messagedata-1: 92vKeAl/8nk41Q==
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 973ab803-229a-47fb-85b6-08df59f3f949
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:07:30.3445
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jBQ61Oyv+xpINKObzSDtMred+3AJjl5Ja9K1bBkGGxv5ReQ9rMASDmHOrJIWc8Gu1t0jz7gYYi+FULRAvwx9HHlw/0EPnM+mIStNWysJvzI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MARP189MB890107

>Subject: [PATCH net] tipc: reject plaintext packets while crypto is active=
=0A=
>=0A=
>TIPC crypto accepts a packet as plaintext whenever it lacks a valid encryp=
tion=0A=
>envelope. This lets an unauthenticated peer bypass an installed cluster or=
=0A=
>master key.=0A=
>=0A=
>Once a key activates TIPC crypto, reject every packet that did not success=
fully=0A=
>enter the authenticated-decryption path. Keep the working flag in struct=
=0A=
>tipc_crypto separate from the other flags so concurrent updates cannot cle=
ar=0A=
>it. Add a call to synchronize_net() to ensure packets already accepted as=
=0A=
>plaintext get processed before key installation returns.=0A=
>=0A=
>Fixes: fc1b6d6de220 ("tipc: introduce TIPC encryption & authentication")=
=0A=
>Cc: stable@vger.kernel.org=0A=
>Signed-off-by: J=E9r=E9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>=0A=
>---=0A=
> net/tipc/crypto.c | 31 +++++++++++++++++++------------  net/tipc/crypto.h=
 |  2=0A=
>+-=0A=
> net/tipc/node.c   | 15 ++++++++++++++-=0A=
> 3 files changed, 34 insertions(+), 14 deletions(-)=0A=
>=0A=
>diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c index ef08524ce..52f201=
83e=0A=
>100644=0A=
>--- a/net/tipc/crypto.c=0A=
>+++ b/net/tipc/crypto.c=0A=
>@@ -220,9 +220,9 @@ struct tipc_crypto {=0A=
>=0A=
> 	unsigned long timer1;=0A=
> 	unsigned long timer2;=0A=
>+	bool working;=0A=
> 	union {=0A=
> 		struct {=0A=
>-			u8 working:1;=0A=
> 			u8 key_master:1;=0A=
> 			u8 legacy_user:1;=0A=
> 			u8 nokey: 1;=0A=
>@@ -999,29 +999,35 @@ static inline int tipc_ehdr_size(struct tipc_ehdr=0A=
>*ehdr)  }=0A=
>=0A=
> /**=0A=
>- * tipc_ehdr_validate - Validate an encryption message=0A=
>+ * tipc_ehdr_validate - Check whether an incoming message needs=0A=
>+ decryption=0A=
>+ * @net: receiving network namespace=0A=
>  * @skb: the message buffer=0A=
>  *=0A=
>- * Return: "true" if this is a valid encryption message, otherwise "false=
"=0A=
>+ * Return: The encryption header size, zero for permitted plaintext, or=
=0A=
>+ * a negative error code if the packet must be dropped.=0A=
>  */=0A=
>-bool tipc_ehdr_validate(struct sk_buff *skb)=0A=
>+int tipc_ehdr_validate(struct net *net, struct sk_buff *skb)=0A=
> {=0A=
> 	struct tipc_ehdr *ehdr;=0A=
> 	int ehsz;=0A=
>=0A=
> 	if (unlikely(!pskb_may_pull(skb, EHDR_MIN_SIZE)))=0A=
>-		return false;=0A=
>+		return -EINVAL;=0A=
>=0A=
> 	ehdr =3D (struct tipc_ehdr *)skb->data;=0A=
>-	if (unlikely(ehdr->version !=3D TIPC_EVERSION))=0A=
>-		return false;=0A=
>+	if (unlikely(ehdr->version !=3D TIPC_EVERSION)) {=0A=
>+		if (READ_ONCE(tipc_net(net)->crypto_tx->working))=0A=
>+			return -EACCES;=0A=
>+		return 0;=0A=
>+	}=0A=
>+=0A=
> 	ehsz =3D tipc_ehdr_size(ehdr);=0A=
> 	if (unlikely(!pskb_may_pull(skb, ehsz)))=0A=
>-		return false;=0A=
>+		return -EINVAL;=0A=
> 	if (unlikely(skb->len <=3D ehsz + TIPC_AES_GCM_TAG_SIZE))=0A=
>-		return false;=0A=
>+		return -EINVAL;=0A=
>=0A=
>-	return true;=0A=
>+	return ehsz;=0A=
> }=0A=
=0A=
Please make it simpler, something like this:=0A=
bool tipc_ehdr_validate(struct sk_buff *skb, bool *non_encrypted)=0A=
{=0A=
...=0A=
if (unlikely(ehdr->version !=3D TIPC_EVERSION)) {=0A=
    *non_encrypted =3D true;=0A=
    return false;=0A=
}=0A=
...=0A=
}=0A=
=0A=
>=0A=
> /**=0A=
>@@ -1193,9 +1199,9 @@ static int tipc_crypto_key_attach(struct tipc_crypto=
=0A=
>*c,=0A=
> 	if (likely(c->key.keys !=3D key.keys))=0A=
> 		tipc_crypto_key_set_state(c, key.passive, key.active,=0A=
> 					  key.pending);=0A=
>-	c->working =3D 1;=0A=
> 	c->nokey =3D 0;=0A=
> 	c->key_master |=3D master_key;=0A=
>+	WRITE_ONCE(c->working, true);=0A=
> 	rc =3D new_key;=0A=
>=0A=
> exit:=0A=
>@@ -1228,6 +1234,7 @@ void tipc_crypto_key_flush(struct tipc_crypto *c)=0A=
> 		}=0A=
> 	}=0A=
>=0A=
>+	WRITE_ONCE(c->working, false);=0A=
> 	c->flags =3D 0;=0A=
> 	tipc_crypto_key_set_state(c, 0, 0, 0);=0A=
> 	for (k =3D KEY_MIN; k <=3D KEY_MAX; k++)=0A=
>@@ -1692,7 +1699,7 @@ int tipc_crypto_xmit(struct net *net, struct sk_buff=
=0A=
>**skb,=0A=
> 	u8 tx_key =3D 0;=0A=
>=0A=
> 	/* No encryption? */=0A=
>-	if (!tx->working)=0A=
>+	if (!READ_ONCE(tx->working))=0A=
> 		return 0;=0A=
>=0A=
> 	/* Pending key if peer has active on it or probing time */ diff --git=0A=
>a/net/tipc/crypto.h b/net/tipc/crypto.h index ce7d4cc8a..8ebb2606d 100644=
=0A=
>--- a/net/tipc/crypto.h=0A=
>+++ b/net/tipc/crypto.h=0A=
>@@ -174,7 +174,7 @@ void tipc_crypto_msg_rcv(struct net *net, struct=0A=
>sk_buff *skb);  void tipc_crypto_rekeying_sched(struct tipc_crypto *tx, bo=
ol=0A=
>changed,=0A=
> 				u32 new_intv);=0A=
> int tipc_aead_key_validate(struct tipc_aead_key *ukey, struct genl_info *=
info);=0A=
>-bool tipc_ehdr_validate(struct sk_buff *skb);=0A=
>+int tipc_ehdr_validate(struct net *net, struct sk_buff *skb);=0A=
>=0A=
> static inline u32 msg_key_gen(struct tipc_msg *m)  { diff --git a/net/tip=
c/node.c=0A=
>b/net/tipc/node.c index 53b0993c2..55bd6d20a 100644=0A=
>--- a/net/tipc/node.c=0A=
>+++ b/net/tipc/node.c=0A=
>@@ -2102,9 +2102,16 @@ void tipc_rcv(struct net *net, struct sk_buff *skb,=
=0A=
>struct tipc_bearer *b)=0A=
> 	u16 bc_ack;=0A=
> #ifdef CONFIG_TIPC_CRYPTO=0A=
> 	struct tipc_ehdr *ehdr;=0A=
>+	int ehsz;=0A=
>=0A=
> 	/* Check if message must be decrypted first */=0A=
>-	if (TIPC_SKB_CB(skb)->decrypted || !tipc_ehdr_validate(skb))=0A=
>+	if (TIPC_SKB_CB(skb)->decrypted)=0A=
>+		goto rcv;=0A=
>+=0A=
>+	ehsz =3D tipc_ehdr_validate(net, skb);=0A=
>+	if (unlikely(ehsz < 0))=0A=
>+		goto discard;=0A=
>+	if (!ehsz)=0A=
=0A=
Those change the original behavior of tipc_ehdr_validate() and tipc_rcv().=
=0A=
Please make it simpler, something like this:=0A=
@@ -2101,12 +2101,25 @@ void tipc_rcv(struct net *net, struct sk_buff *skb,=
 struct tipc_bearer *b)=0A=
        int usr, rc =3D 0;=0A=
        u16 bc_ack;=0A=
 #ifdef CONFIG_TIPC_CRYPTO=0A=
+       bool non_encrypted =3D false;=0A=
        struct tipc_ehdr *ehdr;=0A=
+       bool valid =3D false;=0A=
 =0A=
        /* Check if message must be decrypted first */=0A=
-       if (TIPC_SKB_CB(skb)->decrypted || !tipc_ehdr_validate(skb))=0A=
+       if (TIPC_SKB_CB(skb)->decrypted)=0A=
                goto rcv;=0A=
 =0A=
+       valid =3D tipc_ehdr_validate(skb, &non_encrypted);=0A=
+       if (READ_ONCE(tipc_net(net)->crypto_tx->working) {=0A=
+               if (non_encrypted)=0A=
+                       goto discard;=0A=
+=0A=
+       } else if (valid) {=0A=
+               goto discard;   =0A=
+       } else {=0A=
+               goto rcv;=0A=
+       }=0A=
+=0A=
> 		goto rcv;=0A=
>=0A=
> 	ehdr =3D (struct tipc_ehdr *)skb->data;=0A=
>@@ -3057,6 +3064,7 @@ static int __tipc_nl_node_set_key(struct sk_buff=0A=
>*skb, struct genl_info *info)=0A=
> rekeying:=0A=
> 		/* Schedule TX rekeying if needed */=0A=
> 		tipc_crypto_rekeying_sched(tx, rekeying, intv);=0A=
>+		return rc !=3D -ENODATA;=0A=
=0A=
What is the purpose of this change ? Does it relate to current reported iss=
ue ? If not, please submit another patch.=0A=
> 	}=0A=
>=0A=
> 	return 0;=0A=
>@@ -3069,6 +3077,11 @@ int tipc_nl_node_set_key(struct sk_buff *skb, struc=
t=0A=
>genl_info *info)=0A=
> 	rtnl_lock();=0A=
> 	err =3D __tipc_nl_node_set_key(skb, info);=0A=
> 	rtnl_unlock();=0A=
>+	if (err > 0) {=0A=
>+		/* Drain plaintext packets admitted before key activation */=0A=
>+		synchronize_net();=0A=
>+		err =3D 0;=0A=
=0A=
What is the purpose of this change ? Does it relate to current reported iss=
ue ? If not, please submit another patch.=0A=
>+	}=0A=
>=0A=
> 	return err;=0A=
> }=0A=
>--=0A=
>2.47.3=0A=
=0A=

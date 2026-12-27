Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798407685;
	b=JjDm2/iLdM79IVHFGyx2LF/ftyTrThteKJSppU6gwNZ3uC2bHcoT3rToOk4f4+JFxZOl
	 pFb5gvrQp5rGKduMvfIcEuxTZMeUjKK8g+sx1YRQktLHhIaN7gPHHXTeVuMk2OTuFHRoB
	 9wj+Ma9TnkI7Vc8Q+qI1kJ7CIO76i94nbCW/jokpfkE75j70JavEa5ExlkumFDEVqi+BW
	 GvWNYftQTZj8TTlt9w+HYGyP0tIaJXaWNo18pk1/VWHjQh7KSquH87eXrXzXCZVacSq4i
	 vB2SxoKPYXat4JQszED6gzzhFm25CFuZNMg0R0hLi6cDJI16v78XT+tuO9O49lmyk4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407685;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Mrj4FKWFbn9dm5tNHqWrTDaiaGb/L8XBEnsfsgQqals=;
	b=qMoaaLr+UrPckuwhHGY3cwFREhHfISXg6yoWMIfmJ3B57+M9V0TN4cbCaZllIr+x0Jz+
	 cbwGgSyJm6CA6D6tD1r7OLBMOuoBWoTYFc/cLl+sE3HbT9bU1U8f20cboPNp232HObUrj
	 stpuHE6cH/11ToABW5+aF65y33hQXssRZc5OuuBqyw2YDA6SnkWNqOTbJGOX+Kez0evDx
	 2s8FzFUzik7HgvYVh/1kMJkVsY4FL6G7wLH+kmkYH+kgTFosrWTdYvUDrHNiIgXDRFMI5
	 c/uQqx61XYvs+kCKOTdDKJpcUyXGYmPEUybk7jFyIemT/KbMiwFTYtWG+/P+3oLlK/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=AqCpnETG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.45
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0045.outbound.protection.office365.us [23.103.208.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574F3606A32C;
	Sun, 27 Dec 2026 21:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=AqCpnETG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=LDJvmp1rE9JAqUamLLQtto2u5eX3ouG0Cf04lBC5NgNBoHTUWemIwdZ4G1e4e83gF5SBI+4ayJiJbWyPLih5gAvCJF/XTFOVsxwn+72ew9qkQZ4a5324nomQ5zGg0xhmteobvZJ9/ua7UKhLxdd6SrF9TDgd+bf6Nj2SvzV1qkVvCENafPOvikP6Rvb7GrWG6i3IyExjTrPrMuVPIKk3NipVrIl03Dnc7iNm+IVlq+ctFsZBFK6vCFm/JUXCExKfeXv6+PpeCXVFZOnclIKSYFa81J0Pb6QvjPjiKWkUCoWUt/QgI0GUVHOS3r0QlM+BJX7DwLmV7bd3X6VAl5ykIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mrj4FKWFbn9dm5tNHqWrTDaiaGb/L8XBEnsfsgQqals=;
 b=rUF0ZJ6YSAR1YYBjLpBA/EgWc5uyfv90E9o+bi1AeiFLbjUtpab/vaxuHCIUyIY2+6C/oghzHMvb0iygRkZhoxZVEq11NoqwefQ4/LwM0j8NLilXRmBPSEHRJhsQpKoYJVavFy4lwCi+oBxUl/bqLRhiDv2K0Tvl5tOtpC1CO8yHGjOUib6oL+2P+D5Myl4s8Ury5RZ+PC2tjc2gNUG5IMBnuoUoV4/Lhe/7VgwPrDCsWMK6B3H5WTod1yOX20eudJTpf7O3wSiuQ8NKQaYZqGsRxetlR2i9By+KXzA4oBSxn0Rn5+h3nlbLC4xfsSjh3vL3XOv5lqqB3sJLY0OrCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mrj4FKWFbn9dm5tNHqWrTDaiaGb/L8XBEnsfsgQqals=;
 b=AqCpnETG7EfysRX/lVGQ3o1K3FpZKzMYVRc6kbYofX+RUS/hAr76F/WuE6X+Zlus+GLgF4ZMTBsYsP5F3NGLJkNSg5wxDl3C/soenQwAPKMHx8PxKvTkkUxi8BvFBYwNhiC+3MP06nJisdXF4a/8nW07b58XKpME+IwkbMEP+VDMRTqnTEd12BKeyakhF256fQZhy1bfmqk/gKRXuWMRLg/E+qkQhAV7DzlHWfzMBuH5V94wy3WbAQL+0IqgXYd8YbVbcqpX8ciWW0jATdeg4PHmF7QEu3U8Afd0GFO0SCMU+0srfIaNDTgz2mOElB9kZSbMtBs0AZQm1W17qt+whw==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by PH1P110MB1050.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:176::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Sun, 27 Dec
 2026 21:41:16 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sun, 27 Dec 2026
 21:41:16 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: Alan Stern <stern@rowland.harvard.edu>
CC: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>,
	"usb-storage@lists.one-eyed-alien.net"
	<usb-storage@lists.one-eyed-alien.net>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [usb-storage] RE: [EXTERNAL] Re: [PATCH] usb: storage: add
 timeout budgets to alauda and freecom status polling
Thread-Topic: [usb-storage] RE: [EXTERNAL] Re: [PATCH] usb: storage: add
 timeout budgets to alauda and freecom status polling
Thread-Index: Ad2Uo1zBGQacFwYSS7a2AcqwTRQtvAAETriAAAFRF1AAL/+fAAA0NSBw
Date: Sun, 27 Dec 2026 21:41:15 +0000
Message-ID:
 <PH1P110MB1363BFBECE3CA203539F92A1DA23A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References:
 <PH1P110MB1363D29B82C1F2EBAD07F87DDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
 <97e6b8f9-aa73-4baa-a909-88480f25af0c@rowland.harvard.edu>
 <PH1P110MB13637FD57C3423F7884A36C4DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
 <1c696362-3e9c-457b-be70-2650495db1e6@rowland.harvard.edu>
In-Reply-To: <1c696362-3e9c-457b-be70-2650495db1e6@rowland.harvard.edu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|PH1P110MB1050:EE_
x-ms-office365-filtering-correlation-id: b1063f64-c34d-4a83-e16d-08df64622274
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|23010399003|1800799024|366016|261223233116899003|56012099006|4143699003|6133799003|5023799004|261009223027099003|260925021911599003|22082099003|18002099003|260925021311599003|260925022911599003|261102123227099003|261022105027099003|261022113327099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|38070700021|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 SDjupXkWVtQfeBi95jvrLooEhs4p+qHSMRuy0CoMJ88YNExarLGO1xjb2y+RF79nKUv8rF/43xIhxKr5FQyndJRK5w1QqB4XyQh3SvlgAm7hmD0LGA/h9lRMSghlEdpSzZz582TWwR1/h4jIYqJLG4ZIW1TxXKZtBNsVqSDSsgFg0LZ08dlAKm3ddmzz1a8DxhE3VpmMuQlRMamZ8T3UEeKNZwx/wmY69NlyXQmXo46zYpUL0A5cUxgLKNT9Oj5T0qCa9eNinDd2SWvSkAsr9CQRYB7NNUAkfICaYlQ95bdwSUExsXHE36NZa+6+iRq4sJS6y+UIoBM8uc+xw8VJazpU2fR83FUk1M792bhCJfsZnCpZmpJw4wpvRoH1enQmi0bt5Zu22Y2E0d72kBY3o+2WvwvANAzimVI1SmMCOTq7/nmk0uz1UwJDBmOdna0BsdRfTqGHxn9ZFCg+M70TBk/0xw9tW2peLCatN9Y5A+K8h5vmSztOr5KGBEUEBfvBH0Cf1pil8pO75jjodeh/236JPYzuvXrjUQGeQ/JNQzH692Cpvr8ffrH18XVn/QiRD4b2Ib7nLpw4xI3p+AXSNJxK5kfKAuJPraH6JOfyN8vMApapeI5RWZwJQPTfNokbl7YtmPNZIhYKBJ3Zq1Wl3yzRMgYqESMzGIODB+dliHE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(23010399003)(1800799024)(366016)(261223233116899003)(56012099006)(4143699003)(6133799003)(5023799004)(261009223027099003)(260925021911599003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(261102123227099003)(261022105027099003)(261022113327099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(38070700021)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?z0B9RpWRVfYGIiqozPJOSPy1p2weqen62+YqINkzLmU0JDW5G4H7cGNfEp?=
 =?iso-8859-1?Q?FImsAqsuDMxlOhzW9wFnjdmHI9os7g4OyUKM9TA3BxGCIR6ZaBh9mT+JtN?=
 =?iso-8859-1?Q?3/1MdriTHAQLv79lw1X00baX9KV0pwFl423WtKORpAnKbQVIQNjdoRG5+r?=
 =?iso-8859-1?Q?TsG89K0pXaEA6a/gllpk020L/gaDwrTK3yAwq9f5qJorR4+2aDzmSi8mNt?=
 =?iso-8859-1?Q?TP0+e4jFH8JH0fGlMz5gyRmNctejzx7Z2MFuan8EFi4w2kvoQ4enNnba6U?=
 =?iso-8859-1?Q?24gleP1yi33DekSqiyHbtVuIvQbbltSqh6NfzJcofRO45hxnaREuK0tJpE?=
 =?iso-8859-1?Q?ghjkJiAYSK9KN15vo9BgCix8QyAgeKQ9WTnLMt0mlXwZ3DF3Mzew3Gar9J?=
 =?iso-8859-1?Q?c6FByH4nPvUFRcP27BVMoWRO7QuPfoRl3m0MQL9fcYh/zNeK5UUT3+0OKG?=
 =?iso-8859-1?Q?MeEkPq1yfMFLdefze4EFDBtb9rez74gbCf8xOQ2XHYXaFGZxr1yBblhocS?=
 =?iso-8859-1?Q?o4kqxHEXBJxX6BLH6c0Dow8zLRmTr0TMby9NWh5fiBCKDtBO1+mYzRg0ZB?=
 =?iso-8859-1?Q?h+fT2atfEQazO+1tvHN93bqInsb7NNItyEJRCYukE6Q22tBTTsrwXp0KUM?=
 =?iso-8859-1?Q?WvHkdRTXqErfC+RIYsJwSO1USO4Zaa4cHrT78mPgVKcWFu+8E/1ziNPfdS?=
 =?iso-8859-1?Q?C+tWT+nuhsFrO2s9vPwiDGhPtEUEooKk7QV7VDcsRAFcOUZWrT+T2H06AQ?=
 =?iso-8859-1?Q?TOLvYAdaEN1Bvg/JEQShK3idJDHag5D+cI+y5GURhtUosXe9tAsmfgBQwH?=
 =?iso-8859-1?Q?GU4RGEZS0wMLhiwb9bJusdxLp+YayPy+qeAjdi/ke4sChdTfiA/WWpTXT2?=
 =?iso-8859-1?Q?xvKDmeW6U9JY5S2rzeqmtPWKZr//EKISJ56jXy7oMNhkXT+Ew+ssvoJ4aJ?=
 =?iso-8859-1?Q?/qW7O1JAOprn7VdUwsRKbjdw42xy3d4WBbG7WopBR9d4a5oap5lOJfu95j?=
 =?iso-8859-1?Q?dKkn4Mi/72yMLFxZBDhPJPIH/8Yn3t7b6s7k2P6oUaZ7XpmBGhq6hGckGt?=
 =?iso-8859-1?Q?F0/ijpdKSaIqth/l6HuXcEya80OgrQh5Z0ApUDTzDpYcTHn42HQ7JdrBOV?=
 =?iso-8859-1?Q?ZSyyiRxgM9P1PBXn2OjPiTDTvDrURjzwyahcY2OFyjM/ed9/xA3/2oaD9m?=
 =?iso-8859-1?Q?xqp/ZHlWPtvRLPQUNTUQEeQEJ4P7um8ZqzhQRK9hhctsFqTa7pX2Nd45I1?=
 =?iso-8859-1?Q?mhMA+nwY72st0Zm3UwjFegIT1YTo7qe0ioJBtYChWX16RcFqA/hTlN+YZy?=
 =?iso-8859-1?Q?N5GplXnLaPKtxwXfIJ9ZPECqovwUaI3JVRvF6eVfcvPRykCPVNR8rMTCdQ?=
 =?iso-8859-1?Q?ICnszp4eTF25VImdCA1LnNWkq50mf0lysdLGiEA47z1aPkYZEmdsHBNyx0?=
 =?iso-8859-1?Q?CSe+ji5rCMPzrv7mh8CJfLO9CBJYaQmft7WvsVDr80zIoOT/2ll+uDvaqW?=
 =?iso-8859-1?Q?oUNT3kWLyCAl9mhdtNR7K+tSXjgvwA+buFGZCbAtZ8fxRmrxatDICwRW7y?=
 =?iso-8859-1?Q?Z62hJUpeO8xPX7ONQVDyWujP6+I/YoelThatVKGCOC1/QAL6oMHJL7IU7I?=
 =?iso-8859-1?Q?bVjrKIyfoWj63u5ckuATEzXBa+5F3Ul/ngVLFz2zYi159hm3esVjkQqGsl?=
 =?iso-8859-1?Q?ACOYdPB5BDaryBCflRv5hHDOnJsnAas7A6VlPU9Cmvy37fLGwCn0pHdRSL?=
 =?iso-8859-1?Q?8PHw=3D=3D?=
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b1063f64-c34d-4a83-e16d-08df64622274
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 21:41:15.7147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH1P110MB1050

Hi Alan,
Thank you for following up, and apologies for missing your inline questions
in my previous reply.

1. alauda_get_media_status() duration:
You're right that alauda_get_media_status() calls usb_stor_ctrl_transfer(),
which submits the URB without an URB-level timeout. If a single control
transfer stalls on the bus, the SCSI command timeout invokes
command_abort() -> usb_stor_stop_transport(), unlinking the URB and
returning USB_STOR_XFER_ERROR so alauda_init_media() exits immediately.

The 5-second deadline specifically bounds the case where each control
transfer completes quickly (USB_STOR_XFER_GOOD) while the device never
sets the media-ready bit (0x10)-failing fast in 5s rather than stalling
the usb-storage thread for the full 30-second SCSI timeout on every
command that calls alauda_check_media(). (If a single transfer takes
longer than 5s and still returns not-ready, time_after(jiffies, deadline)
catches it at the top of the next iteration.)

2. freecom_transport() and the SCSI command timeout:
On closer inspection, you're right here as well: when the SCSI command
timer expires, command_abort() sets US_FLIDX_TIMED_OUT and
usb_stor_stop_transport() causes the next freecom_readdata() call to fail
with USB_STOR_XFER_ERROR, which already breaks out of the
FCM_STATUS_BUSY loop.

Since the SCSI midlayer timeout already bounds freecom_transport(), I
am dropping the freecom.c change and sending v2 with only the alauda.c
fix and an updated commit message accurately describing this behaviour.

Best regards,

Daniel Owens=A0|=A0Lead Cybersecurity Professional
ARES Corporation
8444 Westpark Drive, Suite 800, McLean, VA 22102
O: 858-397-8184 |=A0 M: 858-397-8184 |=A0dowens@arescorporation.com
=A0
Creating Opportunities Through Risk Insight
=A0
www.arescorporation.com

-----Original Message-----
From: Alan Stern <stern@rowland.harvard.edu>=20
Sent: 26 December 2026 15:44
To: Daniel Owens <dowens@arescorporation.com>
Cc: gregkh@linuxfoundation.org; mdharm-usb@one-eyed-alien.net; usb-storage@=
lists.one-eyed-alien.net; linux-usb@vger.kernel.org; stable@vger.kernel.org=
; linux-kernel@vger.kernel.org
Subject: Re: [usb-storage] RE: [EXTERNAL] Re: [PATCH] usb: storage: add tim=
eout budgets to alauda and freecom status polling

On Fri, Dec 25, 2026 at 09:51:12PM +0000, 'Daniel Owens' via USB Mass Stora=
ge on Linux wrote:
> Hi Alan,
>=20
> Thank you for the review. I will split this into two separate patches=20
> (one for alauda and one for freecom) and send them as v2 shortly.
>=20
> Regarding testing: we identified both unbounded loops via static=20
> analysis across 6.1 through 7.4 and verified the polling behavior and=20
> timeout fixes in a QEMU test environment with simulated peripheral=20
> responses rather than physical legacy Alauda/Freecom hardware.

But you didn't answer any of the questions I raised in the review of the pa=
tch.  They remain quoted below so you can read and respond to them now.

Alan Stern

> > diff --git a/drivers/usb/storage/alauda.c=20
> > b/drivers/usb/storage/alauda.c
> > --- a/drivers/usb/storage/alauda.c
> > +++ b/drivers/usb/storage/alauda.c
> > @@ -377,16 +377,31 @@
> >  }
> >
> >  /*
> > + * Wall-clock budget for waiting on the media-ready bit. Reporting=20
> > +ready is
> > + * a short hardware operation, so this is generous for a working=20
> > +reader and
> > + * stops one that never reports ready from polling for the lifetime=20
> > +of the
> > + * command.
> > + */
> > +#define ALAUDA_READY_TIMEOUT_MS              5000
> > +
> > +/*
> >   * Examines the media and deduces capacity, etc.
> >   */
> >  static int alauda_init_media(struct us_data *us)  {
> > +     unsigned long deadline =3D jiffies +
> > +                     msecs_to_jiffies(ALAUDA_READY_TIMEOUT_MS);
> >       unsigned char *data =3D us->iobuf;
> >       int ready =3D 0;
> >       const struct alauda_card_info *media_info;
> >       unsigned int num_zones;
> >
> >       while (ready =3D=3D 0) {
> > +             if (time_after(jiffies, deadline)) {
> > +                     usb_stor_dbg(us, "Media never became ready\n");
> > +                     return USB_STOR_TRANSPORT_ERROR;
> > +             }
> > +
> >               msleep(20);
> >
> >               if (alauda_get_media_status(us, data) !=3D
> > USB_STOR_XFER_GOOD)
>=20
> alauda_get_media_status() calls usb_stor_ctrl_transport(), which does not=
 have a timeout.  What happens if that call lasts a very long time?
>=20
> > diff --git a/drivers/usb/storage/freecom.c=20
> > b/drivers/usb/storage/freecom.c
> > --- a/drivers/usb/storage/freecom.c
> > +++ b/drivers/usb/storage/freecom.c
> > @@ -226,6 +226,7 @@
> >       int result;
> >       unsigned int partial;
> >       int length;
> > +     unsigned long deadline =3D jiffies +=20
> > + scsi_cmd_to_rq(srb)->timeout;
> >
> >       fcb =3D (struct freecom_cb_wrap *) us->iobuf;
> >       fst =3D (struct freecom_status *) us->iobuf; @@ -276,10 +277,21 @=
@
> >        * command that only waits for the interrupt and then sends statu=
s,
> >        * without having to send a new ATAPI command to the device.
> >        *
> > +      * Re-reading the status is therefore how a legitimately long com=
mand
> > +      * is waited out, so the only safe bound on it is the command's o=
wn
> > +      * SCSI timeout: once that has passed the error handler is going =
to
> > +      * abort the command anyway, while a bridge that never clears
> > +      * FCM_STATUS_BUSY would otherwise keep this thread polling forev=
er.
> > +      *
>=20
> I don't get the point of this comment.  What is it trying to say?  That t=
he deadline value should be computed using the SCSI timeout?  If that's the=
 case, why isn't this comment placed where the deadline is computed?
>=20
> >        * NOTE: There is some indication that a data transfer after a ti=
meout
> >        * may not work, but that is a condition that should never happen=
.
> >        */
> >       while (fst->Status & FCM_STATUS_BUSY) {
> > +             if (time_after(jiffies, deadline)) {
> > +                     usb_stor_dbg(us, "Bridge still BUSY, giving up\n"=
);
> > +                     return USB_STOR_TRANSPORT_ERROR;
> > +             }
> > +
> >               usb_stor_dbg(us, "20 second USB/ATAPI bridge TIMEOUT occu=
rred!\n");
> >               usb_stor_dbg(us, "fst->Status is %x\n", fst->Status);
>=20
> Doesn't the regular SCSI command timeout handle this already?  What addit=
ional benefit is there in checking against this deadline?
>=20
> Alan Stern

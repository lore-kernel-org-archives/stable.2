Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798235480;
	b=spOI+qIRjIU25XjaLx/AVQ1AMufg+BnQtpnQVtwtJGPxoY6UevdiE7evX6jjQ7Yytzai
	 x4v1zeZPftT7ec0aqDhN3R1qqR4Tt0+UWDI7NWQ1u5sA6ryZtr6+FqMQOUFQpl0R6bsyc
	 RVFgVs0YcIdIxkeEpg2AVj4ZvJuQodv2rad46Cg3Fkq9uGM+uRPul+bId5NXZyDq6g1zS
	 ZVKtq9cM7WdedCMtoLyAWfbzxlP93AeKlpD9qh62ITFB0+Bc4jBuoDgAJRB7ARzWrn7U/
	 kI/H88MxNocxKwUCOHDpRMOkm+YIdz9Jx6uIcAorVTX7ppfi1o93/3gk42ubHef2NGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235480;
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
	bh=84cBXmvErG41zFFO5wqmaN+AcK6n0Mcx4DpNXd3034g=;
	b=0m2ZN0umvfSfLGgDBP7KopYdXbxJfrYS0eWLzNFF465hI2ztyy4YgMD50UKHt80uaz7v
	 nGGEUF4W4ofrp5cSfVF2oGhy2TCLxHy/Fht6tWlwxe63s56bemxJYDZEM8/FEYduDN9kv
	 SBeuVn7sUds9t2BbHrv/hh7xL0KN66mgfzkauHI23lJnvrw9fqCjFoDyY9KowxuZ9juqV
	 sNxk5qXmupYsYvctwm/1OXcezIVI31oR8yusWl++lmwqrUvVpo11uywx0AOioQm2xbGej
	 xMnNE0wTdhvveSkAJHBHyPXw5tSG8X9hPlqZcswKSOfFvEpeUfN4F6x/uPIbwSgLFaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b="2cl8/Kxn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.46
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0046.outbound.protection.office365.us [23.103.208.46])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF12606A31A;
	Fri, 25 Dec 2026 21:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=2cl8/Kxn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=CV0MchjZponVovm/567r4CYHVT2OTAGNexgPoHtCpp4BPjFqRJQa3MFEjT/NVqPvnuJOA0Fd7mvXfgiY5WAjR0BOCLSUbZ5/0QqIQWugKrHpMF5L1UwUQYpc6aZAgdSvG1x+U/62LcgtH7gZFozUDWyDbHt89zhh1HEJoGc+zWbuBNzFdmbwfEjN9h+0DKpE8NYxP25JwadpLVeJ4l1Kmg9QaxgdOvEqiSsn3+rS7tC4a+Kw/lEJmUcTbyoHL/o5G5hwCpCsnojCLpLDAZJFya0UgbMN3VNVM7euMronBrSWXRt4BnywubzApJHESEo1K0isvT23p+DJugcBAGZ44A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=84cBXmvErG41zFFO5wqmaN+AcK6n0Mcx4DpNXd3034g=;
 b=fa02EKq9dgl/ycDdirUqkGWWbowl61rqD1Q2Cgt3WoiWS6IOS6EtbV2GmSe7JFBwPszAMbSCZRHPbtIvCfiAwOvIDEQALb9t7EDF7i7szR35KVhgOZqn3/fGlI7J+/9SfveDAt10azN8WI14QcFeZAJxIK6dcmOd+PncOY7h8lR3YqQazWusDP4JjhcijV7AmUaSy0CAqeLHGGNoGk0aucgv+fEBUUHoecqX05Q6qqqX6hU5aSHAgl8M3o0rOSt2LTUK9wTJzsl9axAVqATtNS7WqYVK9OMuOzqFowTbndLLySwta4KN0wT8n/W4+1NTm1Mf3yL0nRSp6JAD+S0epA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=84cBXmvErG41zFFO5wqmaN+AcK6n0Mcx4DpNXd3034g=;
 b=2cl8/KxnmNvtYZW/HDI/kJd8fSoWAH14C1+yQKbYvP6q/IRI51KhNJHsJoPxCk2I6KDRGAOi1yDFlbJ6ZZleUYNzkrCkw28wMFfB+vWgdCAByvtC9zNhTvUnHg0Jhc6CtwEmLFZCc7Hk3KWXj9mMBZMKv7fhvGc0/PxlqcWi2PUaS6fDCLqSIS7Zz6WfZRgoyRLlNLNw4G6xi5b8ldZfZnSjCd/54lc9WzbxRws7Qbu1eS5GYUmcM1b4Zfz47LIFY8GPFtc/wjEazmI2GYHOlT19hRyI2eTo+MOjVZ16tVUCfi9DTm1fnwOBqXqaFPzCJpYvk0/DpnQwfy9OUt2IzQ==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB1518.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:196::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 21:51:12 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 21:51:12 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "stern@rowland.harvard.edu" <stern@rowland.harvard.edu>
CC: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>,
	"usb-storage@lists.one-eyed-alien.net"
	<usb-storage@lists.one-eyed-alien.net>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [EXTERNAL] Re: [PATCH] usb: storage: add timeout budgets to
 alauda and freecom status polling
Thread-Topic: [EXTERNAL] Re: [PATCH] usb: storage: add timeout budgets to
 alauda and freecom status polling
Thread-Index: Ad2Uo1zBGQacFwYSS7a2AcqwTRQtvAAETriAAAFRF1A=
Date: Fri, 25 Dec 2026 21:51:12 +0000
Message-ID:
 <PH1P110MB13637FD57C3423F7884A36C4DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References:
 <PH1P110MB1363D29B82C1F2EBAD07F87DDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
 <97e6b8f9-aa73-4baa-a909-88480f25af0c@rowland.harvard.edu>
In-Reply-To: <97e6b8f9-aa73-4baa-a909-88480f25af0c@rowland.harvard.edu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB1518:EE_
x-ms-office365-filtering-correlation-id: 2146123f-4fc2-4fd7-ccb0-08df62d13121
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|261223233116899003|366016|1800799024|23010399003|4143699003|56012099006|6133799003|22082099003|261028144727099003|18002099003|260925021911599003|260925022911599003|260925021311599003|38070700021|261022113327099003|261022105027099003|261102123227099003|261022075727099003|261021135927099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 aM2g1dO8ysykPo4KrVLJf9/8vePgrAFEG5VBKHKmZT/4r9qiepJY8BOIV1GZc5ceZoVbIx0YX063VOLnDlTrtdSx6T0mzU2g3jqGpDgcnOF0HTq4SCqKm8m5dWJ6qr+XtaY9ar4zQY0zTX3F4lQe+JCdJ3Fh42QzGuU4VmiJtDlgUSxZHiHaYxlj7sTOYbxcFkx8v4YgqJ4IRkMpR6qO7AgyfmLkYVDLSTEAJGuoZhAeMpVaTbbhdRIvE0jpuExItBlyWzvMKFevKQFhXbFVEgXrqvnjspRf/QyI0LPAl/TNKlZOr2cnlMNpjPCyBDwWPcAGsAqcrAq7NiN+CgqsWYQVFQAXJQkDwqadN2ek9fvhDasaWtckkbJKyBVap2j2kIvfs/QNgtaR1gugRMGsGkH8z4G1wlmmYCZrfiaIZ7HY3HuuPN9Cp0rueCVUiU6LFlOoi3JYn5oHbH3ooQHOHqBNNS7b0P8xDNtLEy3J1yR5ygocMAsLXkqo9HRHaIL/oiebI1cldAm1dxwziru0OhNF99mxnasJEz/r568MCyjY4VBb3OUkWPwhxF+QbTs4MygDYnQbzTcnijijx5Zlajbx2Qd53Qqn+xNUWgfkKa9Em4kxy4dbyegVmJ4HA01Gvk7FRLFyptIVjf8FxPviy/VlUiaMd+u2Ey04v4TytXk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(261223233116899003)(366016)(1800799024)(23010399003)(4143699003)(56012099006)(6133799003)(22082099003)(261028144727099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(38070700021)(261022113327099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021135927099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Cv4fk5LC5ubhoBrCU3EA1hsj4JaC/3rFrXiXQ52galSEQVr/s7NWo8I9vG?=
 =?iso-8859-1?Q?/bYI0QmkF0FpLKSRno4BboWyoDDQT9wdfgpuKIkpF+pqnWXzxhAbTul+2w?=
 =?iso-8859-1?Q?iSr68fsvIu/3xVERwvbYgNc9+/2mYwvdJpNdp5Vu5RPHT46zdGLWa36QXf?=
 =?iso-8859-1?Q?xrcjmiqJ1NDGX/9RWSjm6EFDU0gosnjS005vIak0+jZ9Ij4RnxuB9mgPuN?=
 =?iso-8859-1?Q?yqsTp6cLas69blHlPkjPkCHKj96a7i4hnTIh8T22q+7MAwKjoZWbFgY8uO?=
 =?iso-8859-1?Q?G0AQ1PJdZ3sAi5JRBCxqHcol8zKC1yYMzU3hlJVYwX2ooHODsphhc32Xj6?=
 =?iso-8859-1?Q?xQ/ox/j/4ok0atUGwIWJm7BWe+I7U9eOyQNrEFeStumD5Ixmvs/zo9d6bn?=
 =?iso-8859-1?Q?8wWEuQOcpika7psWZZWagYq/UowY4A/xFH49Rlye/0bXguDXqlQhY3aaSL?=
 =?iso-8859-1?Q?oOci2iJv615TpR0qy/HOo8Ih1xl63QdIyBsrp61LRyHm+wbcuYnLSYn0Pt?=
 =?iso-8859-1?Q?2K20YL+ZphuehJ/r5Px7bnNQ9bXQ3RwIag0m3q6qag5KRJZELLRV2slWCB?=
 =?iso-8859-1?Q?WqzGfiUSK9CH1RMXQIaRJPs3kyN/ZZBgwyHOQkUqtrA8fVF6STV92c8Xy4?=
 =?iso-8859-1?Q?wYtF2fZ+Jv9On5XqvTB1ahAutmlfJGdUXsaFB3DejibP+eioTamQ9H89fT?=
 =?iso-8859-1?Q?+hwwHamAWgxgXEZzmlDPEMgK3nFgI4R8JL0MLTYOwWKQ+E6atHzWnNBh0P?=
 =?iso-8859-1?Q?ubhgY4rdLvNaIyANdIHVH6N2aQ7rrBjtcMJRKvzQWUgSXeawM3w0gQ5zd5?=
 =?iso-8859-1?Q?v8t/X7exOqY66b1ii2Qn3F9SF93+nhrgxOwYl3Hdy8lnmGv8Ohd4zFyLjC?=
 =?iso-8859-1?Q?WnHiQopEb1Nx3Lx/t1dhOTKoqXAw6VgKoMcQYvFHdEGxqTEvFSVVSV7Z+P?=
 =?iso-8859-1?Q?e8cyDfp/uk04vYhOPPSRDrq2Uq657Mu7aetfFz6AEEd3/F+aLIdWRe9SFK?=
 =?iso-8859-1?Q?m19W3hFRL5uldeXlDXpeHoA7rv13W7PNUuuWM6ezkrFTCquAKMO+JIU+kS?=
 =?iso-8859-1?Q?pnVbU/gGxMhyDBLyrqOjwU2dCPLTgi5nMtgVq3WrVbsd3Gpz/eEYJiM+uF?=
 =?iso-8859-1?Q?VbQjCIR9aTdoodu9MDx8E8a82Zg1p81mXJQ/Xm8ByYhl2TfsTteOFw7wFX?=
 =?iso-8859-1?Q?umV2P9S6dqi0a3WQ5XTBFosyrTxeubG+QYcLc7VAcP1brISgsSQL1qkcCA?=
 =?iso-8859-1?Q?nNGV5tFi4Q2PhrBVO+xGt9433GXq1w/PTc4EAa7F5NVLnDwIK8asmuQ5Vz?=
 =?iso-8859-1?Q?IArX7xH56vCKTf+WPgkDGKRODnKSaKCsPh0FKJO3+I92ufZ3f/0s6HYMHE?=
 =?iso-8859-1?Q?fJkxEaYyC6vRRXQ3F0lR43czKLnpaNdfsNdkECqNGEh6GnV/AFBxlvDgna?=
 =?iso-8859-1?Q?A9oQts9Ehql41q017k2F+DyEL/DrleiTAL14qyZsVPQs/cRXDZhFmdVCKi?=
 =?iso-8859-1?Q?4BJwi9TfqI9O31MpKZWK51r9LCJaSzBdkNr0pJTOvjFY2RpW7GWdjPR6yE?=
 =?iso-8859-1?Q?0XNB2YGa8L8hYArywtFs/n6VYntiw5TP1a0yS+7PitIGIslDmySd+/t67F?=
 =?iso-8859-1?Q?M7GxcXH/pEvs0BOcsPO+KwjR1yU+2WaYnhMCOfWLX5xlkSo4sPFcbroYZX?=
 =?iso-8859-1?Q?UOtkt2or+7qCLTfZEOmhW6DztLGcFXzJOA1g1vDPnNTDgaz+7gAKL09HqH?=
 =?iso-8859-1?Q?P2+A=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2146123f-4fc2-4fd7-ccb0-08df62d13121
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 21:51:12.1653
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB1518

Hi Alan,

Thank you for the review. I will split this into two separate patches
(one for alauda and one for freecom) and send them as v2 shortly.

Regarding testing: we identified both unbounded loops via static
analysis across 6.1 through 7.4 and verified the polling behavior and
timeout fixes in a QEMU test environment with simulated peripheral
responses rather than physical legacy Alauda/Freecom hardware.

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
From: stern@rowland.harvard.edu <stern@rowland.harvard.edu>=20
Sent: 25 December 2026 16:12
To: Daniel Owens <dowens@arescorporation.com>
Cc: gregkh@linuxfoundation.org; mdharm-usb@one-eyed-alien.net; usb-storage@=
lists.one-eyed-alien.net; linux-usb@vger.kernel.org; stable@vger.kernel.org=
; linux-kernel@vger.kernel.org
Subject: [EXTERNAL] Re: [PATCH] usb: storage: add timeout budgets to alauda=
 and freecom status polling

External Email: This message originated outside ARES. Please verify links, =
attachments, and sender details before taking action. Report suspected emai=
l spoofing or impersonation.

On Fri, Dec 25, 2026 at 07:11:13PM +0000, Daniel Owens wrote:
> alauda_init_media() in drivers/usb/storage/alauda.c and
> freecom_transport() in drivers/usb/storage/freecom.c poll a=20
> device-supplied status byte inside an unbounded msleep() loop with no=20
> retry limit or timeout budget.

These two different fixes should be submitted as two different patches.

> A malicious or malfunctioning USB device that holds the busy/not-ready=20
> status bit set indefinitely pins the usb-storage control thread in=20
> TASK_UNINTERRUPTIBLE (D) state for the lifetime of the attachment,=20
> stalling the SCSI queue and triggering hung-task warnings or panics.

Have you tested this and observed it happening?

> Bound alauda_init_media() with a 5-second jiffies deadline and bound
> freecom_transport() with the SCSI request's own timeout budget,=20
> returning USB_STOR_TRANSPORT_ERROR if the deadline expires.
>
> Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn=20
> of Citizens Bank, Logan Coulson of RSM
>
> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>
> ---
>
>
> diff --git a/drivers/usb/storage/alauda.c=20
> b/drivers/usb/storage/alauda.c
> --- a/drivers/usb/storage/alauda.c
> +++ b/drivers/usb/storage/alauda.c
> @@ -377,16 +377,31 @@
>  }
>
>  /*
> + * Wall-clock budget for waiting on the media-ready bit. Reporting=20
> +ready is
> + * a short hardware operation, so this is generous for a working=20
> +reader and
> + * stops one that never reports ready from polling for the lifetime=20
> +of the
> + * command.
> + */
> +#define ALAUDA_READY_TIMEOUT_MS              5000
> +
> +/*
>   * Examines the media and deduces capacity, etc.
>   */
>  static int alauda_init_media(struct us_data *us)  {
> +     unsigned long deadline =3D jiffies +
> +                     msecs_to_jiffies(ALAUDA_READY_TIMEOUT_MS);
>       unsigned char *data =3D us->iobuf;
>       int ready =3D 0;
>       const struct alauda_card_info *media_info;
>       unsigned int num_zones;
>
>       while (ready =3D=3D 0) {
> +             if (time_after(jiffies, deadline)) {
> +                     usb_stor_dbg(us, "Media never became ready\n");
> +                     return USB_STOR_TRANSPORT_ERROR;
> +             }
> +
>               msleep(20);
>
>               if (alauda_get_media_status(us, data) !=3D=20
> USB_STOR_XFER_GOOD)

alauda_get_media_status() calls usb_stor_ctrl_transport(), which does not h=
ave a timeout.  What happens if that call lasts a very long time?

> diff --git a/drivers/usb/storage/freecom.c=20
> b/drivers/usb/storage/freecom.c
> --- a/drivers/usb/storage/freecom.c
> +++ b/drivers/usb/storage/freecom.c
> @@ -226,6 +226,7 @@
>       int result;
>       unsigned int partial;
>       int length;
> +     unsigned long deadline =3D jiffies + scsi_cmd_to_rq(srb)->timeout;
>
>       fcb =3D (struct freecom_cb_wrap *) us->iobuf;
>       fst =3D (struct freecom_status *) us->iobuf; @@ -276,10 +277,21 @@
>        * command that only waits for the interrupt and then sends status,
>        * without having to send a new ATAPI command to the device.
>        *
> +      * Re-reading the status is therefore how a legitimately long comma=
nd
> +      * is waited out, so the only safe bound on it is the command's own
> +      * SCSI timeout: once that has passed the error handler is going to
> +      * abort the command anyway, while a bridge that never clears
> +      * FCM_STATUS_BUSY would otherwise keep this thread polling forever=
.
> +      *

I don't get the point of this comment.  What is it trying to say?  That the=
 deadline value should be computed using the SCSI timeout?  If that's the c=
ase, why isn't this comment placed where the deadline is computed?

>        * NOTE: There is some indication that a data transfer after a time=
out
>        * may not work, but that is a condition that should never happen.
>        */
>       while (fst->Status & FCM_STATUS_BUSY) {
> +             if (time_after(jiffies, deadline)) {
> +                     usb_stor_dbg(us, "Bridge still BUSY, giving up\n");
> +                     return USB_STOR_TRANSPORT_ERROR;
> +             }
> +
>               usb_stor_dbg(us, "20 second USB/ATAPI bridge TIMEOUT occurr=
ed!\n");
>               usb_stor_dbg(us, "fst->Status is %x\n", fst->Status);

Doesn't the regular SCSI command timeout handle this already?  What additio=
nal benefit is there in checking against this deadline?

Alan Stern

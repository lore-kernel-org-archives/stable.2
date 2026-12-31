Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798698198;
	b=nS6iLbfVJEI9ETCTDtdUbAtA+ocziYhdf3C6wZN4B10XxJvpn8oRDiT6qnDQ8dZCgtP5
	 jfL5seXlcHFmLLlSdafd9n13cLFAlr5YDi2noFObPhIgAQ1lkajzPvISQEcLPWqywyUuC
	 mi+G2QPcAqF7qYj4TuAEXHV+B/wyk0CzRCPWDGFR3wXmSiFNA4EeVJ8eEIURQqnMPawt6
	 ckYi9fDiALHpXwlVVcDAPS2/ry4mp7qaGXRHlnWaDtzqLIrY2b9R12bpvjfkxwuKLWEdp
	 dLPcRQ788wjm8rnF8WzlQ+NsIBlp9ojO01s6LuA+7yFjW0UYVAscT6ZtavQj+I3BGSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698198;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=mQ72aFXiRp0Bw8e465ZqltVtatQWE7JtEXaAGY/Z5bY=;
	b=TAYXP5IvKZMyynp0WIBCJP6C+lSQVCqGcx6wP6PsxRLal00F5aun7+TbP5IKsoCdjz2S
	 P24qCweawzfESQ08y7EG9TUy6CwNDCEZBP5JcxHtFpIXXFw87GSG2HMzzZAfnHTDh9suW
	 CMfk5nweeY3ZIYMPI2cM+Bo0y7hMXFCfJPuFgJA3jVkVx7INkQGXvJn3Ec7+6EAgSWKW8
	 oY6UaoNe6NsHMPOL+RdY0TwbZLLzT+YTemMw0kkOd3dR2waxORuSe+ftJsADavGlvdHWh
	 gv2IxlrcFGP4QkReQtnWmYLs7DId5hoGjNLEsq7jCTeYGReBOYL35uVS9OnFYKovscg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b="gzozqV/B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.70
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013070.outbound.protection.outlook.com [52.101.83.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F48F606A31F;
	Thu, 31 Dec 2026 06:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F48F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=gzozqV/B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pk+OeWz8ukEJq9jHtIApqiMr9XQQ53qvCAYR5o8GLPbmA4hJL496XYv5t6UwM+FDns9RHMcmhmVOuCnEIxhWvSVpkVvehPM+J5QiPTgAdKAebndRUXc9D60+miCH2AmKMBvAHpuKbJi4WHGfqk6OHuRNRN90FeCO6eEVCbHw6R4vuMxhXP3EncnRkUsBi4pzgMQTsi1xssgHDwF3n7u/mVyBhFKujqJgr1QlNQCrPlLGMnxG0HOE3UTesPrhilu9PJaHvFM4W2llQqqPle6h1B8dAXEggNPE0KAR35mJJH1RoAIPTL51gpjBP28j4iuyYAaq/U3xT3sgdG42BulZgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mQ72aFXiRp0Bw8e465ZqltVtatQWE7JtEXaAGY/Z5bY=;
 b=RfZeP3PWkY/owyA/b7sVr+Ebh7mMC/C4vz+hU9scS/XV8VfRnwxEEuv7C9P36OIzfDxtci55m6Ei1q5aF1OAlnOK9OpEp/dxlTH7Ag0ydwAulNPgXu1RSIG5viH88xhqSyM5+od7S83s31G+5F6yezIO6UWx8KEl/lzqVgJTXef3T3IGX/nXHjHL1gn00GJvePB6l/+HE/x783yccGcsVvWlie/sm3qFM6ehJ+9BQFESlGAKFoGdV5g8CKOh+uds53dymkSCs1a4NUJitimsZAIlVKGu3Rb14HxqfnWMoGOY2XAKKLWdnDeqy6unwRj6E++eplpU8t/c0DO7p4pZMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mQ72aFXiRp0Bw8e465ZqltVtatQWE7JtEXaAGY/Z5bY=;
 b=gzozqV/BDqm5l1dt9Vephk6oowGgZUaJrzjUUeRb/MgngFRVzrOo1pi4HK40SXnVGgSB5lQGg0BI0lP4s2reAk5Dp8dSyVdpvu9STYT1j6QwRylI17N7SIr+C7ZtEkmjsx5kXZT3y86bpnowAnJgBdL6Y/fvBLMIcNKHSP4ZkvpNimYmj1Za/APIL6JxsNMpt3kjhxeDPmLW7OzUekZ2HAgBZ7NEZw/gVDImu21vvrxTNLIL+pr0rPBTJ1I+TXPP4CJcn8YEGTlu3I4vSELf59xcmzeJMqJe/JJbaVJbxkAUfDWqBMu6C46PkcCV3/+/38tkUvIYXAJ+sGdAOIwxUw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VE1P189MB0958.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 06:23:12 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 06:23:12 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Minjun Choi <sbfmt06@gmail.com>
CC: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: Re: [PATCH net] tipc: orphan packets that arrive from a device
Thread-Topic: [PATCH net] tipc: orphan packets that arrive from a device
Thread-Index: AQHdlzdFZ/XiOm1c3EWayih0nCQa0bd2rKuR
Date: Thu, 31 Dec 2026 06:23:11 +0000
Message-ID:
 <DU0P189MB2369265531E6CCD0D5FBB5D7C62FA@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261229015223.359-1-sbfmt06@gmail.com>
In-Reply-To: <20261229015223.359-1-sbfmt06@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|VE1P189MB0958:EE_
x-ms-publictraffictype: Email
client-request-id: 3020dd7f-9fa9-45bd-9aaf-d51726de9cb8
request-id: 022ece20-908f-4684-1e58-08df67068ba3
x-ms-office365-filtering-correlation-id: 022ece20-908f-4684-1e58-08df67068ba3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|23010399003|261223233116899003|1800799024|5023799004|11063799006|56012099006|38070700021|18002099003|22082099003|261028144727099003|261021121427099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261009223027099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 13ur+FU0U7V9zOVkZ8F0/pbVQuTjIR71BN7iaIyGE2Hg5327sEDXdI+3V5Bs98bkuURw/daqDVpKIzNudXzoXfU9eBG4pmywaWNSbmOdBR/tDIrAW4Mfo0mVMVi+AiqlR/zYFY/WMhUpBx68w2qnOS2PK9HgZt6+EveEJbLIG5JwNymt5uF4viaYAn33/0fv7YDioJ6vBxUMwoIfwWsBNV6xxVcQ6bQYnvR6nRqm2Q/SBfp+f0rb8RWH76BLhWSGRplSHjzh/Tx2NolmrJ7Mmsl6N0vDj46EpFfRyy3+bSoQGZHBXULO1TcXOPpBv/F3KRBi9ITnpvE8I8h0hoJy71rqQwhpEe8UCgyHj+6bpz8wb9O2hF5EIidkzFIOl8yhmw0AbmO5iM2Pn7HNaInta1mTVT3J3tT1DZvUE2LcDK/G1bQ6pjLYDPo6N8nCpPY61MrPl5ocBdYnH8v2lue4lOM/TWYbAvDnGt7AknrNd8CFJMcF7x81rX1YMdOQEoC8XzQHt3yMXPXYVM6HmqJA1sSRS3KWIG9o/zF89eT1IbomLSoJ3IecIYcc9SAE8K0pQEJ8KsQ7aPquUbUWGKxrCXPik+jlkOSBaidzv48MBJ0HP9DF275LhcpgtgvYgChKwToMhZeDdUDH6wkFXYIuSdKBhD5gn3zPzlGbYEg9o+V0GURvKaRzIoG7dcx0HvK8VAT1MrRnv5agDBvGQmB3KRR1toMEPx1LrxUfU7ibSIY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(261223233116899003)(1800799024)(5023799004)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261009223027099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?RCSAok4DP7tyqrqtpatqa24tfzcJMe2Y8r2EE6PZcoAa0Lk/MjCdX1WZFd?=
 =?iso-8859-1?Q?/ERY/casSCwhEkpw67CDAvPTw0HWX5aJBzW4czsFkimQViiHr4eWlKPUMu?=
 =?iso-8859-1?Q?fulxZpsbrmbtwlGtQnvdPpFox2bqe7nnUBRgwkQ4P8sR5QzFaIMPB/RbPa?=
 =?iso-8859-1?Q?hRnh2n8ynOSwnCbHauBrCoRlMEged89unKTCZ9k6809aEzWLs2SmEpRwIC?=
 =?iso-8859-1?Q?2Q86TSNeomv71HO6wojYO07Erwf4g5kNaIw2bDyVQQphJ1rZu/Y+Kg53b1?=
 =?iso-8859-1?Q?nC4gjZR5nuDwodEBbhV17DG4PPAVl85Zj7HWTQcQML0k4/LG9d+WcMOlyh?=
 =?iso-8859-1?Q?boNyKZAH60qjrD0DK5j8LHAE4gRzUF34tuDjv7XOCZyDeYNiBtTYQ723it?=
 =?iso-8859-1?Q?KH48cYszmpTGXwyIZfT/UbsoL3iZGVRc0hgG5gs0YXV/V0SyILHTSqmXof?=
 =?iso-8859-1?Q?pVLgnw6ZObWWKA76bIlR3hvcee22eK1x5fpbVbXtyMOqmdhA+n5ucwzYwm?=
 =?iso-8859-1?Q?j2XlrIjSNAoolBvRrtXCujeVz9aoyExQkBGdDJxMS6dfrQUQPO51K5MXbj?=
 =?iso-8859-1?Q?ft8EUQLw6tvWSplXz6gryL3hua+s/tLlckGiIDsvLedAu2+e0oIQzvTRol?=
 =?iso-8859-1?Q?VoRI730b7gTM3rS88Rkjusir6UYjq60hG+s+yz1c9TFUwAQ6HHNCMeSPC9?=
 =?iso-8859-1?Q?OLaqt8kNebRO5clMhnQMezfJSIC5hgVh3X5YfZ3Z8rvV7BFR+MitVPIeS7?=
 =?iso-8859-1?Q?sJQxYaIL+lQq4qoXUwfJ5ys2w/XmFzBYf1aQIUED9nTfJuDJFBvQYzQ2wt?=
 =?iso-8859-1?Q?NuS9U58JwVAtM8GY6qzKparokABef2iVYxrPXdhDb5ivhZxxi6dEHH5dEc?=
 =?iso-8859-1?Q?LyvoP9hIEyCVXg/GoRZLXSwhzxCilp6rlAVhOz2eKT2guo3C1grFQYMDMt?=
 =?iso-8859-1?Q?bLFmfu6JXbqobQ7symmqOdN64CtE5gNk14V6ELZKqg4KO+NriDCCq1wU6V?=
 =?iso-8859-1?Q?OmALQBU26Va08khc6kUYvZsXHig59gfLnMuXan/5f74yztP04LnPiuMRhN?=
 =?iso-8859-1?Q?d/W5omXoI6ncFNQJOkXqt8Or9eG+XnL+5JIGhC0vQ1zTQBKaYfEV8c5WPj?=
 =?iso-8859-1?Q?XwQTd7iyiXHGnPyMK2Dwmoj6IMl+sJbmI8H7dWqEhYNEpJOkaWdnG3iO9U?=
 =?iso-8859-1?Q?/9XxCPI3KgNgfyFuE3UYQ3/YO7+zA1U/B9H/psp728ADiCyywp7nNjBTtn?=
 =?iso-8859-1?Q?erUUEdvuzXppf15K22NEFtppH36WDdS6Gf2rplDt5HHWSYZ9rFK/AzJRfR?=
 =?iso-8859-1?Q?4ATwRXAo5BBbddFYHVh3lkneXNzsPO3FfBGiRwYNSgA1vLT94BjgBxSegV?=
 =?iso-8859-1?Q?j+LK7sgiV2HOmxWEqbuinkc1Hv9FpokyzN4mV+4L8OMNj6K/Ez1mu1SU3g?=
 =?iso-8859-1?Q?Q9lPgyH/aQvGEcrBc1M+Y8NW62Ads8ZEQUsMMYXD8r1QlpqrAmXYtijQPa?=
 =?iso-8859-1?Q?KVwV38loQpNwDgIe59PBeq2Bo1Z/P6JXmO834cW90rq+CVGpXtVdcBM0NW?=
 =?iso-8859-1?Q?7buDjhAUHAIejHh/4U4DKQDnPcd7kMVSojVi0zJ47SxHovKBjCKa8AKsEY?=
 =?iso-8859-1?Q?5IuvGVB82QesJ+xzU81BDviFzcsIDikQfbBcd/rAKb/SVNPFpmCpbAbIia?=
 =?iso-8859-1?Q?3F6nzDlPKTGGM55NPlFHKJSmj3f0wpNAjRMGBpOnwO/SKiP512pbLVumuD?=
 =?iso-8859-1?Q?/9uI/BJKMkJfaeQyfF1AJSRxohyoCk6FW7q69fcALY1M8rEwGuWWHXC+JZ?=
 =?iso-8859-1?Q?IFGJPm+l6Q=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 022ece20-908f-4684-1e58-08df67068ba3
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 06:23:11.9734
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: diJo1phttl/gQms8j0LCV3wNmlPiYNwGu62FyDh5DeepdhVDkogwXeZPXLoOD9wS6YK394AU2ODdPOeSKBtj5IzW72j8hLSd8uZgD46P5xM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P189MB0958

> Subject: [PATCH net] tipc: orphan packets that arrive from a device=0A=
>=0A=
> A packet from veth can still be charged to the socket that sent it, for=
=0A=
> example an AF_PACKET socket, when it reaches TIPC. TIPC keeps the referen=
ce=0A=
> and tipc_buf_append() then breaks the accounting of that socket. It adds=
=0A=
> the truesize of each fragment to the first one, but the fragments in the=
=0A=
> frag list stay charged to the socket as well.=0A=
>=0A=
> When the message is put in the receive queue of a TIPC socket, the first=
=0A=
> fragment is orphaned and uncharges the whole message. If the sending sock=
et=0A=
> is closed after that, it is freed. The other fragments still point to it.=
=0A=
> When the message is read, sock_wfree() calls sk->sk_write_space() from th=
e=0A=
> freed socket and writes to its sk_wmem_alloc:=0A=
>=0A=
>   BUG: KASAN: slab-use-after-free in sock_wfree+0x15b/0x580=0A=
>   Write of size 4 at addr ff1100000895c294 by task tipc-frag-uaf/61=0A=
>    sock_wfree+0x15b/0x580=0A=
>    skb_release_head_state+0x72/0x2a0=0A=
>    kfree_skb_list_reason+0x1c4/0x700=0A=
>    skb_release_data+0x44f/0x5f0=0A=
>    sk_skb_reason_drop+0x105/0x430=0A=
>    tipc_recvmsg+0x571/0xde0=0A=
=0A=
Please update above stack trace with decoded lines (by using ./script/decod=
e_stacktrace.sh).=0A=
=0A=
>=0A=
> If the tipc module is loaded, an unprivileged user can do this in a user=
=0A=
> and network namespace.=0A=
=0A=
Please remove above line.=0A=
=0A=
>=0A=
> Drop the reference to the sending socket when TIPC gets the packet, as=0A=
> ip_rcv() does.=0A=
>=0A=
=0A=
> The bug was found, and this fix and changelog were written, with the help=
=0A=
> of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline=
=0A=
> and 6.18.71.=0A=
=0A=
Please move above AI stuff to after '---'.=0A=
=0A=
>=0A=
> Fixes: 9c4c325252c5 ("skbuff: preserve sock reference when scrubbing the =
skb.")=0A=
=0A=
TIPC does not fix another kernel module. Please use this tag instead:=0A=
Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")=0A=
=0A=
> Cc: stable@vger.kernel.org=0A=
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>=0A=
> ---=0A=
> The reproducer is not posted here, I send it to the maintainers separatel=
y.=0A=
>  net/tipc/bearer.c | 4 ++++=0A=
>  1 file changed, 4 insertions(+)=0A=
>=0A=
> diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c=0A=
> index bad8a513d91..faedbe6a82f 100644=0A=
> --- a/net/tipc/bearer.c=0A=
> +++ b/net/tipc/bearer.c=0A=
> @@ -716,6 +716,10 @@ static int tipc_l2_rcv_msg(struct sk_buff *skb, stru=
ct net_device *dev,=0A=
>                 rcu_dereference(orig_dev->tipc_ptr);=0A=
>         if (likely(b && test_bit(0, &b->up) &&=0A=
>                    (skb->pkt_type <=3D PACKET_MULTICAST))) {=0A=
> +               /* A packet from veth can still be charged to the sender.=
=0A=
> +                * Reassembly changes the truesize and would break that.=
=0A=
> +                */=0A=
=0A=
Please address below comment from sashiko:=0A=
=0A=
[sashiko]:=0A=
This isn't a bug, but is veth the only source of packets that are still=0A=
charged to a socket here? The comment in tipc_l2_rcv_msg() and the changelo=
g=0A=
name only veth, while a TAP device looks like a second source.=0A=
In drivers/net/tun.c, both of these charge the skb to the tun socket:=0A=
tun_alloc_skb()=0A=
	skb =3D sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,=
=0A=
				   &err, PAGE_ALLOC_COSTLY_ORDER);=0A=
__tun_build_skb()=0A=
	skb_set_owner_w(skb, tfile->socket.sk);=0A=
tun_get_user() then injects the skb through tun_rx_batched() and=0A=
netif_receive_skb(), or through netif_rx(), without orphaning it.=0A=
If a TIPC L2 bearer is enabled on a TAP device, an ETH_P_TIPC frame written=
 to=0A=
the tun file descriptor would reach tipc_l2_rcv_msg() with skb->sk and the=
=0A=
destructor still set.=0A=
The skb_orphan() call is unconditional for accepted packets, so it covers t=
his=0A=
case as well and only the description is too narrow.=0A=
Could the comment say that the skb may still be charged to a sending socket=
=0A=
(e.g. veth, tap), so sender ownership is dropped here?=0A=
=0A=
=0A=
> +               skb_orphan(skb);=0A=
>                 skb_mark_not_on_list(skb);=0A=
>                 TIPC_SKB_CB(skb)->flags =3D 0;=0A=
>                 tipc_rcv(dev_net(b->pt.dev), skb, b);=0A=
> --=0A=
> 2.43.0=0A=
=0A=
---=0A=
pw-bot: cr=

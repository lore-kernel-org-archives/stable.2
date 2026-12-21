Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797819241;
	b=4/w/f1MXeofg8j2wb/vuOPqkka6h0Gv7haj6A3umdEGybiY4Q3cKV/UnLIyAVKp3yHF4
	 qPbIm0Sk8W9/c0QEoK28D6sZ8R/bvv5l4bpgms6ScaiKxC+eSREVA0mLE7wldr1dgZj5e
	 YVxLqszkwMADJqOqaHwK0LKfFXyXQ6GRoSKbK2TBqbnU8fjcR2R1ChvwwQvI3o6oy90WJ
	 nnvZYEj096Odl2FCWkYlQG6TzZzi2z3wDMHdruzfWd6JLDTE1s+h76hluABeSUKrFIKra
	 z9UCdPJ1qq+yB3cqeAjjicgm8sKrYaB5tcD4spXlrbwiO1If8dsS2JHC5O/x0i7AFNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819241;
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
	bh=COCajC1JfusIzbqDl881kk77G8IAB6hmwVrGSevzfkE=;
	b=mDB9TVpqgS7POKINqS+JXxBBvoycO4EczAndFuoj4ko41st7e0liR2J7CI2F2QpDPfRN
	 e3ZGxUciuZiUdQHfxUxWbJzxiOGbuZ4iDxdPjhjw1S5Bhf7Kb6m0+cHsVRI0dh1ztJITg
	 EwRSpxvY72L5SiSr5Cm97buI2wcHQVZdJ+elD7nbprT7eyp2l48ccq5UuuXURzZix90MK
	 CXW3/ZissFFqSM8aLQpMk1FV5YlUytdaAoW8DHmJV/eX62FPpbKw+Gmf/tZWv386DdmUD
	 UPhmq5/iX0zX+8RBfOyzyzr/j3YYz+VkdW6xFVTyxnGUnLT2wnHOAwnkGNh4pJm3xDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=jaXhJfdZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.38
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012038.outbound.protection.outlook.com [52.101.66.38])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3903606A31A;
	Mon, 21 Dec 2026 02:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3903606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=jaXhJfdZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t4ta2b8J0J0+SI6ZmVP4xYv3+FjJ1/TaxEos9aS0E2FTdtyaYNbrhVTlRgaF/3ilNnBO/PZoDqV1832+CEIOnekv9fiDUQEHmRcKxyz1agiJGSMXzkRh+/gsDK1Pv9XskbnklFz8fKkIxOKtkCmT+1xa8zhR+fx0M5ZWlwgaCqC8/N4GFWVLm+48hdTkk+HH4uU477Bpn3cu+TXV4zbe2QOxlUD//t7YduioK09fR2v6TZFaqAlfMQz9+BICeoPf8Bt0FjDsA98KN0AXq5VFxB5+LgevXJnl0698Zo9F2NtBL2wcq9Tlp8G2zvyjDU2k1xx9DJ/rVOtHA65bQReH4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=COCajC1JfusIzbqDl881kk77G8IAB6hmwVrGSevzfkE=;
 b=gxOi72PGtl+1HEmh6y89UZshzPkL2Pm+CWJrAI9+wVa8z4Mi9aJ5bH54FTD5wEHbq97tlDYD0R8vZy6mLhmQCDE2grzRmAg253pfo9SvHzgmJbPRGHCRJDRppvQbalEAU4ed03ZDk5iDpNshcsWA5gmzRS+iz64n75hKuf/fkYI7TSY8zz+3vJFy1Jcb+v6H1bL7K2jv+2/XzHWMPEZPIR8mlbXbDPWXGtVJDeDi6M0qaKKeyWtCKfGHcvCVGClYihRu51go6PEhGPPsGXTxF2BPDz569KCxXwCcmESKOx2bw5YOJRluMNmNcbYE7AMeKvKIA/IjFYmD0dcr5MfNNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=COCajC1JfusIzbqDl881kk77G8IAB6hmwVrGSevzfkE=;
 b=jaXhJfdZtKPR9Wm7rp7XqW5OCAbzMhdAzPkNXDVX7N8KMkxNkQ1BUHrLfiUjKYwnJI1KYdzpMPPOcWWZwF8Fk7qqMVYv4URpU8p4Kq5PGn0cnvaNYvjHbHOvghWLk/C5MTbVm4xkpD/M1FbQKJWPv2yDtlgoM5n35HZPb4+YhcO9A159ODLLcSMFEDToocduX65QbdYJ3eZ5igDuqnd2GHOeQlPorMXs4/j6H2XXT8ZDeoxuRPBoK3DAnd+yu4v1dLJBsiQXOHQ8tIYgySY92izIydNb6hv3dfb283/NpzyA/T4FmIOjX/TvEbgrzQEaxGKafwY53OGlZEYG91xcNw==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DB8P189MB0811.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec 2026
 02:13:57 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 02:13:57 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Lee Jones <lee@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Jon Maloy
	<jmaloy@redhat.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>
Subject: Re: [PATCH net] tipc: Defer purging cong_links to
 tipc_sock_destruct()
Thread-Topic: [PATCH net] tipc: Defer purging cong_links to
 tipc_sock_destruct()
Thread-Index: AQHdjT76wIPFQuOlN0+wVYxXbVi6NrdmxMRp
Date: Mon, 21 Dec 2026 02:13:57 +0000
Message-ID:
 <DU0P189MB2369B0DE466B76C48CB74D29C6592@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261216092222.1355846-1-lee@kernel.org>
In-Reply-To: <20261216092222.1355846-1-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|DB8P189MB0811:EE_
x-ms-publictraffictype: Email
client-request-id: 1785c43a-75d3-406e-bb2d-034f8c5a0c17
request-id: 253fdfac-77ef-4aae-6f1c-08df5f0811bd
x-ms-office365-filtering-correlation-id: 253fdfac-77ef-4aae-6f1c-08df5f0811bd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|7416014|10067099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|56012099006|38070700021|11063799006|22082099003|18002099003;
x-microsoft-antispam-message-info:
 MPUFoNRV8svxu3KeSBRBVn08nwv+b0ZGfJ6hmUF6BjnRM/QzSHxh1LZD+lR7sUI5eUpV17BpKGYnMUaIgs0jhbSAfo9Wm25oth/ruoS+fpyn8368kc6JsbzWX+3omjAiiShqozbG9WW8DMcgZcW0Q37ET8btW1GgyOORCRQ+S4vegA9FPlUfahbyVWd/m9YZsKHYe9Ruups+ccIhX7AQPeiIlUI8ECnKqPD/aH0YaTUpKKuVMj+D+WQPXvXpVgRhSpc5xVRr+/usbQ9vBPh4Pk1yUeqVIpRQnjgVGIZzPxClq2k+JAzdq3HJ4TMTRZScaublip2QgeogwR3VdqFAuXD2UcnkhOBK8XzBRKNTBgO3lG0J2i45c6jqXSjhvtnE/HrQdy6gUF1pNb6nfTvuKip5q91haVK9ossHNtVYQJzqOiBsLuZjjp/CcW6oZazPnvcF/qsFXVEM0M1szyPlcnZI/Y9Fol2DjK1eTc+/s2SjjTrLXFpVeQyudgCLcr8bPZzyLlqUtrANxlGzWVA7WmdytUEYygsVzrGnuRC9GuYT7y36xTyBC9l54YDtDjCsuvh10Y1+JlL+1c4POfkOS/g5Nz14ATLPiygNyqEEwh1+xweaOa04wonSbeXpQQXJ5ULn7diNlBcM+4lwNLY7kOTgk3lOA+NLfJ3vikaqF1D+VVD7GgmR4onynIUkb+6iuL935+cl86o6nztPYpXs29SM52tpZqANE1UbPxwjybk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(10067099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(56012099006)(38070700021)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?CX7+9KUAlUp2W5Q3fs4/OzfllLBjthv3h7DCu4le21UDp9j0JeUze1OPNX?=
 =?iso-8859-1?Q?WosXsKvIhz+IUlak1QAuBrWXSRu9wsamtvy9mXO7xBqyalAQQbstLa3K7y?=
 =?iso-8859-1?Q?1RSZ/S/Q9u67nE1ErJ/Rk/O6ogEM1YG+F31ISp+4+3sHTkkbZxXXnzWPwk?=
 =?iso-8859-1?Q?DrXlxMP5TPsH5kvs++HBpH++qHyhGsrknddKArX7V9swIMLneq4H5kQDhR?=
 =?iso-8859-1?Q?bMV37mjwUum1RttyJZyODorIk8zf9LPnYq30uJP/8W7WD5gtHkQUbjhvvl?=
 =?iso-8859-1?Q?Zz4/b/m+eUqRU454aOwQbryTteaAGX2OvesvmMac0ybILq7tRCFz8rMBNa?=
 =?iso-8859-1?Q?quyk5rwLrTz2uzp6QvUI6cn9UxIxCXh30hTkP6u2k6h4ZLU1lMjap4m0lt?=
 =?iso-8859-1?Q?E/EzJ9CSd1uVHb44vQrz0j86IDgxBW/8hfuqUwgzwNtHtS5bzJz/YOLYhq?=
 =?iso-8859-1?Q?rxN9B4BQpEEvw+Y7GCbMXFyZ5TAcULthpG8cHXYbSIr5/huhIEUaTHVbuQ?=
 =?iso-8859-1?Q?U6zwoaJJDdK6gJd3CSqpFAbAZvP282JgCJKXWguNSV8hfcHVxpxcj8ojrt?=
 =?iso-8859-1?Q?cKlGmS0MOzz9MYFLP4/LHuhhwFf+GsBLnyM4XaHVCmvvKqE8oFOmZbKPEX?=
 =?iso-8859-1?Q?z/QTK0F9WCz1raAqdteIFKDHhl34rJopyv9OpoOjB58//0wa9WGQPZ2VdZ?=
 =?iso-8859-1?Q?YOjNryCHETz8gllGUVfMEBeZ+kql/+LzRVh/0jCWA0eNUDjtUPkYPzJntT?=
 =?iso-8859-1?Q?MPFyJlCen5Nx9VYJY4Mbsm3nbLPVkFduXurDhwG0q1y5aCBqKGgsqPH2qk?=
 =?iso-8859-1?Q?NUjGy/Hlx94f786BYxRvoDo6R5KQmgNpKxBapdby7MzMNBtoey3daR0BCF?=
 =?iso-8859-1?Q?xgAJYrZ6aZY+ueY/IdZGrSpsKqQ1B/TFv6HR082Bq8yXKYR7DfB8FFGfhk?=
 =?iso-8859-1?Q?2eXROO1kVxK1lLvOhfoK0rvgx6NINU7IiXDQssFg2Xqo83eOqus7J44kcH?=
 =?iso-8859-1?Q?voHjPUsDQCkGGw+OgeBflrBF3JD3Ty+8o5IW3IoVGG9MMMo47tWM3e2+Um?=
 =?iso-8859-1?Q?dBK3GfXv8Y1eTyU+uJuccdAHFxQRpPSB+chnhfC/RXPc8M6RUJe736qwPb?=
 =?iso-8859-1?Q?0+6GGBIfKgyF3GRPpfVA/OB+isxGhCehjwvLKs8XM3PxfWEK7+VA6PV1DI?=
 =?iso-8859-1?Q?NgWtqDodoABMyyhZBuxsUqhtgLkZ3f483G09THFDOh2Bw9y+4+6Tr6/QFG?=
 =?iso-8859-1?Q?TFQYPOrLEaWjn98TQ7A4cEoZX7uGapVhJIAjf20XVng40+u1ku/ipjivTz?=
 =?iso-8859-1?Q?OeZUAvYAXYT54yCNK7xyKltbi9IweGmN7/QBDFK896Nn3FpRoscSpcXn/p?=
 =?iso-8859-1?Q?01O26Y5lpsk4JSpBx0DebgC0f/pc/BtHuAOFO+DdPRhNDDg2l/n6A1fnqt?=
 =?iso-8859-1?Q?6z9bES9mlKaqBwpWSWvmnq6HG8ycZe++Sps97d3Gf4nT4cOpOXOwdQSY3B?=
 =?iso-8859-1?Q?UdEC43RsJsdL5/YOF0h1TPvyo44txAwUf4NAips8ra3JWueg3pVGBDEXUf?=
 =?iso-8859-1?Q?xcIrnU4shtNfxrysENPnyuSPwraqq2kHdE6OmJyDn7L3lxAg877/hgld2j?=
 =?iso-8859-1?Q?2Kf+c6TT1CuCk3OaD6j1i+dvkhiU/ffc3iM8btEX2uNkB/gG9VWTbYbE+n?=
 =?iso-8859-1?Q?U0fkJHzpYASpTLIkSEtKGsJKMtZdl+QlwHOFeWxXR5gla4a+qcCP++JDH+?=
 =?iso-8859-1?Q?eUXcm5/WwaKQKd14+315HmswyENQ6Kg0nBZlDRXXwUHHNv0qSZJ8aEF+AR?=
 =?iso-8859-1?Q?FaR2IWU8MD7d4Fq4OG2+qYgHO4aBIPiIsdFVS0vNOoJzSx9ywgABNnMFQy?=
 =?iso-8859-1?Q?s2?=
x-ms-exchange-antispam-messagedata-1: uCBBJIm9IOS0vQ==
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 253fdfac-77ef-4aae-6f1c-08df5f0811bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 02:13:57.1352
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qcQGe9giN3DsKaSptKUs63U8NRvhF6JJhlXaleySe0pzq1nsJar9VG6Dz6l1PnB7yGkA1MtnQxm0gajwDXzJT+KheNUDdCtzgEfqUmtuYQQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0811

> Subject: [PATCH net] tipc: Defer purging cong_links to tipc_sock_destruct=
()=0A=
>=0A=
> In tipc_release(), tipc_dest_list_purge() is called on tsk->cong_links=0A=
> and tsk->cong_link_cnt is cleared after release_sock() has already=0A=
> dropped the socket lock.=0A=
>=0A=
> However, a concurrent tipc_sk_rcv() that resolved the socket via=0A=
> tipc_sk_lookup() before tipc_sk_remove() still holds a socket reference=
=0A=
> and can acquire the socket spinlock after release_sock() returns.  When=
=0A=
> such a receiver processes a SOCK_WAKEUP message in tipc_sk_proto_rcv(),=
=0A=
> it calls tipc_dest_del() on tsk->cong_links and decrements=0A=
> tsk->cong_link_cnt concurrently with the unlocked purge in=0A=
> tipc_release(), leading to list corruption, use-after-free, or a=0A=
> double-free of struct tipc_dest.=0A=
>=0A=
> Move tipc_dest_list_purge() into tipc_sock_destruct() and drop the=0A=
> unlocked clear of tsk->cong_link_cnt in tipc_release(), mirroring how=0A=
> receive queue purging is deferred until the final socket reference is=0A=
> released and no concurrent receive or timer paths remain.=0A=
>=0A=
> Fixes: 365ad353c256 ("tipc: reduce risk of user starvation during link co=
ngestion")=0A=
> Cc: stable@vger.kernel.org=0A=
> Signed-off-by: Lee Jones <lee@kernel.org>=0A=
> ---=0A=
=0A=
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>=

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275749;
	b=jJj2oQBl/DznMgSs42vcZBSxdbSp7xeWACzWzoLx3tDlounYRgPqpTopkaSRYMUd0kaz
	 HSwnhPDyqEqBKJgZz08+f+5J5gTrATwkpJ5vPgjfTcLjIqmGLJxgP9d0gEQslsRmpURzv
	 biL3gaduo6NCIIlkrAyL3owUU0PCZWkZ7Kx9stMX939h1ojdmZLydltq96hG0r7TIBDYM
	 zM0TTMF36dSVKoRtLrvqAj7yt3k2Tg3sHm6aRmMLJkABeUQ0DsvOLwZJBgY72qFQ3rJml
	 I14JGg3Le5yEXQZaGKxVm/yWAXe510o9AZJYNCEWbP9HnOzkyf3sRsuOH+RmjUaEgPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275749;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CNbVp64rNw9aI4YW/5nsMaZ6O+hEeL4S7lXCoFwR8pk=;
	b=UQbim8NiNYabxD2VrQRD8sZMeYW1K3+wHfybj1C8Q5B1LCLqDIeBu/rgQPG/TJ6/1erV
	 NfQs4qhW/oIlfow8h9r2JFZbWbMk/BXY5emQEraTIs+1NuKgYFKJRFqrcOrtipzKYib8u
	 Zi33XfznKVu3kuGZWSq9LBb9fkPSfr3II3T6CY0BN/9Uj7PmOnqulSPUc2hAOr3BBGyDw
	 oFTqglRYunBG4gJyHzuk9cAtAHsr6bxnhEGUWwrEBEYBMMeLS6s9slKY65c9vfInpoR7J
	 tBKbicc5WlLdaYSsEi9J5bTnmGEl2Xz8ptB9GGKQorcCzm/mZiY0w47EfYAyUWx+B5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hueske.digital;
	spf=pass smtp.mailfrom=hueske.digital;
	dkim=pass header.d=hueske.digital header.i=@hueske.digital header.a=rsa-sha256 header.s=selector1 header.b=NHI02l6d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.171.82
Received: from FR6P281CU001.outbound.protection.outlook.com (mail-germanywestcentralazon11020082.outbound.protection.outlook.com [52.101.171.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239C7606A31D;
	Mon, 14 Dec 2026 19:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hueske.digital
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hueske.digital
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hueske.digital header.i=@hueske.digital header.a=rsa-sha256 header.s=selector1 header.b=NHI02l6d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jMUtBozTQyc1tKi8ukSsOb1ieZMy5LfRzS/o7c4DttsX5c+WZDkWdmaedv/od+OSJFeyTcoBJnwyZNFxBvTWieQciqDtSZGkeUVZ682/JpWcyUI++l7F7eITPMD31QrbXm64Kf2VOau1TLgGWzRAQjLYCQn56say948bWz/eDGck9pLI2mmiSi2+FLhmb51fJLuumngPiONdI24+tnDe2uYe4YhlHv1k7lPcpCgmzswmUEAC1m3cOO+/HqM6dMy9SdgS+ck6+AquY75mknDQ3apSo463L6pBNDLpY6y6jZuhvB+Oo5yVvvf3TyT+MT17/fvvm/ACETf2GnC4Qe+y4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CNbVp64rNw9aI4YW/5nsMaZ6O+hEeL4S7lXCoFwR8pk=;
 b=tBOiB2sofNR9xEoSv6uMC89TfkiR9qsCtbVS/hLVPOU6hD7LsabyoEwGg7EOyRh8ZANzNd768Qe8AHWrfoabi0GUoyN4HojfRLdTXT8F+Fs5tZzePd9TmJc38NaL4eldwtJpeco2tBBlTxk/ttHr3YzDiGXTFDLk5iV+aeyUV3m/ZXC/fSV92ozmVMJJdOKoive08vW7pHU6o8zIoLcgRV4RTQqeXl/jtfWI4EB2oChRLvuo4TO0LKARNpAPBOSZgfY/SDYfPweN/DnaHEwwkfWLbi86Kchi7+2CHJU4XTjFW3kLzmfH3WcGN1bdzSJ9KW1YOofo1pi7unH1sz/Fuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hueske.digital; dmarc=pass action=none
 header.from=hueske.digital; dkim=pass header.d=hueske.digital; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hueske.digital;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CNbVp64rNw9aI4YW/5nsMaZ6O+hEeL4S7lXCoFwR8pk=;
 b=NHI02l6dL2NfgRSiNkdNCkdx10YLPp+jmqygPUzEdFizUWxdHFx6UrVyoBrbsBRqJML9D15lEbyHVRL+8LPCa7z5vS04GSODPPVr8KiW9tGom58Kg5lpoYZeoawQBzj85eh/Cxwt7jneJgMT+oGtfL+0H/v9c9zWhnt7+bitspfUIdrx45m891JKtKH0geiin/0IU6D0gShtr22YNSe37Yb3LQ9RCJMUiY579E6DG2eFoPzM5zV5gTAerWzxYKP05ECXOWLhtrR2036XqKiKAfcRG1dsp/dVHBxyv5Mu4n+oIyVZc4LCcRxXJuYsy4C0YwrZCTjqnPeCtX8j2n/HPw==
Received: from FR2PPF06DD270DD.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d18:2::b)
 by FR3P281MB3392.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:5c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 19:15:45 +0000
Received: from FR2PPF06DD270DD.DEUP281.PROD.OUTLOOK.COM
 ([fe80::8543:a904:a874:44e0]) by FR2PPF06DD270DD.DEUP281.PROD.OUTLOOK.COM
 ([fe80::8543:a904:a874:44e0%7]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:15:45 +0000
From: "hueske.digital" <mail@hueske.digital>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: "hueske.digital" <mail@hueske.digital>, Eric Dumazet
	<edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan
	<shuah@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH net 0/2] tcp: TSecr of ACKs sent by a request socket
Thread-Topic: [PATCH net 0/2] tcp: TSecr of ACKs sent by a request socket
Thread-Index: AQHdi/tFrEk3YxO1WEuQ/dkDhbRxzrdc3t0AgAAIKAA=
Date: Mon, 14 Dec 2026 19:15:45 +0000
Message-ID: <EE43D5A5-B202-4B42-B270-86E18F1D8DDB@hueske.digital>
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
 <179727398202.3294.6896413585056627462@kernel.org>
In-Reply-To: <179727398202.3294.6896413585056627462@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hueske.digital;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FR2PPF06DD270DD:EE_|FR3P281MB3392:EE_
x-ms-office365-filtering-correlation-id: 00cb5895-b92e-4126-2049-08df5a16a761
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|34096008|39510400006|23010399003|7416014|376014|586017|366016|18002099003|22082099003|38070700021|10067099003|261026121527099003|7055299009|261022075727099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 wrOBi5J5vUbwYCcdLqaY76dSTSm+Y8ob7rfxfQMmPFx7DAuPLdHGqgGgWvJIVj2KueqVcpoHDUGodOQymSdF4EAJk0KRKMVjmVorKAnwKkr2u7nKJFv8U5mkm3hKKJ7p8u+n8fDUB6Sc6619V2DmCIGfPdsqEiU3/sShNxBJGpO6OjTdesyPScGwSc9uuCJTRu9B0/PiZAFmf5z//2Xp9/rTVVNfXthTMGbIKXCkGAuN87QMtfx6Lh305gf2FURih0OY/YXJbhDYEnbTEGMgbfkxW0w7FHPCJOW6SbTPCkOSOqUMKDA5SghNfiBmDrwp/VDZZ0Vlif+iURRxWWHKOiSNDzFTpzMY4xJ/5NsBwif7MuaZF6mWYL+qFQeM8Db7X/ISwKbeSSy37yYbYN9UC836FKFOUHS9ha6pNNW+sLOWxPF68W4n7FKdRJpqo6bEqEJMoKUsLr/RkyBhfv3byDWSLWeWRmKqCly5VXMJ0mrR3j6xaeGqj6JCAIZmUO/aXjguHC0WyD1AIBUs79paHXJJcpwk3qCsGPQkyvTCVPCtAjR8sUGwxDbIE/Tc8dcC+M7Oi+V5klSylhVJ2KZi2v4j4Sz/anZOCROksNwM8iDIF404NktmP2hEofM11mXqR2tq6sZ3kINQlvRqQoA5SNUOwzVsxRIY6WTXx/ENdJeDW+B71f8mEC/l5JYgyXezVK3t1W5DW2NdXU0AncPjz96grjfiEO6QmYcHL3nzJl16z/vX74EZ8tQB1predRur
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FR2PPF06DD270DD.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(34096008)(39510400006)(23010399003)(7416014)(376014)(586017)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(7055299009)(261022075727099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mTH9Znvcsiv/VTGljfrbA48gLqus7Q8024gSuskWhB+73YopO1unngP4aO8h?=
 =?us-ascii?Q?wLks9XvGBAkyoBHQ4nt09XZb2XBuZu/Pfgg3hIX+hgUaafkv0wyLBctf1Njg?=
 =?us-ascii?Q?6iubCKwnvfchzoZ5iYc4rN7SiBZzVkoA6QxibLSUoGfUZXjGAtZXpypJxmTf?=
 =?us-ascii?Q?iym6/vO/KdWcXVEBoJpJuqOhD5klnYQJJJrGqjt5o6knZupH+gHHgm0oBjUD?=
 =?us-ascii?Q?s/varnTXULnO/JMAT0c/rEJZJ7lyYVx1pfJkl3hGn9gwMxhFgOsA8IK3tRNe?=
 =?us-ascii?Q?tmpIu58vkReuWgBGqdx0UZQVrOlgquAwpEzh58c3V/FBjPeqijXW9ylC8V+e?=
 =?us-ascii?Q?BEZVCrsQYSP31Knm+q9aei+NH7clh3GR72LnVVM69rJL5uFm823NRXkYQHsF?=
 =?us-ascii?Q?vCc5PWCQ5ngdlckFEGlkRMILIiqtGyiPrvj2+Wt/SfA5Dxzhclz7q3gYKz/c?=
 =?us-ascii?Q?AVB2VtnZfWEhX0o3LXd2eMwWeaQ2Z20BsJU0ZH4vaye9dRqIPu4xPb6M8rfl?=
 =?us-ascii?Q?YYCoNr4DX1MENicmUABoKBkvX3lJ1cOgSdV1Y8qSlWBJYDClhxYlwW9Y7uIO?=
 =?us-ascii?Q?c6ROfGOcNvwEinEdyRJM6Tnnp63fSpDoZQ6k+VTppi29y2ff7b3tae63N5m4?=
 =?us-ascii?Q?dVQoW5QErvL9KVP7W6PS6+eR/sUFerDJH5nUNywKYql92rojjKJxI8GX6yWN?=
 =?us-ascii?Q?71F1mVzcktJB1KwTZ8R1G6dQ5qIAWqdBNXrj6neV4mTAus3IYqc2jn4HlwNI?=
 =?us-ascii?Q?4w/00XDWGn6p7mjds5Eu/ph4/KqJCmeVS4C2yQy5PPVazsRAgjIXi7pEwYfa?=
 =?us-ascii?Q?yw0tDuWPXe9gwnitClAZSH/JWVGUe1KvbpDnSgaupRUAscNjNf51LSfx+Ur+?=
 =?us-ascii?Q?unUSo5nGD/c/yGalmGlEjpFwqkUrGe+vd0wki8B26ioRA5KEeS+NlvNUOaHz?=
 =?us-ascii?Q?8GNtKme5gx4t6hC1b1/C4tGxI8J487pigsvoPPveNzCVuuhHGM56O8U9T7Ye?=
 =?us-ascii?Q?SJxuyWU6UO4bJscJOQP7+uiBDTZHAuDfhO5de9waZcD+RJO/ekvnQgil8uVR?=
 =?us-ascii?Q?EUjCZtVULDb6rmIc9CXu7SVv68RDAajv2N7IZpShSV44FC+iQkXipEChcACG?=
 =?us-ascii?Q?lawXVF0YZdQ6pAKpSNxCacrVEHxHv1D7jPjLoGj4nayoAX1rTHDEKw4iTNWw?=
 =?us-ascii?Q?90mxr/gNOHjDyfXWCR/0LpjskE0mEzpoe1r6veHvtA4x0eIQC87oQHQWky8J?=
 =?us-ascii?Q?5dVSPbo6PnKbUCqPp85tWyl14aHw7aAwmRzcovKDLIOUxbrsyaIAu1lGQygI?=
 =?us-ascii?Q?kyNCqfJAK65GS5PPDH0YaeXaLQzGYIHLzODy9L0jgC0pfn6xOhxZSif6jh0r?=
 =?us-ascii?Q?rhZkEyxBWBPwX4NT5H2JJoXz95baZOKbvAhbiemz7TQckNiH2NsUNDbFjJmX?=
 =?us-ascii?Q?An1EszR0iVW9OG/wi0nG9tH5UxwppuJPf1mfRv36kIwk+OcWQ43hoLhuuXBK?=
 =?us-ascii?Q?+m/E0VCeis5qk28BaV9ijm9WCKGOG/coNWZMGmzbutOrej2fkHyPP4WvYg0F?=
 =?us-ascii?Q?1EOnBOks3vc/DlGdm676y8Oiv5mPJHaRwmGPZ9MRaBymTG9tMH2rzrKdLIvY?=
 =?us-ascii?Q?ZnpAU8GK9vpOd0O32+YS9vAPSKy8sVr+GyF9GMdZnO6QBN9ttJMRAbB7Lgsm?=
 =?us-ascii?Q?erG2jHKSQ1BMF+hXloKI4i3AXMqWZ+FnzrDSH+VFUCjra8aoWHEQoZsRrWhI?=
 =?us-ascii?Q?L4mLzCcSvg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <1D925F578DE7664396D4628F6BC1B9BD@DEUP281.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: hueske.digital
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FR2PPF06DD270DD.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 00cb5895-b92e-4126-2049-08df5a16a761
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 19:15:45.3342
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 820d0d4b-1c67-4e3f-9fbc-4392df6f0881
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: K3jCpaq3i/X9bGBZLxcRVxXMRfIxCHGBseGr3CNfh6czJcVaU6ztG53EAPLzvX97Ty6xF4ukjMhTEdCC4/OWYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR3P281MB3392

Hit in production. Our WordPress sites run Apache (default AcceptFilter,
i.e. TCP_DEFER_ACCEPT 30 s) in rootless Podman containers, reached
through rootlessport, Podman's userspace port forwarder. It keeps the
proxy's idle connections open with TCP keepalive (Go's default 15 s).
A few times a day a request hung for up to 31 s. A capture on both
sides of the forwarder showed the request dropped with
TcpExtTSEcrRejected after the request socket had answered the
keepalive probe, until the SYNACK retransmit at 31 s.

The analysis from the capture to tcp_check_req(), the patch, the
selftest and the changelogs were written with AI coding assistants
(Claude Code with Claude Opus 5.5; a second model, Claude Fable 5.2,
reviewed the series before posting). I reviewed the result and take
responsibility for it. Testing: a userspace reproducer (TCP_DEFER_ACCEPT
listener, client with SO_KEEPALIVE) and the selftest of patch 2 in
virtme-ng on 7.4-rc7, before and after the fix, as in the cover letter.
On net/main, tcp_ipv4.o and tcp_ipv6.o build without warnings with W=3D1
for allmodconfig and allyesconfig on arm64 and x86_64, before and after
the series.

> Am 14.12.2026 um 19:46 schrieb netdev-bot+sinfo@kernel.org:
>=20
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
> - How the issue was discovered, e.g. hit in production, hit during
>   development, syzbot report, manual code inspection, LLM or static
>   analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.


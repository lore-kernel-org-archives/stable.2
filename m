Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448265;
	b=m3ItyVBlFvpI9IUKLK2pXKX1G1TJpyuiMRf+Vsk6LF/TfFn+XAKdClOtkdzE8cVhv1/Y
	 Tjg5+chnadYpgPZGyyg4GKfoKq/ee0IAqE09oFG7WZymNs0JTsx1R7hfFrS0hfijjqeWx
	 Fk88ktfEsCNelWKJhypbBvVRZuiNIcOv+vv/8UMOyd3r99Fv+79Nccq5+HJ1DY2xqNzyi
	 aID3t/m5XGIE85MYsZvTUoh4AV7Ki1VPgFGVtF4YWySi0dQCIm3AodpGVegfsdqmhb9FF
	 f3h4J5pBKc0b5xLnjaLcGENuHaI31ziMyC1JuiGDvTZdkh6dH2lvr3hsX0N7LuYRl4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448265;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=87o39f4Kt2HqgH0NBQZYyug0oUq2F0ZRM/01fPFmOzA=;
	b=VoaUriCZapOydP72VmqdQsAhPaHEnD6bsLnXVNFoyTOEPXnkCXAKlGnZtvKTp3aPXYCm
	 QpVsW7AIJyrKaOdEHfMxO1kVFfXjlDwdHXXrKeiVQ8tvQveMUYSmpxDwZkPK3qV1d/HYj
	 SBKoZp74y7SI1p6nwDUTHwGkm+d69/q7YX3JV6zN3JH/Uqpg2K9iymJMLR3k+x5HXDb9f
	 dfUS/jXmdTtaKZmkxEDVIGCCLfOqq/n0L5Iwgjv86+JulRO5cK10NJe9Gl3qrHKlK8bg3
	 y3e0eeJxffpeK7GPHGhnDB+xcfU5mUqPV493DK7GpvIz7fZygNda+FxzKWyh5zl7y+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RpGCNDxA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.22
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011022.outbound.protection.outlook.com [40.107.208.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581E1606A680;
	Wed, 16 Dec 2026 19:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581E1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RpGCNDxA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aigNDx64Opq+mNuChV7LIEO/H7Hujb54eITXQOUuL8kkp++Ud0wwkk+gwpB592cgf5PG4KI2Br984gh911cXQU5zQSZysdNdzoe1IPvHO+hbZ1ptbLr/EQ9K7COxwxEFSINH8AX0HbHylc4X/UL8Z22rrTL6kWsnXSaVJMFjuDI0SVMkrkwUpJS4jocQ1aNuzagu1kDcuzDbNHcQUWw13qiw7MJEf/ssh/zafwVak5npzxrdwgqlJSmrFzCv/ar8AQxK5eBXvax/Np3rNrs7ncLfMgNYzM+Tr3JhJB2t3bjbkUgQ8uoQkqK1F4wsvND+onHcQ1AGFVzc3UnuSZC4gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=87o39f4Kt2HqgH0NBQZYyug0oUq2F0ZRM/01fPFmOzA=;
 b=RsDIDoXABl/vRIVrZQhA4HbPGpG9TRJZYe0r18fuFCCo+YqEthgsC87gNoEbqX/ME9JprZtqoCjjUnZVsh53FdfEawei59ofcTwrpDtKKGPS6yiwp1+7yKoLY9R6ubzw8iV6lPwso8VLWWHYkKKDpcALmBaMF1mgGIumh4zOeCkmp3emuLjmvg/jklwBm6LoZkP5TwumWpsqwLmyNl96AmbIfQTdO3P7On7xvQFQJeQiLQNPRc3A5wx8yX9F/J9OrmPc8jyHRR8DE5ID6C3W1i3Hd/U614VwD3Eprqv+9s9K+vJTUpNHBS8uqCaeWocb9WthMzPyAUuw83+zHmMgGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=87o39f4Kt2HqgH0NBQZYyug0oUq2F0ZRM/01fPFmOzA=;
 b=RpGCNDxAncbdqSCSFTShjnhOtpq0/4KbAiuzLk2MoSM038O2YdYiAU267P19WG9PbMRwKe0API3arO7k3xz9DAKfF0zUcPVp7iK+Q5QYVOIMkL3ssPYgHIjMOZUSB0ZcgLFw3iYCxTxPQwoz1O2HFqupsUAHLiV3orbo+eXdF3swzteXWYWs/UfQui7AQZiQylbEFeqZ36/w2Vj3jMhmWp9Xep4agx39Mf5Ns5fxaLi+qBb4ZG7OHGRBSSHD9A6s+pjqdx1qe2bn3iCOoflIOsfSxy72pCbPJ4LWUL8BMkFy9dOUa/Waps/emK2Ew7I7x3KOeE9VTGvEi07+y1BwDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH1PR12MB9576.namprd12.prod.outlook.com (2603:10b6:610:2ad::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 19:10:59 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 19:10:58 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: netdev@vger.kernel.org
Cc: sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gshan@redhat.com,
	Joel Stanley <joel@jms.id.au>,
	michael.bommarito@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/2] net/ncsi: validate table sizes in Get Parameters responses
Date: Wed, 16 Dec 2026 20:10:47 +0100
Message-ID: <20261216191048.1672042-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
References: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH1PR12MB9576:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ee1b55f-15d4-4dce-9217-08df5ba8513c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|5023799004|56012099006|11063799006|261009223027099003|6133799003|3023799007|4133799003|18002099003|22082099003|261028144727099003|261021130227099003|261022113327099003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|261022075727099003|261021123027099003|261102123227099003|261022105027099003|261021135927099003|261022115727099003|261021121427099003|10067099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	C7Txqkxj419ZmQyr/sWBYYgCa1rlqbOGHQO3DBrQCNxx+jD6Ns6j09MlT33EXXPVjHAq9JHEiolcyY7YUrKd4Og/kyJ0HDMISp9Eon6wzCvv1hwq4sBKAgdusKt9FImUoFQ6NN+sa1OSJdoCwVVBWTjB/b7CThMk749YeQExhNTixMAga3tFp+0StXJvRBCYWIhE/iT+8hsU1cxlWVREHE3j/kHAki7aZQj//uHFKXbz4djDBdlaUqd4PtB5QpE2Lhof5fGia/8/vKNrSxhQR+/QXFpLE6DRFgQo5g1OCwqJnfZN0wyTtvEvzjjO2BGznwhedT0h36GdgmHz+u+AL/pg17oiU9SlQATQH5bq0/am+6Q4n84+dhdZIn6pDHLolO3slBsEgtAe9DBm2Am0SmpMhFU8rLu0zfnd9Hhpf2mR4Nv4meXq4msOzgHLFlDJjMaUIzLLexaUrebQfihtu21ZbskuFhCL9JYxedpbzIpjJR+d8lVH0ikfIzBpM8pGRSVaZ8cKbKIeEJg+gJDgaLViMmWBu4M0FRGTp3k4ftOy/Tui2PlWvKyl36UXcLbukvZj3FCrGkdpTixAtNECdZI49dqQgsqO8ePxfXQhNSjIFAEmvgeX3foaDVFZK3ipe5tljqQFpKxJqAXRA6V5IspDzAm8Ms+Z5l1rSfYGqc8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(5023799004)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(4133799003)(18002099003)(22082099003)(261028144727099003)(261021130227099003)(261022113327099003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021135927099003)(261022115727099003)(261021121427099003)(10067099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zg+4mY0nsDs5rPEklY+Ae7EHvXPF75wHFUq3eDVeOk3oslc5bslIoMHxgrn0?=
 =?us-ascii?Q?P7RXyWeXeJVEJLnqI+YrLNwc0kMjrqIQfaASjFRSub+eEU5nEZRr37vKtCgs?=
 =?us-ascii?Q?kYiyP+9ixc5q9kh7ZdXvouVu1c5SIV8y/H3lkWpI01IPH42TURK4vx3wwsmU?=
 =?us-ascii?Q?AA/v1qNP7sJDdcru5UYDWp5rFVsJtsvYPe2Ualw9NxQpKTe4TNHZhKPRlPHm?=
 =?us-ascii?Q?TuaWLN6ssiUy/G2ew9vAW78/j6RS1Y1UwYlQVQuLILca1Px5UoBzyVxf+ZRC?=
 =?us-ascii?Q?MAwIAvWqTcVn0MwNrKuXgM17YOoz4Y5WLt7IAxgKaxG0tvct4jDfJ49gXWNp?=
 =?us-ascii?Q?IkOftUPp8R4l+lfVemVriVIixgLPDaRSond8Z9GTrKpd8BiM3QG+cb+HFGeA?=
 =?us-ascii?Q?ZcCHIMLIDoPkMM29KkcJNOmpsZYlU++TcV8XQ6PNS8cniD+oNliiD/A3s7w8?=
 =?us-ascii?Q?QUOxcZ/IdW/N1ZSi+kzndQ6Rqa/fPwygaAHzK3Eq1+Z/I8dQTjs3wg17AdLq?=
 =?us-ascii?Q?M7z15s+X6h1AY2StagFNTY58UY9RS47DZkViru+HBNCG5IVfzFWPEXLPW3nS?=
 =?us-ascii?Q?/F8sqzNiJPkllniNh8HP2GME156JQhfZI5aR5NZvBmUAgUtw6Ubwi+BKSWMi?=
 =?us-ascii?Q?kwI8x6VSKmQN1DATSNVu7t4dyoX1VbJzHplFDcdRyBYJVT0XOETMOaLhaTgW?=
 =?us-ascii?Q?GiauMmgPgcC6UesB6aXswiWNGAZlbHHW/S2fiuzciZ1vROYNrGt7j5UrCIoq?=
 =?us-ascii?Q?Zci//hW3Yup2eLZ1F0wm7xumOxTspZHJbxUtmmkNSOoc8nx1UaMyMl/Xph3A?=
 =?us-ascii?Q?tsWM6VJK064FcDfIdgqBrM6GA+aFRJg5vCsyE2sGkzcDUyx43sMF6Xf3x37H?=
 =?us-ascii?Q?eBg6iQ4TGEkYQF3o1M1kJNE5fmTje2zIX55z7GPUAMXmDUpcaeUBOyDzz/7O?=
 =?us-ascii?Q?DfhoxEvAwvXxBc2u1luZufl6iHdEZrR8cA/UZvhO7o582G2bKHQISmIsNWZ1?=
 =?us-ascii?Q?SzE8ZJy6myP2JQjlB/QYxLrsE+rp8rPQ70Y7IUgPzBVFL4PfcABq5oIQEtG1?=
 =?us-ascii?Q?s3csMIo+93Ww0m8qGUVE2b7KsV2DR+XV/lByZC5t4mLwIuYf8kIaYzkXDjNm?=
 =?us-ascii?Q?PZQZwse/ezc+ge5vWWcmCyWTyTWzuBHdlklq2JZMpXLHggN7BR1sQFgI7kt7?=
 =?us-ascii?Q?p1QcDPGaxEgQN3GT6EBzgE1+bhsQBPhNkuJzJcpdnB4W6Ls3LBeTeyE7hstw?=
 =?us-ascii?Q?Nbs4Ge1xek24AqNoUy8+86hv9DBfxYBfJCGR4hFrVumuMhWkA/QUS9i1M/pF?=
 =?us-ascii?Q?bY0CGYIlxQIhhxXAQj21pwBFmx9+ZGx3SYcNnEhwuilkrwoy47DdiB4YE5RR?=
 =?us-ascii?Q?g2pBVvWp1CGEDnJLq/d5qrUaTecqX2FeG5dHpKiEzwsMqkLcJ8n3NkGPS+RH?=
 =?us-ascii?Q?v8zM28AnxUPTEyVNCAyt6hCFbcX77yXDeXOUi0+vy5vc5eEJgsQJyJBBETox?=
 =?us-ascii?Q?VZeg9lE3GC/B2SvQ5sGVGH1bkmvAy5bVPRRHacg7QZ0YXCbY7nlEPj/8xy7u?=
 =?us-ascii?Q?gI9RRPwymxFq8ViBus+oknxsApLOCGYnrHVpxNJOlDq5+FSd5e3KU88bkmZD?=
 =?us-ascii?Q?Kn7LV8tcxLS2svXD6nPHGnDKeNIQExL6OF61AOoHVtcMo/rcVv8Gr1k0kx5W?=
 =?us-ascii?Q?bSNaWowxevljMI4BNCVtYmrBcPgGchG3Ri6RbEocHKoxLzaoB7VrC+0Q8Xvv?=
 =?us-ascii?Q?cWhShr5GLQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ee1b55f-15d4-4dce-9217-08df5ba8513c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:10:58.6866
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: td4VUzuAf7Mi9AFzKTyea30pbCVu/H5GVhVPk2w+dWDAFTdtskpIbQMDz8f2OUJUdT6o2/17Q0ZUOCebpYuhLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9576

ncsi_rsp_handler_gp() copies as many MAC and VLAN entries as a Get
Parameters response claims, unchecked, into tables sized from Get
Capabilities, and one bit per entry into a u64 bitmap. The handler
reads a short response past its end, larger counts write past the
tables, and 64 or more overflow the bitmap into the table pointer
after it.
Responses match requests by instance ID only, so any controller can
reach it.

Pull the response and, before changing any state, reject it unless it
holds the fixed part and both tables, Get Capabilities has allocated
the channel's tables, and the counts fit those and the enable flags
(DSP0222 v1.2.1 Tables 95 and 96). Unlike Aamir Ahmed's reviewed but
never reposted v2 [1], cap the counts at the flag widths. As the pull
may free the old head, ncsi_rcv_rsp() logs the handler's type, not the
header's.

Found by Claude Code, an AI coding agent, reading the code.

Unposted KUnit tests added to ncsi-rsp.c trigger a KASAN
slab-out-of-bounds write without this patch and pass with it.
net/ncsi has no selftests.

Fixes: 138635cc27c9 ("net/ncsi: NCSI response packet handler")
Fixes: 062b3e1b6d4f ("net/ncsi: Refactor MAC, VLAN filters")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/AS8P251MB0001747FE185395C4303F511C8BD2@AS8P251MB0001.EURP251.PROD.OUTLOOK.COM [1]
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
Prepared with Claude Code, which found the bug, wrote the patch, this
message and the KUnit tests, and ran the testing below. I reviewed the
patch and this message.

Testing: the KUnit tests are not posted; to reach the static handler
they are #included at the end of ncsi-rsp.c. Under ARCH=um with KASAN,
one suite feeds the handler 17 crafted responses and two more send two
each through ncsi_rcv_rsp(), as replies to a driver request and to a
netlink one whose reply cannot be delivered. Each runs once as is and
once with fail_skb_realloc so that every pull moves the skb head.
Without this patch 9 cases fail, two of them through ncsi_rcv_rsp(),
and the 11th handler case crashes the kernel, so the last 6 never run
(a MAC count above the table size is a slab-out-of-bounds write; counts
of 255 crash). With it all 21 pass in both runs, and each of 16 mutants
(a check removed or its bound moved, the reload of rsp or either log
change undone) makes a case fail, KASAN report or the kernel crash.

Not covered here: the checksum read in ncsi_validate_rsp_pkt(), which
runs before any handler, and unsharing the skb before the pull. Yuxiao
Zhang's pending series does both and makes the same log change in
ncsi_rcv_rsp(); after it, that hunk here needs a three-way apply:
https://lore.kernel.org/r/20261202033609.1934503-1-yuxiaozhang@google.com

Earlier patches for this handler, none merged:
https://lore.kernel.org/r/20260422160342.1975093-3-michael.bommarito@gmail.com
https://lore.kernel.org/r/CAANnmVBJ7NCV-SJrFtT9FO3VnaCK3xG5UzNud4xxoicxpY5qCw@mail.gmail.com

 net/ncsi/ncsi-rsp.c | 46 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 39 insertions(+), 7 deletions(-)

diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 84cc8ac0ca2f..3187513d62e1 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -844,11 +844,16 @@ static int ncsi_rsp_handler_gc(struct ncsi_request *nr)
 	return 0;
 }
 
+/* Get Parameters response payload up to the MAC address table */
+#define NCSI_RSP_GP_FIXED_LEN	(offsetof(struct ncsi_rsp_gp_pkt, mac) - \
+				 sizeof(struct ncsi_pkt_hdr))
+
 static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 {
 	struct ncsi_channel_vlan_filter *ncvf;
 	struct ncsi_channel_mac_filter *ncmf;
 	struct ncsi_dev_priv *ndp = nr->ndp;
+	unsigned int len, mac_cnt, vlan_cnt;
 	struct ncsi_rsp_gp_pkt *rsp;
 	struct ncsi_channel *nc;
 	unsigned short enable;
@@ -864,6 +869,35 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 	if (!nc)
 		return -ENODEV;
 
+	/* Check the fixed part before reading the table sizes, then that the
+	 * tables fit the packet, their enable flags (DSP0222 1.2.1 Tables 95
+	 * and 96) and the tables sized from Get Capabilities.
+	 */
+	len = ntohs(rsp->rsp.common.length);
+	if (len < NCSI_RSP_GP_FIXED_LEN ||
+	    !pskb_may_pull(nr->rsp, sizeof(struct ncsi_pkt_hdr) + len))
+		return -EINVAL;
+
+	/* The pull may have moved the data */
+	rsp = (struct ncsi_rsp_gp_pkt *)skb_network_header(nr->rsp);
+	mac_cnt = rsp->mac_cnt;
+	vlan_cnt = rsp->vlan_cnt;
+	ncmf = &nc->mac_filter;
+	ncvf = &nc->vlan_filter;
+	/* No tables: Get Capabilities has not run, or failed to allocate */
+	if (!ncmf->addrs || !ncvf->vids)
+		return -EINVAL;
+
+	if (mac_cnt > BITS_PER_TYPE(rsp->mac_enable) ||
+	    mac_cnt > ncmf->n_uc + ncmf->n_mc + ncmf->n_mixed ||
+	    vlan_cnt > BITS_PER_TYPE(rsp->vlan_enable) ||
+	    vlan_cnt > ncvf->n_vids)
+		return -ERANGE;
+
+	if (len < NCSI_RSP_GP_FIXED_LEN + mac_cnt * ETH_ALEN +
+		  vlan_cnt * sizeof(__be16))
+		return -EINVAL;
+
 	/* Modes with explicit enabled indications */
 	if (ntohl(rsp->valid_modes) & 0x1) {	/* BC filter mode */
 		nc->modes[NCSI_MODE_BC].enable = 1;
@@ -887,12 +921,11 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 	nc->modes[NCSI_MODE_AEN].data[0] = ntohl(rsp->aen_mode);
 
 	/* MAC addresses filter table */
-	pdata = (unsigned char *)rsp + 48;
+	pdata = (unsigned char *)rsp + offsetof(struct ncsi_rsp_gp_pkt, mac);
 	enable = rsp->mac_enable;
-	ncmf = &nc->mac_filter;
 	spin_lock_irqsave(&nc->lock, flags);
 	bitmap = &ncmf->bitmap;
-	for (i = 0; i < rsp->mac_cnt; i++, pdata += 6) {
+	for (i = 0; i < mac_cnt; i++, pdata += 6) {
 		assign_bit(i, bitmap, enable & (0x1 << i));
 
 		memcpy(&ncmf->addrs[i * ETH_ALEN], pdata, ETH_ALEN);
@@ -901,10 +934,9 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 
 	/* VLAN filter table */
 	enable = ntohs(rsp->vlan_enable);
-	ncvf = &nc->vlan_filter;
 	bitmap = &ncvf->bitmap;
 	spin_lock_irqsave(&nc->lock, flags);
-	for (i = 0; i < rsp->vlan_cnt; i++, pdata += 2) {
+	for (i = 0; i < vlan_cnt; i++, pdata += 2) {
 		assign_bit(i, bitmap, enable & (0x1 << i));
 
 		ncvf->vids[i] = ntohs(*(__be16 *)pdata);
@@ -1253,7 +1285,7 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	if (ret)
 		netdev_err(ndp->ndev.dev,
 			   "NCSI: Handler for packet type 0x%x returned %d\n",
-			   hdr->type, ret);
+			   nrh->type, ret);
 
 out_netlink:
 	if (nr->flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
@@ -1261,7 +1293,7 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 		if (ret) {
 			netdev_err(ndp->ndev.dev,
 				   "NCSI: Netlink handler for packet type 0x%x returned %d\n",
-				   hdr->type, ret);
+				   nrh->type, ret);
 		}
 	}
 
-- 
2.43.0


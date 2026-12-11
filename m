Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993793;
	b=mu5/GQlIx70NfFq6BPYxaPzqsqOZ7pNXBT1uaPbgK+/XSh26mFnurn61pp19mX3IgssQ
	 73Ea5HFFIpkIch/dhMb01lxDt/BGD2CtcSNvG4ieqcwBGd+f6I/t+mFW5f/3ps5eo7HUH
	 cZu6r3ju+VSvgo4/ZIadSpKFCFBN/7AQ1jicXBHbjMcIPM/Eqf6XyEAVovbWhhrNq3Z4Z
	 mD9kaEtqWu4Ysq9pO18EiY/OfCSRr0eeYwqOmMVgItNKWuQKQODy+x140xWrNSHrkfEvJ
	 /8iN9rszTn/VVlOQJO1KTQ3gCX03SujCzm2cqAhEIpzwIx0O9YLVgWVyf8vtGofPryw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993793;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=JyiMvq/36w6yjBPt6F3WB9eY4cDTQs3mnpW6D5LperE=;
	b=cD/1kpSoY2gKp3ZCVsnXauT1C2m9W6nGq3PLhU+Hc+evKxwCUTPgURdXih3Pbde5oAsr
	 rIfPNRigEfcmnAhLjiYGSn0CE1+++gk5lxL7/le4D58JHAxJOjFVx+aRvbrrK/YqTZ0xt
	 Dyr9tYRSmsa/qCytNiHjyz8Q2B9UN/wtjNpTpOFZnTsIY7ISA81wphdXpi8v13rW2RPfc
	 VyzEJEvEKHB61YccMYXLI+Sd0d6xUceQND5wLndTZVaXZxY2gAO4P3532D267ZEZQoIJx
	 kq6EzXVIqzOasf6J4YBp6kNNkwoblGewCYiLUXyEcdj0RE3tk4JAhYsO+YkTy2bcL0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=iiAU5H7l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.48
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013048.outbound.protection.outlook.com [40.107.159.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8560E606A687
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8560E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=iiAU5H7l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BbsFyuI673OqatQPByXzP9SQZdv3WAI2pbcH8glvl93BYgGuRB1Q5QfClw0PpyuTtmiVMkiroXgyfjratj7Onqgpd4AHYINRPJeJwNr6gbFXTblpCzQO+JlJXo15uJI8zQarrVzt1RKZa0OBIrXcJ+WJk7nPVy0bnXoscBD9xPRMdgGjY2GcSJM5KnOklC0nhrMSaKbqJUGInxILEIidn2/1mLcYH0geumpEvKOJoTwGHPWZd62WruK3LRHbqSAOJpHD/++ftIcCuVPJryElxjGF3bQygsAchIHnkVOA9sB9lRQ/yVVFefgYc1ZPM0RqiaZEvmmYZzE5p35kvWgpXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JyiMvq/36w6yjBPt6F3WB9eY4cDTQs3mnpW6D5LperE=;
 b=frBN3WcKwLDzp8PE94K0FLxaGybhdwb1DWyo8NoUmksam/L3ezMxiIJR50FnA52QsrkokEqQk6kF65jSDQ1NXkRDs1BW5ru7gwbbFMzB/Y/nlNTCLQk+OnKMKkKyLTGueM2pv4TfZ/vlugrJ7kJaAekP/m1PIBDM0oBsXB3xeDSGg0wzSDjekPhgxUavzpHT59HTDrenT7qxzK5Z5shIZ0Lo/QlH/mDiXi4zPWUKuyi5m0TMEC2k7diOAdOsiJ3SNVlbio70lAai8BZAh2ZgvLJTsyPnDrjmu+lFoH+CxZipgiP44qlSEp2NqCFMa1CuAtXizbugDnAorZ1ep/jEMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JyiMvq/36w6yjBPt6F3WB9eY4cDTQs3mnpW6D5LperE=;
 b=iiAU5H7laih4HQ9m9G5gpew/rYhhcxJBfPunO7ZesNsYa86DJak3gvlERjT9NVbLQbbpgz5zZkZbjIqZavv1A/aJQIjMMHmB8t+uyXahZREHVSy+NIVOdiGItmwhkFE+pwgwitMwHTLUjmJPbcqfig+1c3RqhUte+EZUSINERUOxpJU9kg6c/JWJGyc8EM2HgiedLrd84/s2rRS/0T3UCcVGCvl+esm4KyloVOxCPJJjb8eUcqSvUPvTMJFEgwB5pnQindKXwAQi3zjzQMo7CapKfiUs3jflzNEB7cjvmTboaebKRedpa0UyW3FmJ/hZdutwsokD08opIgJw9k33Zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9)
 by GV4P189MB3655.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 12:56:26 +0000
Received: from VI1P189MB2535.EURP189.PROD.OUTLOOK.COM
 ([fe80::d06a:1ef8:6c04:b388]) by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM
 ([fe80::d06a:1ef8:6c04:b388%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 12:56:26 +0000
From: Ravineet Singh <ravineet.a.singh@est.tech>
To: stable@vger.kernel.org
Cc: dongchenchen2@huawei.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	tpluszz77@gmail.com,
	sashal@kernel.org,
	Xu Chunxiao <xuchunxiao3@huawei.com>
Subject: [PATCH 6.6.y] xfrm: Fix dev use-after-free in xfrm async resumption
Date: Fri, 11 Dec 2026 13:54:55 +0100
Message-ID: <3a508884681e018137bc277d576ffac8634531cf.1796826646.git.ravineet.a.singh@est.tech>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DU2PR04CA0267.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::32) To VI1P189MB2535.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:800:1c1::9)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1P189MB2535:EE_|GV4P189MB3655:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8d1d5262-7fb4-4b61-bf5c-099a55ddb28e
request-id: d8900875-5f1c-4eeb-20ed-08df5786299c
X-MS-Office365-Filtering-Correlation-Id: d8900875-5f1c-4eeb-20ed-08df5786299c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|23010399003|1800799024|366016|11063799006|56012099006|18002099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	n/JmYFfYs+7QyEDa1hmDStoyhsL9VFEy25EEZGPOnwdqih018ugdja0jzbOTmsr+lCoupvUx84Kpt+OR/VgaljxwlcU5SfQhOdFL805yh4mZ76X7qZloZsg5AMQY0uUl/90DDXhr8fqHy2o4Q4hxf0tJHcu/cT8KVl3qsqAWMJb8oUYiNLke2/zESsLPwrDwQWWO8qZDxENGBgMrF1hjynhEht9A9b0RaVZy8gVZGr8z4E44xhdqPgRNnKHoVK6Kql5SpefxaR8+CQMXPTScFTUMVxw14Vif1Q8cYy1pAsAjv/GKWawfNE0RqTKehGYARbGyfpw83JLPxdTxDOhVLrjrtthxZmHPGFlws3kkUACUe4+0S950zuH2igp60Vl6cpSpxQP+d6kiscygbb+ScBYvBnJR+tKSm6VqcQWHcYwpJx2S8uy6zZ19jCWJEe+lUYMYBr7/+K6J0OUfPloGVEyO48vdYp8gGH/ax3p5Y65RVMh+9ZPj9GSCN5KCmHVoXBdkzcjBg1Vr1fYVJm/kZizY5fr8lbg4toTOaUYI2r606h8INSBT73VYUbVvBldbCxOzkb0Q1eJlCFMDBWRGOUC4650wk1TbUFVHvQRdrBXaDC8u8yAbhjf35FOi+siCziXJuhNrT6HX1KP2lfiVwg8foOpmsbjTLRecAtBZnU8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(18002099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RtnohYe14fUZSEbpD6Jza2JRZCQAmeAxrTpB7nyIgPNafRlABEeoWC3pzlWp?=
 =?us-ascii?Q?mHQNDROEEKsplkK0fEyjD/I/MtFhh0MfoTudA8QPDz37F7PcR7Z1FGdtN6Xu?=
 =?us-ascii?Q?B19y+ES/XFN+QRPjIv5oQEEsaqyrw/UwPR+27twn1MkzfeUsbsb0ulR6/8xU?=
 =?us-ascii?Q?cZgwFPRyuG0wd4hOtbbWD0OdUdQvwKbsPcx+bLdU3EM4trHaPkQ2C6M2O0UM?=
 =?us-ascii?Q?ehXM+Xe4lVDhJgIECpFhO9ak5x1mvDEPMA70aiKOvSvSCA0v1qrtYBJWQgBi?=
 =?us-ascii?Q?dUPXFkjTgrJ5GrVvXAQNDnW44GIfqbTRPKwxfddxU5ZYUM1bKL62KKxcXQl6?=
 =?us-ascii?Q?H+co9UrIZ1A82t7CHwtgfwThoC2DlMSkdbPXriDhL0APNlC/p+ocOpJrJYTb?=
 =?us-ascii?Q?mHOt6wohWFLJNZxpSHNcakhogMNCouuepU477kolCwqgImTmM3yj4dUAsiHQ?=
 =?us-ascii?Q?II5ALaL0i/30CYDNXbZecmbTgpDy99P9hgDilpcdJQylDMPhScT6GSJ7rv7z?=
 =?us-ascii?Q?1BUqPPugkE5gHesTh+RVzSrqN2jH9C7U8pQPFiXhiKoysjDXnjdlCglmYJou?=
 =?us-ascii?Q?YFIhIeXat2muJJj2MXor/JKcfktf+Lls9ZfKEyE9GSvo4BaA9P73/vQtke/x?=
 =?us-ascii?Q?rpwIP1uxp45Wkq7jGwvzTf/G2ViYn9n42AIGH0OJvxQyDJcblW5vUddIRV8w?=
 =?us-ascii?Q?JlBOeCBHVLGZc4fbrJmvu5vKyPgjFl4j2K2366JRjNpIvUFqAF3chuwg5vQ3?=
 =?us-ascii?Q?PR0ZgcKSzKcgwUKEt/Bb87T/mmdyAdZ0SNhW00hl1R/YsJjBYXB2q5eH0Cz8?=
 =?us-ascii?Q?poP0EltJ4fWk5VnbRMFF1RZ6dMM1McBX+vWxBsZvTaxHUAGgprgETZjIXpyp?=
 =?us-ascii?Q?87iWuMrV2f+rSzOVOZ2O7ZJGst0pwdsb7vlt0JkkQFIjBYTbzMdWqrsbIOO3?=
 =?us-ascii?Q?EjRapWeIhq9RqHYpIpir/9epbGR9EZitR7LvtpbRDI9J4ly+VmoVCxStfKbs?=
 =?us-ascii?Q?JWph9zhlDn/P9dHI4P9E85jVUQfMGF5dIDPf23LOfUWI3xXWmvCCmpdm+CMS?=
 =?us-ascii?Q?/nfBwKzJWSMGKznj2/GAQ8KCzyy6ZsfXot56+vRnaF3ltH6Za/3TNCG1Nfs8?=
 =?us-ascii?Q?Un/gVKJ0LGxzX1amg9QrMDevP/vAnVOoKKLc+qKtrYXXjztlIFver8E8Mgfq?=
 =?us-ascii?Q?l0RiFjssVMbcXAq8oLEwNf6rdUojR9iMT8uQNY/auBcZ/ZkOc2dbbnFXwmhV?=
 =?us-ascii?Q?bRIceaPm7sFoTCnlrn44tx6qavFL7tCG2DMc5ewFJ0x4HCIiSH67S6G1FSWq?=
 =?us-ascii?Q?F/NAluwuPpXVH1L2Ao0tOfs/FhKaXjsstFjw2Ay5WBuHHUtKJjRSakGeimto?=
 =?us-ascii?Q?AdpxNKY+zkRRSZJlyEBzBLi68yg82GMBCjU+4cS3hf32w+dZ9OJmQEQpyBgc?=
 =?us-ascii?Q?noazM4VL/wWPjRhBaoXwW2uO9gDbL7Fj3IJuanJHxFpFjeHyLqCXojYSlb+R?=
 =?us-ascii?Q?YDf/0TJ+BwaMvp3HCQs1X3dt3IAGNulKeJdSXUbG7fVMWjZQ8RFz+9JU4Pwv?=
 =?us-ascii?Q?ZbZxgCkmrx2X0GgIeluhYIVrjDTURAWAfjus3L6Kj8lLWxb7l4OOTgQnOfWk?=
 =?us-ascii?Q?DvvSXHmLJ8Di7RKlAuEXnUQxFYPgWR4XN/xJCau3MAyK4+ZtHlBzTHCi970e?=
 =?us-ascii?Q?kUk5TZ2fzLBVKwDvlmzG9vQvI/Muf25FNcBZ2hZY1pYoQsZxEB40HWJryd1r?=
 =?us-ascii?Q?tImVyA2qhLVXLmrS+t24YKayILO04vQWatQbQ+DOBakKHmu7dNPs?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d8900875-5f1c-4eeb-20ed-08df5786299c
X-MS-Exchange-CrossTenant-AuthSource: VI1P189MB2535.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:56:24.6514
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R1yGXz05uNquPtTYIP+8WquHlicw9HhQKCcahWlpNsQu2JWYzEe7bq1R+g2zpc4WQGxaBo16QywncajWi8LzsOQa2bdGBooLx4JqdwGI2Sk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P189MB3655

From: Dong Chenchen <dongchenchen2@huawei.com>

[ Upstream commit 8045c0df98d4f14c54e5cb875f1c9c0ce89fe4ff ]

xfrm async resumption hold skb->dev refcnt until after transport_finish.
However, xfrm_rcv_cb may modify skb->dev to tunnel dev without taking
device reference, such as vti_rcv_cb. The subsequent async resumption
will decrement the tunnel device's reference count, which lead to uaf
of tunnel dev and refcnt leak of orig dev as below:

unregister_netdevice: waiting for vti1 to become free. Usage count = -2

Stash the original skb->dev to fix refcnt imbalance. The new skb->dev set
by xfrm_rcv_cb can race with device teardown. Extend rcu protection over
xfrm_rcv_cb and transport_finish to prevent races.

Fixes: 1c428b038400 ("xfrm: hold dev ref until after transport_finish NF_HOOK")
Reported-by: Xu Chunxiao <xuchunxiao3@huawei.com>
Signed-off-by: Dong Chenchen <dongchenchen2@huawei.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ Ravineet: dropped the -EINPROGRESS hunk after xfrm_inner_mode_input(),
  not present in 6.6; kept the 6.6 x->lock layout around the decrypt;
  kept xfrm_proto/family from the 6.6.y backport of 3cf5cdecd99c
  ("xfrm: save input state data before secpath resets") ]
Signed-off-by: Ravineet Singh <ravineet.a.singh@est.tech>
---
Tested on QEMU x86_64 (2 vCPUs), CONFIG_NET_DEV_REFCNT_TRACKER=y:
two netns joined by veth, IPv4 VTI + ESP tunnel mode (rfc4106(gcm(aes))) on
both sides, ESP made asynchronous via pcrypt, 50 pings over the tunnel, then
"ip link del vti1".

Without the patch: ref_tracker "refcount_t: decrement hit 0" warning from
xfrm_input(), then "unregister_netdevice: waiting for vti1 to become free.
Usage count = -49" (one bad dev_put() per async packet).
With the patch: no warning, vti1 is deleted immediately.

 net/ipv4/xfrm4_input.c |  2 --
 net/ipv6/xfrm6_input.c |  2 --
 net/xfrm/xfrm_input.c  | 27 +++++++++++++++------------
 3 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/net/ipv4/xfrm4_input.c b/net/ipv4/xfrm4_input.c
index c2f22d4f55fdf..b33a4f7939f2c 100644
--- a/net/ipv4/xfrm4_input.c
+++ b/net/ipv4/xfrm4_input.c
@@ -74,8 +74,6 @@ int xfrm4_transport_finish(struct sk_buff *skb, int async)
 	NF_HOOK(NFPROTO_IPV4, NF_INET_PRE_ROUTING,
 		dev_net(dev), NULL, skb, dev, NULL,
 		xfrm4_rcv_encap_finish);
-	if (async)
-		dev_put(dev);
 	return 0;
 }
 
diff --git a/net/ipv6/xfrm6_input.c b/net/ipv6/xfrm6_input.c
index d637478adedb6..306d914c8ec90 100644
--- a/net/ipv6/xfrm6_input.c
+++ b/net/ipv6/xfrm6_input.c
@@ -69,8 +69,6 @@ int xfrm6_transport_finish(struct sk_buff *skb, int async)
 	NF_HOOK(NFPROTO_IPV6, NF_INET_PRE_ROUTING,
 		dev_net(dev), NULL, skb, dev, NULL,
 		xfrm6_transport_finish2);
-	if (async)
-		dev_put(dev);
 	return 0;
 }
 
diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 3c55fc2a37c0f..6ba5185386c39 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -456,6 +456,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 {
 	const struct xfrm_state_afinfo *afinfo;
 	struct net *net = dev_net(skb->dev);
+	struct net_device *dev = skb->dev;
 	int err;
 	__be32 seq;
 	__be32 seq_hi;
@@ -483,7 +484,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 					       LINUX_MIB_XFRMINSTATEINVALID);
 
 			if (encap_type == -1)
-				dev_put(skb->dev);
+				dev_put(dev);
 			goto drop;
 		}
 
@@ -634,16 +635,16 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 		if (crypto_done) {
 			nexthdr = x->type_offload->input_tail(x, skb);
 		} else {
-			dev_hold(skb->dev);
+			dev_hold(dev);
 
 			nexthdr = x->type->input(x, skb);
 			if (nexthdr == -EINPROGRESS) {
 				if (async)
-					dev_put(skb->dev);
+					dev_put(dev);
 				return 0;
 			}
 
-			dev_put(skb->dev);
+			dev_put(dev);
 		}
 resume:
 		spin_lock(&x->lock);
@@ -700,9 +701,12 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 		crypto_done = false;
 	} while (!err);
 
+	rcu_read_lock();
 	err = xfrm_rcv_cb(skb, family, xfrm_proto, 0);
-	if (err)
+	if (err) {
+		rcu_read_unlock();
 		goto drop;
+	}
 
 	nf_reset_ct(skb);
 
@@ -713,8 +717,9 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 		if (skb_valid_dst(skb))
 			skb_dst_drop(skb);
 		if (async)
-			dev_put(skb->dev);
+			dev_put(dev);
 		gro_cells_receive(&gro_cells, skb);
+		rcu_read_unlock();
 		return 0;
 	} else {
 		xo = xfrm_offload(skb);
@@ -722,23 +727,21 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			xfrm_gro = xo->flags & XFRM_GRO;
 
 		err = -EAFNOSUPPORT;
-		rcu_read_lock();
 		afinfo = xfrm_state_afinfo_get_rcu(family);
 		if (likely(afinfo))
 			err = afinfo->transport_finish(skb, xfrm_gro || async);
-		rcu_read_unlock();
 		if (xfrm_gro) {
 			sp = skb_sec_path(skb);
 			if (sp)
 				sp->olen = 0;
 			if (skb_valid_dst(skb))
 				skb_dst_drop(skb);
-			if (async)
-				dev_put(skb->dev);
 			gro_cells_receive(&gro_cells, skb);
-			return err;
 		}
 
+		if (async)
+			dev_put(dev);
+		rcu_read_unlock();
 		return err;
 	}
 
@@ -746,7 +749,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 	spin_unlock(&x->lock);
 drop:
 	if (async)
-		dev_put(skb->dev);
+		dev_put(dev);
 	xfrm_rcv_cb(skb, family, xfrm_proto, -1);
 	kfree_skb(skb);
 	return 0;

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977758;
	b=M8tTNIBx55aozVrKRyjudKiq+aghj7NMfnaKI29WXu0bgHvJWvI7VG/+nqWW+u7qsAyZ
	 yjJuvKEl3e492yw3MrfePvzXZ4th8DMeWJCquThRnxCV1DRn7o2OD6PMdKp4tzYclTz9K
	 Zp3vHftwPvZU8G6b+RqyOHGdCS9b15jeZ4RKzWUqJVpPcwy0urnTHhwExp6ySroh7XX0+
	 Ir50/pCcT6EwjmQyDgF8G6CxCVbENgjYRg/gp+UBiiNKU4HBqXRahIABnUozi3Sk4SXRV
	 ASUo+n6kqfVlvawAMOsz4SzXgOb2wnqxA4nv6M5QMN+6ldtDpT8rle7iMVOZjt6ulhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977758;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BLAvjp2YeK2ydccSmk+TtI7CQf2djnLdNgvPdv6+bGo=;
	b=DCuNxda8NIjZaala/TY3wbgQ+KiIa5+ghN7kUK3756YhZctYDjIXA+wPfordqZyGwKuB
	 e1JpmmCSJHn5+gJiLN7lAdbldGWkzYfmtHQAFLkd2HHZIGb03qRS3kGguJklpidiuCfXC
	 VWP3BhP4sqlJZGv2Ad+TT3J+WJt6UB5FxdXcojgIp+RNeqviVPAjWyL8fCTIf04F4rO4H
	 tPyb/3XM40pREaTlH0S+7JwRUYz1Srf1G+un2dr0D6RwbuN/XMsB3EwNX1GvjpO+qB0Zc
	 b7e0bOgRK/7LNuJUbPK/12fD3Vg8ZYzJgNNoa9B2Ohr3xdhUDv/G4mZetwzZTlceU/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=dV76nDOC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.16
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010016.outbound.protection.outlook.com [52.103.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077F5606A31A;
	Fri, 11 Dec 2026 08:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=dV76nDOC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gCX+N0LBBVJWDNvZzPdseXxknRs32+IPsjfpJEvTh3Kcyc0T8nHlgKjARnPaiE/peFWDBcZSemmIp/IMujjqinRcZL6+eDvbIm3PzLZC5yxQvFegFU5rmcBwOF+mGvoAXpdz0w/OOB8lc3PVDZWqXGtqNhYBAv7TGesEMSBlph1Jc24Dmbta9V2tcNBJCBmgF3rn8clcUI/Mow7SJEm292+SrG+zKWe3ixImxqnKy0iTXjuGJPWAtzruseYOfh+0x6OMfwraiAwLs1lUn3q/x/+flhgryFRXM84EojeL/4JFFrkvLnGB3WFU+MntDC+8OLA81CnFeVgYDZ23RQeYhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BLAvjp2YeK2ydccSmk+TtI7CQf2djnLdNgvPdv6+bGo=;
 b=bQflKxH3edPtL+pYCchYLq7Cyp6hy4K6UEC4LYiG4zYIadHYukTn/fIjpdTpNNBrBYoyTzWLnNOMzDD/gMZVX63PnBydcedgX+WNP9HzWRrY+RZY8lTUmEZr2Ic3LwuxN22+8NAxC7w8RWdRT0QxlHLXQ85CO0VYg+LMIm5J3rpjau4xQkQYKJmiC0iqxUq+QBKw89tB0CsapBfmaBFMCFmZoWIdzoJuGwca6QZ3qJv2II0COSs2dmG2PwiexWKI6ouzgBXCNURMW+/gaz7qQ8rY4pNWIf09bwfFsXTMxrLpu8ByISgM2fytyBge4JXfJxwxcIw90g52b8Z3EaN67w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BLAvjp2YeK2ydccSmk+TtI7CQf2djnLdNgvPdv6+bGo=;
 b=dV76nDOCObRb3u1/a3/YI01/4HPJgLcu0C6wRB1uBw1StTedbL5ZWylp52SfwokLsnxepeXDXg/BsO92kCXBifzq1juq1kczlwHtY8o9SVmdUytT9EmQ9YoClt6gzey/8jnaKE+7t5o0KGyJPehJr/AN0eKSFK9DZAe0w9/sjntZeeq/LpEpyc5ombY/EiP1S9R04SvslhcAAHKEsF/+jgtTgE3RC1fzFjKZdx5qvZbyU0jdWvxM8cBBbn8PBqz43qld0vGcozl1Fn+WfnGoF7GWaC/qSq/gwF691CT9h7pOu6n7JHT9+dNLX7dOxXtPNp4I4ogkveXglUrHwXKeEg==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB17370.jpnprd01.prod.outlook.com
 (2603:1096:604:43a::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:29:14 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 08:29:14 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: devnull+malcmacd.gmail.com@kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Malcolm Macdonald <malcmacd@gmail.com>,
	stable@vger.kernel.org,
	Keisuke Tsukuda <tkdkei@outlook.jp>
Subject: Re: [PATCH 2/2] usb: dwc2: gadget: return to L0 on resume when no low-power state was entered
Date: Fri, 11 Dec 2026 17:28:40 +0900
Message-ID:
 <TY4PR01MB143649EE29645A8E8A34ED3F3BB532@TY4PR01MB14364.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208-dwc2-gadget-fixes-v1-2-1568b806b095@gmail.com>
References: <20261208-dwc2-gadget-fixes-v1-2-1568b806b095@gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DS1PR05CA0024.namprd05.prod.outlook.com
 (2603:10b6:8:23f::11) To TY4PR01MB14364.jpnprd01.prod.outlook.com
 (2603:1096:405:23c::10)
X-Microsoft-Original-Message-ID: <20261211082846.31901-1-tkdkei@outlook.jp>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS7PR01MB14363:EE_|OS7PR01MB17370:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e9979bf-177a-4084-b3f4-08df5760d048
X-MS-Exchange-SLBlob-MailProps:
	C/ir7cSdGlto3NDR8Qa7albuakXszLHurqw6S7nBmgMSZm7MWbd2X2uaLBq1YGKPIBtnEdASA4GWUI7M0BRJU8GdJEFqskWSmYwy5umZxegwat7kduYMwd+vc+gNn7LsfasOhtki45qj9+IWhF+JQ6OHiU3zcuFYyMp+6mFa0ZyM3FRoBOI8ajMjZjeomXkVAJKMvkoNWSF5epINyz1969Aegk8V/MUk+CpGc25zMhSu4CcMvpKVmyZhiJPLn9FZzpSEMNitoGBxgHyRFhdqj9fBKQuZ8DTPDimbhNi6lte5s1iSe+G2HWB/vdkYYsKPZ2piluWU3mVYBeoZsgs5uhbmUYEYqgVF5lX4sfhiQzENGO59a5dQO6EfrKDaIAtQ8JQA30vHMScCU47S6DFTF1voZYbiB1W5qduKENjBQ8V0cIbBqShsv+cEfTNHPPa09XY8uHEJEEFSxi9236vOOGm96dhSurobebVuwD0cmfZkkO3Gg8JnFOVxLvW1VodJrfgodvLqLEUo301wwAJsyWyW8Rp3Y+RztNTGpb2i3a6w4VxsK7VYT3mYcYGak8Lm5E3EgmAU9Z6/SRK7rKeWp7SDuKjsTeS1dsfxSmf5mbTgRUjjb5ui8ug30DIwUvAJ/SXYBSURfmWMKGgAw4JFKwq9JH55kmAvK+lIKzU7TeQTjGIgdVoH9cN1GUHzS5wsujbPCxJzkYzOTH29QSz3cC53VszXVqU72Iap4BBXYLWyfgCERwLaNYOoJAKs8Qxi
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|51005399006|260925184616899003|12121999013|24021099003|25031999004|23021999003|15080799012|55001999006|19110799012|8060799015|25010399006|3412199025|440099028|26104999009|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?777MxVLl5sg5Mw0TjTM9VHV1EylrXF3uTMZHg4HZJG21oriSIniAUNvY+aAm?=
 =?us-ascii?Q?PyAme/Evw+xIrxBrBaDJtW7C3OFKvWwdqDogk2AcxZml+n4s73I7m7NB7Kpa?=
 =?us-ascii?Q?z4eoc+e0mOSqi3YfwGs9pNfwIewhnMUfZ4+OnBH+L015jKRTxYt6VB2g6cXZ?=
 =?us-ascii?Q?UWXj6lGde8UQIiT5aVRAcYsTW5CPA3Uyq6fbEwL0ZvmnsdHEEQv5tcbP6oTY?=
 =?us-ascii?Q?H0wnXOGOzThaTIXFIpmmsm+yTka5xWZb5GrjBHmdq9q3bwzs1LExXaIgx+IK?=
 =?us-ascii?Q?HbYDkxKeRo5vqvr09oHfdxKzEvwYAR/WvmpP0AbUyKGaCXhb3cuiysB/bMGQ?=
 =?us-ascii?Q?9Avg+hM4gxnDO64oi3LGCX1YnOrG9XmIk+rzPCGFOJCj1dbpKA5D/f7vQTN2?=
 =?us-ascii?Q?PExvDowolZUkDuYBvsmndg6K1jCCL4VCQVd6wCgcx0rNJo6Y23UNO9hncqFp?=
 =?us-ascii?Q?LBJISkXcXTSTZKM+p0NPu8tyXitgILy096wV1E6nYXZMpEAFtC/3lMYrm3Qq?=
 =?us-ascii?Q?YFKtTykkR/7bjWn1jAVzOPpoM7KQYLzRkND7F/jShBfQDfJ37bot7pz7BlXi?=
 =?us-ascii?Q?/o2E8av6rRIsobBahS64unwek9DYfWzJdXb9eKnWlx42p9dsId8vZejV46Bq?=
 =?us-ascii?Q?pLrUFH5VGmdL2z0/QsxghbDT6LRHWsTMp+WDkPyydi4KEVExZ9j/j45NM1Vq?=
 =?us-ascii?Q?FVzrcQNuwXQ8yoXEG5+WUb5QCKlFypizjy2xYtd4YQ2Z0K/vZrYwTG9WcCcA?=
 =?us-ascii?Q?NU0cuLzUj799KnQYN1ty1HnxJIigk0IC0kxM9CxyXK6CoxcSvL91pUj2qNnX?=
 =?us-ascii?Q?tYsxpK3HwG4Kf7hiM015b9hc5+e+SgASVzY6Y2uKcj2ZG8SVbE2UbyaQjPkH?=
 =?us-ascii?Q?s/WqN0nXLmEvQfhwPNqPIWsVVurEHE6ChjWHJFAAsq7rI0TAahF0QYfM1Qfo?=
 =?us-ascii?Q?P2hG7Vm67E7rZqnUzWcypqSWW4vIfESFBzX/LDsbw2OCTZk+k6a9L5iq+ZoN?=
 =?us-ascii?Q?NOeheQ6U0pS7iJF+JvweLugb1pLN0EvENYXRdARPH5jqGo25Pt/2u9uziGyF?=
 =?us-ascii?Q?CrfVQNvk?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?J3sPfSS3nGDjVNmZl8UXJWPQxG7TYpeWVSvGTSXfPtV4219GJ3nbCT+Q4FMi?=
 =?us-ascii?Q?zFBmd5u9Uf74jzs31XdEwaV/CQpcOKTuLE2CVSIDAdHmIjYrhI0vvL1DL5Uw?=
 =?us-ascii?Q?ZVNlz3BajnGXRj3F+B6Q6hf906LG7OE76fKu743K0j2zte75yCwb4BYO2Ci+?=
 =?us-ascii?Q?r45olzdnXBTWGDz04wkhbkso4WiGxMWUHFOeOulm5HOMXvfuPPqtG9e22401?=
 =?us-ascii?Q?9/lDLT6v6glGP8pkswN7NMJCeS/oCzV4GvQR/iPmFsj56BSs0DHlrbmItbnD?=
 =?us-ascii?Q?O+EGkh0yTqgVtzArTACrTqyLPjgeOxu/IuGMaGxUGaC9Sagz2D+ln+JFAp52?=
 =?us-ascii?Q?JaUdps3viaK648irrQUtiiXS8P2PIKSe+WlgbrLr6619p+dut/sU5RoflwxS?=
 =?us-ascii?Q?cyQtbBVXLk85wnfvQSs+BRcccTeAtKyTR7fHW3XQ10l9eOgXmX2ft8J2GSaZ?=
 =?us-ascii?Q?DUOkg+SlmH8iH7GL7m6L+phH3Mvce7XPuqm/zF36rtZwV4b4X2/OYmn8CVkM?=
 =?us-ascii?Q?rsfPgnfTuhgZ08LImEIaTA5JbX3DbcbYJIkUlTjlJwa2ruqHgahdw3AyGNkw?=
 =?us-ascii?Q?wDmW/X+NIreo0ifgDVZ44GUbAh6EhSsbLjkAVkX3WNDnIWBGaNb7aWmWC/yQ?=
 =?us-ascii?Q?fgB5LWFbZRUws5RZgEiLgOPRJDxePMavxOzJagPfAIn3EWTjNndaJcWOaqsD?=
 =?us-ascii?Q?lOBUNplrf1SM65stnk+KCxrF7oy8cZz2FpvzBMA72dFWp6zIXX/V3IW43xeW?=
 =?us-ascii?Q?LUtj7wS6M7x9tizjyW9i3ZKfCkxp/PfnoV7ZQodz8fVebg50EGDL1t0z82cE?=
 =?us-ascii?Q?Y0wYA0Dyw+qrIrNOK8JsoAummmLij8xGzZ9WpOhsVpi2uPB0i5eGJcD7yncI?=
 =?us-ascii?Q?XbY2eL14juqMpCZ17lt9KhV/PCWzQHcu04aP++2HJ2Od9BSZaJlNw9ziO+Jm?=
 =?us-ascii?Q?EYHOEWy6Kt6TV9V3w52O/c3PYnmHiDVCxejLkjK18dBya+Mv1G2vwrWi1sZm?=
 =?us-ascii?Q?uXh9YCyP5Bo8khHSzxzGw82Gvm6sLO8rRuEwQqFlbeNYSY+ZEa9dRLBm3bUm?=
 =?us-ascii?Q?38n95EGev0UJKnfpYiJqP493wKH0oZ0UfR9NnpEd/CfEQJs0HDSbBMc5xxNb?=
 =?us-ascii?Q?tpmN+CAvq93799sg25Ckecpz3OUoirY1Vidi0H2WmPUX8MRWxDer5dcdw8lU?=
 =?us-ascii?Q?N/6jDIMI3nlsROUv9YLJsJReTxyLkyjI+qh7FJVptLj+p0Tbe2oOpeWoXz/t?=
 =?us-ascii?Q?n4MD2Miu2lW0qrK2cRLCyB+kgrcw7fLPaNMMsQape41Go/sLes8KGC97LdSD?=
 =?us-ascii?Q?8HhYyLoa81OXXts4YzXj9KvuddqMR7VQuT9X8cOubYvqIbYuvj3Vm4Exhzya?=
 =?us-ascii?Q?/CNw+KCsjaXfvz6zZnsux5cYMU+N?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e9979bf-177a-4084-b3f4-08df5760d048
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB14364.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:29:14.0898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17370

I reviewed the suspend, wakeup, and EP0 queue paths. With power_down=0
and no_clock_gating=1, suspend sets lx_state to DWC2_L2, but the old
device wakeup handler skips the partial-power-down and clock-gating
exits and leaves it there. dwc2_hsotg_ep_queue() returns -EAGAIN if
lx_state is still not DWC2_L0. Patch 2/2 sets L0 before calling the
gadget resume callback. I found no duplicate resume callback in the
existing exit paths.

I also tested on a Raspberry Pi CM4 with g_cdc, using two RAM boot
kernels built from Raspberry Pi's downstream rpi-6.18.y tree at
731e90c14fb8 (6.18.64-v8), not mainline or usb-next. The mailed v1
patches apply cleanly here, 2/2 after 1/2 (git apply --check). Both
images have patch 1/2 and the same test-only line in
dwc2_set_bcm_params():

    p->no_clock_gating = true;

The second image also has patch 2/2. Debugfs confirmed power_down=0
and no_clock_gating=1 in both runs. I ran each configuration once.

On the host, I brought the ECM link down, set autosuspend_delay_ms=0 and
power/control=auto, and in both runs the host saw the gadget reach
runtime_status=suspended. I then set power/control=on and brought the
ECM link back up. ECM ping before suspend was 5/5 in each run.

Without patch 2/2, the gadget serial log contained:

  [   16.670538] dwc2 fe980000.usb: dwc2_hsotg_send_reply: cannot queue req
  [   16.676639] dwc2 fe980000.usb: dwc2_hsotg_process_req_status: failed to send reply
  [   16.684299] dwc2 fe980000.usb: dwc2_hsotg_enqueue_setup: failed queue (-11)

The first two messages come from the GET_STATUS reply, and the -11
line comes from the SETUP requeue; both go through
dwc2_hsotg_ep_queue(). The host dmesg after that run added this line:

  [331164.906314] usb 3-3.1: reset high-speed USB device number 41 using xhci_hcd

With patch 2/2, those serial messages did not appear, and the host
dmesg showed no new USB reset. Post-resume ECM ping was 10/10 with
patch 2/2, and 10/10 without it after the host reset. I did not test
hardware that sets no_clock_gating natively (s3c6400, Rockchip,
SoCFPGA).

Tested-by: Keisuke Tsukuda <tkdkei@outlook.jp>
Reviewed-by: Keisuke Tsukuda <tkdkei@outlook.jp>

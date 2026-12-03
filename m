Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796271066;
	b=NsBdIWsn/A8iYVog8tolnZ9qOjmvsbKMoaP/OkDhuHQtFmwNJqz84PucauRVmTQ6iBny
	 eMnCMZycYIDnZNDhVzNUASlTMKSxs9WJiCVdbL006ihgUnb8U/Bg0JhI40pjFpLV8HOmA
	 HJXFBJcktOBM60ucZulN8rlBszVd3Hpl9LCR0+JGZQXlm1tKhgXJcAtAACqF+lw32F5xy
	 A0Ze6CdhzU537OYJ5/XFwXA+AN6BeDdG3pnz3ngGX6RdqMR3E4eTvlyVbVgop3uMC6IIQ
	 szyXwg2808fJZ3TEyv3k0AvwDQPcHZ2YGzeBjaziy4wHmg56mzhQ6TCYhkjzlCxgNvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271066;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=I+3bVyOmiWxQhG4ZNFXShBUile03XnuYdFwVmvpvaig=;
	b=b9SbbqFpRJXzVFvfCYFyOvwxzyt+nXN7HIfiGFP6lCMajnoRTtFGcfSlqXasH76WkNa6
	 ypwvg4L3y2WyyWs7JlY/Vps5z/x5gFT9uGw1R10/eUD31v8t5czcNBl5iWobRldZ4HFMX
	 a+pLPxXngny6vjhrJW5Vkt9iIhJSiIyCxVuodjhwnQNeSynlZ+BnWjOwzQgIGdFt2RW9g
	 Zr3BG3gqTcRopzinIlZgOOirq3Z+jTIPNuPRpQdAfCEvEizMe9WxVKJBHS+EP8tYW7yJ4
	 6/drJaoYnZG7Orz4ZVqi9zfFRoNNa5r3xoKAtc5OE7Yi7H/9zIyiwMW7ulKQYPouSbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ccKCl2st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.39
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012039.outbound.protection.outlook.com [52.101.66.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F468606A32C;
	Thu,  3 Dec 2026 04:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F468606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ccKCl2st
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WYrTmFYiTGAdosVrwFiy8SVfsAGa6dhjobUkGd9muqVVqFdYhRxbrAqcPEB79ecB8oA0cD4gXwEkmH2QwBCgOCIjaaDQHmMvhh7vhaFYkY+qdmyr2Hh/PrKT/AFxu08xKZivc0bl6NBA3AuzENEy13+C0ajHCz+1zY3LZ8MxzTQ7j5uJlFFxneFeDVtPHSfnUTr3UxvB9y6lJV++CZfGVKDQf8li7sQI/ixs0jPfVqPNDGFLIB7hpDql3AJQSKg93hCnQ2l6BBsIkvy70r/hHeb1detTd9FCwmZ+029pZsYGQQRbfUc0VIX752jCm+9ExIGyOcwLIDSoJi9/SI4TAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I+3bVyOmiWxQhG4ZNFXShBUile03XnuYdFwVmvpvaig=;
 b=KvsMjbhvA1IqWZ043M4fhEDqRodE1yUXV+I3VKVcW29J5VL4pecmYafiocrigNuxCM80CMe+NSMjY+EE+eBjWXvIcINPDjz1pt0BQ1R8BvGlDrpdYtLwXRqKoNlVkIK+bk8M4vdJZjtUIMkl+qNFDRasqEKidaeMUTf48c3pem3UHePhN970+Yq1h2aeGMUZw0Ji+AWA6uE0HqvxL6BiECETboxcSgZ2/Y5P/3wk1+GcxjcDCsdE5A4rTbPmRMl5NJGoDgSo0DJtzYW5fK1Y6sT6pBI6x7Un+8I4T3SaKGhAxzXqPvKQeu6tqJRMIJN8c6tfLVaPIMqkXLDSnhk6pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I+3bVyOmiWxQhG4ZNFXShBUile03XnuYdFwVmvpvaig=;
 b=ccKCl2st4E0or/aE4hdpx/rSTU2c1I5J/+d2IWOWimD1raRJ2fsiKFHt0hv7FiNBlV1+jZfGF0/aCALqMpsKKLTsrytEwYkjxcEthlxiYx7sRBn/wPEgn776Ftp+ujp9VjeWEnflB8f9c4Z2uoZO0PI5/b3lWgL5s79GUrJ1mZQ8a0NdXvJ2Tc9nRx1WvAB7+3HXNMn+EMKH5X3NhhXFCOKyDlKXi1SEY6AjzQy45KEGDKQgJjQ388EkGS6042Ohd3UDLohfn8NEafqBUs4puo9wz1y4xNEL64fGUToPSYnqjChQQfbXiVY5uug4T81BLobSzzu8ZTY/YyltlFCVug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11820.eurprd04.prod.outlook.com (2603:10a6:800:2ed::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:10:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 04:10:58 +0000
Date: Wed, 2 Dec 2026 22:10:47 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Danilo Krummrich <dakr@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Shawn Guo <shawn.guo@linaro.org>, linux-gpio@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 06/12] pinctrl: imx: Serialise MMIO register updates with
 a spinlock
Message-ID: <axDrx00MEcz7eHLT@SMW015318>
References: <cover.1796203691.git.lee@kernel.org>
 <a73c02be436c1c088b4bf24ee6f9aa15f9ddd55b.1796203691.git.lee@kernel.org>
 <axBTywUUsbwbDrem@SMW015318>
 <20261202200844.GE98551@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202200844.GE98551@kernel.org>
X-ClientProxiedBy: CPBP307CA0009.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11820:EE_
X-MS-Office365-Filtering-Correlation-Id: d611ecc3-a0c5-4aba-92ce-08df50f36f45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|10067099003|56012099006|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	qZX7SpTnEJPd46XQPHpd1GEga8GUFzi4IzUzUalLTPmiYRRmAmmbgWv+GxxkusDgxol99Wbkcp4sYdT0mPvaDUf9vPIGG7hralq8M4EOG17BTkr3+/FzXd84EZCamN84JeX7Zt1rPbQPGKmXMfqNRG3trKc3TemWZWws75pXZ1DxSnYTS1p3leT0TN+Xbps69Dwu5QywUriyHcr8gfTuoxwSNjNKqiRpnh4ZEo0hGQxnqbTap/r3VZJlnNPnSq6ChRKalk5vIKnwpwPXYp3h3kmm6mMYzO9qfYug0mcCnJcMJVXIje4szTXYcrP9rMB7fvNFaAGJpEdWL/kKglwVRDXziZdHMpernxuE0b/J8Zm3rnIx3VfW/moJiE2au+2AJo5TCAtFn02i+DwdCp4Q1I3jnXCj3lPwheaE5yR6Tl9QQDatvuQKKs8dGcCWYx4uKuBtDM0D9GXRI6izugftg9nkpYjPhzMLhybIdT5kKezkVJvxY7yUrNT2I7uip6Unfqe9li3u8Kg+NjCa3a7IRNLwCD4i1EEZCTcaHYh4gHzf9XvXDfftvfRVUDkyqNVzwk/vinQMnyUyNFqyKu7uq8ipG0fIskEo6r2PA9kP5Pec1hCnVdvQunzRTWLZGR3FoddGs3Fn4lHivihEJwZki44hUOtOe1y0PycylpeGqdM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6gg3hnlNwHnJ2SQ6PbB0MX6gyc9b57ICG/rlpP7DIXRQUOkqSYjiUN5MqGAL?=
 =?us-ascii?Q?yC0CBkJjawayLUbFXNKOhl3RU82F3DjSpIAnMPeqz3b5lA2yJyTk+5TRM2WE?=
 =?us-ascii?Q?62W/AYLaC7RDxwRI04RAk2zC91QxCHoI0oXHSqGm1zBTRlcmrmD0SPXg2yIj?=
 =?us-ascii?Q?Y1edt3Qp5Jye4P7TMAtv7ONwQyWYc/b5b3t+LVmAySL6LfT+CV87huNepEYZ?=
 =?us-ascii?Q?otbpAKNYYynenSh7DQyiC7VRMpdCUL5MUq2IQLT74FTro4rMEVFI20CGxfPo?=
 =?us-ascii?Q?LMEAW3JEV7KIwEnv1xfRjAkV/XeyN2NXjqitUzpTAtTFHudUR1FFxp4+hLrf?=
 =?us-ascii?Q?ZSoRxKSyH8r8gZuDKLL4BvGS53hsBKPYOa2vJucXaymtcFvgKH8XDdnhT0ag?=
 =?us-ascii?Q?GDU/o2lB9kisHqbCoZElPEZZzcZdXOqqsHh8ZO7V4SyfQqZgOpwEFec4u7oG?=
 =?us-ascii?Q?QmwaW5qM4GRC0yjrbQoU+LCddroUnPtfZ7QGUl1dbiYHtiUSUOqRuc/qb3fR?=
 =?us-ascii?Q?MhpiAaqnT46VSo+/Rfnk0Rqi0PZB4MwN5jXpMh93lCVeEE8Kgprjm1+z+oyA?=
 =?us-ascii?Q?fwSU0luGLkNXOZsGU0GxJQANdvRgdxj/91BqsBnSeYOjS3VhKgluz8w1+9MR?=
 =?us-ascii?Q?FrW6n2m8EBf/LAVDgSAtwXcZn2VgfEKdbATdv3xKeLdtR0RJU+g5nvYt3Sbm?=
 =?us-ascii?Q?qruIvffQsBTIPDH6PRbZde8m5hud9BezuOdQ6amPwjgLq63AU4wjDtwJgN+c?=
 =?us-ascii?Q?AJon26fsWJVXxPY3MtUEBycgF7f5uskvX0l2kV6b0ZCywzvDwXlUAQaDaoNK?=
 =?us-ascii?Q?xsbWF419r9EeqiAJ7GtOc8rfqXEJNqCO1J2ydDul7HYTcq6gAbTGRsL8alRm?=
 =?us-ascii?Q?qwunHNi086py4lhekKcUbyQIzb5b+cth0ZoFL8+dwvV94TWaGbFuwS9+sSV1?=
 =?us-ascii?Q?YVwliRVcIk00Po0+LY2ao0adxBjBHUmF6Wl3s1c5Xw0eSYUUpKxLF7pj33yP?=
 =?us-ascii?Q?NYSigi6/neuSWEq74nw5dA4IcNf1kkUYOJcs/BWukjgdqZEOgDPdke5bCSoO?=
 =?us-ascii?Q?gc1qc9J61VgK8L+UVHF5o2720ioG5+36seux6oS1uUp/VAAYnzclAMzoPSDf?=
 =?us-ascii?Q?j+vvK56QZjSqkpt7EQZaWwINScNgujKf45LFlmkJmZqJxb7LplidlI2ihtQv?=
 =?us-ascii?Q?fEAMzEe1D2kwaSEaxkJDLyUZ3+Zz82Drq6+x10KtUdg1OFpnYzjvx/Hiquci?=
 =?us-ascii?Q?UWUl7r5JfFbQnjtZt2SlQ9eFfCxRyUu9YjPRMvFNWw7q4mBVWUbDtd+jl2TI?=
 =?us-ascii?Q?roP/hnCY2+Ik0OkhE3w1JjNxdk4BbNAAjmNeNKF/5sPlG0nzn1njRLAXNwnu?=
 =?us-ascii?Q?la8BQKK8DeIQMD3TBexAhjcDdbjgsBzHzUO2Qmk+XRnW/yyavjUK/CFmjhXS?=
 =?us-ascii?Q?0ghZbP+HGZsEZItS661S4C+gKhRfd7NcduroyyQOeNp56pzurZRCTigj724N?=
 =?us-ascii?Q?pUEk41LdAUNMRcD6TYtYyYF2RPVZt0Y0rgwvNIi5CMLerXUHdDVLkim9aSki?=
 =?us-ascii?Q?m6Ny0ckys7teVbTEx0g11AvSuPvBOSNcekGdSo+cl2nGKBzLbW80QjEFw+9T?=
 =?us-ascii?Q?LtFnD0f+pSiGwE+ENCj1bQynBSlBe0je8h1oZ4yPCioSN4r5IStUSF0lnIEE?=
 =?us-ascii?Q?qOUKWf+gINF74HjMIVh2R08KGXDOjcNFCqmDkXsV+CVzL5fwdirI6nwrLcPA?=
 =?us-ascii?Q?QDstptcFmUV5n2tws/StXksQa8sMBZH9ag/Zl4vEFh5yarXqAiO/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d611ecc3-a0c5-4aba-92ce-08df50f36f45
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:10:58.6278
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iayDuiyhVzn7biRp6ZyybLX9keWcYcalT5EppcvLPCn5sEOBR8q1VGycAw4FwNVvc3/ZIVx9IgREaAYc8/Z0hgLsrdmExfL8hI6i+8KoDoOvjyfO4867eY4sOv3iCx5U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11820

On Wed, Dec 02, 2026 at 08:08:44PM +0000, Lee Jones wrote:
> > On Wed, Dec 02, 2026 at 09:30:00AM +0000, Lee Jones wrote:
> > > The pinctrl core does not serialise .set_mux() and .pin_config_set()
> > > callbacks against one another or against concurrent .set_mux() calls.
> > > On i.MX platforms that share mux and configuration registers via
> > > SHARE_MUX_CONF_REG or share general-purpose select-input registers,
> > > concurrent read-modify-write sequences in imx_pmx_set_one_pin_mmio(),
> > > imx_pinconf_set_mmio(), and the GPIO direction callbacks can race and
> > > overwrite each other's updates.
> > >
> > > Add a raw_spinlock_t to struct imx_pinctrl and hold it across MMIO
> >
> > why choose raw_spinlock_t instead of spinlock_t?
>
> Thanks for the interest and the question, Frank.
>
> A regular 'spinlock_t' becomes a sleeping rt_mutex under PREEMPT_RT.
>
> Whilst standard pinctrl state transitions like pinctrl_select_state()
> occur in process context, the '.gpio_set_direction' callback is also
> wired into the pinctrl ops and shares this lock.
>
> Moreover, pinctrl state switches can be invoked from low-level PM and
> idle paths where sleeping is not allowed and 'raw_spinlock_t' is the
> standard choice across pinctrl drivers for short MMIO register
> read-modify-write.
>
> If someone can confirm that none of the i.MX call paths can ever be
> reached from atomic or non-sleepable contexts (even under PREEMPT_RT),
> we could downgrade this to 'spinlock_t', otherwise 'raw_spinlock_t' is
> the safer option for a few-instruction MMIO critical section.

Thanks!

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> --
> Lee Jones

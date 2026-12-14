Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260831;
	b=fOOeLsSlrVH+cSXxtjnr03g7gmgq6t7RR8ORkTmmkT09EkbLCrXMeCeReb8/1yxlYFx5
	 tvOXpOStLKFIO6eDWLugKxs6xWH8g03DooMRM+3r0LEYtz5knbgPUzqLH8UKIbYR3qjez
	 bHj5eWLCmA61f8FGZnq/brJrI9dzED3N7cX4QavzcqBD36iEbzR4VUeMjsn+0O1geuSqD
	 AbkZD0rfEp/xppC1UvSb8td+bfkZHmRI3ikBpcv/L2VH5elATQC/IjaQlXuVDVeUBSIxB
	 iXTXZnskmdfk+cvB6C3uByKhbrgezt+XZoCtlbKvADfd/czB1AkyBvJ7abNJRPwU5nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=JzqLcSONZtsYsifm6CkmJv5E0npeYifoJWE8da3A6ZA=;
	b=GOWm+ZjgabnElR1OgupHR/B1j8MzQdvOIUxgkyUTxYvjTP+xIy5XGVcCJPVdNO666bHi
	 E9D9TqK5A5/iJYWzr4C1zsHZVnTZlLgEtBaGcyDp/k0PvPzlyIS7yGshAYBneV8OlOjsj
	 Jzi11vTrA5e4yc9Tl0IuKoBeLZ2rsbF+pPnr2qrnu6gyuGqVKBYI4j0sQEjcSBjp1T3Sx
	 5QlO96VbByp/UHinCYYCA2SYbcg40j6v3B0JcxZu/6OLmj2N59Tfk8xKMTNLv+6qOpZWn
	 gNSytfHJKicYorXx2wyxAEKioiHTI5FS+X7F6tq7SrdHTZiyfZU8owYmVDqGsW5QV8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DF48O35P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043AA606A330;
	Mon, 14 Dec 2026 15:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DF48O35P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y8IEQXTmtXeWmRvqnrsrH7YkYOfhZUNWLoYxA8Cz3A/hbU1XAbYn/PSVvY57Ldz4eSEMJid4LFk/BF5VDQa4KrMrOeVtalajiQSangOz6wsQpXg6aM6AfenyOyRxnqeIQfeNXNk6z8BjVjz+aqY3zHKEIYNFxjuen0G6ZZlJ3dXpjHjO22MWfUW7P+p0F2CLGRhsS8Jmmhlfgoz8GermQ0miStVTm6s7A8J/bKERa36MsLseYp3b1UhpK189y1Iib8hpZAz8w3hFUbSFAceQI5hWQDuc7PHpfKN81Aiq683EziOzZzDSBQXMxnZ2UiyrrR3Y1v2mRrP0t0QDZdQb2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JzqLcSONZtsYsifm6CkmJv5E0npeYifoJWE8da3A6ZA=;
 b=GsR2CoBXEDpNt4GWBfLb2YJo4xxtWFmjJ3Y0MnRJlVnIeEkwgY/ljY8/gWd/tgJOwIrOcmOi72Tx9oV2/l4K4o8kWfQQKX93Dn4NQssa1Mx8intigYVEUCYN23vkZLY6vZL/dAjIOonT7Qp1XFO3sP8GIAKAFVD1rEZ5SVYoKOdIpwZzZqUrl15GYF1NuiEWLdhGeRwP/v+/aKpdpnkPFv9hWh3gwhOPZzEZYwDO+/aEzxeZ8i0Vv2pOtkzo7zFm+r0MB6uEMabxRz2LiT1JkP/k9SHvR0GfYVjqhStRUv+4CDoi1I6UnRnkD871vcoUBim2CrilDDQaYXrgmyV+ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JzqLcSONZtsYsifm6CkmJv5E0npeYifoJWE8da3A6ZA=;
 b=DF48O35PyJLkW2otkkChXd9IeGwlDqwfPLMY5lRpsPmyBha4duMl9YP0gCg3tx4XtIFDTPBBPfZBbkOd9Q25HiojNK6p6gHmolq2t6Wign6mwsSODMOnLXf1mwW9YZwh7lPJpKlctSp6Xf3f//Qmw8pEXXrBS1MWB0+O/KpVfM+tHhj1O/nAdcRDk77MvmYwQdvTIQFmBPYK/sHQWrqlZm81VJFv3uhG+GAaf9NcawfgKz8vsR+NyW6NZtSsozwXnFT1PYPyPlBzwOxk9W6q2utFOo65+JXqOgQINgLzozFhImiJ0ZaBdXzAjP3jpxXHDYKtwLW6/fNxn4zDeDN02A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8988.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:07:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:07:08 +0000
Date: Mon, 14 Dec 2026 09:07:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, stable@vger.kernel.org,
	linux-clk@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: imx95-blk-ctl: Don't take prepare_lock in
 runtime PM callbacks
Message-ID: <ayAGFOTM5NX84IrY@SMW015318>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
 <20261214-imx95-blk-ctl-fixes-v1-2-7470d3fd7879@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-2-7470d3fd7879@oss.nxp.com>
X-ClientProxiedBy: CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8988:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5942c5fb-9789-4e9e-a304-6c18a5f0eeb9
request-id: 1fdd5fd6-b302-4e73-09ae-08df59f3ebd8
X-MS-Office365-Filtering-Correlation-Id: 1fdd5fd6-b302-4e73-09ae-08df59f3ebd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|7416014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|5023799004|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	J84FjzC6+X/UUCA8u7yqXoMX0ApZhIuo1xAFZsChIjdIKtYY1f5rCRHCXJKdsj9AE/SobsrQNZ2QSi+mwanwqEoOhHnEO9dw0LdWTD10xV1i0iUj5tf1yK8MPtLp+0fZSFVyUOF+kwduj8Un37JC9N+C8ZDwoIRRaRf7nGtNiy6nh/XU1lV1Le2mm+cT9HdDWBhusQJ78dmXZ0rINuSjk4QgZiJk2HgYetWl0VIEnwt3zQHkdMTOCCd12aicfBjuX+yg0DZfP6e1lvLuISvDJUyoG7443bEJ2dsJrHEDKT6vmvMZ+hBzZ+iroewedwiL+RAjiQrbMnJcRgHvSJn2xK5E0UfRm07xwbyuwIkUK1SND7JE10nfjIb9UX+NGbKM97w6liCzemAuH1Um8HbHLdgvm2wQJJZyRrcMYGc0iQ2VA+UkY/frMT2QQ3Qhuif3J9bcuEhDZU8/6GfJdTs1IbDgGnsEN4/7hVJOREczvU53WrGnASD1MbvitUXP2aDI+663QNaJNTCuSrXbq0iragHZVAf22eNhm5og5o2zeppoIAFT5mzNs0LGKM8RLAkzY9xq2CGyQdz8mEPtP5c+T/ZnVl5UUPrabH3D8XMRucH1GNjr4d8wihRPdeQGbEPO
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(7416014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eEXCO7XLCIYGUCgFAgJcNDJLmgxHX6QfHCG7M0xVKoq3ftzctlgmio92QCvQ?=
 =?us-ascii?Q?9oDkNI/1hT+xQiF4ScaJ7+TTqsjAdqr2m1tZe8ISP33wP8z4ewfCSNRMdTwv?=
 =?us-ascii?Q?prO6SNgaKUm4VJ6YYZEoBfpR7coTRtnNv68Nv2vvra1zY3pWZ+WZ3LEiNGOQ?=
 =?us-ascii?Q?O36msmtA+MfxXfFRYfHMzu3kepN1mAmxmEuOz+zyLyMPXaxrsmO4ci2q+p0K?=
 =?us-ascii?Q?GYOb90rOwX+2DwjxWMSk1oFhXBjyykNC15UsiQnJBbp/qt2pgLLWMIx57ZTF?=
 =?us-ascii?Q?rfaE2IuMcGenKvuhKgCVIZK+JX/DjD4aKnAmHj6L8jnWNZHbAtdV6H+4+9J7?=
 =?us-ascii?Q?frCktvqy+aO+4yT9pIf5YOA7k7mONrliJPYBGeRv+3lIeF7pp3XuBR5FWz4o?=
 =?us-ascii?Q?9wgo9FSUgsWK5xSExx1hUur5WHr6KXq4453S+dH6QfB/csBcZL18ZdcHB8QL?=
 =?us-ascii?Q?zzN2mapcRKc73e41saMdxRHlwMGOqzVz6V5vmesCWcsap1qkZ1ABxsC9jR0v?=
 =?us-ascii?Q?6A64zq0a/L5RM4RfMSxrU1gTFUTPHhfEqgAFXygm+iTq8FsIfqdvQhpDWVmB?=
 =?us-ascii?Q?TaOhIFnxBkGilklUMtp/CkyapfTWPW7au5Ez/rfsItqq/wbPUsqw02reoK31?=
 =?us-ascii?Q?Lp2xORKBJrbX6xG16mjHBUWLm59YmzvXCZje2Eqp185ZaAK+PqenkKJHpIJs?=
 =?us-ascii?Q?2a0OaEqMBZv3pMgIqHC6399RCn+c+ifn5N0DB2dzycknr4g2y1PQA26kUCAB?=
 =?us-ascii?Q?p6gh/98FCXDaS6BfKu68LfYvWQ8sNoA88dg+hwuVydRVGZ7ed+im33ivWGFo?=
 =?us-ascii?Q?fAs/l0P91YBVpWp6lab+sHTi2bu5Fy2nHlqfzoiFKKr0QmU3v04vW1UhE+k6?=
 =?us-ascii?Q?Gi3cej/d6ENhq6/wsnTUxf2AyEHxZD4I/CwK8qhbLhpBnUC+LreQDewG7GZN?=
 =?us-ascii?Q?+8DJxi69pfmrrcjXMjUTXI5F2YIGSlYAAoNP0DR0YKmACsa+M3n1ZhOHrtg2?=
 =?us-ascii?Q?7bTrEC8J+r1QEGEM0udq5uEPMEbPRJHPUgtJRFEhhR35ACfmMdpGIhzMSTXs?=
 =?us-ascii?Q?tsOqr0YkKv75t1LfeKVUZbkO95fofmI+u7oWq1xGZMOMAfehznTT9louooGv?=
 =?us-ascii?Q?gxvVNbo+MDVNudrkwqRtRuLcC7LVO8Un9f1/eeqJ//30Pzu+yv/RFcpXuOVs?=
 =?us-ascii?Q?xN/i5V414wdtWiYObWhb12Uzqpg7B6GxnmL6Op/Wa0lg9obOKplNORefcUE2?=
 =?us-ascii?Q?/QtKKSlh/4iLKOekASogwsN/znOVEZNOxJRfdX71zbBXA2KRsRm+wjRSFSfw?=
 =?us-ascii?Q?jjaFirEd0RYhjnshQL1Buzaym/v4DRVF+YAuYZ1V7a5FIOyUnL1xibIRDOmS?=
 =?us-ascii?Q?ZLI9R/6YHqb9irW5Q0wZGuyJ/VskCk0j1l3ztHUfLB50gkzc5huLnfdpgmHN?=
 =?us-ascii?Q?yLEd6dULPF6rrZww3jB8/PuVFxiBVUijWfYOux3z9nLy7sbe3/Jb+GPGBkgE?=
 =?us-ascii?Q?y1xhCOZjSB2n2o3eRE0iNda60h4xifXDxPvPxZmKpHERJdbm81Rmd9TH/YUT?=
 =?us-ascii?Q?ZQoJUn0vfF0yOEPSBHkQ7DV/+uAFvjKRscLRJyt9smjn5sO4gbq/DxXwoYk9?=
 =?us-ascii?Q?KINbx2ST6xDbRhvDTfGLPZx3fLnwlK/i1GKawKXFYPjeLW+9wCr+5QJBPZQc?=
 =?us-ascii?Q?pxT+tRfLM5+UZ7aK2oOscO4axcCzKG/7A5FitSfV26phhSRoYXOFXZ1sl9gJ?=
 =?us-ascii?Q?/okozs+mbECgXROAdAFSBUXcFmrOl6NVWIkytLJyCywTbu43r/wa?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fdd5fd6-b302-4e73-09ae-08df59f3ebd8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:07:08.1039
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wf69N6+pnfcHDpo22GLQfAVOrIJrdixEip7PhvHjoo1Dw57fu4+MvIdi89EAJ7wpneidZF5VnAqYA+dzYvzbi/XE0q2vboJqzrUREdf513eBjMAj72AqG+aYRV/yDsMw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8988

On Mon, Dec 14, 2026 at 02:49:27PM +0000, Laurentiu Palcu wrote:
> The clk core runtime resumes clock provider devices with the global
> prepare_lock held (clk_core_prepare(), clk_core_set_rate_nolock(),
> clk_change_rate(), ...), and rpm_resume() waits for a transition of the

Add Miquel Raynal (who try to solve clock global lock problem)

Frank

> device that is already in progress. The runtime PM callbacks of this
> driver call clk_prepare_enable() and clk_disable_unprepare() on the APB
> clock, so they need prepare_lock too. When such a transition runs in
> another task than the one holding prepare_lock, the two tasks deadlock.
> Any path that changes the runtime PM state of the CSR without holding
> prepare_lock can be that other task: clk_disable_unused() and the
> clk_summary and clk_dump debugfs files (clk_pm_runtime_get_all() and
> clk_pm_runtime_put_all()), or the power/control sysfs file.
>
> On i.MX94 the LDB is a child of the LVDS CSR, so no device link resumes
> the CSR before fsl_ldb_atomic_enable() prepares the LDB clock. Unblanking
> fbcon while reading clk_summary hangs on i.MX943 EVK:
>
>   cat clk_summary                       echo 0 > fb0/blank
>   clk_summary_show()                    drm_fb_helper_blank()
>     clk_pm_runtime_get_all()              ...
>       rpm_resume(LVDS CSR)                fsl_ldb_atomic_enable()
>         imx95_bc_runtime_resume()           clk_prepare(ldb)
>           clk_prepare(clk_apb)                clk_core_prepare()
>             clk_prepare_lock()                  clk_pm_runtime_get()
>                                                   rpm_resume(LVDS CSR)
>                                                     waits for RPM_RESUMING
>
> clk_disable_unused() takes the same path at boot. Toggling power/control
> of the LVDS CSR instead hangs the suspend side, with pm_wq blocked on
> prepare_lock in imx95_bc_runtime_suspend().
>
> The clk core can't avoid calling into runtime PM with prepare_lock held as
> long as the lock is global, see [1]. Prepare the APB clock once at probe
> and only enable/disable it in the runtime PM callbacks, as done in
> commit 048bbbdbf85e ("i2c: stm32f7: Do not prepare/unprepare clock
> during runtime suspend/resume").
>
> With the SCMI mailbox transport, clk-scmi implements gating in
> .prepare/.unprepare only. To still release the clock during system sleep,
> instances using runtime PM now unprepare it in .suspend_late and prepare it
> again in .resume_early, around pm_runtime_force_suspend() and
> pm_runtime_force_resume(). Runtime PM is disabled in these phases, so the
> runtime PM callbacks can't run on an unprepared clock. If the clock can't
> be prepared in .resume_early, still call pm_runtime_force_resume() to
> enable runtime PM again, and fail runtime resume until a later system
> resume prepares the clock. Instances without runtime PM keep the existing
> .suspend/.resume handling. The sleep callbacks tell the two apart by
> pdata->rpm_enabled, which relies on probe failing if runtime PM can't be
> enabled, as done by "clk: imx95-blk-ctl: Fix runtime PM and APB clock
> handling on probe errors".
>
> At runtime the APB clock now stays prepared while the CSR is runtime
> suspended; its power domain is still turned off. With the current System
> Manager firmware this changes nothing on i.MX94 and i.MX95: the agent is
> not granted state control of the APB bus clocks (DISPAPB, VPUAPB, ...), so
> clk-scmi has no .prepare/.unprepare for them and the firmware keeps them
> on. With a firmware that grants control, the clock is still released
> during system sleep.
>
> [1] https://lore.kernel.org/all/20240325184204.745706-1-sboyd@kernel.org/
>
> Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
> Fixes: 9678bc7661cb ("clk: imx95-blk-ctl: Add clock for i.MX94 LVDS/Display CSR")
> Cc: stable@vger.kernel.org
> Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
> ---
>  drivers/clk/imx/clk-imx95-blk-ctl.c | 67 ++++++++++++++++++++++++++++++++++---
>  1 file changed, 62 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
> index d377273f2b6d2..8b859930c0849 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> @@ -32,6 +32,7 @@ struct imx95_blk_ctl {
>  	struct device *dev;
>  	spinlock_t lock;
>  	struct clk *clk_apb;
> +	bool apb_prepared;
>
>  	void __iomem *base;
>  	/* clock gate register */
> @@ -392,6 +393,7 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  		dev_err(dev, "failed to enable apb clock: %d\n", ret);
>  		return ret;
>  	}
> +	bc->apb_prepared = true;
>
>  	bc->pdata = of_device_get_match_data(dev);
>  	if (!bc->pdata) {
> @@ -461,7 +463,7 @@ static int imx95_bc_probe(struct platform_device *pdev)
>
>  	if (pm_runtime_enabled(bc->dev)) {
>  		pm_runtime_put_sync(&pdev->dev);
> -		clk_disable_unprepare(bc->clk_apb);
> +		clk_disable(bc->clk_apb);
>  	}
>
>  	return 0;
> @@ -482,12 +484,17 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  }
>
>  #ifdef CONFIG_PM
> +/*
> + * Don't take prepare_lock here: the clk core waits for runtime PM transitions
> + * of this device with prepare_lock held. The APB clock is prepared at probe and
> + * only unprepared during system sleep.
> + */
>  static int imx95_bc_runtime_suspend(struct device *dev)
>  {
>  	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
>
>  	bc->clk_reg_restore = readl(bc->base + bc->pdata->clk_reg_offset);
> -	clk_disable_unprepare(bc->clk_apb);
> +	clk_disable(bc->clk_apb);
>
>  	return 0;
>  }
> @@ -497,7 +504,10 @@ static int imx95_bc_runtime_resume(struct device *dev)
>  	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
>  	int ret;
>
> -	ret = clk_prepare_enable(bc->clk_apb);
> +	if (!bc->apb_prepared)
> +		return -EAGAIN;
> +
> +	ret = clk_enable(bc->clk_apb);
>  	if (ret)
>  		return ret;
>
> @@ -508,11 +518,16 @@ static int imx95_bc_runtime_resume(struct device *dev)
>  #endif
>
>  #ifdef CONFIG_PM_SLEEP
> +static bool imx95_bc_rpm_enabled(struct imx95_blk_ctl *bc)
> +{
> +	return bc->pdata && bc->pdata->rpm_enabled;
> +}
> +
>  static int imx95_bc_suspend(struct device *dev)
>  {
>  	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
>
> -	if (pm_runtime_suspended(dev))
> +	if (imx95_bc_rpm_enabled(bc))
>  		return 0;
>
>  	bc->clk_reg_restore = readl(bc->base + bc->pdata->clk_reg_offset);
> @@ -526,7 +541,7 @@ static int imx95_bc_resume(struct device *dev)
>  	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
>  	int ret;
>
> -	if (pm_runtime_suspended(dev))
> +	if (imx95_bc_rpm_enabled(bc))
>  		return 0;
>
>  	ret = clk_prepare_enable(bc->clk_apb);
> @@ -537,11 +552,53 @@ static int imx95_bc_resume(struct device *dev)
>
>  	return 0;
>  }
> +
> +/*
> + * Unprepare the APB clock only here, where runtime PM is disabled and the
> + * runtime PM callbacks can't run on the unprepared clock.
> + */
> +static int imx95_bc_suspend_late(struct device *dev)
> +{
> +	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (!imx95_bc_rpm_enabled(bc))
> +		return 0;
> +
> +	ret = pm_runtime_force_suspend(dev);
> +	if (ret)
> +		return ret;
> +
> +	if (bc->apb_prepared) {
> +		clk_unprepare(bc->clk_apb);
> +		bc->apb_prepared = false;
> +	}
> +
> +	return 0;
> +}
> +
> +static int imx95_bc_resume_early(struct device *dev)
> +{
> +	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
> +	int ret, rpm_ret;
> +
> +	if (!imx95_bc_rpm_enabled(bc))
> +		return 0;
> +
> +	ret = clk_prepare(bc->clk_apb);
> +	bc->apb_prepared = !ret;
> +
> +	/* Only this re-enables runtime PM after pm_runtime_force_suspend() */
> +	rpm_ret = pm_runtime_force_resume(dev);
> +
> +	return ret ? ret : rpm_ret;
> +}
>  #endif
>
>  static const struct dev_pm_ops imx95_bc_pm_ops = {
>  	SET_RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
>  	SET_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
> +	SET_LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
>  };
>
>  static const struct of_device_id imx95_bc_of_match[] = {
>
> --
> 2.53.0
>

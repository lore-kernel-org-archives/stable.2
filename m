Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331042;
	b=pT1HdYLFZZGbzjkBM5MV9NhBroy4UJAOKhwddHMUruokJFhTYTwBqBQANTu1o9MydVlg
	 RDOuBAdH+KojjROrv8UeDXzxUFdoCD97tmL1EpOMuc8pMnCpC7gqMVrSszgdfw83rxHRX
	 je+PYyRxXQWD4EBas55P+w9xuFkopZIn/OY6HnBUT5gvSbCUkNwZpC3B0v28DaLmj4QAo
	 FQyKriPfzsHWfiW9hhSiDmXv625Rmkg4wiYCBWBGdsMLD7nsJhBXk+0bFrZb5EV7ODgEl
	 sVx8zsGsJR3iyHdVEi0Gl53PcvrpdqejsewBmGcqbFNTyev/Pflnl0a9emmFu0f6ofg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331042;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=w/F54+8kDNWJVpdskMWnv2teNw62Wy6yy+OTKEh7kA0=;
	b=Jo23Et6CT0fkG/J1Q/2wZO1OcG83lAvOVx+y7b6BZy+K719UqYskGLZ9B+Ux6/lTgODI
	 7q+8SlijTBRfiHZEIKrxmhMltPahIa8rbk5a6EzOmYN4Jc5yWG2mAwHAbOciuXzWaAXx9
	 SKE5z6eG0lSSPGkhdJG4vjnwHIBIT/IPLNFbqRCTQZKRoKilLwzpRsikre/IAVLFplhAo
	 q7uXELBJNkaCkM2Iziq0dFindMxY+q7YC3Co1jXKJcWlHliVi1xBejXrn0o6zXZ9GNj06
	 59TqAjUoz71GZx7LtUZLxPbyV2DbO3ko9x7dH+OEr6o0Jetv4M8EnLRq4Sb0atvNqNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="qE+eL/Wj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.54
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013054.outbound.protection.outlook.com [52.101.72.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EA8606A321;
	Tue, 15 Dec 2026 10:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qE+eL/Wj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPCO8SXz4BUY70CEUuXzC4cJj3c4PseeEb3RdRZNER1DnkRpSH6L2qGwMIg6Zn8QArWtSYRDt0QAr8iBmUkstu3+/wvjmgtn8/AgtNDndISB0EMzBl3xAunqGjsjlEhjEA5MP33LrqvcXH9VdRPSIYbcowsjBRVbE7J/Ju4O7pk6eImwm7k2BCBHfTw4XdKsufwyF8bI/U0bbqE3Sn8P01KUIFcCL2oQz4lVMXmypDAVI0gMrpXKh3xWuZ+k6FFd8AkiaOCPqTuPL2EWDEZuNrzLsjoG4frcrl4ji/hnzFqIMy2nIPNZiFNdT/79jQbpmx039MdGHhzSeEcjcSypBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w/F54+8kDNWJVpdskMWnv2teNw62Wy6yy+OTKEh7kA0=;
 b=KQ9rbNoLeOUxR/Nmsx0IUOOgP6Sa6DdWCq8A/oX9R6RoITkDW3QiOWqOq8NX/s2gF7MwZmxz+omAHw6P7fF+Ic/okxZGafcakPBPnyqeT1XydwKwLfU08IeLz+U+e3fHiDkXe/IJNwCqlQwGjKIPFrfvdcMQ12kbGozk44cSO4Sc+wxjMpyUdepwEgs2+KRFPq6gj2sDukniv8sAtVAFfbQ8fFMuamF0hX/Lxho24FqEYuZ0w0uk58FsXr3fLfvRvEHk9419h4qUuK4UcAwEk6sTFpeqKlTLd8KzcrjlyRIcISG/lESdOogDdlDCRLJaO/J+7vC4JWoXskqYI9S0Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w/F54+8kDNWJVpdskMWnv2teNw62Wy6yy+OTKEh7kA0=;
 b=qE+eL/WjmSwBwY1zhM6TZ3QaqEAPQbzTj1LWl4gjVMFkF6EukxMsSEEG3LLGewqTg9pH+m1di0jAjltRKaO62i8bw3taa1Id9smK7qW+OyO4B8WulXbJWUhBgTyehayCNB5wazrJTqIZ7FPc1FakCCC7g+g5lkq9yVar2IK/exCIeMVV8891feC6azQ1S5+fb6Id0xnSLceleaJsQmoNV9Ox8QZBBZA8lidqMbN3+ll8FBktt+J/5BsFW8w4CQ431MBxFx/tWklmKzlg8b+M87V5jFCxji5rMWGhsWOzsfDlnShDj/9/Kur/9osNQgkCWVLuVIo8zSIUlJH0TWt7gQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by VI2PR04MB10571.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:37:11 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:37:10 +0000
Date: Tue, 15 Dec 2026 18:33:54 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Francesco Dolcini <francesco.dolcini@toradex.com>, 
	linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v1] usb: chipidea: fix race between probe and role switch
 requests
Message-ID: <hir56le4sz4a66pwbmz43ozluoirmksvvdxhy44hfod7g3elor@lz7mb2wkxnix>
References: <20261214200759.6759-1-francesco@dolcini.it>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214200759.6759-1-francesco@dolcini.it>
X-ClientProxiedBy: AS9PR04CA0087.eurprd04.prod.outlook.com
 (2603:10a6:20b:50e::9) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|VI2PR04MB10571:EE_
X-MS-PublicTrafficType: Email
client-request-id: 760e267c-d383-4b0c-b8ca-21764602bb97
request-id: 684598d5-df52-44fb-f24f-08df5a975fd2
X-MS-Office365-Filtering-Correlation-Id: 684598d5-df52-44fb-f24f-08df5a975fd2
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|366016|11063799006|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UgeCUerRQHNY8YhTyIulmTlTGuZ86cqK5h373XlzIeux52mX5NeBnOFWFlJg7rIHRY1TB+eOYBGHwY9Z6ptZbnwu3/Pl7d+gT45dsoNvGvW8gW2u3zhHaOzYZDUmsNuJ/quN8/CoAAYCHnGi1aUQAVIQjMuPLw0HalesVNT6lmitQdi2Adz4kEnmIwBbCQOBJsHEsOejXkvuF/WUAHuQVFKmsIWba8sPcW1tHcltHBGwDQD0j9RiSjCmvgJFMqPI0nUJnp649Tui5c+uvn6ftVh09J6RQOBmPQV6qCLYvTAepNdxBol9ZJThaTgzmGqpt1pSI99n2PVKt9t7yjgDZV6an+JpsYz7UCjwBvXlmAFueMNSnguvOD7hAEg5Ryuw89jwJufjAMENU87fap+l88wCqBWGh1sXKrEtGQnbQ1lxiQsEWrhD3AU5tA+5Li34aLLGB+Dqyv+802RHxg7SZmczRHJiVv+X2KFKfSF9OaSdJbADjQ+kdV82MhwYeV9T3frOK+bcYv6Y/9AUYD+jR2bPIe1lWzx6ymJiuwBleFCheKf1ZEQc57AJsAXrILMWnZkP6CMfVQPmod+1B12GTF/k1TrE79G6vPX8JMR+pxIXyvOGkkFLvsIvsiV1tkGKZkFjqbTknNL/IUlSvmhQ7sv5B0M3oWfdTZsos9LGvr8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pdsSz2LVWiAt0sBo2VgnbMRGGgGQmhLPwgp5IXNKHmbGspH4TX6qec/A7zLR?=
 =?us-ascii?Q?O68KT4jDT24GtcfEj2cbyV7DZdbvlEnb/kzfBKAyh4xD1aFo3/SvatJjot+D?=
 =?us-ascii?Q?a679ZTZXPu3bWKqWYA1xmFY8367XBskGlXccVl1dsgvU0q7/i3dBKEwNtck8?=
 =?us-ascii?Q?AEn2k1q5J6nm51oMcBGX9is7xT8aNftFeA/ScKa5BhP958NMnxkmqoa8Yp9G?=
 =?us-ascii?Q?grLPEFJHZF40BvvPS3IIMS80ULA3NB2WHIPrbJAoq28/7nmg0+aLmLDYQDz8?=
 =?us-ascii?Q?Try/ZiR465nxRk0y1fVn16OLkkFWIjDl2aLYFHeW4p8IMWS6PXVaTnDxu6Tn?=
 =?us-ascii?Q?iZ8jpqUjWrg9+aHQcTzStni0RfKKLF7FebM9A2sHE6/vA+oOCTvTy9p6uDfV?=
 =?us-ascii?Q?L0KYtAujpzwE6hDVRuDkfww8LM6D3t+lwemesmaPKWa4OP5HS38QnlyNoEz5?=
 =?us-ascii?Q?n09TPTMoFLFIWurqkAG/aKEhciM5CwNpQqSM3Pucwl+NVJAe7e2GoB2wnbQm?=
 =?us-ascii?Q?Ukif+fx+0am9fyea5kAMTsrcjXvCkNPGvJwmsHixf2TJ07hTZXhHU2rmcMoI?=
 =?us-ascii?Q?jWsTP5DoVG5LKpax5QDSoslDFm5kGhhosnO+ES/n8wphE2VkmB9QNxDDbgna?=
 =?us-ascii?Q?PVwrEErz4EMzjAozTNc2IJavmwvCfZOPyeABoE5LJUwtG746N5ZafRS4ILPA?=
 =?us-ascii?Q?MOWMyLoSBW7sMI1ayM7awhOhc3KuMlL6uNoyandbi5clmxE/vNvjOdIkgaak?=
 =?us-ascii?Q?YLOKvflBZJbE1LOTL6IIFXrk0GJgWeV9xok9h9vMjvRXIHQRmCk6bVNpiIu6?=
 =?us-ascii?Q?EQi7gspHKos1lQTuHJQHnyDbAxfC9tIDXMlgcXTYJl7fjze/cnG9cnisZ6XM?=
 =?us-ascii?Q?FtiSiZNUSgVdb1HZ3rEi7cKiSnh2pAkrSovy12g1fyVITKMl55CWHNmiAhoz?=
 =?us-ascii?Q?2PX3Eey5cp11e0Sci2UIO6S5Q803Qs3Q1uvPY1vb3TT+9itzqelEugEocy1G?=
 =?us-ascii?Q?Eh5dQMobDL7GiAZWbrAJoI2URbuypSMUn/1HYwVDwviOKY/oUu6gW/SDSahs?=
 =?us-ascii?Q?XJOk5tr33BJyCPsyLhg+EItMKzWJlHyE43z/k9cCQf8/wGveglOON3ryXrn8?=
 =?us-ascii?Q?o5G6V8qb+7c2k+MSGNVa1t9hMvRohcbeqfQlfOfpTRIEzegOc9x8TWIaCUhp?=
 =?us-ascii?Q?6k8aB66StcSpdKirPnxzSR0k3ZHjEHnBEq2hyI3Kodo8ETcosF5CaiHFMnai?=
 =?us-ascii?Q?dmly8AG4ofVPBGtYq/bQe7wF9XVP2Uxm+hlbQg65/NXbNbRSDEeDqvO9+DcI?=
 =?us-ascii?Q?sfjlWb0pY4nh/9dr0gasvhWMG2H7NJp9gZMZTf64K71BePZbfGk5W4YJZB+W?=
 =?us-ascii?Q?6kbgzGv4eg/T7vpRC12X+NfiQiGTi+V/fVQj6AVhtWmH1wt/KlKPzLnX4qqB?=
 =?us-ascii?Q?GiGGORNL5teAXQaC9rwpcEjhj/yHcFtHJrw4rNw7uCeTQ0/vUAzTfhsIb+dF?=
 =?us-ascii?Q?xZ+Y2zo1l37RZymP2rtFk4h0qnOgrI/MtkELU6sGOQ5rQhuQbZt5BriPjsNx?=
 =?us-ascii?Q?lFwB9L8gSdId4wyDHtboHafKV79gZxkd0w6d9peU5d/orqrEURvunv66zg20?=
 =?us-ascii?Q?HRzjSpU300gFu02Fa8dq4DyvVT8QDrskjOatlinkYD1lEkePd0E0rLzinJ5q?=
 =?us-ascii?Q?Cqyi7dGLKCVj4oi7Etgs5YjVAt033ac8fCUpEAtyPBUOuYnglxjxAqi/I5Qa?=
 =?us-ascii?Q?sUd4wssv6LTasnylnskXi3XbuJ08dKHlWYvot7DWj/Z7J/jmr8aP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 684598d5-df52-44fb-f24f-08df5a975fd2
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:37:10.6183
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XS/MWwvoZ1IzCQMAHyxB6aZ5+/aqf6A5L0eijnuXhpn9HP0yMEGSoJaBgQKTAloMaOu3WsSUcZ/eAvNYXlU7Fqr2Cm1SyeveeEOrjJHFinqQAM9HeJaqq2vIiRfOFEho
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10571

On Mon, Dec 14, 2026 at 09:07:58PM +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> ci_hdrc_probe() registers the USB role switch before the initial role is
> started and the interrupt is requested. From that moment a consumer,
> e.g. usb-conn-gpio, can call usb_role_switch_set_role(), and
> ci_usb_role_switch_set() runs the interrupt handler on a controller
> that is not ready for it:
> 
>   ci_hdrc_probe()
>     usb_role_switch_register()
>     |                              <- (A)
>     ci->role = ci_get_role()
>     |                              <- (B)
>     devm_request_irq()
> 
> (A) ci->role is still CI_ROLE_HOST from the zeroed allocation and the ID
> and VBUS events are not enabled yet, so the handler falls through to
> host_irq() with ci->hcd being NULL:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000138
>   pc : usb_hcd_irq+0x8/0x4c
>   lr : host_irq+0x1c/0x28 [ci_hdrc]
>   Call trace:
>    usb_hcd_irq+0x8/0x4c (P)
>    ci_irq_handler+0x74/0x150 [ci_hdrc]
>    ci_usb_role_switch_set+0x58/0x70 [ci_hdrc]
>    usb_role_switch_set_role+0x4c/0xa8
>    usb_conn_detect_cable+0x78/0x13c
> 
> (B) The event is handled and ci_otg_queue_work() disables the not yet
> requested interrupt. devm_request_irq() then resets the disable depth,
> and the enable_irq() in ci_otg_work() is unbalanced:
> 
>   Unbalanced enable for IRQ 218
>   WARNING: kernel/irq/manage.c:776 at __enable_irq+0x5c/0x78, CPU#0: kworker/u4:0/12
>   Workqueue: ci_otg ci_otg_work [ci_hdrc]
> 
> Register the role switch after the interrupt is requested. The code
> running before that point (initial role selection, OTGSC emulation, MSM
> glue) only needs to know that a role switch is used: make it check a
> new flag, set from the usb-role-switch property, instead of
> ci->role_switch.
> 
> Fixes: 05559f10ed79 ("usb: chipidea: add role switch class support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

Acked-by: Xu Yang <xu.yang_2@nxp.com>

Thanks,
Xu Yang

> ---
> The oops was first hit on a downstream v6.18 kernel. On v7.4 it
> reproduces on a Lino iMX93 only with an artificial delay, and no longer
> does with this patch applied. The unbalanced enable warning was seen on
> an unmodified v7.4-rc4 PREEMPT_RT kernel on a Colibri iMX6ULL.
> ---
>  drivers/usb/chipidea/ci.h          |  2 ++
>  drivers/usb/chipidea/ci_hdrc_msm.c |  2 +-
>  drivers/usb/chipidea/core.c        | 34 ++++++++++++++++--------------
>  drivers/usb/chipidea/otg.c         | 10 ++++-----
>  4 files changed, 26 insertions(+), 22 deletions(-)
> 
> diff --git a/drivers/usb/chipidea/ci.h b/drivers/usb/chipidea/ci.h
> index f0151b471154..58f49cc2f877 100644
> --- a/drivers/usb/chipidea/ci.h
> +++ b/drivers/usb/chipidea/ci.h
> @@ -209,6 +209,7 @@ struct hw_bank {
>   * @supports_runtime_pm: if runtime pm is supported
>   * @in_lpm: if the core in low power mode
>   * @wakeup_int: if wakeup interrupt occur
> + * @use_role_switch: ID and VBUS state come from a USB role switch consumer
>   * @rev: The revision number for controller
>   * @mutex: protect code from concorrent running when doing role switch
>   */
> @@ -227,6 +228,7 @@ struct ci_hdrc {
>  	unsigned			enabled_otg_timer_bits;
>  	enum otg_fsm_timer		next_otg_timer;
>  	struct usb_role_switch		*role_switch;
> +	bool				use_role_switch;
>  	struct work_struct		work;
>  	struct work_struct		power_lost_work;
>  	struct workqueue_struct		*wq;
> diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> index cec8474d7a95..0c17c662c7d1 100644
> --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> @@ -114,7 +114,7 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
>  			hw_write_id_reg(ci, HS_PHY_GENCONFIG_2,
>  					HS_PHY_ULPI_TX_PKT_EN_CLR_FIX, 0);
>  
> -		if (!IS_ERR(ci->platdata->vbus_extcon.edev) || ci->role_switch) {
> +		if (!IS_ERR(ci->platdata->vbus_extcon.edev) || ci->use_role_switch) {
>  			hw_write_id_reg(ci, HS_PHY_GENCONFIG_2,
>  					HS_PHY_SESS_VLD_CTRL_EN,
>  					HS_PHY_SESS_VLD_CTRL_EN);
> diff --git a/drivers/usb/chipidea/core.c b/drivers/usb/chipidea/core.c
> index 9d2e478340a9..97e5977bfda5 100644
> --- a/drivers/usb/chipidea/core.c
> +++ b/drivers/usb/chipidea/core.c
> @@ -1172,19 +1172,7 @@ static int ci_hdrc_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	if (device_property_read_bool(dev, "usb-role-switch")) {
> -		ci_role_switch.set = ci_usb_role_switch_set;
> -		ci_role_switch.get = ci_usb_role_switch_get;
> -		ci_role_switch.allow_userspace_control = true;
> -		ci_role_switch.fwnode = dev_fwnode(dev);
> -		ci_role_switch.driver_data = ci;
> -		ci->role_switch = usb_role_switch_register(dev,
> -					&ci_role_switch);
> -		if (IS_ERR(ci->role_switch)) {
> -			ret = PTR_ERR(ci->role_switch);
> -			goto deinit_otg;
> -		}
> -	}
> +	ci->use_role_switch = device_property_read_bool(dev, "usb-role-switch");
>  
>  	ci->role = ci_get_role(ci);
>  	if (!ci_otg_is_fsm_mode(ci)) {
> @@ -1205,6 +1193,21 @@ static int ci_hdrc_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto stop;
>  
> +	if (ci->use_role_switch) {
> +		ci_role_switch.set = ci_usb_role_switch_set;
> +		ci_role_switch.get = ci_usb_role_switch_get;
> +		ci_role_switch.allow_userspace_control = true;
> +		ci_role_switch.fwnode = dev_fwnode(dev);
> +		ci_role_switch.driver_data = ci;
> +		ci->role_switch = usb_role_switch_register(dev,
> +							   &ci_role_switch);
> +		if (IS_ERR(ci->role_switch)) {
> +			ret = PTR_ERR(ci->role_switch);
> +			ci->role_switch = NULL;
> +			goto stop;
> +		}
> +	}
> +
>  	ret = ci_extcon_register(ci);
>  	if (ret)
>  		goto stop;
> @@ -1228,7 +1231,6 @@ static int ci_hdrc_probe(struct platform_device *pdev)
>  stop:
>  	if (ci->role_switch)
>  		usb_role_switch_unregister(ci->role_switch);
> -deinit_otg:
>  	if (ci->is_otg && ci->roles[CI_ROLE_GADGET])
>  		ci_hdrc_otg_destroy(ci);
>  deinit_gadget:
> @@ -1318,12 +1320,12 @@ static void ci_extcon_wakeup_int(struct ci_hdrc *ci)
>  	cable_id = &ci->platdata->id_extcon;
>  	cable_vbus = &ci->platdata->vbus_extcon;
>  
> -	if ((!IS_ERR(cable_id->edev) || ci->role_switch)
> +	if ((!IS_ERR(cable_id->edev) || ci->use_role_switch)
>  		&& ci->is_otg &&
>  		(otgsc & OTGSC_IDIE) && (otgsc & OTGSC_IDIS))
>  		ci_irq(ci);
>  
> -	if ((!IS_ERR(cable_vbus->edev) || ci->role_switch)
> +	if ((!IS_ERR(cable_vbus->edev) || ci->use_role_switch)
>  		&& ci->is_otg &&
>  		(otgsc & OTGSC_BSVIE) && (otgsc & OTGSC_BSVIS))
>  		ci_irq(ci);
> diff --git a/drivers/usb/chipidea/otg.c b/drivers/usb/chipidea/otg.c
> index 8ac8969a45f0..bb18fc827bad 100644
> --- a/drivers/usb/chipidea/otg.c
> +++ b/drivers/usb/chipidea/otg.c
> @@ -36,7 +36,7 @@ u32 hw_read_otgsc(struct ci_hdrc *ci, u32 mask)
>  	 * detection overwrite OTGSC register value
>  	 */
>  	cable = &ci->platdata->vbus_extcon;
> -	if (!IS_ERR(cable->edev) || ci->role_switch) {
> +	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
>  		if (cable->changed)
>  			val |= OTGSC_BSVIS;
>  		else
> @@ -54,7 +54,7 @@ u32 hw_read_otgsc(struct ci_hdrc *ci, u32 mask)
>  	}
>  
>  	cable = &ci->platdata->id_extcon;
> -	if (!IS_ERR(cable->edev) || ci->role_switch) {
> +	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
>  		if (cable->changed)
>  			val |= OTGSC_IDIS;
>  		else
> @@ -85,7 +85,7 @@ void hw_write_otgsc(struct ci_hdrc *ci, u32 mask, u32 data)
>  	struct ci_hdrc_cable *cable;
>  
>  	cable = &ci->platdata->vbus_extcon;
> -	if (!IS_ERR(cable->edev) || ci->role_switch) {
> +	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
>  		if (data & mask & OTGSC_BSVIS)
>  			cable->changed = false;
>  
> @@ -99,7 +99,7 @@ void hw_write_otgsc(struct ci_hdrc *ci, u32 mask, u32 data)
>  	}
>  
>  	cable = &ci->platdata->id_extcon;
> -	if (!IS_ERR(cable->edev) || ci->role_switch) {
> +	if (!IS_ERR(cable->edev) || ci->use_role_switch) {
>  		if (data & mask & OTGSC_IDIS)
>  			cable->changed = false;
>  
> @@ -191,7 +191,7 @@ void ci_handle_id_switch(struct ci_hdrc *ci)
>  
>  		ci_role_stop(ci);
>  
> -		if (role == CI_ROLE_GADGET && !ci->role_switch &&
> +		if (role == CI_ROLE_GADGET && !ci->use_role_switch &&
>  		    IS_ERR(ci->platdata->vbus_extcon.edev))
>  			/*
>  			 * Wait vbus lower than OTGSC_BSV before connecting
> -- 
> 2.47.3
> 

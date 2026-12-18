Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797569102;
	b=g9UMgG/xGH6ooT9/RLqW0wm0gSXoSV6jb+43+3tkdMoq3igJsR8AtzT8Kr1l1bjHOh/U
	 vbeuOb/AYkjm0DiP3mCA7zf1eF0D/0N8ga/g7CBqH+yJ+lA8InkWtE+NflVNnjdfuhTr3
	 ylpzIp0lNCoaVRHOnj6nzI9W9A88pd1DoJL5JbDRBPOXeXxdvLSda4CMyf83/xjvucvX8
	 iwq49VA0oql5/RhUEwz5fXmgXlOxZYv80LubsiMXFzoW30swlgdKAul8MIIWghoRr8cu4
	 zy9T/ohltT9Kaue3e3qm5LgBR8nbBdbI9CyNiNb6Z6Ir5E7vBx/J52bVkUaXoltyl9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569102;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=yfaksJ4bBTfCyeDTAcOoN71SeKOrf5nyyHl5X35ymxY=;
	b=EdPy1VTwBicmiEufG/hGKPkTOfev1UqHcn3m6mBWRc/+qs/3e3pFwjs6eGVfyeZawZ3b
	 LE2hlL6DEkL6y6DZW7Cew37eAwN6H1GvwXla88I94LT0o8mxTgq2gjHcWGxrrHWqX8QEQ
	 E4NwAvbkrZBYYP7lf8gfykNywlSuTtZQZWL6pz6LgaHcNy0VgC0hF6NTblViPh3Y6jfWM
	 mCeuAr62Pns8dJeg18OGJJLUjR8oelG8MzWABtY+wS7GacHHa2P32I75/LrIvAJqo175C
	 mrKMDSMBSYOa9J7kw9/XwjCaGVcvLP4vg9L5//8v6vUdEYQwxg4Hx9E+fQ9qgb3m2mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=JqKPku3L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.47
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012047.outbound.protection.outlook.com [40.93.195.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52310606A31D;
	Fri, 18 Dec 2026 04:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=JqKPku3L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yuXefKBMMNcy/tB7UhepiHfR6K23FZBoRu0WWTPSm4v7VR/PgfXpMOi3unOZ05kTb5TVmY3czXZVUf5lfNe0HiYZHygyhfSb9aZINNM08pzxUL7VFvoYuLHPXSOTrOTeZMSSeEDh0iLQRaU2FaUOht2xOxQsbjx4uOvrXSbYe0uYZI5E3icQTDNaHyrq9NFGLsoPjVhdOsitsaX0m0Iip33aO5rArAnSgLzEd4MUAFcr+WmjRDzKNWDhcwSE+oFQk95HVUd0lqL0wZ/Q80D4W6Cesz2fhr3ttia3rJjjtW6vKmoYyOmuFqWECA0B5RYWRt2fHm1tIxpD61f4MoK0Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yfaksJ4bBTfCyeDTAcOoN71SeKOrf5nyyHl5X35ymxY=;
 b=wBY9/z2k+Lq2Ex/QWBcO2viwdJmtpXahCu0bAALxbnzhyZqWJbdvwUoC5W+cUa3ML2YQLynT6vv+wZ+/1u419FiU1liPosWPi2PuCvCrvG266x8fsneCsPCdLRusc+sAB0s2URpMZoyhIYmpcs2VbqjSyhLNuHZWuz0lVa5J7sdxYpBMQlyu5Hf6CyAmqwOXD6vT2gdticQFNww/KLfypB3jsD6zlu967AafYajXjqUeLXxvKGGNOzB+NEXWPkJDiPVEAAQtH/AN5r4oTQ7smhacFvp/gdgia7BGLWaFjXcfhj8lUE369hsWwZqpZoa/XiT47c7MmGJ2u9+A+eAKhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yfaksJ4bBTfCyeDTAcOoN71SeKOrf5nyyHl5X35ymxY=;
 b=JqKPku3L1WoPtTMF2xWpoPwaJTIVbDpAMvp3r9BFjbdxYccD3okfzjzeERikxVtpNKrzYCOmnNzOTSdCN8cel/kZT8SDB2re+Df0cB5ssyNgQeNx/qZ6GmoO61VcRCHJRI8Lndls2EWya/TjxEz1lCUQZgBug5BEee1EAaJkARjWkLyY+HoiWZPKrhlmTZHTfmL3O6cFgilA+FKIaQM3Q0wm9txX+U0p2zuiwC2gxiOGfoFr08mG3F4Y4eeHYLZFDyKZt/mRDUaRPDGGfpyAvh6uIE878iOduZdmrsWuwUydp262IE81EmDGOXUGbbHbmkbqrBnGQxCGFvrnycTjMA==
Received: from CH3PR11MB8466.namprd11.prod.outlook.com (2603:10b6:610:1ae::8)
 by LY0PR11MB977861.namprd11.prod.outlook.com (2603:10b6:404:234::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 04:44:56 +0000
Received: from CH3PR11MB8466.namprd11.prod.outlook.com
 ([fe80::6055:b39d:a3f0:312a]) by CH3PR11MB8466.namprd11.prod.outlook.com
 ([fe80::6055:b39d:a3f0:312a%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 04:44:56 +0000
From: <VaibhaavRam.TL@microchip.com>
To: <23159100078@stu.xidian.edu.cn>, <Kumaravel.Thiagarajan@microchip.com>
CC: <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<linux-gpio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, <byu@xidian.edu.cn>, <wencheng@xidian.edu.cn>,
	<26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] misc: microchip: pci1xxxx: use a raw spinlock for GPIO
 IRQs
Thread-Topic: [PATCH] misc: microchip: pci1xxxx: use a raw spinlock for GPIO
 IRQs
Thread-Index: AQHdd87SIrqU71nsiUiMA1oPU4L5sbdiZMxu
Date: Fri, 18 Dec 2026 04:44:56 +0000
Message-ID:
 <CH3PR11MB8466888E38A6BDD79EE04406975C2@CH3PR11MB8466.namprd11.prod.outlook.com>
References: <20261119023624.689-1-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261119023624.689-1-23159100078@stu.xidian.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB8466:EE_|LY0PR11MB977861:EE_
x-ms-office365-filtering-correlation-id: 00f3b59a-993a-4969-70a8-08df5cc1aa2f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|38070700021|10067099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|6133799003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 Qlx5xgVIlTjJcJEu7aBmDFj6uQ6z9PoIWMXtDKyxL7C2UeotrJarKL96xlvh7OjRcV9kvYXLkMulOIthrRnbmKna6mD/DD6zXRbSJSqWTpuM+VRCa9ugRg+VOQDY/tqOPxe597nprrZTXDUKz2Z/V4W10fGhRvX3kXN7O+pHGBu6LQohJA/7TSLuJyNmKETWlFQsrNKN4XE37sFKidz1xgnJzbBVyWyQCB5J4txFX+H6E8X/2Dqe5SmpBy5pLbz6Ziw7tFuseCC0o6cezvZX6C7ZOLqA/59G8eb8NNBGaMqgy+eogz0m291HZPkK3z7eD9qQsanUfrpj2si+X2phxiCbv27CJnxP5FjzipeNZSdWYnXkfiylZ1/J6YftykSgxMCD1djI8VbrUfS2fR3zaPbdDLbirUCaMvXNXAcw3Fw8jXbq8Hk8Rp7fyPm2nRjXTcHatlvPm7ygL84EVzQ+LZz9W6z6TP0ZxZKbi5IQZ3a99YpfZMy99uRqKskaZNsLRdNvrSw0RVaIu9xhyGZs6FoT3bwBNq6zwuxAqbnzjWbfnZ/R/C/GWhlmC79PKS7nxlWTd+vYK70e3ESwDA2n1g38FNTf4hmB2DOcXgiImwZJ+gR4fFvcCdj1FEIr8AC5UbKoXq+HhW/6YujyWgvehE59bOSbE8+icBUQwOa9VyYhF5080gN/ZBrhss29L6wS09rgOyW14TX+eI5LOV2g0Q==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB8466.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?GRnmA0ZqT8P9RXudQnvDbs+ScnsbKTNq/bV9O99WygZ6+eoz4KEMN8oDNQ?=
 =?iso-8859-1?Q?wQh1AMKkRGHyw5S2bRiEJFsU4FSAk+dPPhHWMl9Kx2wpbBMPEKl3efiwZR?=
 =?iso-8859-1?Q?vFVxAY78yzVPQG6oeHsUNHmKob8Nk7n0Yx4hClWtinrJ0uNbAtILQm7wnT?=
 =?iso-8859-1?Q?SAWw+teM6JHLi9rotertcPhgVeLo3gK9LyVhFFIX24VWXRHVn7qby9ay3e?=
 =?iso-8859-1?Q?ti4eY2hP7LjcwnCnVaocWhMWqyPWE8KPJl6cqxKoIv9qx2K/BUvSMUlgrK?=
 =?iso-8859-1?Q?uEcJNXOWBZJF86PZK+seS/dTtFrfQ00jqdrUWntrFb+3Z6MD7p1i2iqWw9?=
 =?iso-8859-1?Q?qJSutM7MX6iR1795LWwBh93c0RLHwen3nTbYAwnEHXRrjwA2zhymHqX6Bt?=
 =?iso-8859-1?Q?cr+AO8MEsENHGuZKbUE2zIPUrFlVoHwRXvGM++nEwg+kTyMsKzwZLbEn0Z?=
 =?iso-8859-1?Q?P4NkTRIT+bA+72/m6HEx0ojLzVl2AYmQVeM+5u8Yf96tt16Q+/H3tl6B9f?=
 =?iso-8859-1?Q?8tcuIJFTpa7RsbeNxqKbxM2vEwSqYXMPGb8QP4AtZCRLbVgovBG068oAwK?=
 =?iso-8859-1?Q?FGOreSI7PgsTYpbS0KCURmzgM9s6GBjxC5ePBCNszGR5iASi13gjkP0wcP?=
 =?iso-8859-1?Q?nRjRHMr8XAFsNHyANMokDYGXSkLt4GK+ux70LITeNMGNB4u4tedq0XgFDC?=
 =?iso-8859-1?Q?Ca+P6HnDFeQZVgaD0ojn5ulMWrmIYyaVtzW+m1JzjlJn6oJuCEl8pB9PP0?=
 =?iso-8859-1?Q?PCPT9sWbcatgxggKHeSoWcihGec5qOYh9Z5lpi9WuN+7am9Qj9Y19fqMec?=
 =?iso-8859-1?Q?FD07BhTgAFjR/fHx8mgQX71sAt0sHfttF37rtnc52WmKX1nMErbFwSNeBC?=
 =?iso-8859-1?Q?YOwMgZR285p6znKI77+j6txPPG04TCvjCYKzPIgPIDafFwHsc6OlZicaZ/?=
 =?iso-8859-1?Q?NXR9OmcNh0jioRQ3mfU4hAZ+tmPPHamd5Ov7Zalf9ZOEddeOMA4sXPul8N?=
 =?iso-8859-1?Q?L3828QBHTMrvRiczpEvcVB8T8wUaPuc8zBVT28JFliT5dCDfSaoqz4n8mr?=
 =?iso-8859-1?Q?HkhY857Q5fWMrxeAfms4p5sOSX+Ssqji8Qz1gohAADLFsAxNpLA9uicLTt?=
 =?iso-8859-1?Q?RBSJiIqC5U+lRQt2guwJ1tO+jweDobCxK9DVgZrA2Rt+jdPyHKfgUJrgSB?=
 =?iso-8859-1?Q?ZJRy60uTSTA/u6oE+GvgGY7e8KuL20/Qxc+HYA6AEmCXUdAyPBz9gEIiIy?=
 =?iso-8859-1?Q?/amUzsXl5fTJDTZN05mWCcWDOLk76kBtgCNowb8QGwjVjZhMla/dj9YDw+?=
 =?iso-8859-1?Q?vGjMpQ4p3fZyqRrKu74guOJG2qDYeKaqIHPlGe0PBFuY1DMF9Y4P2haRtN?=
 =?iso-8859-1?Q?TJRPdBSmE5KxzKySQonh5ZldhocuLrQhTaeu6el0cnpOZcSjP85hNLooU0?=
 =?iso-8859-1?Q?1zdJQ7KU023xVohaBOUDAKTDu/0WNQ/hp1ihr8z8a6e0cGC3agpLfYfx/N?=
 =?iso-8859-1?Q?a/1Aet2F3xd5w3kI5nR1a0NoYqPfHo+4kQ+anYg06FuUG1uSJ/vKFtdy7h?=
 =?iso-8859-1?Q?ROJGq7GeDY7DVYAlEYe79CKUoSciLgdC5Y8ZlExx1bsRJl0cAzqfI9CFmq?=
 =?iso-8859-1?Q?ogIc1A41grwKFo72Zt2EcNPLpd7GpQenCrmp6L6snMmVFDfP2GlM+qcEnH?=
 =?iso-8859-1?Q?WledOfnTEx21luq5lxFQrHqhBDaxrqIwqEyf/Mk2tPKaUict337EzooxlG?=
 =?iso-8859-1?Q?GA4lvEgXh2F66BPJRmDB7tEwtiMCyzvVS3Ej+ewJ/wcI4sQHqq4B0IAjuK?=
 =?iso-8859-1?Q?lKL/kUwb0wCCG+qZ0VQ6YVBx7CtM5Fg=3D?=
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8466.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00f3b59a-993a-4969-70a8-08df5cc1aa2f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 04:44:56.3112
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Jlg6v+TzJx5y71U+Mmv/OuWG521gGSG1M3O9tvmittDJHlAYa5mGpsxE6SWkhf9h/BjPYeL+8H0NlsUz9de4DqD0kbeoW0R1JdAlXayhuAM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB977861

Hi Shuo,=0A=
=0A=
Thanks for the patch, and apologies for the delayed review.=0A=
=0A=
The patch looks good to me.=0A=
=0A=
Reviewed-by: Vaibhaav Ram <vaibhaavram.tl@microchip.com>=0A=
=0A=
Thanks,=0A=
Vaibhaav Ram=0A=
=0A=
________________________________________=0A=
From: Shuo Qin <23159100078@stu.xidian.edu.cn>=0A=
Sent: Thursday, November 19, 2026 8:06 AM=0A=
To: VaibhaavRam TL - I69105 <VaibhaavRam.TL@microchip.com>; Kumaravel Thiag=
arajan - I21417 <Kumaravel.Thiagarajan@microchip.com>=0A=
Cc: Arnd Bergmann <arnd@arndb.de>; Greg Kroah-Hartman <gregkh@linuxfoundati=
on.org>; linux-gpio@vger.kernel.org <linux-gpio@vger.kernel.org>; linux-ker=
nel@vger.kernel.org <linux-kernel@vger.kernel.org>; stable@vger.kernel.org =
<stable@vger.kernel.org>; Bin Yu <byu@xidian.edu.cn>; Cheng Wen <wencheng@x=
idian.edu.cn>; XinCheng Wang <26031212453@stu.xidian.edu.cn>=0A=
Subject: [PATCH] misc: microchip: pci1xxxx: use a raw spinlock for GPIO IRQ=
s=0A=
=0A=
=0A=
EXTERNAL EMAIL: Do not click links or open attachments unless you know the =
content is safe=0A=
=0A=
Lockdep reports "Invalid wait context" in pci1xxxx_gpio_irq_ack()=0A=
during GPIO IRQ mapping. The IRQ core calls mask_ack_irq() with the=0A=
raw descriptor lock held. The driver's ACK callback then takes=0A=
priv->lock, a spinlock_t that can block on PREEMPT_RT. The mask and=0A=
unmask callbacks also take this lock.=0A=
=0A=
Convert priv->lock and all its users to the raw spinlock API. The=0A=
lock also protects register accesses in the GPIO callbacks, the=0A=
parent IRQ handler and suspend/resume. These critical sections=0A=
perform MMIO and bit operations. The parent IRQ handler releases=0A=
the register lock before dispatching child IRQs.=0A=
=0A=
Fixes: 1f4d8ae231f4 ("misc: microchip: pci1xxxx: Add gpio irq handler and i=
rq helper functions irq_ack, irq_mask, irq_unmask and irq_set_type of irq_c=
hip.")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>=0A=
---=0A=
=A0drivers/misc/mchp_pci1xxxx/mchp_pci1xxxx_gpio.c | 52 ++++++++++++-------=
------=0A=
=A01 file changed, 26 insertions(+), 26 deletions(-)=0A=
=0A=
diff --git a/drivers/misc/mchp_pci1xxxx/mchp_pci1xxxx_gpio.c b/drivers/misc=
/mchp_pci1xxxx/mchp_pci1xxxx_gpio.c=0A=
index 82635db04dc534de5faf26d7413a7dc8faa911c0..f8724d5df97feb4af1ef2d61800=
841dd64bda813 100644=0A=
--- a/drivers/misc/mchp_pci1xxxx/mchp_pci1xxxx_gpio.c=0A=
+++ b/drivers/misc/mchp_pci1xxxx/mchp_pci1xxxx_gpio.c=0A=
@@ -41,7 +41,7 @@ struct pci1xxxx_gpio {=0A=
=A0=A0=A0=A0=A0=A0=A0 void __iomem *reg_base;=0A=
=A0=A0=A0=A0=A0=A0=A0 raw_spinlock_t wa_lock;=0A=
=A0=A0=A0=A0=A0=A0=A0 struct gpio_chip gpio;=0A=
-=A0=A0=A0=A0=A0=A0 spinlock_t lock;=0A=
+=A0=A0=A0=A0=A0=A0 raw_spinlock_t lock;=0A=
=A0=A0=A0=A0=A0=A0=A0 u32 gpio_wake_mask[3];=0A=
=A0=A0=A0=A0=A0=A0=A0 int irq_base;=0A=
=A0=A0=A0=A0=A0=A0=A0 u8 dev_rev;=0A=
@@ -99,10 +99,10 @@ static int pci1xxxx_gpio_direction_input(struct gpio_ch=
ip *gpio, unsigned int nr=0A=
=A0=A0=A0=A0=A0=A0=A0 struct pci1xxxx_gpio *priv =3D gpiochip_get_data(gpio=
);=0A=
=A0=A0=A0=A0=A0=A0=A0 unsigned long flags;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, INP_EN_OFFSET(nr),=
 (nr % 32), true);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, OUT_EN_OFFSET(nr),=
 (nr % 32), false);=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 return 0;=0A=
=A0}=0A=
@@ -121,7 +121,7 @@ static int pci1xxxx_gpio_direction_output(struct gpio_c=
hip *gpio,=0A=
=A0=A0=A0=A0=A0=A0=A0 unsigned long flags;=0A=
=A0=A0=A0=A0=A0=A0=A0 u32 data;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, INP_EN_OFFSET(nr),=
 (nr % 32), false);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, OUT_EN_OFFSET(nr),=
 (nr % 32), true);=0A=
=A0=A0=A0=A0=A0=A0=A0 data =3D readl(priv->reg_base + OUT_OFFSET(nr));=0A=
@@ -130,7 +130,7 @@ static int pci1xxxx_gpio_direction_output(struct gpio_c=
hip *gpio,=0A=
=A0=A0=A0=A0=A0=A0=A0 else=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 data &=3D ~(1 << (nr % 32));=
=0A=
=A0=A0=A0=A0=A0=A0=A0 writel(data, priv->reg_base + OUT_OFFSET(nr));=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 return 0;=0A=
=A0}=0A=
@@ -140,9 +140,9 @@ static int pci1xxxx_gpio_set(struct gpio_chip *gpio, un=
signed int nr, int val)=0A=
=A0=A0=A0=A0=A0=A0=A0 struct pci1xxxx_gpio *priv =3D gpiochip_get_data(gpio=
);=0A=
=A0=A0=A0=A0=A0=A0=A0 unsigned long flags;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, OUT_OFFSET(nr), (n=
r % 32), val);=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 return 0;=0A=
=A0}=0A=
@@ -154,7 +154,7 @@ static int pci1xxxx_gpio_set_config(struct gpio_chip *g=
pio, unsigned int offset,=0A=
=A0=A0=A0=A0=A0=A0=A0 unsigned long flags;=0A=
=A0=A0=A0=A0=A0=A0=A0 int ret =3D 0;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 switch (pinconf_to_config_param(config)) {=0A=
=A0=A0=A0=A0=A0=A0=A0 case PIN_CONFIG_BIAS_PULL_UP:=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_=
base, PULLUP_OFFSET(offset), (offset % 32), true);=0A=
@@ -176,7 +176,7 @@ static int pci1xxxx_gpio_set_config(struct gpio_chip *g=
pio, unsigned int offset,=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 ret =3D -ENOTSUPP;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 break;=0A=
=A0=A0=A0=A0=A0=A0=A0 }=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 return ret;=0A=
=A0}=0A=
@@ -188,9 +188,9 @@ static void pci1xxxx_gpio_irq_ack(struct irq_data *data=
)=0A=
=A0=A0=A0=A0=A0=A0=A0 unsigned int gpio =3D irqd_to_hwirq(data);=0A=
=A0=A0=A0=A0=A0=A0=A0 unsigned long flags;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 writel(BIT(gpio % 32), priv->reg_base + INTR_STAT_OFF=
SET(gpio));=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=A0}=0A=
=0A=
=A0static void pci1xxxx_gpio_irq_set_mask(struct irq_data *data, bool set)=
=0A=
@@ -202,9 +202,9 @@ static void pci1xxxx_gpio_irq_set_mask(struct irq_data =
*data, bool set)=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 if (!set)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 gpiochip_enable_irq(chip, gpi=
o);=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, INTR_MASK_OFFSET(g=
pio), (gpio % 32), set);=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 if (set)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 gpiochip_disable_irq(chip, gp=
io);=0A=
=A0}=0A=
@@ -301,13 +301,13 @@ static irqreturn_t pci1xxxx_gpio_irq_handler(int irq,=
 void *dev_id)=0A=
=A0=A0=A0=A0=A0=A0=A0 int bit;=0A=
=A0=A0=A0=A0=A0=A0=A0 u8 gpiobank;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, PIO_GLOBAL_CONFIG_=
OFFSET, 16, true);=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 for (gpiobank =3D 0; gpiobank < 3; gpiobank++) {=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, =
flags);=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lo=
ck, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 int_status =3D readl(priv->re=
g_base + INTR_STATUS_OFFSET(gpiobank));=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->l=
ock, flags);=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&pri=
v->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (gpiobank =3D=3D 2)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pinco=
unt =3D 29;=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 else=0A=
@@ -315,18 +315,18 @@ static irqreturn_t pci1xxxx_gpio_irq_handler(int irq,=
 void *dev_id)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 for_each_set_bit(bit, &int_st=
atus, pincount) {=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 unsig=
ned int irq;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 spin_lo=
ck_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 raw_spi=
n_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 write=
l(BIT(bit), priv->reg_base + INTR_STATUS_OFFSET(gpiobank));=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 spin_un=
lock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 raw_spi=
n_unlock_irqrestore(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 irq =
=3D irq_find_mapping(gc->irq.domain, (bit + (gpiobank * 32)));=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 raw_s=
pin_lock_irqsave(&priv->wa_lock, wa_flags);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 gener=
ic_handle_irq(irq);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 raw_s=
pin_unlock_irqrestore(&priv->wa_lock, wa_flags);=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=A0=A0=A0=A0=A0=A0 }=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, PIO_GLOBAL_CONFIG_=
OFFSET, 16, false);=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 return IRQ_HANDLED;=0A=
=A0}=0A=
@@ -365,7 +365,7 @@ static int pci1xxxx_gpio_suspend(struct device *dev)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, PIO_GLOBAL_CONFIG_=
OFFSET,=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0 16, true);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, PIO_GLOBAL_CONFIG_=
OFFSET,=0A=
@@ -375,7 +375,7 @@ static int pci1xxxx_gpio_suspend(struct device *dev)=0A=
=A0=A0=A0=A0=A0=A0=A0 if (priv->dev_rev >=3D 0xC0)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_=
base, PERI_GEN_RESET, 17, true);=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 device_set_wakeup_enable(&pcidev->dev, true);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci_wake_from_d3(pcidev, true);=0A=
@@ -408,7 +408,7 @@ static int pci1xxxx_gpio_resume(struct device *dev)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_irqsave(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_irqsave(&priv->lock, flags);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, PIO_GLOBAL_CONFIG_=
OFFSET,=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0 17, true);=0A=
=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_base, PIO_GLOBAL_CONFIG_=
OFFSET,=0A=
@@ -418,7 +418,7 @@ static int pci1xxxx_gpio_resume(struct device *dev)=0A=
=A0=A0=A0=A0=A0=A0=A0 if (priv->dev_rev >=3D 0xC0)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pci1xxx_assign_bit(priv->reg_=
base, PERI_GEN_RESET, 17, false);=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_unlock_irqrestore(&priv->lock, flags);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_unlock_irqrestore(&priv->lock, flags);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 pci_wake_from_d3(pcidev, false);=0A=
=0A=
@@ -484,7 +484,7 @@ static int pci1xxxx_gpio_probe(struct auxiliary_device =
*aux_dev,=0A=
=A0=A0=A0=A0=A0=A0=A0 if (!priv)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return -ENOMEM;=0A=
=0A=
-=A0=A0=A0=A0=A0=A0 spin_lock_init(&priv->lock);=0A=
+=A0=A0=A0=A0=A0=A0 raw_spin_lock_init(&priv->lock);=0A=
=A0=A0=A0=A0=A0=A0=A0 priv->aux_dev =3D aux_dev;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0 if (!devm_request_mem_region(&aux_dev->dev, pdata->re=
gion_start, 0x800, aux_dev->name))=0A=
=0A=
=0A=
=0A=

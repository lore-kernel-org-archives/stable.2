Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048634;
	b=CL9WGzTqLEeEbBrxiUmzsilyvnNeUMYCg0lNAwWhkSVT7P2YR+WIhsOU9P197Kb4HQ0I
	 AFApCkb/mBDv6lxS8Pquk+aZYjAxP/qxJcooS6Ory5fxtM3yizgOmuJrrj/mRsIqWYoRb
	 kRMhZMa9SeO2ZD25DDp1BkkQHZrhXS0Iznxp8Oxsk5TbWqUOuNEoh7ahxsELnyxbPmTZj
	 C/GxfkmnQOdBcgd0gTKsotzlr6IrtWj8fA5Jb/KXbynpf6IbteZKT3X1R3QXQCPDfuzOQ
	 KmcU4USsGNXBspP4F8jcGa1cLE557S9qbDgEdWRQH4bH0E5HzxwTxSRnH1xN9wLxsDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048634;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=/BY/4+FrF/yTouh7RTuQJ5LKpitRBVTxdszTzVreRnU=;
	b=ASjn4d7WqzfJjYzBtRk+qIBQ8j+thKdgydWk7ZiWXYmRtsLbyuLDV8aogiFWETvcZvvl
	 boVzctA08NNH2qq/1kfeIlRHwxIsVn+tDGuLC3+4118w+fTc7bHLSI2sZ7dQBrrnDKlqi
	 kt2KfF9lkQu9MgtmUbz7lae//rfa0/qbj5NWnr7OdmbPh3VujxoYNEFE7oPvUTKKx0/NI
	 lfzC5kq7nGRJtHiZbdrYe9zpHGc3GBrOyhn4j1DtvOYIF3Bqq/gvQ8LaCuFitsmcIjWge
	 VspVxdL3r+fKlDJrvfYRwaqCIaNpf+gW5hUUuaRDi4hq+dzvzMZwehu2BLWTOq2klqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=kYDr6lYt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.54
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azolkn19012054.outbound.protection.outlook.com [52.103.10.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1663F606A31C;
	Mon, 30 Nov 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1663F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=kYDr6lYt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D5S8W8E+IWhp3GjQVGcVceHDfE629M1uGiR9yIQc1Wy77p7TCNWDalup35tAL3rJGICIiuqGP6p/nZndMo0kZSwLJew+7sXo9h4evNnCw/chvV6qWrJCGS6Ju3QkQo2eaGLaNeIc3tj3uqKOb8V+afPECzhj5PjUFHABBA0vdk/EF0xlujcKzeKwitYv7sncKQ1tcXS4g8qf5pUnnHbQabBSkGr32aYQwbcc8jRag1VbMPUSFlJU7jbWWz7MTGxUgvIVMch9eeF+uAJ3BS9Cwzd3KJw88z1NSYT+TPIu7KU8omYGbyKLpFb2Gkd+sQx2jOtDPVvz2Q8GrtqsWFefSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/BY/4+FrF/yTouh7RTuQJ5LKpitRBVTxdszTzVreRnU=;
 b=XUkxDU1ML9PrPT93J1/mKslp8H6nNs11M9zXraWHgxcWLaVCMT4gc1X3ixTdWaIE6k4Z22YKN5VzCIgyCuW7Qxw7HhYjOKUMy+cd7FpZfaQ1jVGbrag86GVNE+Hz3oyD14Fa8bqzoklxhGkXcs8gFOd9xx8pqoOkcLZ3UukMzbSNdtGRJlxRLiy7m1MCqHDlCgzW8RY9QHHKpNAvgnZHQBUmFv1O5lbRRyimiwIbK5rfnWoSL4GLgK091Qd9X7vJRVF2fE9bjEo1K9S7FTmjCBTzy120qNBsmsGYE8HV2aykE30IzirP/Kf79W85dSONYIFe69KyE6Da3MWNHdDMUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/BY/4+FrF/yTouh7RTuQJ5LKpitRBVTxdszTzVreRnU=;
 b=kYDr6lYteBDb8fxo3MJg/JRspkmtwBVFL2C/wDu9sO2fAyf5IfGPYHXqKHnj0Yx+ytsVGGpX0R+rYvVJ6Ik0cP5TosqCD4LttmV2guHp/6Sfqru0IfE+YzNDR9egNQq+NyMNLFB54MSUjyP2sgzABlAi94eRh3Fv96z+r/nWdDJktfN5YKbmrXzz8AiIW2HfwtWT6XfXIazHevXon56tgvYLGUMXhVplMbXw7Ubntp6/8+byoHkuNKBO1KA23iEhCcI51G/utUYuhPu3DrU4N4an0dInQiu+HgdZuq6dB5+BZLs+7yacUE/xprEVL5Q78KjlT7fijnEP0LocYTOoeg==
Received: from PH0PR19MB997338.namprd19.prod.outlook.com
 (2603:10b6:510:3b1::18) by PH9PR19MB682776.namprd19.prod.outlook.com
 (2603:10b6:510:3f2::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:23:51 +0000
Received: from PH0PR19MB997338.namprd19.prod.outlook.com
 ([fe80::fd22:ee23:3e25:3172]) by PH0PR19MB997338.namprd19.prod.outlook.com
 ([fe80::fd22:ee23:3e25:3172%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:23:51 +0000
Date: Mon, 30 Nov 2026 08:23:47 -0600
From: Chris Morgan <macromorgan@hotmail.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Cunhao Lu <1579567540@qq.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel@collabora.com, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/11] arm64: dts: rockchip: Fix USBDP ports for
 Indiedroid Nova
Message-ID:
 <PH0PR19MB997338E3FCA12A3FA7A6065DABA54E2@PH0PR19MB997338.namprd19.prod.outlook.com>
References: <20261127-rockchip-usb-c-dp-altmode-v2-0-77ee78869307@collabora.com>
 <20261127-rockchip-usb-c-dp-altmode-v2-3-77ee78869307@collabora.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-rockchip-usb-c-dp-altmode-v2-3-77ee78869307@collabora.com>
X-ClientProxiedBy: SA1P222CA0055.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:2c1::7) To PH0PR19MB997338.namprd19.prod.outlook.com
 (2603:10b6:510:3b1::18)
X-Microsoft-Original-Message-ID: <aw2G8-ql-FefUnxK@wintermute.localhost.fail>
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
X-MS-TrafficTypeDiagnostic: PH0PR19MB997338:EE_|PH9PR19MB682776:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e071df8-c79f-4e93-e2ae-08df4eed8e0d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|25010399006|4140399003|25031999004|5072599009|23021999003|6090799003|41001999006|55001999006|24021099003|15080799012|37011999003|53005399003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?mfboBfOtchbuFlzNueeKd0pxYKaY2TtYb7rYGyGwMgb7fzGGPXwwq4rIUOg7?=
 =?us-ascii?Q?hBhxWQW+/FeJ8EQQhKHslzN2QriNoenfVg9oqcMqOCa8TcRshLCyq6Xs3epN?=
 =?us-ascii?Q?RPjxVdpJeiyaGhUrl2S6thncTquiS6Ye6EAcBjjzpIY7n/8O2e+mvD/7S/oV?=
 =?us-ascii?Q?CVoLZbSG5WNvaDJGaL8e+Dj6nth1dMakSAS8HojXEogOhZbG9mfX/ciFXzmE?=
 =?us-ascii?Q?h5dNGYH2WwQwdEJnMxF8gmG5jV92s2g37un7DcKMND1UY1IzPAbinT0kC4ax?=
 =?us-ascii?Q?9LnuportFNaqycWf0r42Zj6Xno1zt3t+38SP17xaxp2mrPfLte2ogiZggiha?=
 =?us-ascii?Q?+Pi62+8ILzsATkBdX4jUlnEBmEBJTX9JcwiCW50oF7e815VQ67QYQ7DKRsNb?=
 =?us-ascii?Q?7Nb3bgXVex7xK8dUXUj24AfZRuPluZg4PURST5lGGG9mVfLVu7lbktofYutF?=
 =?us-ascii?Q?Ap0yEPJTZtoGyc2uttpBZ7AX0yn++zLXRWSMiaS6n+AdNZBIcK2Wuhdc5PZN?=
 =?us-ascii?Q?zN1/jvzJK94w3ZSpmtLyOdBXeo/et6RrM4orG1vnC4eZeFEfjdU0xD2QAfOv?=
 =?us-ascii?Q?n9S8BR3WxAgH4ciP1N6/Rwi3cBzUtTXxry7FLcETS4Etr5NJHS1vSl1w7C5G?=
 =?us-ascii?Q?XwxQ5v88EfaEC8xjMCdr5lGBqwJao3yu47MaMvIaByDxi1FJbbHr8JYyUOEV?=
 =?us-ascii?Q?WCUS2zFy61IasDKWAalfS9JNcJC1GEvNySD3QEZDSdI4bg7QDQaXlJS+X8Dj?=
 =?us-ascii?Q?5N8F3PaxAZQym5ZeCLf2Txplf8Frlwa+L7A01xVsowipEJ47GubUcjxVzWcC?=
 =?us-ascii?Q?nt7VfsB38nMKy+BOioHX1K2ZKxY2rBTtQaw2y/r9qW2UN1MZfKo9P5vy/ic8?=
 =?us-ascii?Q?VL1AxI56WwEFtmdUTmQCa8ETQhhmDS8MwvjMLjyiBs45r73ukxvnLEZnpA/s?=
 =?us-ascii?Q?U0Bu86LmNdXoacffkCQ7KFFSrdCx5LUaWKwnFTjLLHM6wtwWhKzaIQaur0U1?=
 =?us-ascii?Q?Rbb/c/JDqeAuDui6icqgKUFv5mi9H3jkkYRXQMHzut9NfxvZ92sOqjU+fsf3?=
 =?us-ascii?Q?F4zDVXX51Jt9r4rRCRnu/EmmhxiC3Q=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Hzb1Qow3QTITyVwWW33bKGBwJ2OYYl409JbpQW2tkz1tI4q2S541RutMVYMX?=
 =?us-ascii?Q?cYphk5AKd6nsptwgVlFlXziGQebZ6P83l7NNyxyXxrdDAEd3c3Cya6J3q4vf?=
 =?us-ascii?Q?OSP9c8NSVAiqrw9BjmFG0tPUIme7WLILGwa09ea3w/sjkXe+H8TTNFRZcKIm?=
 =?us-ascii?Q?urEY5h2HbGpvjOV2m9jtSCwzjsXrgryFnd7M2efQxMdVi5z4LaNAGP/7gqmi?=
 =?us-ascii?Q?kdADQ847yI3J+TlJLj29zN8nIh0O3Vlaxr+P8+BBNqJFuDUSQNiHa29idyld?=
 =?us-ascii?Q?+uRpeDXo+6WlYoxh09yg54Bg/C2YJBu8/dbbKBvI/WJMlnnpnWlk7zjzUEcF?=
 =?us-ascii?Q?hLsas9nJgef8LW0oSM2PLH+bnuPY72R+sngsmj9V7QiI1xxDZx2hSIM7rQdi?=
 =?us-ascii?Q?ha7z+EOM6sG2hP6AJp/uaUZjnMmqTBwKx+ovdWWtHL2/J52uvV7fQ1b+Mp4/?=
 =?us-ascii?Q?v+1AifjOvGlQ5f+0X0HHfIJrz09sAi+JX3bW5PBYu71PKSR7+FCeXYFe4N1C?=
 =?us-ascii?Q?QDSPQfmqzxj7GU93WRZl3hXNuzSmF7sIGGMhwsIWiFvP9kiwVC/n9QK6Brdl?=
 =?us-ascii?Q?WoufbJ7upwi8EbvvNuTrilM1UAZnWY7hoQH+8ie/eAtUt6ghQPiqZYYc1Fs/?=
 =?us-ascii?Q?SakB84FNZLhuRatxlmngHBybDLuVwL0FwJf9NptHtyTVIhbJRzTw9wYrUhjI?=
 =?us-ascii?Q?NaVFC4aBj5o+W/puzJU6cKVnofile4XQVAFISO+9BVsXKwtUvi452OngLFK6?=
 =?us-ascii?Q?oeqVRKlQ+8uwgCCxwp4lnk/rk/GxbNgj80xzctWeJPJ1Gb+NTTBjkTppo6LI?=
 =?us-ascii?Q?dBBsd+M5TCC0uPkiwdULz3M2hfvneQXlaTfBIF4k8n6FOAqGwZqa2JTZc2Y9?=
 =?us-ascii?Q?3gPK6fkNHFC+7k/vGLb/XY6iRshwKVI5W8wD+is5nPRUOhl4l5xvfpDlL3Yc?=
 =?us-ascii?Q?k++sgNnClbZ1PGhJ5VuHAMtsWZ/jYbtczEmvkOXABRXfnEO/PdWfKFZM7HUi?=
 =?us-ascii?Q?DFJaEPYKlWo+EsdOA+T+c8jyxVbfYOPZETYs+kwW3qvKOF7v4fKtARqqiM4U?=
 =?us-ascii?Q?4aB6kDd+v3SMrzCSLhB/SFeMbLhdLzFycAEFuuwid/NoLcOdSj99xTwGy8zp?=
 =?us-ascii?Q?cTeAttaKfkuYnkbV2WtX7iWMpVAhYhH4bTITVp7KwVxwLuYDGGHUotbI+fUF?=
 =?us-ascii?Q?NJIRKcmD5NG+HkMkCE6WcRDF5Lrke3zGnSlmbylnlaejHMLEuj0F1/nfNnAa?=
 =?us-ascii?Q?/5UF85SBB3q3SsZEKLqx16sd3q+qDIjqGTRQwaysQagbEeTYhL3fRfXger3o?=
 =?us-ascii?Q?fCFF+q3ubLWqPFz0lFqzczqHgeAXZY8I9hFV1yR+M7dNIqc/Ye5G1BoKJBOM?=
 =?us-ascii?Q?/GszBrIUlt9OczbfcpIrLHJEprer?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e071df8-c79f-4e93-e2ae-08df4eed8e0d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR19MB997338.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:23:51.2809
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR19MB682776

On Fri, Nov 27, 2026 at 11:51:40AM +0100, Sebastian Reichel wrote:
> Fix the USBDP PHY ports description for the Indiedroid Nova, so that it
> follows the documented ABI. The current binding confuses endpoints with
> ports and makes no sense at all.
> 
> While at it drop the rockchip,dp-lane-mux property, which makes no sense
> for USB-C as the DP lanes are routed dynamically based on negotiation
> via the USB-PD protocol.
> 
> Cc: stable@vger.kernel.org
> Fixes: 7230cdc1fc3c ("arm64: dts: rockchip: Enable USB-C DP Alt for Indiedroid Nova")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> ---
>  .../boot/dts/rockchip/rk3588s-indiedroid-nova.dts  | 31 +++++++++++++++-------
>  1 file changed, 21 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dts b/arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dts
> index c775f82c0624..59b95461df57 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588s-indiedroid-nova.dts
> @@ -1059,31 +1059,42 @@ &usbdp_phy0 {
>  	mode-switch;
>  	sbu1-dc-gpios = <&gpio4 RK_PA0 GPIO_ACTIVE_HIGH>;
>  	sbu2-dc-gpios = <&gpio4 RK_PA1 GPIO_ACTIVE_HIGH>;
> -	rockchip,dp-lane-mux = <2 3>;
>  	status = "okay";
>  
> -	port {
> +	ports {
>  		#address-cells = <1>;
>  		#size-cells = <0>;
>  
> -		usbdp_phy0_ss_out: endpoint@0 {
> +		port@0 {
>  			reg = <0>;
> -			remote-endpoint = <&usbc0_ss>;
> +
> +			usbdp_phy0_ss_out: endpoint {
> +				remote-endpoint = <&usbc0_ss>;
> +			};
>  		};
>  
> -		usbdp_phy0_ss_in: endpoint@1 {
> +		port@1 {
>  			reg = <1>;
> -			remote-endpoint = <&usb_host0_xhci_ss>;
> +
> +			usbdp_phy0_ss_in: endpoint {
> +				remote-endpoint = <&usb_host0_xhci_ss>;
> +			};
>  		};
>  
> -		usbdp_phy0_dp_in: endpoint@2 {
> +		port@2 {
>  			reg = <2>;
> -			remote-endpoint = <&dp0_out_con>;
> +
> +			usbdp_phy0_dp_in: endpoint {
> +				remote-endpoint = <&dp0_out_con>;
> +			};
>  		};
>  
> -		usbdp_phy0_dp_out: endpoint@3 {
> +		port@3 {
>  			reg = <3>;
> -			remote-endpoint = <&usbc0_sbu>;
> +
> +			usbdp_phy0_dp_out: endpoint {
> +				remote-endpoint = <&usbc0_sbu>;
> +			};
>  		};
>  	};
>  };
> 
> -- 
> 2.53.0
> 

Tested-by: Chris Morgan <macromorgan@hotmail.com>

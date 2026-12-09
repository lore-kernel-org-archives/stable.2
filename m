Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844254;
	b=AcIZED1Xlc4zbPfb9IINe3SbzlSwv8TaO+ivY+ug7h/CFF6/poWascnT/s6BBk6Fm+d8
	 prM7YEIGyI8Ic5JRvtlDRoVyJpqm+25Hc9dcts33hdMRSWNeUNR88DsH/Ji+aZUKJ5PzR
	 h3h+U4sj6Mllr07DgICKOUtT9RikIox+akoiBRwcNnftVL/vAVrNd76ZbbphLNvnnyoNm
	 8fuaca/OIEtOYdj3jLcgyd5xG8hV9Wod0iSwG/7R5wBg9NZ6XTcXjR3/Cp3lN/5RKvvuO
	 Nr0p+O9kHx8BnBBu6JnAzClX3US6ryMCpyMtLzBP0J24A8qiASVHZvvSMj+JQ3celzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uywOs3nUdZ3TpCWbRc8P/rNF6/92qblvkaAudXCfZ1I=;
	b=lusf/IQOH8p5qiILsAPjtCfZAPXQ28NlyOq9gT5//9R6neaI/XmvFrP7FLdn+3SqMXAN
	 B3UX4pvNEPwu/ZJ1DufAN9hIA9dxKEVJ15PMmDUd98FKAc8NQLEl/mHnd9FmcdTiJoVbv
	 XgDrwmVA1O428W6vLcJxz/PaOCdtehOErHOLfIBgtNy+BWocCCtHPe+8ssbIQ4GNq2TOr
	 B5LfslatW5K1tKoNLKogQdc7KR097saoOPHqQr2C9siJWhl0wQaQf5xNcM8mafdF2h/IT
	 4VRwJyHsCmq72VAVJ4ACDqrUYg9Tu+Ln6Gkfj5Z9MIZQHSRfctexLK/EOcm9ogm1pzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAvy6zq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80820606A32D;
	Wed,  9 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAvy6zq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37191F0092B;
	Wed,  9 Dec 2026 19:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844254;
	bh=uywOs3nUdZ3TpCWbRc8P/rNF6/92qblvkaAudXCfZ1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AAvy6zq+Htlz9wvfIQ8wUjDaOVrR6rH0K3EZqe8qRyN9/H0qIjbuBRzlvWjkuoiV2
	 0jImJ6aNtim1alfKuqaZIw5WrdZEXLnDjE3zXxI7GdSPlhcLVHwxmOR/uanLWPHk6W
	 4fzPjK0IXhKZBi+S61KnsknwyltVk2WBm9ba/5UAxv5g/Q7QFXAeC23eMvrZ+MLInt
	 aykpDoX1HMKoROZFcx4NW2MsYoPLhD0eZE5tkJL6TNjifdZIx9USxcYyY28t8JCqo0
	 K4vwyQJa39W63PL2/y6OhQu7vzCTCTNpN0vyj1FvoaGEe+4//kvyeUr86KWBsyEtYf
	 +aKsAXGzP7wrw==
Date: Wed, 9 Dec 2026 13:24:11 -0600
From: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: sashiko-bot@kernel.org, stable@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: nxp/imx6: Fix imx6qdl pico dwarf and nymph
 includes
Message-ID: <20261209192411.GD3758839-robh@kernel.org>
References: <20261109161812.3629546-1-robh@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261109161812.3629546-1-robh@kernel.org>

On Mon, Nov 09, 2026 at 10:18:09AM -0600, Rob Herring (Arm) wrote:
> The imx6q/dl pico dwarf and nymph boards appear to have a copy-n-paste
> error including the imx6qdl-pico-pi.dtsi by mistake. The
> imx6qdl-pico-dwarf.dtsi and imx6qdl-pico-nymph.dtsi were otherwise unused.
> 
> Fixing the typos introduces some DT schema warnings, so fix them. The
> supplies for MPL3115 are a guess based on other dwarf variants.
> 
> Reported-by: sashiko-bot@kernel.org
> Link: https://lore.kernel.org/all/sashiko-outbox-199279@kernel.org
> Fixes: 98670a0bb0ef ("ARM: dts: imx6qdl: Add imx6qdl-pico support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts   | 2 +-
>  arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts   | 2 +-
>  arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts    | 2 +-
>  arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts    | 2 +-
>  arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi | 3 +++
>  arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi | 1 +
>  6 files changed, 8 insertions(+), 4 deletions(-)

Ping!

> 
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts
> index d85b15a8c127..dd8ce2df876c 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts
> @@ -9,7 +9,7 @@
>  /dts-v1/;
>  
>  #include "imx6dl.dtsi"
> -#include "imx6qdl-pico-pi.dtsi"
> +#include "imx6qdl-pico-dwarf.dtsi"
>  
>  / {
>  	model = "TechNexion PICO-IMX6 DualLite/Solo Board and Dwarf baseboard";
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts
> index 32ccfc5d41ce..4ce0d0d0756c 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts
> @@ -9,7 +9,7 @@
>  /dts-v1/;
>  
>  #include "imx6dl.dtsi"
> -#include "imx6qdl-pico-pi.dtsi"
> +#include "imx6qdl-pico-nymph.dtsi"
>  
>  / {
>  	model = "TechNexion PICO-IMX6 DualLite/Solo Board and Nymph baseboard";
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts b/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts
> index 479a63ed42af..5e1f8b79593d 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts
> @@ -9,7 +9,7 @@
>  /dts-v1/;
>  
>  #include "imx6q.dtsi"
> -#include "imx6qdl-pico-pi.dtsi"
> +#include "imx6qdl-pico-dwarf.dtsi"
>  
>  / {
>  	model = "TechNexion PICO-IMX6 Quad Board and Dwarf baseboard";
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts b/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts
> index e8ad4c12b263..d688b5bb6c6a 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts
> @@ -9,7 +9,7 @@
>  /dts-v1/;
>  
>  #include "imx6q.dtsi"
> -#include "imx6qdl-pico-pi.dtsi"
> +#include "imx6qdl-pico-nymph.dtsi"
>  
>  / {
>  	model = "TechNexion PICO-IMX6 Quad Board and Nymph baseboard";
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi
> index 3a968782e854..feaadacfe7ff 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi
> @@ -22,6 +22,8 @@ &i2c1 {
>  	mpl3115@60 {
>  		compatible = "fsl,mpl3115";
>  		reg = <0x60>;
> +		vdd-supply = <&reg_3p3v>;
> +		vddio-supply = <&reg_3p3v>;
>  	};
>  };
>  
> @@ -31,6 +33,7 @@ io-expander@25 {
>  		reg = <0x25>;
>  		gpio-controller;
>  		#gpio-cells = <2>;
> +		interrupt-controller;
>  		#interrupt-cells = <2>;
>  	};
>  
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi
> index 3d56a4216448..a13f4d49c05d 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi
> @@ -30,6 +30,7 @@ io-expander@25 {
>  		reg = <0x25>;
>  		gpio-controller;
>  		#gpio-cells = <2>;
> +		interrupt-controller;
>  		#interrupt-cells = <2>;
>  	};
>  };
> -- 
> 2.53.0
> 

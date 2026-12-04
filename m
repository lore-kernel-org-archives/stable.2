Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422820;
	b=A9AYXbaVoA3FaoYvdtuD/vlwSWUPwmUDTHeIh3FtSbED/dzrjOhALn9Smq+9JZVehKef
	 /ycCbAM1Aj/d58pJyHJkUEqtRH+B6N8Q+TeKdAKKmhpZgMg8waPtjAWOpWXVtZYqP//k2
	 2kDhhWEgPZSYbYqrkYINptYT+CDAKXH2VSxPtmxSrbGkvuO5W3gt2HKQxU8OPfnuXJk+r
	 VJknNSVL1jcZNl6LN+xj8Zz6F5YyQN8X+0KUWxc4wsq3EnWjaarzvlXIA3owo27lY2qf2
	 kRlboyWhm2F9+hILcS2jrU53XIMekE9KeKo7gDREyuOgZafX2YUjspe6D1SwMkuIF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E3allDKomp/6Kg9gbYUUut6yiTr7vYCS79sD1XTgJwM=;
	b=T5bN2Y8tsfsqB5QQpxPUuPRw0XpcX5Cmet8OKCs9adpzQgGFBh6HkcW44erFCavF21rq
	 kwQttG9q+RjJWZerV0uLhwGGsnnYqL6qO/B3YBjn8eE+bOza8pV/AhokDsZvTEWJr86Bv
	 R3juXJEfI6Y/mgeQDHqk09X4QSIn0IFpz0GO9UPfLYOOO7EDV2nQ52Vpib6iO7bA+r3Or
	 rKtpHvdhXxDmTpHGg9I/2ni3dOzeQjamgghHlu19ZwNaOIfe5W9BaTtCJCcdk14TOPpPn
	 V1Vu3KB3kEwBwp4KSFBHLtp7km5xgqG43tYnR6Rogyzcr6GRfUJXRA7OkD4bXKyA38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7y1EHiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B2D606A322;
	Fri,  4 Dec 2026 22:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7y1EHiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722091F0093B;
	Fri,  4 Dec 2026 22:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422820;
	bh=E3allDKomp/6Kg9gbYUUut6yiTr7vYCS79sD1XTgJwM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N7y1EHiGHhvcwG48+veAam2cziWurMR0b+VLmOGvF5NaSOVzogEGPEe6ryfFVn57R
	 QQpHVG+i15Qpqco2JrYGHOpuNBp3YVhF5nRBSL53iOzTeqCIhCVaFcMacI5FRkISdy
	 VE/isADAXzkCF+vLdW+qSRj22L2nlxz+mmUVCmF9uCNmkFftXm//7cq0yOpwpgvXTk
	 9D5SxgeVtuk0878/mdBV6d5g6doCp2t2soNDxiOxX5hCJ5kNauxBuYAJHBxCbgJZ/c
	 Ul+7huHt6gfsib2QZy7dAdjNK8BByMY7/oN+cRBswgfp4oGi5J50hE1beR0EUxzpeM
	 fhsCV/pkx+KHg==
Date: Fri, 4 Dec 2026 16:20:16 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: Re: [PATCH 0/4] arm64: dts: qcom: ipq9650: add and enable various
 devices
Message-ID: <axM8i9ZuPp2m0Bef@zenbook>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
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
In-Reply-To: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>

On Fri, Nov 20, 2026 at 02:29:05PM +0530, Kathiravan Thirumoorthy wrote:
> This series adds device tree support for various IPQ9650 peripherals
> and extends the RDP488 board support.
> 
> It adds QUPv3, download mode, QSPI NAND, BAM, CPU idle states, USB,
> DSU PMU, LLCC, SMMU, and eMMC ICE support. It also introduces a common
> RDP488 DT file shared by the eMMC and NAND variants and adds the RDP488
> NAND variant.
> 
> Additionally, fix the incorrect TCSR mutex address range.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

This would add a bunch of dt-validation warnings, please check.

Thanks,
Bjorn

> ---
> Kathiravan Thirumoorthy (4):
>       arm64: dts: qcom: ipq9650: fix the TCSR mutex address range
>       arm64: dts: qcom: ipq9650: add RDP488 common DT file
>       arm64: dts: qcom: ipq9650: add and enable various device nodes
>       arm64: dts: qcom: ipq9650: Add RDP488 NAND variant
> 
>  arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
>  .../arm64/boot/dts/qcom/ipq9650-rdp488-common.dtsi | 376 +++++++++++++++++++
>  arch/arm64/boot/dts/qcom/ipq9650-rdp488-nand.dts   |  17 +
>  arch/arm64/boot/dts/qcom/ipq9650-rdp488.dts        | 183 +--------
>  arch/arm64/boot/dts/qcom/ipq9650.dtsi              | 411 ++++++++++++++++++++-
>  5 files changed, 806 insertions(+), 183 deletions(-)
> ---
> base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
> change-id: 20261012-ipq9650_various_devices-fcd1e358cd1e
> prerequisite-change-id: 20260820-ctrl-6015e1503b24:v2
> prerequisite-patch-id: 648145477ef49e49ea4eac0423acb592882281ce
> 
> Best regards,
> --  
> Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> 

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267036;
	b=0TEbdp4FovcU4LEGUDCtMIDHiajV/0ZCdr2GwaRpcKCFay9wKawkheRoXVrs9GHnPd8+
	 9uHuatE/jbYAv2pCkHG2WrkY55DL9hhbAzwDfnjr5AzPaynWRTBb5hXcD1rRKGrEYJoK1
	 6yF7BV74Ky7k1pR+X5dt5XlkvsyrHs3kLtFaQNDChDkxB1zBlaKi6bkxsupVAiMaWuFig
	 m/rmizFGDF+mhmW4K2qZBX1j3d6l4gtC9jG3x+/wRFZ6uH3QtRlNKMEhwmpKGGEVatkh4
	 pBG1IalPGDrd2wCISWWqjhEyIBJsATzYs8RGVv8qx2wW90i/TWNRcRW+qxovjmGg31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NFemUUBmmJZRApHrfYH79e3Xlc33THTzR1m+F/X/+ig=;
	b=GitADz8cE4ZBfpwnguLwZ8geCtVt5S8HzopNBUbVHEKfpISRiGUJitHrt4dujICR5Syr
	 O6jWAVL1iYEhFCX6M0lHtR111RgZeJ+p5lDUwImCH5PyhDJYYThax20PlR1D0IgGYh6v3
	 BvBcIcxnwT8MFz+B3BfVDgE4K97s3wKu6CAxbFexx4GScQwkDa9B+/VxIdwjPv4+DtlHm
	 mOzsUdjX5XRSp2cM7wr1ZwMsTrTUouD6l29JmILsNAvB4yswEIxbrPpV6GRI5U1SH3lSY
	 SSGjelQdZ+eKvyIbzC7+wJYxLW9aZiD6McA8nvZB4ODOJDBPQoqhlpU0QQmRWFPN38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8FYguxq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75F6606A322;
	Thu,  3 Dec 2026 03:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8FYguxq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6E61F00893;
	Thu,  3 Dec 2026 03:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267036;
	bh=NFemUUBmmJZRApHrfYH79e3Xlc33THTzR1m+F/X/+ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b8FYguxqj/u3dsti4+ktO4tOQcuQXGO9o3kbcjipgPAlHLWwnXoPZUa3UkzMbSq1j
	 lMzZXFxQnAWIPu8i1fe6RzOhAQZP/XYEZV8jFD5Nh54viWqEieP2ToZ0ZUqkcJT/G5
	 kpBW5TeImwOJ99uf1zLsP+kjPrRCP6vGgV+LjWRWrP3ugibigXiZhFb5fLLynUCpd2
	 oQECuWYFkbSYNOzh5kEQxUSDTBupMzOv3gsKwYZP5R221X/sS4Y3cc7PoZ1395xPrM
	 OgL3A0aFOd5+oO4VIqrL45bFq+vx38oOLcIr3BufdMBIZeGFeTNQqhIf+JoMIAE/a2
	 W6EjORlksF3jg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luca Weiss <luca@lucaweiss.eu>,
	Eugene Krasnikov <k.eugene.e@gmail.com>,
	Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	Luca Weiss <luca.weiss@fairphone.com>
Subject: Re: (subset) [PATCH v4 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
Date: Wed,  2 Dec 2026 21:03:32 -0600
Message-ID: <179626702996.392760.5092896821805903711.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
References: <20261130-wcnss-series-v1-v4-0-83143e2bcd88@atlr-engineering.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 30 Nov 2026 14:56:08 +0100, Alexandre Rapaille wrote:
> On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
> mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
> on deployed Fairphone 2 gateways.
> 
> Tested on a Fairphone 2 with next-20261127: with this series 12/12
> forced WCNSS crashes recovered in 20-21 s (0-3% ping loss); without it
> 0/3 recovered ("irq: type mismatch, failed to map hwirq-177", then
> "error -ENXIO: IRQ tx not found"). With patches 2-3 but the DT left at
> IRQ_TYPE_EDGE_RISING, 9/19 crashes never recovered (wcn36xx: "No DXE
> interrupt pending"). Without the series the teardown waits out eight
> 10 s HAL timeouts (~82 s from the crash to the WCNSS stop); with patch
> 3, one (~10.6 s).
> dtbs_check over the 14 msm8974/apq8074 boards is unchanged by the
> series (no wcnss warnings either way).
> 
> [...]

Applied, thanks!

[1/3] ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt trigger type
      commit: b51e0deb99cdfd065b82366b0aa062bb0db3f20e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

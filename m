Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688417;
	b=hJBKktmz/pfzwGk34rsvSriFwclUrbl01HGwtzMlcreS39sN9aSC4+UsuU59unpo4ZXZ
	 wjtWT4/uUXuiFy6jpDGL6Q4rS4xIzljL3NwLxAGDOkszhl9sO78y7Wk/JrHN6jJA1r5nl
	 Q9r0Kxa0BLuXZkeuU11xlWuo3lAhUO3XF6ul7e4j02cH1EHiiSmI7/cmsULr3aIDzbylP
	 VvUiCe7Q1ZDeqCcTfX4Jd/TZVbPe+r0AdXb7h2WohzUq+qotbafk9QNoEWZNDgFg8kMWp
	 nsT2eZkh2hlxmX+GAR10QyI4G1aMtusijRMQBn35qR5YxVDVPE1b/yoBF6KYU6rxBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688417;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e0KgQaQqau9ssIa/cRG7m+We/9rIzz3R17kfNUKLh8w=;
	b=0UA1RzDLCIXIQXgcbRbcGyjo+TEWc3HsCgswEV6s6NUIcbcddHPbsS2gaelKfhN/WA00
	 fhGYl1thAsu3eDHvHSGWXVq+c4hT+DkrVcG76Bu3yCAsEKD+jt+D4+Z7IRN+/aT3lO3gj
	 8AEdSBSZn20bRY4B3zd8etbh/G0+ZHG94+oBjNa1xllZeSbAdhabkgvDjo3C0W1EPkcPT
	 +ZZzelYgFUaSPhELbIBSMJJQGEVRkb7scYUHtEnygH0WyQBzIeD/CCFrfyFYDbaBxOlk5
	 OvB1SqPXBLh0J9Zx8fKEDV5/9EN6BUct2acRy362fuZSFzvl1m/wLF+sQsR2/GpEY8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=FgrJ29DO;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C504A606A31D;
	Tue,  8 Dec 2026 00:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C504A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=FgrJ29DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=e0KgQaQqau9ssIa/cRG7m+We/9rIzz3R17kfNUKLh8w=; b=FgrJ29DONuEx1LA2MtMHNMiPRQ
	4aBwDXj3kG+w9w4c2y2p/6KcTEB7IgIgOhnhdNhTbY5MFJYSbdUjO08CXAFfPHp8/PRDhbngH6ze4
	1v1h87kmrjV5XzAnmlPl5sDhp5JdBPD3s8+Ji21uirLnMa0b6x+9K5M71H6kteeVZ/VhgkZN6jccE
	2UBqVFgSSgwc+HUQUTFI9JA2PmtULrr66WRIBMIr7CNFBUX5Or5WCioNhssP0FVvmwhTA3P0WA+OX
	MEXN42zJaRbv0nlihYrO/KFp2yFPfuJFxlwMdBfIHxvvmA9cA/22w9vv+nlueLebmAIXEM7HVSYzx
	fdOZiAhw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stefan Nagy <stefan.nagy@ixypsilon.net>,
	Dragan Simic <dsimic@manjaro.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/B/C
Date: Tue,  8 Dec 2026 00:41:27 +0100
Message-ID: <179668688572.2247511.531007898140373486.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-rp4-spi-10mhz-v1-1-1aaeeee61442@iav.lv>
References: <20261202-rp4-spi-10mhz-v1-1-1aaeeee61442@iav.lv>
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


On Wed, 02 Dec 2026 07:30:37 +0000, Igor Velkov wrote:
> On a ROCK Pi 4A (XTX XT25F32B flash) running v7.4-rc3, reads from the
> SPI NOR flash come back corrupted from 16.5 MHz up. With clk_spi1 at
> 198 MHz, three reads at each of 9.9, 12.4 and 14.1 MHz match a 4 MiB
> test image written at 9.9 MHz byte for byte; at 16.5 MHz every read
> differs from it in 90k to 450k bytes, and at 24.75 and 33 MHz the JEDEC
> ID reads as ff, so the flash is not probed. spi-rockchip caps the bus
> clock at 50 MHz and divides clk_spi1 by an even number, so the 108 MHz
> now in the device tree becomes 49.5 MHz. Raising the drive strength of
> the SPI pins to 12 mA, or setting rx-sample-delay-ns on the controller
> (5 to 45 ns), does not make 16.5 MHz reliable.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/B/C
      commit: 4293115a530807c207cc9a771b2d70e45b13a6bb

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

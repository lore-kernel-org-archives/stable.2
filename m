Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688471;
	b=djmOhydvJSXRyIXZOECBc4xLyBB3/D2B3dJSColUCBhALwduP6iQ6nPDmBaOXG9CEhVc
	 LS/0oUdwJ6VHUhSMzUi15glZqkrQ24/Qm1TSgeypRXu41pAPei7BmVc1QKGkNotOWIhZx
	 4bnE5Y2i4kZbXRRgQdvthYZt6GviGDaRnebDzxDmNsVN/3sRi5wF5JGYRrrKiCdq1OZez
	 kVkDjiRGRWKKmxr2+M6Pl4W2PPMSZ7mN4N2gnEDoOqppjhCtBAxwsttl62MzgFWEU7wGz
	 sZqY75Q80gj8Gu8Lli6w+f3vcrfAgwlPs1eXn8FLNWe3fY7ctgdf7N0MePmpwcy+gDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688471;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DkCTt9hro9T0hPk9/YzO28FiUid/igWKJaUGw2Pn8bY=;
	b=XIHcXNqghYVJfOiWHoOrLJStSpaqpx97zJpDzoLJg95qRXKP1ux3r9kltEPX2f3QQeJ2
	 UF/iWPd6gOP+4LBXR2B7JHgCwkl67sclnE4Gh2ulNHghB1mH+fN5RfBJulVZ3xpbRSH20
	 KROcw6tEzK3TlSoUntb46/ydRf1v0iIaaf18Js1O7irjJ0tjturSPy/8nM0v+8irqsx5x
	 jeLRWOuM2q1v27Fsl5VbiaFvPT8Q2ZV/5hFYbFVPic43q32tloLeHcNbt8Tac7RNFIDMm
	 qvaSgy95xgSn32bwmTshlxv7VQsSNL3Mw3wM7AQKW7vxc8JUsdaQWzYZjANl3rLnotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="wV72/2xh";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F59606A31D;
	Tue,  8 Dec 2026 00:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wV72/2xh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=DkCTt9hro9T0hPk9/YzO28FiUid/igWKJaUGw2Pn8bY=; b=wV72/2xhBV4mFCcqJp47nDYH/2
	XTOmRW1M8pxrwGet93yHCySGkuZwJF6pquZjdNpnQnIp4XIZ8uwL43I0ceZZOsBx5WTSYf86wkh5w
	Po/1tgmbjW0JL+8dDBhUchY6lOq0K4PWQKOX99P5YJ57c4xUMan5DP31JTZhRFl1U6I2VjR/P4GKh
	3xLoIlvthknetnDIyveR2z9uuYaHhlKz7tRJ7gGRWiHt2VyxAq20V4oMSlJC3LFFXLhHtOHRyWMyl
	GXBitgMZkMwQgm4Y7b44mZGrfXNO1ativ812ij6KgaY77AlIABKyHIXZVdcEcR4PYcVEmPBepFZzM
	xzgwCAZA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cunhao Lu <1579567540@qq.com>,
	Chris Morgan <macromorgan@hotmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 00/11] arm64: dts: rockchip: USB-C DP AltMode support
Date: Tue,  8 Dec 2026 00:41:32 +0100
Message-ID: <179668688592.2247511.12156764275960334665.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-rockchip-usb-c-dp-altmode-v2-0-77ee78869307@collabora.com>
References: <20261127-rockchip-usb-c-dp-altmode-v2-0-77ee78869307@collabora.com>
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


On Fri, 27 Nov 2026 11:51:37 +0100, Sebastian Reichel wrote:
> The current upstream situation for Rockchip USB-C is quite messy. Many
> boards got upstreamed using the vendor-style bindings, a missunderstood
> version of the upstream binding (before it landed upstream), or
> something weird in between. This fixes the worst offenders to properly
> describe their USB-C port incl. DP AltMode. Getting DP AltMode working
> requires three more patch series for the kernel, which do not affect the
> DT binding (so this series has no dependencies):
> 
> [...]

Applied, thanks!

[01/11] arm64: dts: rockchip: Fix USB-C DP AltMode vdo
        commit: bae5a2d5c6a546e02ff3612e8c7dad4ed3c3a4d0
[02/11] arm64: dts: rockchip: Fix USBDP ports for LubanCat 5IO board
        commit: 54aff360e86cb117704da60e17c3800f17f6c8fe
[03/11] arm64: dts: rockchip: Fix USBDP ports for Indiedroid Nova
        commit: 3c42d8c12b4fca492baaf1fc019180b1ebf75c71
[04/11] arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 EVB1
        commit: f7f92b0a724819721465f16c99ea6fc25af5d688
[05/11] arm64: dts: rockchip: Add USB-C DP AltMode for ROCK 5B family
        commit: 43abd94b4f4c9d39a39b8a95fe271ae1ad9a0109
[06/11] arm64: dts: rockchip: Add USB-C DP AltMode for ArmSom Sige5
        commit: d26874f2e73d8dcb2af02e849de0ff91e86fe7bc
[07/11] arm64: dts: rockchip: Add USB-C DP AltMode for Gameforce Ace
        commit: 1d59ddfec17add8530a265f13466bb6b33de488a
[08/11] arm64: dts: rockchip: Add USB-C DP AltMode for RG-Vita-Pro
        commit: b89c677289c92ce968cc3cf6920dcd003fa2bc1f
[09/11] arm64: dts: rockchip: Add USB-C DP AltMode for CM5-IO
        commit: f2332b2f6d62bd8dae7e5ff92b55a052670d8327
[10/11] arm64: dts: rockchip: Add USB-C DP AltMode for Firefly ITX 3588J
        commit: 62e8792017da7ce7457a07eef7551d4c4aebad5d
[11/11] arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 Jaguar
        commit: 1fe61c1fe3e2cbc365a87eeccb03dcbb9677bb09

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

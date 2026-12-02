Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251667;
	b=rhoXRTgIlL+IJLSVSSaSI5xP0m6ZhzKkoV8dx3fm6f4+8iHKtrII13FD4tevE0z0Jh4r
	 CIfWFJ30dneRn2el8hz8m9vEt4sIERBVdrvaoWT7C90hrKtBf7RIOJ7X77O+cYFu2c1to
	 +XhJALccavLm91LhpB6LlDO4iFv1p/QRyJ+9UoD6TNZYBYE7j/xYnu5QSX9fWI0Ulpx+7
	 RbCDN5nebId3sYO0c/WDswHQI0Paf515Ijwotz7M6b5tlPHI9TtDJE+rhzQDW7+0OIcDS
	 Jq8ctAntunonpbTVxdqK12MpMLn0LoaUVKpMkQ77omTMgeo6Cnb1rNZThkcsSl4/oGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tJLS5wOXb3JHPLC5HV058EnLei8CVVumvwd0ErP7aJY=;
	b=izRMUP8ZCmZU6dT/L2nEZ9kpn/uc2PaNerYDr2kwLw7EIWMYYSb685TZ2xarjbf6OAnX
	 TzZeOqrcCPY+n5K8sz7RJt8+iP7wH+U9erIoe+6iMMpfOU5v9zB1IWiiQBgBps/br3Dud
	 7vbU4mHPQ2kgXGHj19K8UnFuKve03+6mrornzzKC/0WOiJXfp2W3PhGRwjIo6kqklwlYV
	 hAyBEHtHDr57pT9uRFgl1CpchneeMMtnNW1ukRzVBSvdbWb1X8Zq52w/Ioi8//qKtd2cd
	 PzZOen/d6cTYiO4uhYbpKja/H0e06upET/kSRQCgfhPYZn3PxzM79QPQ9xp5WwW3QTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXBzri56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22802606A6A5;
	Wed,  2 Dec 2026 22:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXBzri56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69971F0093A;
	Wed,  2 Dec 2026 22:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251666;
	bh=tJLS5wOXb3JHPLC5HV058EnLei8CVVumvwd0ErP7aJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXBzri568ihJSnsDYWXYEWqu1/JtRsGwei0tybptAxe5cYIMPsWfTrzE3ShTs0wcl
	 7FrDIgkTkGd5TsqMAL8J6Vxjxotu0lz2v9EWyA24hTEMjVGxGqWokdOuJfWlFyOUpJ
	 7tQkeGLKZNMK6IR280+g6e0Ouf5FuGtBssee9FNeMhoPKAgMHCKUURoBkDaj17tow9
	 4ho7OlZqU3JPl58La5FIy02AlLiziKoYGgcUCzhCGSeK5wNuxleshYatlYlJmB0ajc
	 2RxIlK4Vjc0qb74kgDgGTQjo7+bGOzp6cx0UTpgOw9H5+TwdNEY9NEixJZQfRZGxRE
	 5moxe6zhCcRfA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
Date: Wed,  2 Dec 2026 16:47:22 -0600
Message-ID: <179625164005.296460.83212562277213489.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
References: <20261130113021.611298-1-wenst@chromium.org>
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


On Mon, 30 Nov 2026 19:30:20 +0800, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.
> 
> According to the Renesas uPD720201 User's Manual (Hardware, Rev. 2.00,
> sections 3.4.8, 3.7.2, and 5.2), the controller exposes 8 root hub
> ports with USB 3.0 SuperSpeed on ports 1-4 (USB3 Compatible Port
> Offset = 1, Count = 4) and USB 2.0 on ports 5-8 (USB2 Compatible Port
> Offset = 5, Count = 4), paired across connectors C1-C4 as (1, 5),
> (2, 6), (3, 7), and (4, 8).
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
      commit: eba979cb2d943ed1b4a3c60e6294ac6b563c7905

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605974;
	b=hp08KQEEjUQadadsuaK7SLvSolgZp7lDpRNPIQhXk57LCMxRE8D2hzLj4iI69Ddkr7+A
	 aXnJ/8Z5mrCl0AzXNffns7d4nj5z2Zkiz8eCKy0PFcok757OKCh1ddc5ImAkZwpwkccXD
	 hK9aqrlTACKWOxDUvJxVYTosV44AiKIOS0A/A6wlWejUsZDMf1nPrxfAZh4WA/UavwC/I
	 NfFIZ2y+3d0g/RRnmBnd0brDDq6+H4H3Q2cxfcSf/V8pE7XHaFnajWDGFgerjKztU6YSa
	 Ddmdctvj1eFg1OFRAw1axwGcSosHhUYn/+HzVKwO4j41U24Ng5jyUyd2ABxB6jTdjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
	b=rho0lGfofLAF15jlvKoRAZ0JwVrzCvPQoIa1Gl1fuXY+8RDW4Fx02LpPn9LGQmK4Izpq
	 sjFwDwm8k1b/HL6N3TXxJ/Vz2qbeqbw+JpOec/LAp4Aj3dKOlWIIHVyw92tpi6hmpEk6d
	 G21DaR4yC0BXo96mYQmagNkYAdg58w6Bp6fAlIHw5GelODBsfW7nbq/CpvXt37ps4NBji
	 dqg50606n9d0zaMHxF4p7xXGiWcsEARQoXQm8o0bZKYT1HGHm9EXBTCV2IqAWTjOpltYo
	 YhmL94BYM8b3nzACmQ7ItulFw2j3NAPXpSc5yeKJ16M9OD/Mw5RxjB0f4bub6koQ8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+jyCawh;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017B5606A333
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 01:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+jyCawh
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded697ba49so1081826a12.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 17:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605972; x=1797210772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=K+jyCawhei0eabNGXsssSRY2xXOpg7LrF/f3PSAp/AlMiNh4z5qNTPmpfTPiUSCxZA
         PAHODKKg1IzlreJhfHUVA44lqmFs3hpXR8wZ/t3VhT58YGyIXssYk079t2Lu9AyUeVCP
         +okJp3w289IQhI9OCVMidPy3N4aG6J24XgQM7XhUTsm/B/Re7xMo+ifiqZczFmiqANny
         ztgtO7dFwv1ma9GRipvdHU6AbYxbxQhUVmZFJUefvt879Wecm/WahtQXLDYIDNV22gnM
         iHsH7hsvFDvr+u+QAD2NUjZwZyWsjUPYKIOXoAQEACEXSE3mdmsd6H/ZnO+y5oeNSAkY
         Cp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605972; x=1797210772;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=QT1gM1eYM3slr2UHNN3InT0jVR9Mxsf0GmuvJPq3MHKXAhDTvXQwuHoXkPicmfMz4I
         wgfg8LB2zXmsWd9Egmw+GvqGFOirFcsifAY5XJnCOuKyuYoEcx1BYKzchy3H1+GJn3bs
         EpI2att3oQgcfvxsqek91y3mWvIwkuS+ZQPbT0BlyqYx6k26KFeyd9ZW0DaIj3CurhhD
         B9hGz7M3DDksbzMsWZsmpekP2W3Zksdv5YBiTtDmmoPh3peRHbh59mCtQdxz+mKQ9vXk
         gk+9VC+zIAHmzJS9n4A0Gq04/L7Kua9embV+pGFHxHbb4znBs5gBmmUw8IjHUjOnOVYh
         8h4w==
X-Forwarded-Encrypted: i=1; AL+hErEDhBMmX4A2GMq4FAFu6T/lVxcfo5UilO7mHoZgNhpTTZATtOI93RdGBgo3xJEEBZmeAGYN/2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSn3QNuPSQXHztK5CyX8qn+1vaZzRLlscSzqJkacPDqZIqZi2P
	+A9nr9vKkVQCpT01sKhlGbRIHUs1cDIEdbuObKpi2SHi71YhQttZnzkm
X-Gm-Gg: AZFdTZc30FSFlWYORWUWW+hXFOTicBSLLwOMBnnCaM+3/l+72cB2y/ZAPdY1Ufjx6R0
	njGDEKR769DrkkH3xP6xvFLyPiwFLiuC4Vqt0Nor36ypCddoS6u0cnzIrNsdCjcPzeUHu+/z/mV
	GKWcQaSeKUmSC7c/ijHLbEnCu0Ih0flW2K9H+4K2X+xSVEyyORBmSIeutEZ83VvQfbIgchcMJWu
	fmZ+cTrfj7FhWnn8AJAqOCNkdZiuyXi3vlChVjUlxkiHNZhGfDb7k5ixUwhn/aaSV1QZW/Wt2Jr
	j4Pm1ZtUnwXg9TGy7sHniRhmWTE83pC7pxM8sBXaJLrGE4ognboyFQhgzLK1LEFRx5e0X9Gqud1
	rMam8GIuDEwIGz3Nx2iBUCCIlsnJ/w3BvPloaSFGzkZ80dRDn118IVs52PRnuIAZJ9dHIHwaA2v
	mfwEhF84UOU7Y/0132bU10NoMPzQq0g5U6qFG9EfwPbnhxpeWaKYFURvvfFgUfvVuRA1F6Wj4Mw
	O8syqg/mTUHH9ZIzigk29m8MIl3tFKhBNvfyjxLtTZsDmBPPPfPr3s466ONr0GFFtCxm/hdANYQ
	aKMjTwCAJgBlgh7oDOdKuAEN0YcsSJlvg0b7BE/2Uz+oC7BS
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8318506a91.18.1796605972337;
        Sun, 06 Dec 2026 17:12:52 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm19715002a91.6.2026.12.06.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:51 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	Chen Wang <unicorn_wang@outlook.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
Date: Mon,  7 Dec 2026 09:12:38 +0800
Message-ID: <179660593394.190466.17872207779697424679.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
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

On Tue, 01 Dec 2026 05:21:35 +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> [...]

Applied to for-next, thanks!

[1/1] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
      https://github.com/sophgo/linux/commit/3280c59d9c37d27f7fe0b327f1d54c9b932dc0c3

Thanks,
Inochi


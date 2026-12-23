Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029380;
	b=aGAMfLydGM4niLfeSHy8weVaYw/9dTA/YmUpRjtFr5/ar8ECRQgQ5JTGu2sk3E7tVCvF
	 sPdCI+GtWb88SWlyHH5d5Y7UhiSW16QtOSFP08fJ8xr8HVCCR8W2qRQWXf2lVpaluo8nI
	 Bu20OlwJSReSkTDcmRKCFGcSoa500rmwS8Et2NKg/waZ7t1V23CwerjXB+9OVpyCw78J1
	 XN/OSCdgPlPd8E6mLfqRaepHLQicErP1KZel6S+Gm3K+lWJvDl9Tdwd7MJ2iX1e/etlB+
	 2HOaDrvmfHltkz6aNPbe4wh4614ohWAEBYegFsX+a1MbfYG6vPqVtTEkPIc6ckLsnJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029380;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4cT4IFzjlwa5wsGgjz1WiqPHMSwMoc/MwldF8TeeN4c=;
	b=hvVYyV4pn5Pj9jIvJm8AW7JKVcu6uxJtgnAf+mUssfPb/2mbolkKtMrUsTBsilAN13Sh
	 o7POEyxyhPYp/onpisrMoCG1GAeAu3sg63YssROo4qFz2vJCWRXFkxra9KRyQZT0vuML3
	 QGvQKNE6ISiethD4yoVu50LMpfW2tDIc7wLLnrVXpDCASK0yCBgEDdVzSJbkoIYgNVBaE
	 xWALehs0cMYpFJ2Gpgjw/ZrwSpwyHK6o5ZHlljJ1GQurOndOOiPDMM8d50N+abQoHEdrG
	 UQfzgR8lBqdnSY5d9UsUKlvDgf7ECLYtLnrmYqp2H/kjERB1/+VNzXyJ+rukG7BwosQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQAYhLkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C6C606A31A;
	Wed, 23 Dec 2026 12:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQAYhLkz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F77E1F000D9;
	Wed, 23 Dec 2026 12:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029380;
	bh=4cT4IFzjlwa5wsGgjz1WiqPHMSwMoc/MwldF8TeeN4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WQAYhLkzIteENVQDWOVPjXJUJaVK5d5QTlPqiRkc7jen5IcJI8cA8aNyg5oWG8ODv
	 Jo+fxOdUHupRyWjgMg9f4qJZfhITnE/ofzeZ0OSs28APLEp9dcjIaVk+dINnrqG7HF
	 0pCXuHtlicNK1mQetBNsTJI4swq4LmP1Eztp61rFBGl6/uyeu2e5/Vn2YLCIv7xC1W
	 fc7xtllifHXKuMc2+RaRssL5guPE/bl9wO8DQeZTfIjrF2C67loz7QrfsLpNPG3j9D
	 zT6rXB2jrFYueW8qYGSNdWfKDDoSoqHNrDYvMp6poz7ffd8n3oipFO0OuEAB3VVJ29
	 qPn+pmHg2O6hw==
Date: Wed, 23 Dec 2026 18:06:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Yufeng Gao <yufeng.gao@canonical.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon <daniel.machon@microchip.com>, 
	UNGLinuxDriver@microchip.com, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] phy: microchip: build both SerDes drivers when they
 share a config value
Message-ID: <ayu_uZaYCzemlR5z@debian>
References: <20261126140521.237240-1-yufeng.gao@canonical.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126140521.237240-1-yufeng.gao@canonical.com>

On Fri, Nov 27, 2026 at 12:05:21AM +1000, Yufeng Gao wrote:
> The Makefile adds the two drivers with ":=" instead of "+=":
> 
>   obj-$(CONFIG_PHY_SPARX5_SERDES) := sparx5_serdes.o
>   obj-$(CONFIG_PHY_LAN966X_SERDES) := lan966x_serdes.o
> 
> When PHY_SPARX5_SERDES and PHY_LAN966X_SERDES are both 'y' or 'm',
> both lines assign the same variable and the second replaces the first:
> 
>   obj-y := sparx5_serdes.o
>   obj-y := lan966x_serdes.o
> 
> In this case, sparx5_serdes is silently not built despite enabled. To
> fix this, use "+=" (for both drivers).
> 
> Fixes: 305524902a00 ("phy: Add lan966x ethernet serdes PHY driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yufeng Gao <yufeng.gao@canonical.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

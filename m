Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045375;
	b=pWuFN+VJQADY0spi5jIQjM47ftUBnBN6fG+4ytbDy5T8LGd8o5yM4IvKCNC2NAKNnA3P
	 WoZo8P/by7K1FM2hYTcHjmXbqLbILzTWHhg8XML0/Dc9gxybAp7RxwkEdIBjxH9yQyR8W
	 3VSdTgensBlU6o0D6yt8Um5XGELEGoVws7xJzDNuzUkvSgtxnOPo0cPhch5fY09xeG3vY
	 t6y/X9wW4PNLm+edmGy9HlaLDRjI64jvcMeyPFu2DjAjKO2SlOXXCPhxRfcj4h1gtrqlq
	 tJZmyHKtc/NUx6DxLl/d0OQHVDuo7YJh2poHz0kMkfTsjCOlLHTKzswEHN2lSb9kfcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045375;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=PNs78EDOeeu3czS/RSNtzm4G7cDP9dYF4v8tBYPC11o=;
	b=ZYoeL2YJE49J0nhcC8+ZRUfhbL619xOsPrRcRiZO54n/KB54RGrZX8MzV648ua9snG+M
	 VFSSTcWAbwWpZksd6KEisOD/OfYQ4+KOhVM1SE3C6iAaNkwF8zMC3UMJq0m/YPhrQHEls
	 qZcvysjdaDTheqaCTpUhrz7/68qw9kWuGCtcGN4zXZKJ3imXf8eDMn9ZQ3o/b3pqyEq1k
	 xvo92m1tGUQqsx1ykRkBiP97vr0dEaOQ+dZqPsCcPia4mHjfPfQLzmUKvRq6A3Y8/n26b
	 hHeULAomPM6D1Ono4xwRMy4jyI1mZndUN40SnGvuB/CIoHaOoM57IQzWOm2KDhmlGOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPiXnnVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B68606A31A;
	Wed, 23 Dec 2026 17:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPiXnnVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EAD1F000D9;
	Wed, 23 Dec 2026 17:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045374;
	bh=PNs78EDOeeu3czS/RSNtzm4G7cDP9dYF4v8tBYPC11o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mPiXnnVysrwHTf/o8pFB+XM8rc3oeHx4zFnwWi4+2qcT+ceME/wGKaHiAdZmJkba2
	 aNtoTgvGiNfYJ5s3FZfzv/VJgH3jO12SZjhFe6CtAgrOBMyOkpHvhL6wMXz1gpUBoD
	 slA5+B/J3N7t0y2Ljih1N9lid1qi8CSFyZhYTpOFs1i0W2Qinv/sIRi+iQAVTdA/R/
	 5tFyVt9QWchGuaI0nU44QD4o9QU6v+JP0rEeY4YwefIDAB4IOoaqju6zHgr+wATehB
	 2XuOI7tf//f3m32eaFqErhi4jQsMopxjX1YpeFu9A1Ps0q5aq+rR8jbcEjsZiMccjW
	 Rtt8XsDdTRSfg==
Date: Wed, 23 Dec 2026 22:32:47 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Val Packett <val@packett.cool>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: Don't disable the pipe clock on
 USB power on failure
Message-ID: <ayv-sbztQB0dxt6Z@debian>
References: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>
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
In-Reply-To: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 12:56:22PM +0200, Abel Vesa wrote:
> Since the pipe clock got moved to qmp_combo_com_init() and
> qmp_combo_com_exit(), qmp_combo_usb_power_on() no longer enables it, but
> its error path still disables it.
> 
> So when the PCS does not come up, the pipe clock gets disabled there and
> then once more by the following qmp_combo_com_exit(), either from the
> caller's error path in qmp_combo_usb_init() or qmp_combo_usb4_init(), or
> from the next forced qmp_combo_com_exit() on a mode or orientation
> switch, which triggers:
> 
>   gcc_usb3_sec_phy_pipe_clk already disabled
>   WARNING: drivers/clk/clk.c:1259 at clk_core_disable+0xa0/0xb0
>   ...
>   gcc_usb3_sec_phy_pipe_clk already unprepared
>   WARNING: drivers/clk/clk.c:1118 at clk_core_unprepare+0xe4/0x110
> 
> Leave the pipe clock to qmp_combo_com_exit().
> 
> Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
> Cc: stable@vger.kernel.org
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

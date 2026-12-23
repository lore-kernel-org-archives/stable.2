Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035076;
	b=N/KAD5GIkzHzlFKWlH8usFkyGN/ZK4DVy5pWs9HDfiC8db82mNx7MV6zX6XR4lTdO2WN
	 5oTxaSyOasxXayX/jjeT1NHGXpV6Hb2d59rMIL0vmG06vJEYHYBfPcUczy7m+7f8yD/P6
	 QQx6xvSznoIcqsHR4zE7kEChPl3NqRzs0KxGqTz/MQO99ptgPAxYF5ojObV5MRZmqHSF7
	 fTC+q5VyA2Dd9TezXlw0PfBOhDknnaGJfae7wN3PihPfRR9hDMDgd2n+8+lMP8BovCXzt
	 oa53wJA6/HFZYnH5kqOkF1h8WwSgDDQ3z5itqY7hr2FVo3d+TrIMJmPp8rfbTShRf9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AlpGi9OU5nMjIF7AsSF8Fv6qubPxVu/1MYtljJ6coOY=;
	b=Q79qikOhw/YKVRkdWKxoU3Iyn1Mzx7xwmRnDkw2jKNsZeXGo4q3k6WdhaD1v7cxWtosk
	 H3o2cYN8DQlY6KbtiHXpZ+fy1PNNG8wkneNmqJ+7np7Ld8nFZnwYRMK/kSTVwO7WHGq7h
	 ekAOL2hn7C9YaNXsYi9WPy8DE3KAOwaUpytZsZIPLrNw8HQKG3ubFFTx039eGbkrRfAhJ
	 WqTq4qIFlzdLg/e6OPjfQ7fU/lki0myJOLzAV50rVNpqeB06VoRdFohh3E/1gtsDYYEQM
	 Z3ipvn13PZcGfbGABXhYRvySioDN2e1TYeDQXDax5iB2gIrtClOOyRdV2s8eXPbNAqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+Ad3Yno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11E8606A31A;
	Wed, 23 Dec 2026 14:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+Ad3Yno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120AF1F000D9;
	Wed, 23 Dec 2026 14:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035076;
	bh=AlpGi9OU5nMjIF7AsSF8Fv6qubPxVu/1MYtljJ6coOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+Ad3YnoOwpv9hhzk9a0AGYLjfDkULWioht2DopbrTQXgOdJk61aUGNEJq7Oo/O6i
	 H9MNn2Hdat+tymvMUNDnS14mCwx5GC1Bceh0HVSHU3vAaTDLMVmaxDWzmhAOv7U1CR
	 JQB/3/j18Kj3aaEWjVzTblwifMjeoCR5YKvCLhsM7X/sS621OC6C+jEJSFm9BkI2Ol
	 rlnsYjTNUCVW+OOGaKxBe4J1P9Wp4jGg5nAOFi7ce4zkEsz0f7uGQT0lDn8X62cPWl
	 QZBO11d7ZUO6K50RW6jjWjMWAX+jxm7UPouXrWPkWSM/9llZa+cSOsKLKaME3oQCNP
	 +CkajeLmGZF7g==
Date: Wed, 23 Dec 2026 19:41:08 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, heiko@sntech.de, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Michael Riesch <michael.riesch@collabora.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Message-ID: <ayvWWuMMGWCVUG5W@debian>
References: <20261203032911.55819-1-hppiscas@163.com>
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
In-Reply-To: <20261203032911.55819-1-hppiscas@163.com>

On Thu, Dec 03, 2026 at 11:29:11AM +0800, Pengpeng Hou wrote:
> The DCPHY driver calls devm_regmap_init_mmio() but its Kconfig entry
> does not select the MMIO regmap backend. Select REGMAP_MMIO so that the
> backend is available whenever the driver is enabled.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

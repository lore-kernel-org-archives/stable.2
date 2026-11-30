Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031952;
	b=WOixrTJqU1rC3NL4MJoV6+qzSOMcVse1XUg3Dwy/uiE+80VAMZNtLjqrb5EfF2HfTKgp
	 D7PThdOqsANVZSGwrBs7fnKeSR2L1V6hSxHUGr9faX7EyzZHZmApZTc4VfvMcM8Y4Q1no
	 ye1Bt9+RBquhgMHyoTv6DnZcTlbSXp2eVKG95BNsWaKtdMdkJ3J/zfyOR2Xd9Di8wpuWJ
	 1JIYAQQCmCQvyepl1/OWtoM0myINl64oDQ3mqCb4hA3bv2+EzceYYd7r9+svLnToYkqrF
	 G8bSDEatmCLMk+luZq3pw6sVCDUpFNoZP62iuzSDE5UD3nJnY0EAAigGnWm20TkKoAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031952;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=VPF4M9snafjOhos9oWD5M7xGqxnUO/Qb2Mu8Rl0IGp1erLDUyap4gVHxJu688viuPTkb
	 YVtGtRVlOesE6oXyiFWfgKoDzH+hV4Yds6zGanBMBya0iP9Xhh3NRoPccnQxClwfw1Nca
	 zGwng7Y7IuiHJ9bnmuV2OqexxVvOdNx+u7LUgi3IemfkdzgZlAZu08r5aMfwwMjEa9rDP
	 Q9mbhgGq1iJGiFiJs8i/RkMAw8heu1UUWiDvQyJbwrN93WFk6lXXq0ruKS14Y2VYvebJO
	 boYKARlYCI2ZDK8k6AuSZi9+LimiIP01Ru0ljujEfdWF2We9oUwrOrpQkcOGQDEPapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 277B6606A32D;
	Mon, 30 Nov 2026 09:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id EB20D24568E;
	Mon, 30 Nov 2026 10:45:50 +0100 (CET)
Date: Mon, 30 Nov 2026 10:45:49 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Sam Protsenko <semen.protsenko@linaro.org>, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/exynos: Disable runtime PM on registration failure
Message-ID: <aw1FxPIs2NKk_4S0@8bytes.org>
References: <20261126045203.62181-1-zhiqizhangg@gmail.com>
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
In-Reply-To: <20261126045203.62181-1-zhiqizhangg@gmail.com>

Applied, thanks.

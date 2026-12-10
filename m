Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889600;
	b=GT+SUadT9PY3nesO0HQPaDOlUuz0m+aRqlr7Mht6iTOo3naiFQuKrmGJXkQ1o8703smU
	 bXJFpu1BOu5tqV3ch9T6xIhxOtlVJVV2Y988UPx1V9DzwIAQIwBnc+ASCZZFhdxoFLiNk
	 wW2MzauuxTjqc10oABZxp9BgtMd0xPapvW28ZWaBtAqTrEW77pTTzHAekbUZxsXdO8Oua
	 TJfr6SlGEdstGPlhPCsM9Nhuveo9MY/4HcbI6OYr2qC0bQU5zTVosaQ0RbIJ6U8wEpZF5
	 Kc/hHg48emS0CJpJTWm61F1yj2eugRZ+YMeJhUZshs0FTQg4GtZkwPUhKZaz/dLxlhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889600;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=mrGHqNGz4up0l8T5wPpTK+g9nzfqBIkAjdg0uOQ2G9Nrfnt0/OcpMu/Ho/p5zW7xIPzg
	 ZjgqxHt0dgkflvy4HklMuiqcg6ic5DKLClbL6J1d9x6rCGXWPWAvsFzEN1SyggftzBrk3
	 G6lsyuNmJ36n9HnGaDazWqDyVq9wAGzB7BRA14e69CGEKETT0/rKXq2KCNZApk3zHzkbM
	 g3Jia66CRuO5jCs0mPqFXNNW0PqQtCTlUVi2Mdo6x7SjmVLa6czyCfD6oE3T7WDLLxybk
	 G4q6mh+APusZ/lh/HaMW0j0UBswreo7qyrgXKCpCI+cshCE5S+ZopMOK0fMuzLoRKaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A653C606A31A;
	Thu, 10 Dec 2026 07:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A653C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id E598C2462D9;
	Thu, 10 Dec 2026 08:59:57 +0100 (CET)
Date: Thu, 10 Dec 2026 08:59:56 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Peter Chen <peter.chen@kernel.org>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Johan Hovold <johan@kernel.org>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Wesley Cheng <wesley.cheng@oss.qualcomm.com>, 
	Jack Pham <jack.pham@oss.qualcomm.com>, Udipto Goswami <udipto.goswami@oss.qualcomm.com>, 
	Pratham Pratap <pratham.pratap@oss.qualcomm.com>, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Peter Chen <peter.chen@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3] iommu: Hold group references across bus_iommu_probe()
Message-ID: <axpb8tcnw3jwWr8m@8bytes.org>
References: <20261130071606.290149-1-peter.chen@kernel.org>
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
In-Reply-To: <20261130071606.290149-1-peter.chen@kernel.org>

Applied, thanks.

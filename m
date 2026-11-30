Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033150;
	b=QTr9jT57RPatdC+5kSBZZY0ixBasHbpVa7YTN1klZ7JHvQMZ3VgdYLCbQRz9mQK2ako6
	 2I7R/vSozp7GI0gx4pgVFnVSK5hQBTbO6BSzNnbCqGhaZC5ppiUM/3+555PiKtg9wQ2iE
	 4IHmq/6bfCuVtIbSW+jaP/Dv3IipWIVfz64LOp14/irpGR1c6ePKVBt+6vbKUa67jHRgr
	 sM2vFQEhh8GN3xNeuDys/FBcS7XDzCEjbU/g1Fn+KwhULaxB8ftDZrQIl9etjQDoRSgEq
	 yb2W3sGitPlN6yYair7vb0+m0Yv4J+xsSpHCRSu34YqNlm7ig1qmnef37Ibk3Ka2ZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033150;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=etcWpWbbM+tKXY5kqetiS7HjMMU+ClSu2etyjWVWZKFQkCLXSDi2HUAcc9Y7h7v52c5o
	 rx/Pe/qmElgfH4zUn3NjRiBWLV1rKkL3JYfSju8TvaM9jvU7Ral7kytB8pmObSHlRkDcI
	 k3djBBkls3eLmCZjvyH24KoAG9ijueCIirThLy5jomVeseexNmOEX5ra2nqRJIj1xfCn8
	 xRem/9gaVEHZXk0T+2ViuwJes/yyZkufZpiqVjvhJnRpTHyTH2Cyv5NqFhgLVIWvq5e6U
	 cLJRXNxcbiz4rl/8fpOTzK9Wft5PtMxEecPinEjPcE6KiSc156kCSwTaZqlYJcw4YqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D52C606A320;
	Mon, 30 Nov 2026 10:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D52C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9212D2454FB;
	Mon, 30 Nov 2026 11:05:48 +0100 (CET)
Date: Mon, 30 Nov 2026 11:05:47 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>, 
	Jason Gunthorpe <jgg@nvidia.com>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	Honglei Huang <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] iommu/dma: restore flush queue use in
 dma_iova_destroy()
Message-ID: <aw1Kc5Rwm34-r4y0@8bytes.org>
References: <CGME20261127171534eucas1p1adc65490fcfb09b573d27aaa834f2912@eucas1p1.samsung.com>
 <20261127171529.2917893-1-m.szyprowski@samsung.com>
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
In-Reply-To: <20261127171529.2917893-1-m.szyprowski@samsung.com>

Applied, thanks.

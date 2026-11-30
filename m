Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031311;
	b=eTtAdDHvNh9Nck5MjUKYf01aEmB8ZvDloHfe3WOu4s/7zKpUPks5Gy+kzU3pqi9fxZH6
	 KGc22brdyCTJnulNRMdrV8r+vk8bwcqYGmQfmDrJgyUy2vfv2qqUyG4S0+KTy5pyWx3VU
	 ToYzq4NrRHgRU/uq44cu8HkIO7qm/pQE0GLIH4bF8l3IDbW8XeFACl+UdBRZMTMk3ZMd/
	 cb90JEJv91wSthq8AkiMxX9+6OCcvWgEHWXeqfruSwWvkfYeU8gPiBjcDA/OevvVvGUZ+
	 PJI7IMPhgMX7S6/odqsD8udwE7r2wRTqYoPglmC2LoGSnhBomGJFfP755twCzpLJCUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031311;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DzVHcBuqiswrVOxUsphkqzmEoDIxZbKa0qwaT3dsD6c=;
	b=w6kZ/XcRzoD/abnPo9im751JH2q0cx/F6NApFLfnDnT5h0Vciy989Id4vodn5jgXDUMB
	 2GUzfkDMRydDHkKBAEEKpzB8O7I6yalc72L4qbX69VzuNGQhApZwW3+39lWHIJAQEvGsl
	 RqO9TJlSEizkzwY6YtcVfn9ID6rtBYskz06oAppLRy64htIQNjb7OaFJcLl53g9YRXF1V
	 +DIdHB4zaVOq0qj8VZ6ljv6qOC8Sg3hydpObAfekzICw8gIilkxuYuQ7SqXgtdctHb2Os
	 AQc8cD8EeK/KMgsFCxPBDiiPMEA+vwcoZs4W2qMOY8UEOoBEXJMo/j8FxEAGDQ0DwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8748606A33C;
	Mon, 30 Nov 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8748606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 2D2A224282A;
	Mon, 30 Nov 2026 10:35:09 +0100 (CET)
Date: Mon, 30 Nov 2026 10:35:08 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Elkin Cruz <elkin@google.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/sysfs: Clear iommu->dev on error in
 iommu_device_sysfs_add()
Message-ID: <aw1DPLJK9ikLwXji@8bytes.org>
References: <20261125222455.1445007-1-elkin@google.com>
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
In-Reply-To: <20261125222455.1445007-1-elkin@google.com>

On Wed, Nov 25, 2026 at 10:24:55PM +0000, Elkin Cruz wrote:
>  drivers/iommu/iommu-sysfs.c | 4 ++++
>  1 file changed, 4 insertions(+)

Applied, thanks.

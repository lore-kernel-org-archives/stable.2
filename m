Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618210;
	b=wD0ZgbGlxHylHEfRxtNkLzG4SRgSuiD9nUscbOY+VDsyaPYf3DITXvd7GzYM9H+JjFMA
	 ovhoGjQQOIb52/CslActerBUWz8l5r6hjddftI42tcGJuq+j3M8YRREKCHXt8OGDO0omd
	 WhwhRBW8yOYC86jU9yNV0R+MEf3jbiAx97uUu5ScobBoxZqOf6UHFT3731IU7dC2uyBFs
	 +Z2Fszf2Rq52IoNHnppKg296GAIzZx8Kwh7soC/bZ4hEQaZFdZjAnhha4oCvj/hUX13S8
	 +FCcz4xNckfq6C1NSM6QOGEcJQnSnK+IFug3qImufklv9PI/G1y+lnk289ZVDdT/40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618210;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=8PyxsHwC8zBvSuPDHi6CrXiglRHxSrCGwznxGs6kyEY=;
	b=41/JQMvjzwLc7MwgP4VbLUlnMm4+hbh6JXmvPcAiYO4uMLUk0nsChom9soIYSS2ge3YL
	 FrqKGpxiaAF6BxlClWKvgWVbdx6u52NR9QN8j0QZKgqeZOoT5iKrG2ht42cqbaHoikKhg
	 lbHU+qBthy/L6wtNKKk5PN9TsdGpi2gizY/JWqoeArkgv/5qWNMoBXBfRic7IYIXi/0Fi
	 doND+H6a4IUtwVFgITytNRNGgCb/odJqOFO6o6ubcRuklHXWCo85d6RwOSZjwh8+Jmz2y
	 QFXMOKOndJgsj7NEVi2Pf21tvSkLUCp0IGQ7UubYB9XXAPqe8ENZTU08PNMaQxz3QpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.177.127.194
Received: from out-utut-a194.jellyfish.systems (out-utut-a194.jellyfish.systems [198.177.127.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE762606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE762606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjR93s3Yz8sWP;
	Wed, 30 Dec 2026 08:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618188;
	bh=8PyxsHwC8zBvSuPDHi6CrXiglRHxSrCGwznxGs6kyEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=j9I0YMjVAaPufW3Cldx8kMVKJUoKuP6kEl/YEuK4qvqfbMrvzYxiSM3HlGrgiBmD+
	 hVSKAjVULmjwnkR8m2LpazSZOABtkZV5Y6gvibBDR135pM0xjCBMQ5qVg/MnGiJH4u
	 xOQlfa4QbPUBBXr3X8rcnzBrQylajSXGEYFCz606CcclUF876Jgooo5Am+1zD4CUvD
	 8axw38WECtUFxaBqUFeC45d2l/OFWJ8VZON0seGt4qb18irhfxkpQ1cSQxtFC4SV6p
	 CHqmiwpz9FkoV/FuCpTmTBTXJ04yWxcIfAAVXMbkk2GWoGVKeDaXrKp1P/BHMZYzNX
	 4XrsoibQfik2Q==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Wed, 30 Dec 2026 16:09:28 +0800
Message-ID: <179861789055.49394.17397341154910956691@eltavine.com>
In-Reply-To: <20261213150706.13536-1-me@eltavine.com>
References: <20261213150706.13536-1-me@eltavine.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi Jason and Kevin,

Could you take a look at this vEVENTQ teardown change when you have
a moment? I'd appreciate your feedback on keeping the vIOMMU
reference until after the lock is released.

Thanks,
eltavine

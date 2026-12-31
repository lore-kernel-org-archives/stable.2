Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692315;
	b=T0NZWDocXNhZQuiKNErtg2FkfNi8+Lfc6riTkwDjvAAaCUgYzK4YIJHA3vIBmREJ8QLp
	 14xQZYtNRGXbin3VEKxLiBYzQ2XjSsUrNdrC+LiTbNV3EK7LXYRWwaAemhoX/k+s6v9tj
	 UOGdxBck6A6bZjEPbFb3p4CE/r36jpACp/lTdrompHl5yyHhdp/w87VOiMleqlvtcEmOH
	 2c+xowi/45Q6Vogxm2HUahtMFVWFx1+76SZpoFdBGVA04kJFs5lPvB6UqCN/WjtinSemc
	 uTJXwN7+plx7Xm755+56o7nKMsg1dyoMi8MBgEapLOmO1xCL3AtFiNTAccyFVCNkfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692315;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=KUXYH9l/Nq43/IPDDG0AuvvQp4WmJMfpHFvnV0qCSlk=;
	b=pUY2is3yw4mGjO1FoBbmLEfRs7e2OfmixsaAjc9FKgT62GVbkAxffgj12QBdkO9RxnuS
	 wQ0Gqv5jChqt483PfndCFph2KvJFpqXHsf2f4sY/agwJrkKfputdp+u4PY/7Kkljayx8x
	 QIi0tdfV+Jmv0bRM4wWb1BB98d7hTV+b7c7j7CIdjIkgdno9jq5zQRpfQo7G/t6iR3To6
	 gnDI92dYMPEHRMHGHPq3b9DgG4+7dDwZwdgTJJ4zTICeYTddbDnQ1IYm84VFHAlDDc9aS
	 /BZNDWYiVm5bmRmrA3c4+BZ4awdST32sccSmhcXMIGYPzv1BEaReJaElQGu6YnrRJXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.177.127.214
Received: from out-utut-a214.jellyfish.systems (out-utut-a214.jellyfish.systems [198.177.127.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96892606A686
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96892606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0DrH5FYjz2x9B;
	Thu, 31 Dec 2026 04:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798692293;
	bh=KUXYH9l/Nq43/IPDDG0AuvvQp4WmJMfpHFvnV0qCSlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cpBTfxjMllUxQdRxPh4QWkPCTQ+EIAvLbZNA9+IJQ8XjlfrtVUYMylDf3d1ewK5mb
	 lg+BM6Y+1DqU8Keyf7/72kzbF+Ee2VpmyEnrMm5aV/zld88FJU523dXNcKceKy0WJN
	 AqSdcZfd770gbgGtLmyBPuk9B3ZLYlcfGv+pZqtQlq9yV7UZj43Ypa5kL1TIvBG++H
	 ANlaBfpqkeP8ls/mEEsaeOF3pJthlVshhwfOuRnvHb7SZMrV0SLE0gOBqBfJpNjdo/
	 VrrDcsYEcuys0rPNwTJ2iEc7vsdIGTfdGXvljYyXNsKw+hifYklGzthsDFdsGl8anu
	 WbcYybyhoIFEw==
From: eltavine <me@eltavine.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Thu, 31 Dec 2026 12:44:43 +0800
Message-ID: <20261231044443.58409-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <azWQSNf4QgJvJU/J@nvidia.com>
References: <20261213150706.13536-1-me@eltavine.com> <azWQSNf4QgJvJU/J@nvidia.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: me@eltavine.com

Hi Nicolin,

On Wed, Dec 30, 2026 at 03:14:16PM -0800, Nicolin Chen wrote:
> I'd keep a shorter one since eventq isn't needed:

Agreed. I'll use the shorter form in both
iommufd_veventq_abort() and iommufd_veventq_destroy().

Thanks for the review! I'll carry your Reviewed-by tag in v2.

Thanks,
eltavine

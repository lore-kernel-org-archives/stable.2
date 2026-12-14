Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262329;
	b=d9Ou3ERMyRUpMoFm0d3Zwcy1jPqhIfCkBRnHUDUEzM/N9RdrFnyed8XyKcaPkwIxatge
	 u7eY/vLH5/xENiqxPt9yDGPV7bmXFdvvTuinPJVkUno8KLxbom3hjvC+ACgrWI95wyPLf
	 /3zLvIHybdSRsgY896pPiykL83Tn6xy06r9MIh34neFbK6w3mwqjZkun0M7ovmqObGp8X
	 KcvsqEXNqtBhW4XFCs0Dqt0pk5d0xCIuiM8WZBFR4p9QUWzrD1MB8Rt7Tb+ESz0RzZK+7
	 PYB/9L7N+gkX35Oe2C+U+wjn6YDzUwvDh2uslq/dwfvlebGL3WZ76RvLtphppWuq1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
	b=z8iDdsI125EDchuD98641OKL1I9orKcFGftEW8BvJyKEJdBgJyFGhvz3biRdMpworpT7
	 PWg+MIN8HNb2wrLOG+KPNaIawl7aEbfx0oB39u6nfVIAkjebhG9pgAIbRs4Er9JocNrK/
	 S3v7Zb4bf++P/IVGWfLapZRx45NyONTI315b4JsD7TG25vm5Un4xHEOfVK3Hhplez4nEH
	 e2nYk+bLg8y/PznNUZyz5h7yKvbN/yu0udh7BmCkkd28Ig8Hh4LLTdYy+9Nwu93v3HK6c
	 vYKMjg6/Ip6/d3pwozZ/xhDQcfJQiPFcIQlPIpKf1ehrO25/nAt7Utlhiy77evhAFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=be6+8BXx;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A33606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=be6+8BXx
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso86805e9.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262327; x=1797867127; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=be6+8BXxD+vlBMW9JddzvNwv8HeakNJHgElE3MYV21fGc/iwA3hw43PgiMf+IxI1BL
         K3KpFJeSsT0FS9HwntftOhnyrxek2xREPa7qRIEG59OXRyk/YCay0VKf0iB7TCw8agSQ
         vhykUz3uIUlvMFuPQm+O1i8aZjylf8D7yqT2pBaofxauVBmWk8sRG/CvBSFcDEbHatoo
         UOGWpBcWTtJZEZu2hJRuy7KGlBedGt/h9U95j0VVtGG2jakxpoJ68xrj3mkcWVaSUTce
         siifk7yug7eTrwhadGZI3jNy95Wx3ihYHya62kG0nfUqL9f7thV/u/sqgNq65DJP/UdJ
         C06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262327; x=1797867127;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=vHCQu0R6vtgJzBB4/EEdF6WMe6GDfiqN0Ng7uiZ9niZASbYCuETJQOFK6YbBVROj/z
         cUm+zoIbYMXFHgxXbingY93zSLjDRiUdn+cr+SMvkLnvkQDe3AAKbJkCU5fO9kDfEr8Y
         R5ouD5h4pMoTlkNRO9TrAE3j7WTIWuc0SEslk13tW6RAK2leKOknYvl7C+Sn6TMxlzNf
         ueRJKGfujRCNw2hAGRgEeLaJ1VLsxsZEMQd2nCdlXJZ2/X+RUY0f7jrLPCcoF6eDWVkW
         P0ohw2p00lDsyQ1xFh8jy667uQ1XdurEZPVq9QCF0ab2jxN1oIOTUsZ69PIvfAlMGa+h
         wO0g==
X-Forwarded-Encrypted: i=1; AL+hErH5PCj7hhFjS142h6N7YzloGrcS2pOWcZjMihJfDyk//7fHTdbxIscWOu31MeZxxnZj9kOTCGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sqTWKPLJLJlIgfWqs2jAIHncKfIR9hV5Q9nztVG/K0/vFjYmC
	ZU5b4+EA4rM+WA2w1KXtrNuiqZYljRkrNr6+LI3DH5Pze8KkYV+HFdNuuiHAdoIKwA==
X-Gm-Gg: AZFdTZeNGeqkdHPsnWoftVZZN3kgWZ9zPmCcUbBOVXSv4pUiju4bIjd71rCa2cmzBJz
	5NZsZbu4p0wNpnJPdQmIj00FJebEP8IrVKncMRs4nnoce3M/JlBqdO09N4YMhX+n90G7Aa7z+bF
	6nZN7NLruzRgaL+YiYQdsZPKVj83j/rgIe8XuLggehApl6roCszSs6sQd+E2CYVbJqTAtfo42nw
	ONsjNQBC44IXQiRr8og4QgEIHxgfhD0+5qJ6ys6XMvCJj8NPnZlZk4jRLqSMBj0b38XkFuJri1r
	/sP3krtqumrt7aFrBEuXnuSOCMOIRcJ9ueawVaEpJyB/Yz8F/rPJsbKUe+cCiKnG8yYYdkY2J05
	iSYrvbrTfGbXX/n7rYYztQFEZP0pN9Z6UOR8Py1PjN/fTzHXJdQeKVlCRgHOHi0677ve0nhy2+l
	EE1Vuvsi6IfKosL5Np+CzOEOflk6ilX9Zt+sPjx3PP5oMlyY5HK9UWWd84/+DoecMM0gOy6dZdZ
	Xq9Rn2MnxhFpTo/RhufgAuJpKIm1F0XBTAA7GVSgzY6/Sz350lL16ekytmNBcVB7PbliTbOTWvu
	jI5Rn7Fpu1D8kv6L3BNAJMF0wmdyRfz1l2tE6YH+3DGsigdMYq+Zt08o/YgP80fpQAZtOCQk/bs
	cKVFprkYmSZqIo67v
X-Received: by 2002:a05:600c:2301:b0:4bd:83a8:a028 with SMTP id 5b1f17b1804b1-4bd83a8aaa0mr358755e9.3.1797262326812;
        Mon, 14 Dec 2026 07:32:06 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm11007774f8f.27.2026.12.14.07.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:05 -0800 (PST)
Date: Mon, 14 Dec 2026 15:32:01 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Seongjun Hong <hsj0512@snu.ac.kr>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iommu/io-pgtable-arm: align next walk address to
 large page size
Message-ID: <ayAL8U98ZlW3hDkT@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>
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
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>

On Mon, Oct 26, 2026 at 01:36:43PM +0000, Seongjun Hong wrote:
> Align down walk_data->addr before the increment by page size to prevent
> the missing dirty pages on IOMMU_HWPT_GET_DIRTY_BITMAP ioctl.
> 
> As Commit e21952d72b47 ("iommufd/iova_bitmap: Ensure that iova_bitmap_set()
> handles the full IOVA") mentioned, the requested iova range can begin in
> the middle of the large page (e.g., 2MB page block). So incrementing walk
> address by large page size (e.g., 2M) could bypass next dirty'd small pages.
> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>

I believe the fix is correct, but I wonder if it is better to pass the
IOVA to the visit() function instead of computing it twice.

Otherwise:
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  drivers/iommu/io-pgtable-arm.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631a..01c3f9cd5d9c 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -821,7 +821,7 @@ static int io_pgtable_visit(struct arm_lpae_io_pgtable *data,
>  		return ret;
>  
>  	if (iopte_leaf(pte, lvl, iop->fmt)) {
> -		walk_data->addr += size;
> +		walk_data->addr = ALIGN_DOWN(walk_data->addr, size) + size;
>  		return 0;
>  	}
>  
> @@ -868,7 +868,9 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  		return 0;
>  
>  	if (iopte_writeable_dirty(*ptep)) {
> -		iommu_dirty_bitmap_record(dirty, walk_data->addr, size);
> +		u64 iova = ALIGN_DOWN(walk_data->addr, size);
> +
> +		iommu_dirty_bitmap_record(dirty, iova, size);
>  		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
>  			iopte_set_writeable_clean(ptep);
>  	}
> 
> -- 
> 2.43.0
> 

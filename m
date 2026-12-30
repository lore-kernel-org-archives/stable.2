Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618176;
	b=dh/R21zLyN/txcb56Rb8LFZIXV00p++/kPm+XP6aclRtQ7GxQIfKZFgTKJ8A7QLwuP+g
	 gt6mxwW1J79Y9SM+KwuaEj8Xd35FVN3G4MhM/Y42+nYzd7JtL69fNQ3nqR8lT6d+q4qMV
	 13BD7ir6eIc4ezqwkiHdlyXArMkcv49AzXxNEY/2WV/zQwNSgM5QrjpG7l07kxJVg+HPB
	 j7fYuoR70qstxsX1lUDpYSyxeM9IrUafFMVJnFYvt4UN23u5LyfnoSLwLqzelVT3hUTo+
	 gGHvnx+IkuSXirO2r9YAcwAjD56N8aIYdLR25AUm2VAjszdHUlc78ItI2ANFsWo5H0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618176;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=KY3pVBZH+RhnKbLSipX99WyXGWVEcghaleDRPavEyNg=;
	b=p1pi75SnTD/fXdoqlS1q3gyXo3oh7UUSa/cZfDa/yl0Qpv/6p82U3v+xbwQuUHyyxP4n
	 NJJJtbugYpGCHb5lbdlb9fSS9I2zxPyEF3ZwBiB5NV6cIs+ihU7lIKvyxJVnuzW+Z2j2g
	 IeYMWUtrsrBwU3lr96h4LTo5SBiCom6gHgNr6YQpOhO8kN+Fjp9Mkanc3+mYKbiTA3Pfl
	 EKsLVzddNrU5p2vPpKUuMRDgD4/gxkNLIrENanwyhD/G/Ay9ZnvROeOiTMEg853wn6cQb
	 17c4YQ08TpE/HWyF49vrZHXApTwY7zyV2OGBMinTw7QNknIV1JJu3SmTl2j/NBZZC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.131
Received: from out-2z4y-a131.jellyfish.systems (out-2z4y-a131.jellyfish.systems [198.54.127.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB510606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB510606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjQn0L23z2x9B;
	Wed, 30 Dec 2026 08:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618167;
	bh=KY3pVBZH+RhnKbLSipX99WyXGWVEcghaleDRPavEyNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X2R573UY3Gf3ixWk2sxW49VPSAKj0isl8sBZC/lYNdslGhUnbDhW5PkRlx/CgEiHV
	 4WB+ct/4beDm09zMbX9vpovlchTwBHpSYy3KTnw2MQnkrxn/hkWjv3CNBjowEmdw78
	 ZK9WrC5dXKdxXuOryQCfYd1PkmgcfPVG4NZF+zw0sZQHxVmpTvGrfCDZQo+03R7Zrq
	 1TCRQOZ9r8H8DvWAJYYiUsbD6sjQamfq28Fedcr99Y9sP6zcQ7SYbIrsRDYsR1KU44
	 rGfqYRf+6uLo0BlX2osP1QScRcy9EoH0Q5bPkJvdt0dC3KpCKCw1niv6IGPH4eL/t5
	 pZSp+qyhCllcQ==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Yi Liu <yi.l.liu@intel.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Validate per-area alignment in iopt_insert_area()
Date: Wed, 30 Dec 2026 16:08:27 +0800
Message-ID: <179861789050.49394.12561425512647990223@eltavine.com>
In-Reply-To: <20261213150656.13514-1-me@eltavine.com>
References: <20261213150656.13514-1-me@eltavine.com>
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

When you have a chance, could you review this alignment fix? I'd
appreciate your thoughts on checking each area individually when a
copy spans several areas.

Thanks,
eltavine

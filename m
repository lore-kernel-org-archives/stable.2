Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618227;
	b=I/UMDTS9GP+G6EFDxW8ko9TOvccTzyB0PS1Y1Vh9/CIRlBlrWCJ7Gc21RhSM+Hvp1T/0
	 RqS+y5WBgxJiLEcbqUtND8aXBjLNDKsDclXDYYzkgJqvIDkMayrCEbQhU3VCnFbV03qM+
	 qsfOazJl+dFs/Mh83FGyHTt3QdCvb+wH2Ed2sphUnSvShQmkn4Yj6a34+oI4byhkSnv/l
	 Hv/lFylMAJnzUPHJnN3spFEX10O+JSsDw73kZWgkC1XpKLpiKLasHe7xJ/ggsPQHhUYPZ
	 cBofhSTNWFjCYEjo+y87KrRiy2PNyq49hS7H9J4xmCo0/gY1fLnjX4iNXdweRWxxMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618227;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=gUlSwV82F6CMlVybJEZKInaOcCY4kIH86GUsrtqFYF8=;
	b=NI/HpbPvjJWkhDHQ0R91SF4+FCfDOu+jsH5FEgpk9qT0oynWLdp44stZoZ4xEdjt/Xr+
	 ELH/4rCxTNNx4n5vayhbLZwJhHxA8k49dw8kBd+zbDQ9ARui/u5pDeEql0OcDB9CxP/4z
	 oSM0dCI7EhUh3UCOdaJQQs5X3bmkrVxf9ljaNw5bOcDwytvGA/xPaJjl8u5RulM6iMAQJ
	 oVzmlnSvmn7yuqBtTQfTpS1tfJYeyKtNfBNYcqCi2mZ/oSG60+ZfmgAPXT+206JDkRCEH
	 1lc/wciUCEWaQfSaS71n+Uk1a/kLT+//TIqIRVkRaxQHqnWjXGbvJFgROr6exzujnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.14
Received: from out-93wp-a14.jellyfish.systems (out-93wp-a14.jellyfish.systems [104.207.68.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB065606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB065606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjRj3FHVz2x9C;
	Wed, 30 Dec 2026 08:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618214;
	bh=gUlSwV82F6CMlVybJEZKInaOcCY4kIH86GUsrtqFYF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WQMffj3SfD6MvTpWMB4uC7C3faD8f69yaWAS3Jj8pCebC4Aaaq/yePv1ofw4A5TiZ
	 gCexD69FD1qpQBNuIbLj4Yurzfy7n4rys7VX+Fq+0zi6MhL3uAGhS/9jw1AZbDAhn9
	 hCp6WtPKR+9J6zFFDMPtmx+GesFtncvBXnor/eXb9hul3k376zEmgW1ap2OOYmyel5
	 VXS+S5a1Imux5heoAOYlpFVL9YutuzXm7Q0SC1qVRsCZO8Pa10ZbhsKtZodeS03F8J
	 SQTLXbFcUqdYQhEDqtkPSElaYqYjxYOE0e7MZYg+pHlSFApHzUnA7gKIb5nJtTpzdw
	 3cw9BKEtWag1w==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Hold objects lock around iommufd_lock_obj() in unmap notify
Date: Wed, 30 Dec 2026 16:10:01 +0800
Message-ID: <179861789065.49394.1069518902594258177@eltavine.com>
In-Reply-To: <20261214031558.26563-1-me@eltavine.com>
References: <20261214031558.26563-1-me@eltavine.com>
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

When you have time, could you review this change to unmap
notifications? I'd particularly appreciate your thoughts on the
order of the access list and object table locks.

Thanks,
eltavine

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722807;
	b=v2sQhf4G65iZP529JbW6jWa5z16Eu/RB7ffbTFilMmLBsLEpXdrsQiOll/M0YUUExENG
	 Zjjk7qGo++CcHafgIrWuVvdI/paVHmTc438nw/+UB9DbYFGtQuAZ/QupDQK41nfJGZ5E+
	 ZJWS132dxeMfVcv05rY8A2EJiRTkiJ7Ozsvsbhe1K1sujhVQCPzYiap7Tuy6JYNAMWOIi
	 Lw6llPwbUdwsXFwtD6n8HraAq1AfjUiNbo6qzsgtbz2kGS/hgL5wKR/PI7PjHaxENGYWJ
	 oOzg49ZFcwKEhKJeGS0ezCCvoJjgZnZMw0HdT8rFWcNbHBcSDe3SmxT0EG1WVx2L2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722807;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6EyIoDgweGMXutXD7Kr+abU0JnvEC3nqUXO5LCA1nVA=;
	b=Rfdjv4ImcP+s3NeIs72qxmQvkfD7B7P07bh8d1wFY7O23O+o+qiCe0dEYEwPCI1nfMLd
	 yluQQcjrhXsxHkYNJ7zczxfWTm6yYZcr/WooWFYPnOXwC2xfZ4lQuadCiYC5rTzKD0RE6
	 56xgp6qKY5X0JMvTOM2qdU0fgKSvE/0ab1Uy+Xc5xEhIUHtGnNFk7JdtUPwDOxQXoTq/A
	 HrlzKPHIZcXfJ3s0Ix0DD5g3g1PR9fV8RFXqw1q+OLpzCD/l80OJHZxj05isOLIQ2ft/y
	 owWHuS2hWvpd1+aRuTgitZ6taA4+te1SwJcIY6bz6rjkor1IIoEKT4y9aMjvEJbVa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5AB606A31D;
	Tue,  8 Dec 2026 09:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5332E68D07; Tue,  8 Dec 2026 10:40:03 +0100 (CET)
Date: Tue, 8 Dec 2026 10:40:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 07/10] nvmet-passthru: Free request and run effects
 before completing
Message-ID: <20261208094002.GF2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-8-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-8-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

This is basically a duplicate of:

5e6831c147e6 ("nvmet: complete the passthru request after applying command effects")


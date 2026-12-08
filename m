Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722718;
	b=w/bEC90M4r4TfaG8fpv0vB7HAqSODDhE79vNJjUtdR1kOm2oB05mCtZA5LQCAweBZqUK
	 CaVLVDD7DMaiph4YtHiyjk5FiTW8UoYWIoiyHVwUI0VAZ2ELzYGc8/e443VT8JCnsF3y0
	 LLS2lSWOqOUJ2BeAOkTnQqWMcms8/s7pDNfCOybar+YEVXTbjMNx4zxdpOiKji6r8Q0PB
	 VTp12m55Md7H7f5SXwVn2M7LRROkGqZnPxu0Xgewz7wF4gCGqgH1VCpWYYec6GHSKlreX
	 J0xzgmaC8kSVwJzW9u392QFyNqtD71Z286v3uME4G7x8tXvQSqsB0taa6n1JF0Or9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722718;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=I6UU+KlmrOvbd0bwB9c7chVGgrQKr6cK46HinzkElKGqRTss5+NrJwWaKbrDpSAyQH3/
	 sKyp8oBu4NyAQtQ+fUIiOepxuJo0ruYntzcnLdEgfeAlAbZWqNhM8mO02nTmz8Aa5UIc3
	 ETgRhD7ouFxLat1HL7sUr+jbw2W50Yw3lTkcGJGT7zyOVNwI/V7ESs2go2xoC2TFNP703
	 sPDjtW1UMbObBvTdqlHK5G7AMdG+eUgDG5i7aQUhDcKmGoDHBhz4imhUv63o4PLEBGKvF
	 nkcgC/tBo1vupEkFLZwdnFo1+Y6rHeMosnBk03UNdNlJlRrltVVQe8LXdICf7wFUT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE65C606A31D;
	Tue,  8 Dec 2026 09:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE65C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8A8E768D07; Tue,  8 Dec 2026 10:38:34 +0100 (CET)
Date: Tue, 8 Dec 2026 10:38:34 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
	Nilay Shroff <nilay@linux.ibm.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 05/10] nvmet: Free namespace via kfree_rcu_mightsleep()
Message-ID: <20261208093834.GD2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-6-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-6-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


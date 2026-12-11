Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003066;
	b=FPTzr55vZp+V8YY/EnQ0OmYcjgP9W7agKOhxK7ffREhhSc9PLgITbM0FRPsPE4sq14PS
	 BGqRufCamuez0ucKU1M/ietWcF/ukdWj6Uv6klFra79db53IH8+tSXydOpdxJQ5b3z+mf
	 xEOoVQHcUS+gQT0yZaFhDz1/5olPMxiaq/3ylPhiayLwyPlexEktVj5/NkYdRHq+oFuLc
	 oO8vEOuHbh/7RtX+01tega355uM5r+JInFKOAE4zaVhrxuoLEmaftTXEsRnitfulflVV/
	 egQmz4+609aJboFTDKBUu+E4yj21spyapryahrF6Nf8MG/GYDAijliSpexDq9LxBl0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003066;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=25UE9l1meAp/8RnqI9CHxqp6V/zxgINzVu2ORqac60Y695pFj6tjZa9zhYSX+2UOztbD
	 KsxKXzxzBDV60VTsWcUItTZQdIVXvgpXq9SR9DFcBiCNVYiVhaoTDKhtnOLM/XJBU0c99
	 j+J95lpliGllznu5pvDmI8wOqXJ54Veeh7ByYM253hJfmQg63+093gorZQXYTCcCSkY4e
	 V426Qpw5CpDc+TEsMTSi8s5XZhRMi78dsx75Aifl7wZOepPMKNMugP6uioj60gx+PGIw/
	 aPvuzomU/fQEmqO8vZ6Xgn48r8NyLglEoT8iygF6XHI5a37Wr6HHf0tmWb+lWlmdosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D2606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1A74068C7B; Fri, 11 Dec 2026 16:30:53 +0100 (CET)
Date: Fri, 11 Dec 2026 16:30:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: "jingtao.liang" <jingtao.liang@easystack.cn>
Cc: linux-nvme@lists.infradead.org, sagi@grimberg.me, kch@nvidia.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvmet-rdma: avoid use-after-free in discovery address
 lookup
Message-ID: <20261211153053.GA23476@lst.de>
References: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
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
In-Reply-To: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400412;
	b=cWln7Nd6eIhg58Zmxx1UrgRrMQFJznLClkmrhXvsxWQhcjfIwxpEtl8wZkyHXsDat0mB
	 tXTk67WwSF305J71gQp4Zz0bGH6xKgyWL+ALTGr3v+RhnNfEQ7u4Y9g8INmKUoYvG88aQ
	 QTZRZpVtOarZfFsbqjNT7ljbXkhE+z2LrIlZuTQt7Y4s58S9EanS8Ri3bq0dvU0gFnImf
	 P2chhh0Bh7kJcqf7AxVvKC8/Oz4ylc+t78Pc2XeTFva+ZBgsGJ6c1kpnquPIfrtXfvbvj
	 etMfuaV5abYeCZeic3ECwOcUppm/ImwAzlNCIi4ZMZIrPvDPwgA4Vbp/I0o6L1Q+gNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400412;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=pfJN76mkwjuhhQbmr1auapwD6N9hFQ7qW/YCJawUdds/086Zj9iuRAKjS7my+REhRpIs
	 s8+NaSvSVBivbtJfaXvBoTe9C3TYoozITSeGNdmzExWtRoW9ydEZwT3MzMhMJZ9BUdfy9
	 wJYBdYuGg4jfq/s1/ZvncRh2ioZOq12YNtFIxf10pL/AIw3kVVEiQv5hA3ZFf1pFY0WR3
	 gCBAH27zn+d0YiC+uvQgvLjsKzlLO8ant+t9KcV13d922YtSlqnIN3+qmyK5v4Jtvysuu
	 tP1rbgzmQBGCs+kA5uRCE+qzw9UrMDMZchpgXfAToDtmcFznwHxuHXGCktxb3bTDsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5CD606A33A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5CD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0429B68D0D; Wed, 16 Dec 2026 06:53:28 +0100 (CET)
Date: Wed, 16 Dec 2026 06:53:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>, Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvmet-tcp: use an aligned buffer for the TLS record
 type
Message-ID: <20261216055327.GB19841@lst.de>
References: <20261215191826.110245-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261215191826.110245-1-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


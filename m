Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721338;
	b=zefslX1DthuhAbd2cTtWqGSAlgKWrp7IIs2BNTSmiEdce0SWVfHPWFffwBUUy5Q3hfab
	 ReeUGKEuJjg+lMJIkWkBNF+mAhbMyTGNck+oefebYcYS/bKR2ZE4NiP9PVzSshg4u0kbe
	 9VYkp3uD0LhdxP/qdRRRrRt7nOscWl7W+wm0O3zo8+wNqaHNtFNUjLjHDwq+AE5XElsVg
	 M9nA8z5zZ2wB0h6pii/ZgVzbFXcImJqc5yjnaNLR9Uxlrf8xjKAIZdo0O+bpT1qyVBce9
	 l+MQVrMKwI5o5g3tfmA+H8+Q07OQc2gNl/UsXActklWkyttRJ9Cmkcs26Dhu5JtwsQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721338;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=+6GHt8U+JLf4LZ1+mqdpawVF3hlUZXDpe6BrhqMJfZ8=;
	b=XDZDUUdJ9aTl6oYAxwV/jw4lSzTlmHvfKSpTNvT/bRH9LjF/291EuvkNig14/vVVICZn
	 yxLQnuCBM6Zafbp91dCOODIfduM2KtMBhfFQz6z8MBIiStK/YdxV/ZCpqqHV6TrC7Ny7F
	 yAwfiRy3P4sDpJB5yN8lTjnuaBchhlUfCtulKdrdR8tlRfm5mQkmpIcKKZsED1sDFoqMy
	 DURnE93QItzi2swhBgEiVhwahX4PutG9udy+ziJ0jXB0RN+qpM+hygZftNXBFzWUQFj96
	 FVTm9/mwgv677u8bAQceFXxDhyOFxkPGzEpkPbzr/NCHOUT2JR9PTbN1ttIQekFlvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9215E606A31D;
	Tue,  8 Dec 2026 09:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9215E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1530C68CFE; Tue,  8 Dec 2026 10:15:33 +0100 (CET)
Date: Tue, 8 Dec 2026 10:15:32 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
Message-ID: <20261208091532.GB1483@lst.de>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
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
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

>  
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> -#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
> +#define NVMET_TCP_MAXH2CDATA		SZ_4M

Maybe keep the "arbitrary limit" part?

Otherwise this looks good.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795893;
	b=lTZ/MYwv8hvmtMZLAP4wsuTLU2ar8WqDUR4GLlkc4/zgUvh5nmEIkjXwjGJzywQVAmLA
	 iUpXOnhVZCBnQP3A4E6imGodJzM3+l6CNB/41tVOYijfXSlfj5zR3dyCMrmysWO52jVN3
	 G3RGzPPW9nvDhskUfSCMg0fdXkebQbAtxJr5nVxaxV6AwQE3UAZtcxX9HPbnioDe4Qcxo
	 pzCBVW9vMWzial4Bii1E6FyeVKdLJ4kvAyans1XDT5O+uOI/IAjOLZF/rlop/CAEM0pQJ
	 zPcYuNVB5DC6acQcNh4WZzPLd6hEZw8PmOsQAh43mkiEpYPn/do7JyaY5lV4Iu/++3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795893;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CKx32CXwvUtaIYU29CbEGZLL/+57vTEvWKLkMj2+ReY=;
	b=QE59JSxFJ06YoPWrhgcxwJHMDly/eKaSm+S98fYfrnMqUgbHYXRq8yJMvJlQh2vW1p2z
	 Paf1lUuYI9erzx4+OcQkIEnmQu7NFVNKTNKD2gSF9+3ejLazzMq4xdrgStO248dlbRKc5
	 DpEK0OzqRmiRpqbKO36jJhqd65DU2R9ZYsFRgo4vJDpbaLP7qKhNpEeBWT8y//fusbivl
	 XE5Kg5VsQa42LDJpZGiwrk6/Spr3N8Va53zoCV7LzsLxAaOreEOTMOcyCxSBUDzYrcDju
	 KXWNi570acB6dFHTwNOgo56qb8qRFPrcy36nyWmBkvyHPa90q02tIjnDoWdJu4sF96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJBq9aDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3520D606A6AF;
	Wed,  9 Dec 2026 05:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJBq9aDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9B81F00A18;
	Wed,  9 Dec 2026 05:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796795892;
	bh=CKx32CXwvUtaIYU29CbEGZLL/+57vTEvWKLkMj2+ReY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SJBq9aDtFwgXa9qiuNkkxzDidP8jLda0cKYA42/kkQJGCcN/YH8lBdlg0iqzRij/y
	 pV+XOlAubo9F21GOPxwqeo2S+nSr4l2V6h/Sv6FtccocjD3qhpHw1TOu4yfoiMbF4x
	 hYj8rPculldKxNRgNv7Upxo8DpQRFiUWoHgAtjf42H/jghRZb0vBHTOu8k/Hv6iVFW
	 kTHmFYyYDDyKQRHRy47g4daJLoTdwc4Gq9vgDP7qdqoMsYQUol32pV/m7FQF4ZC8TJ
	 4OTRpK7GIbefCdW9ihtaLaQa4RiQ63c/BqZ8gkRPMnlmCk90OAzYGtiZKUbyXPSyOM
	 AQLljmEQ+WyUg==
Message-ID: <cd473f3b-ab09-4019-a396-cbf2a5ede8fb@kernel.org>
Date: Wed, 9 Dec 2026 14:58:09 +0900
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/10] nvmet-pci-epf: Fix deadlock and use-after-free on
 failed read commands
To: Lee Jones <lee@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Rick Wertenbroek <rick.wertenbroek@gmail.com>, linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-2-lee@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261207145416.3697979-2-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 23:53, Lee Jones wrote:
> nvmet_pci_epf_exec_iod_work() waits on iod->done whenever iod->data_len
> is non-zero and iod->dma_dir == DMA_TO_DEVICE.  However,
> nvmet_pci_epf_queue_response() completes and frees iod directly without
> signalling iod->done whenever iod->status is non-zero, leaving
> nvmet_pci_epf_exec_iod_work() blocked forever on a freed iod when a read
> command fails after nvmet_req_init().
> 
> Remove the iod->status check from nvmet_pci_epf_queue_response() (failed
> nvmet_req_init() calls already have iod->data_len == 0) and skip only
> the data transfer in nvmet_pci_epf_exec_iod_work() when iod->status is
> non-zero so execution falls through to nvmet_pci_epf_complete_iod().
> 
> Fixes: 746d0ac5a07d ("nvmet: pci-epf: Do not complete commands twice if nvmet_req_init() fails")
> Closes: https://sashiko.dev/#/bug/linux-4a7ecd8b-3e40-4577-8454-a188f26fef21
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Looks OK.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

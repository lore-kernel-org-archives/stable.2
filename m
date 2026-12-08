Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722770;
	b=xXrokounTkcHvANgLleKP0JUzxX+0ccEK+KYb32IRW3vLgZ6TzD4OWW2ywpsuvFuORve
	 c6bgXhU4OH6tgxsgKoXPSFnblIDEypbrMF+yQrCXGaNyu2XtuUs7BwHvQf0ASqxTDhHG2
	 cuAZ09jGzBzbtskepbAEtug6mm/rnzkPbnKuxA6ls6NcMAlyZtGxdZeciOhogRvus2NwV
	 uhr/VWtUN40l82RviBi/R3ShTYHnnyoaYTNwKOAbhZRDDmYq/za6qG9J9npEuMOFIUlAb
	 LjyQoulWUt1MAfEn+rtUkh2nb0fvKHDDf69IaIDKuOvrYT9d1wbCmXD978/C5yGtyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722770;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=V2wrvXyHKJIMRv1wxqVJNnUV55VlgytghchrV1hATG8=;
	b=Q9y6gttOx09gidIWsY+wC9uVvMoUDED+j4e15G+nCLZiIF9Ti3QxBHXXPmmWPsKKd1zh
	 6ic0gfKZdCWIuMAZ6z671jsAq/aVrnhRk76n3AbKQZ0deMXRqnF0d4+ZiagpmXkVrq6i9
	 B7Qbfyqoa7gwO3pPIjGGbxZTRsNGGU7yNflIYDT2a7wqVMT9wIXjuclyPVWUOlGXjpmnu
	 X9LfSwvWZ9FszQTIEHzP4FF600dqm+G+mG8C+p/GKtJpqSuT1neP3WKQiWaZuPFCyNiXV
	 wofRIGWb+gJO1Xpl+/EaLY0cYJctfgqGeUz39TJdTx6n7fwLJQjNhxUytmuN6u+hFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE2F606A31D;
	Tue,  8 Dec 2026 09:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3563868D07; Tue,  8 Dec 2026 10:39:26 +0100 (CET)
Date: Tue, 8 Dec 2026 10:39:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] nvmet-auth: Reject empty DH value when DH group
 is negotiated
Message-ID: <20261208093926.GE2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-7-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-7-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

This looks good, but unless I'm mistaken I've recently seen something
that looked very much like this submitted already?

On Mon, Dec 07, 2026 at 02:53:26PM +0000, Lee Jones wrote:
> nvmet_auth_reply() only computes the Diffie-Hellman session key when
> dhvlen is non-zero.  If a DH group was negotiated (ctrl->dh_tfm is set)
> and the host sends dhvlen == 0, the DH step is skipped and
> authentication proceeds with an empty session key, bypassing the DH key
> exchange.
> 
> Return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD when dhvlen is zero
> and ctrl->dh_tfm is non-NULL.
> 
> Fixes: 7a277c37d352 ("nvmet-auth: Diffie-Hellman key exchange support")
> Closes: https://sashiko.dev/#/bug/linux-7531dbf0-44f0-49fe-9d48-917996e69355
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/nvme/target/fabrics-cmd-auth.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
> index 34c2e14d0bd9..f2e479c23fdd 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -179,6 +179,8 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
>  		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
>  					    dhvlen) < 0)
>  			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
> +	} else if (ctrl->dh_tfm) {
> +		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
>  	}
>  
>  	response = kmalloc(data->hl, GFP_KERNEL);
> -- 
> 2.56.1.915.g69d5ec7298-goog
---end quoted text---

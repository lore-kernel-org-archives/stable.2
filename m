Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580743;
	b=GiSUzEd4a8f3ycTrxpSZNhkgH+EdWblnLGJrPKtjKVqyM2tiAM4xkmYPHl9Lnxn8/UpD
	 G8l9UKFFA3LfQE3t6jd/6Yo+o76mo+WSBWzICGlyvBSVF2FbolsP5YXkcT3h9MyhiCn2O
	 MZI6DqDBURS/3TuHd5DSGWp6F/lXnKM2nwRXbapsKti7Dse5eX/bXcnkBB9uRvweAhTvb
	 w7R31admS854KBVasuHODHfEvF//JAFMyEiPU/NwfT9/tqUpd9Zco1BSRVYsqWRv50pfz
	 iOV9xWZvWuwmrx2dbYZDpjvcBt3pZ8TdRy1cw+zl4Ya0LZflgzNh7nNUtrIsvfuhBxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580743;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=0wapQyHWuBh+oauzMZV9YJSdzMqSyFPXX238LJFog24=;
	b=vpb9fKRW67ORDzdiM9vPHLg7WcH18ML4Eiv6GZMCxZEvOUvq/KAbQkBwGFO+xDxQQfGZ
	 X6yPp5lStXv2S0c2EIZeVUD//LHieJv+no8fk2fAZtLI9IINJRrfJx9e7/DKfInxceDby
	 F+Z43TgbjLYXRRX32oBj6A++N2VNR+TIHUDRin3bOJxCmSTA9N79iJI7klhWgOV0x+4wW
	 nHSwjcaOHxfS195xPvEYmp3g7g3/9A3Q7ZwIA/VSVMhQM+zmd4GCM/c7Pih3KJTqUxAXj
	 r04gSLbohGBNsA9m2C97AO+fLLKzrKm8dFVtfy9rPIMQkOu+BpyMRuT1HQfnNXcRl7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45672606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45672606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 43CFC68D45; Fri, 18 Dec 2026 08:58:51 +0100 (CET)
Date: Fri, 18 Dec 2026 08:58:51 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] nvme-loop: set dma_alignment from the namespace backend
Message-ID: <20261218075851.GA12127@lst.de>
References: <20261217143505.401025-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261217143505.401025-1-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Multiple issues here.  One is that we should not add infrastructure to
the nvme host code that is not backed by the spec just for nvme-loop.
So if the backend has a higher DMA alignmen requirement than the dword
requirement in NVMe, we should just refused direct I/O in nvmet, either
entirely, or on a per-I/O basis if that helps.

> +/*
> + * Direct I/O hands the pages of a command to the file system, so the memory
> + * alignment it needs for direct I/O applies to them.  For a file system that
> + * doesn't report it, use the one of its block device, if it has one.
> + */
> +static unsigned int nvmet_file_dma_alignment(struct nvmet_ns *ns)
> +{
> +	struct block_device *sb_bdev = ns->file->f_mapping->host->i_sb->s_bdev;
> +	struct kstat st;
> +
> +	if (ns->buffered_io)
> +		return 0;
> +	if (!vfs_getattr(&ns->file->f_path, &st, STATX_DIOALIGN, 0) &&
> +	    (st.result_mask & STATX_DIOALIGN) && st.dio_mem_align)
> +		return min(st.dio_mem_align - 1, PAGE_SIZE - 1);
> +	if (sb_bdev)
> +		return bdev_dma_alignment(sb_bdev);
> +	return 0;

Also duplicates of this code need to stop.  Please add a dumb
generic STATX_DIOALIGN and wire it up to all the simple block based
file systems instead of poking into file system internals here.


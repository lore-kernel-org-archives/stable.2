Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583974;
	b=J01hEC75BBpYzNqds22fWXsBUFIKPDz0v+7mwzgX1dYfF/jF0zCLKLPPAcESE5MOeSBY
	 Ey9ZiZ71Wnfxl44r5mYpH7X/M5YcOSH4hi0aidKiNSyx0FN4dXMyBONHCrHVJZgSJEGg+
	 lpedrUsY0+VR9onSkK/WvhES1X3dThVA7Y5FgNJ5RLqNw5AtszDHOSNJgvXvgmbyXzURf
	 eOwnuRFR4s4W07xHEfnEZ/2WQu7sIhhaBx39L2egaz+gicnl1MbyrUI49U1N4bGZJOjbv
	 RqS3NSQxz3fsItaTz0QqBPop10ZZbIvqCFOhcmTYoHYJdk/kRnPw3vM1R/KqrtaO4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583974;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=bmdeBRIZlfP+G0BQkujoMEQudcD3d/u9FuzU0PbYctM=;
	b=XYsz2VjwV+vDnGKUARz/oiNlNMb0Ta82Xz9QbW+H5ckz+uTz6g53fsN5U8ExRZaT37T8
	 6Fome0XAPszVrFw6CHQeYVrhgwaXolsagIai++d3wNIj9iZ5ADhSlTYbj43hXRlLsNQUD
	 Gy9wq7YW4SQObC3aMCQ4zL5aajuCkAWUHNtTBjgmdix0Y7sV5LY6Aw8GvrtgQghVxy7HP
	 KV66oHHVMvKnxJYWtE+BXW4ECDWXa4Bo0VE9RdDbrgKqibQkdUuTLq3dMBCfHdAbhiCsR
	 e5BhJ/bLgkyjAl1zsJmOj0MKeTjNOwvmGujPNwE6pYum8XKTz+w2vvpXeTwIj9BoUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4950606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4950606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1FD9868D1C; Fri, 18 Dec 2026 09:52:49 +0100 (CET)
Date: Fri, 18 Dec 2026 09:52:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Al Viro <viro@zeniv.linux.org.uk>, linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvmet: fix the LBA data size of file namespaces on
 overlayfs
Message-ID: <20261218085248.GA12953@lst.de>
References: <20261216135451.226307-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261216135451.226307-1-zwwe1f@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

This isn't just overlayfs but proper usage of the file system APIs.  So
please update th commit log to a short and to the point one describing
that and mentioning overlayfs as an example.

i_size has the same issue, so please also refactor the code to do
a single vfs_getattr that is used to query the size, block size, and
later on also the dma alignment from your other patch.

Bonous points for a blktests test case that actually tests all this.

> +/*
> + * The LBA data size of the namespace: the block size of the file system the
> + * file is stored on, from 512 bytes up to 4k.
> + */
> +static unsigned int nvmet_file_blksize_shift(struct file *file)
> +{
> +	unsigned int blkbits = file_inode(file)->i_blkbits;
> +	struct kstat stat;
> +
> +	/*
> +	 * overlayfs does not set i_blkbits, but its ->getattr reports the
> +	 * st_blksize of the underlying file system, usually its block size.
> +	 */
> +	if (blkbits < SECTOR_SHIFT &&
> +	    !vfs_getattr(&file->f_path, &stat, STATX_BASIC_STATS,
> +			 AT_STATX_SYNC_AS_STAT) &&

Just use getattr always, no need to do the wrong way first and if that
fails do it the right way.


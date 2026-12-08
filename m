Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721918;
	b=vQDrkBwCRUOKqLeT2zQyIo/2JThXNJmPy5tSSJZ/Y/eR/hc5mxETlYv72bxltpTa7dZb
	 jTJjMr9ZOoeLQyCKaqz4X7cHpV9xygrxp587c2bf4IOrGq84swlODWvB4tVVcAnirbCaq
	 y6oKmdFXukiTHCbK1oEmQDfavT8/qOffDT8H3edGMPUxE+ybI74i8gxBAmGxb/436CepA
	 V1JZWlbmBXUkp+ShPrxMMC8962M5FfpCDSjflbM4iTkWg/kF6RpJBD98FtiZ0xbHw8fsa
	 CJbCCQ2CIxnBMnoz29UDYNVbvsMXj2xheHXv98xPNJ0PjsIatKtCRW7JPIEas5/hgZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721918;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=qO1O4iN8KYy+COAk/1NhBXSiW4LRsInoNBnbcNuKJgs=;
	b=VsZqKr2Eggsl7ZbLXfPL1qK61JQxn92t8I/MdBpeNuHWkf1mIm9q2zoBl8jtklGEO9pV
	 nnNa3KgNJrFr0N1o37zx4kYw68Jb56ZzE6vvqAwgpQzl28PYk3bEUA8MYv0AcWA7fksra
	 hMVdrqcuD+eGShfwzvnyWRjjDnPRqHFcIBCGhpHqRysl8ay6W3IDdsoYHSfT0GsxmI6n1
	 jPFJjyQjg+ZuPSIb3XSGY9tL/ktR8jUPAlKrjZR6676/AIJG/pn5DrR+vKq+em38ORFlp
	 BoHCTQQ0iK2qUPfBhzBA6d+5Z7alFdKPc/xqr3+mw+XPRexmgIxsIeXQ2PTZ2u3166g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6EF606A31D;
	Tue,  8 Dec 2026 09:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D302B68CFE; Tue,  8 Dec 2026 10:25:13 +0100 (CET)
Date: Tue, 8 Dec 2026 10:25:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: mostafa.amin@windriver.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Armen Baloyan <armenx.baloyan@intel.com>,
	Ming Lin <ming.l@ssi.samsung.com>,
	Jay Freyensee <james.p.freyensee@intel.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show()
 to avoid deadlock
Message-ID: <20261208092513.GA2267@lst.de>
References: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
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
In-Reply-To: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sun, Dec 06, 2026 at 10:08:17PM -0500, Mostafa Amin via B4 Relay wrote:
> From: Mostafa Amin <mostafa.amin@windriver.com>
> 
> syzbot reported a circular locking dependency involving nvmf_dev_mutex,
> sockfs inode_lock, generic netlink cb_lock, IMA iint->mutex, and
> seq_file->lock (&p->lock):

Yikes.   iint->mutex is such a pain.

> 
>   CPU0 (write /dev/nvme-fabrics)    CPU1 (read /dev/nvme-fabrics + IMA)
>   ------------------------------    -----------------------------------
>   nvmf_dev_write()                  seq_read_iter()
>     mutex_lock(&nvmf_dev_mutex)       mutex_lock(&p->lock)
>     nvmf_create_ctrl()                nvmf_dev_show()
>       nvme_tcp_create_ctrl()            mutex_lock(&nvmf_dev_mutex)
>         nvme_tcp_alloc_queue()
>           __fput_sync(sock->file)   /* coupled via IMA FILE_CHECK:
>             __sock_release()         *   sockfs inode_lock -> cb_lock
>               inode_lock(inode)      *   -> iint->mutex -> &p->lock
>                                      */
> 
> Because seq_open() shares a single lockdep class (&p->lock) across
> seq_file instances, acquiring nvmf_dev_mutex inside nvmf_dev_show()
> orders nvmf_dev_mutex below seq_file->lock and every lock that reads a
> seq_file (such as IMA measuring a sysfs or tracefs file during firmware
> loading), while nvmf_dev_write() holds nvmf_dev_mutex across
> nvmf_create_ctrl() (which creates and tears down transport sockets,
> sysfs attributes, and queues). Holding nvmf_dev_mutex in nvmf_dev_show()
> also stalls readers of /dev/nvme-fabrics behind unrelated slow or
> timing-out connect attempts.

Honestly, I think the proper fix here in IMA.  int->mutex shows up
everywhere, and they really need to stop forcing otherwise unrealistic
cycle breaking on everyone.


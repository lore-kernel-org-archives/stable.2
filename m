Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400755;
	b=uy/dPXbcKDjU/I7BgEufzhmrgeCxFLgAeMMjvSULPv5/zOySlRlTkxfbXcBjgkvun9Xb
	 GkmFMpwBq1aBiqGDL4LmsDy3o367XnxRbECA+0CythKARmzAGQAl5ijU8HppYS+IDdLUC
	 X1c+bwm4WHn21lvA+H5Bl9YKsJJU8rUVTiXPHQBTYQJjCcDvztkyEC8Q4g4VOrSOSmvdd
	 N08FrzNuhJCq+KQU2wJRgmn/Sow2+unxH7+h4oGgtp6W6bbHdLFdud+Fv1/bIoaXunWpm
	 QQedkYA/K/zMI01z5eRbDdvb+KD3GGSyfcsFna44gVgfluF8czvw08DWtKdGokwUZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400755;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=dNVUV/A49Io3rJbv1pxsxCW+OrYWpx4aOvd30GMM9ts=;
	b=0AT6IZi24Z+TLSxLhZ72a7PZpdOAnMEqJ15e3F9HAin/3fKN/2y1pOmaVoZlTm3W7RVc
	 5jSZ0NchgPtUY0lbJsA+ft4fOMGusBr2jslSDXieTybb/WHgztenPzigjEsnlhgmTS7Kn
	 7ujJbLR6ZHbo+VbdIbidoARnf9Ra9lHV6YCgiR79akRbWFA7vjNLbW0NUWh34NXe2pSyT
	 g3ZStHPHlWQXmlSwcOYzmID5h+HCPcOvg7DXmhlcoScDxbteZYmB7jlNlHc8SvloLT59K
	 nXG5wM1xwHHqkjKQYvbpwULQWmaHOfbzm/jA7mt3hOa5hjmXwQ/vJtFhISLeNn+o5hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D070C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D070C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 034BD68D0D; Wed, 16 Dec 2026 06:59:10 +0100 (CET)
Date: Wed, 16 Dec 2026 06:59:09 +0100
From: Christoph Hellwig <hch@lst.de>
To: bbusacker@micron.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Weidong Zhu <weizhu@fiu.edu>, Chao Shi <coshi036@gmail.com>,
	Sungwoo Kim <iam@sung-woo.kim>, Dave Tian <daveti@purdue.edu>,
	linux-nvme@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <20261216055909.GB19945@lst.de>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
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
In-Reply-To: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 04:19:34PM -0700, Brandon Busacker via B4 Relay wrote:
> From: Brandon Busacker <bbusacker@micron.com>
> 
> Commit 1161be71d1ec ("nvme: reject passthrough of driver-managed Set
> Features") rejects admin passthrough of Set Features for Host Behavior
> Support (FID 16h) unconditionally, before the CAP_SYS_ADMIN check, so
> even root now gets -EACCES.
> 
> That breaks existing userspace.

And that is intentional.  The Host Behavior Suppored bit is the guard in
the spec to not allow passthrough users to enable features that the
kernel driver does not support.  Allowing passthrough breaks the whole
promise of that handshake.

I have to admit I have no idea why the Telemetry supported used a Host
Behavior Supported bit, so please do some research why that was added in
the spec, and then add the required bits to the kernel and enable it
from the kernel.


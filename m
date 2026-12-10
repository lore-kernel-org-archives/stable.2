Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913868;
	b=2bMlmNgGbM+ZyKzXMXammwK1tfW/ri1bNslTP83TZj8ezIK9erph+EVnyNzrgVKAos+n
	 IhW4RUWLII5aFRIkm2ZDsVDlOAzT3CUnB/3WqYan+39HS8LBTuNDvUHtW+d8Fu7LM1d11
	 mWvP7Iu3QFIWNSrPyWpBBJFVnCR2REapNBm8FeLhTdfHi38khWspoj0HIT57ROoQ1aD5W
	 qZpirUeDPiM3N8yVKEfxIPBhvvOG5dSpGBQHWgXyVw2XMUYOXIESbTkR6FEgZjCwHRsLZ
	 SB0hZs08bJZuBFo3agtR5ler/xlHevf3KM66bvlB1Ov9agTZred8p0wKB+K46UM4//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913868;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=VXXFrDQUCUl59b5dHHKMP6jNbu/OSuOJ/EyrevuF/Nue31FZPLcLwpW+TxiQPkzdKsWE
	 gKniJEoIuxj1xiNT2J3ANxpjlVIzVY7Ug0m62ghwv+tLGXNlvgVetk+UqWw8TqF/KfJBW
	 8BBJ8bCFyc174XzocaoHCCfn1Tf+i63HG68BZuvcHrYYPmnjmFqjF5AZlaLNwD/ukMC7s
	 VwFH84FvimJogl3WXR460PjWUMTBBn8Nk7ellUqR3wFJ2en/BKe9ycCAGkzea1AdfqPiv
	 Z25qVcQAltKGV6Q2rFUS1IKC7Xy4A8j53aBTf+/HEve6QJT6bPgxQdt/KyDQY/rKcBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC24606A31A;
	Thu, 10 Dec 2026 14:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 22C3868D0D; Thu, 10 Dec 2026 15:44:25 +0100 (CET)
Date: Thu, 10 Dec 2026 15:44:24 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <20261210144424.GC5839@lst.de>
References: <20261210113055.2110235-1-lee@kernel.org>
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
In-Reply-To: <20261210113055.2110235-1-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651506;
	b=tY94c/ymtIPPP1fIPwpuw8RBvsNADP+bFFXEtA8zvWV8OpV5Ae36sk0N6a5O5d7kacMB
	 mpmRxLgFLJLZcItbr+1z/zsYffq6rIB/xmT0/jSEODG2oj4KbgaK8IOQtrmViAOJlvLG6
	 tugqy6YInWLwLlWz/FqhGnMX/7CSZGMzb6KLTgL3YcQeVr1enf1agdUUKbn5aVfAEKTbe
	 Vd8/ovLyuwlCNSJgW3NzKnJcAObWF/W6iVkbZbYumYvixcM3cCY3bu3DfoMRWcpFncei6
	 +b0R2v2OrV1ObzG2wjpUE1r+0Cu6SLromr6LK2kXkrVnnnYStUsBe/wvMmXH+mVsDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Tg1zCgLVLFqJyb5zhWF9g+ohTsib2Fyk8UhijiuYcBI=;
	b=tTqqZa7Gmqvb/g4qBWRjuCSpoX1HGuVl0vIIeqOcAdm/fswK61ALd3P2ThQx4+WzAczc
	 lTQy2TLF/3BCPx13ZDXIsf+zj1iZboB0i43ugvdUoP3lQI8b4qWqdES/vLrrRA7KNwF4i
	 lhoj7RBImNwsiWFreppMvz/LriiLx0v+fylvMUJi+kb3LO0UhaQ8pas0YEuMEaPRpmBjH
	 xFad29lRKk5TfygYWHO47k1DA9NJ6qj1MBnazoznFmbRG7EDMby3Yawy4YsrNv2kn6nNo
	 z6rN7h9NqlabHpyF4wz9dRx553n11Vb2M7+qCIoU5BUmncMKe9OnKDPF0mWelNAl3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHHRQrWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE23606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHHRQrWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C481F00934;
	Wed, 30 Dec 2026 17:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651506;
	bh=Tg1zCgLVLFqJyb5zhWF9g+ohTsib2Fyk8UhijiuYcBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZHHRQrWG1USccmFAGcoaJtJ11jGGFHwkchT1+7tE/OF/QRHS+GP1zFGILs3IR9xDR
	 1bRnShv4ZorIqPI8JsZny/oV2yezVegnuJxKitgwX6+jRMY6UVVgsebHh5BBlLQ+Id
	 6br+bHXJtTaZyYK09kBbca5nvfTZtYp1K+bjh8t31/ClwKRemrNXMer27P2c3VE31l
	 /VzKJ757GohTt0rjMZP0nFeOKS1KQlIUL+LREDQQbVFAntGSV4c1bop2gasoVLbM6U
	 d2HrVUZnJNci272PbuXhZpa93r5/C4ep280cwlAvFmGPl1Lsn4GzqmTcqG32OD9lOf
	 km9EnfNu30OrA==
Date: Wed, 30 Dec 2026 10:25:04 -0700
From: Keith Busch <kbusch@kernel.org>
To: Brian Witte <brianwitte@mailfence.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston
 NV3 (2646:5025)
Message-ID: <azU-cEW-5RJ8btLm@kbusch-mbp>
References: <20261230033352.10149-1-brianwitte@mailfence.com>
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
In-Reply-To: <20261230033352.10149-1-brianwitte@mailfence.com>

On Wed, Dec 30, 2026 at 04:34:05AM +0100, Brian Witte wrote:
> A Kingston NV3 with PCI ID 2646:5025 (KINGSTON SNV3S2000G, TC2201
> controller, firmware P3BR0A27) logged 580 page-aligned AMD-Vi
> IO_PAGE_FAULT events (flags=0x0000) across 16 of 24 boots on v7.4
> (68.4 hours), and none on v7.3 (4 boots) or v7.2 (31 boots). On a
> faulting boot, the fault address matched the exclusive end of a 4 KiB
> small NVMe descriptor pool page.
> 
> With nvme.quirks=2646:5025:dmapool_align_512 on the same v7.4 kernel,
> 4 boots totaling 9.8 hours (including a kernel build on the root
> filesystem) logged zero faults.
> 
> Add NVME_QUIRK_DMAPOOL_ALIGN_512 for 2646:5025 alongside the existing
> 2646:5028 Kingston NV3 entry.

Duplicate of this posting:

https://lore.kernel.org/linux-nvme/20261228161632.188571-4-ptr1337@cachyos.org/

But is there any chance anyone is reporting this protocol breakage to
the vendor? I think they really ought to know their devices are not
compliant as this is not just Linux problem at that point.

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506766;
	b=rIoFrqGoJcTAfbj456XVIYRGJwkM2NX8oLtJ3GBbOc6Mkr6PmqEFLA2xE8VTTyz7Rc3m
	 2lsSiq0P6toMYs/RFQSD591jAa/+HiS0jyqPwgc0DyWYvJT0mWsHcEcXQ55xCKjJtjwze
	 QRe5g6yllVk5EkBiU7tMSu+UGo82aflu20eYbD6EAq+DDtwAwaJa7pHW+jT4dOJsAB8fP
	 bKv3jtE70/nYsTPg/Hu4FpjPLtQlnsbuPh47M8akw65rdtf8SOeD3l7F4fSe6UllC0hRF
	 4i6ImqQy2pJJQyZZvzc2nmJydLSHiEijDE3q8CqmpDuDtSbiPWpmYACsw8XD5Xz6FVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506766;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=nFnY6GaerFqkauSoLia1s6Buar34DFSR7Dn4SUDinAE=;
	b=pBmlSd8qTnDS2Ebg3tNxmeU1WfRd7IpPdxV8HHfbKDgm1wQhYXaiVUoPpnV1/bgoXhVZ
	 Uw0SRF9QuxQOVTBkx3OPpxX4DAvakD4d1PHReNPQwaBIJe7B+Garubr6eWSklbBt8bvHU
	 Vky0bh+tnUtvn5ZNfyladjOPCyuwjRyGR84HZn0N+kXGC2qBbEkIkowspoYKhsauX6H4o
	 04ntt71W+GPcenFl7FL0xPPzyHCAAaaHamDkgAhaVTy6lcvRmlKXkdyJT3tLuRBrDiMrE
	 p5e9qo73QsArCRxNJZrRbauFDkFdogfAWj20fI7t5CVl3I7m9DeZG+aZ2mkfgu+zGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="L/HJ4elw";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F360E606A32E;
	Thu, 17 Dec 2026 11:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F360E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L/HJ4elw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 08B4FC072A0;
	Thu, 17 Dec 2026 11:26:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E298604ED;
	Thu, 17 Dec 2026 11:26:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9916B103C1F9F;
	Thu, 17 Dec 2026 12:25:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506759; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nFnY6GaerFqkauSoLia1s6Buar34DFSR7Dn4SUDinAE=;
	b=L/HJ4elwO64XPeZ+JSTp4Y0mIvJoLK9cYZ+4CEIQYoYNoPrZ0R4BEjOtpCQ4FWbptS/2Uf
	rDcrrQjuzk7wfVsosYpgKXQdBmpi0NU6FXRXGFpphVwVkDUs61YmRYsjCBUqNFMEop5HFy
	YsSMA4RsIJlZCHSTfeEzjaI4zpzmub/rHlxH+Ns3pRhOO5sNBVXNZQ3dh+zTPvOeNK0ZIl
	qC48EeyGz6JS/f0JO/S7VTUYq7v7VqfqBgUkn6wGH9K4UPkXiNv9wcEEUCKnMe7zDQog2b
	lgwc2Ch+kzy1OIHECrfjB5eDpIFuWGbF3d3XMsr49K4G7wMhmsuC2qftXrrCYA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>
In-Reply-To: <20261215052602.37189-1-26031212453@stu.xidian.edu.cn>
References: <20261215052602.37189-1-26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] mtd: rawnand: cafe: drop redundant DMA buffer free
Message-Id: <179750675651.120437.12675041484191461040.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:56 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 15 Dec 2026 13:26:01 +0800, Xincheng Wang wrote:
> nand_cleanup() calls nand_detach(), which invokes the controller's
> cafe_nand_detach_chip() callback. That callback already frees the
> coherent DMA buffer. Freeing it again in cafe_nand_remove() led to
> the following report during driver teardown:
> 
>   page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
>   kernel BUG at include/linux/mm.h:1846!
>   Call Trace:
>    ___free_pages+0xfc/0x120
>    dma_direct_free+0x48a/0x630
>    dma_free_attrs+0x2e1/0x440
>    cafe_nand_remove+0x1f4/0x2a0
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: cafe: drop redundant DMA buffer free
      commit: 88b55483e197087fe8c10de4853b0caebe4a54ef

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


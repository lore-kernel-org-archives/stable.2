Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813389;
	b=mAzLZx6qxOQ4BmIUpIlwWlGMup/z0n+Q7hQBtkmiho1eriJamrfgVoZ07RWWxqNUF6gp
	 K6PjBBcuDJ/fJoJPqYvwirw9qw6PDwxfeYBP7+cztjOAOs2ixc5JGLxWA8KpQIiqPhJL8
	 MXaXu14zCcN8XZBBQ3RFo5or84Tgky0xkg7l4bbiml59di1vtG/iKCi8y53Jb4dzUP7lG
	 oxdN2QYV+2e+onRYDzz3/GjZEa3iVYKq9zFOnfFSq0gbmRPMw9E/FzTjlPSPGIsfgossd
	 CQ9/Yr0FEGKgRUFB3JuiVK77WBib+FQrPq8QzvrXpEnsLmtwjQ4f2xYQRO6qaiNXCBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813389;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=r4+aTVmR9VxKRtLqs9iMIVdF+3dV5vEivcok0G6svNM=;
	b=PqylvYJXY4nya88PXt8MpE94LE8Cvo5nDLV8BEu2DKmztdKzhj3D6GNr7ArV6Tmk1qGy
	 wDiaxwk5JKZ7rVl0A2EdsvnCf53IQD2G0c4+/c0yLPpKuD3pCokYs/upYKGOlJaM/xjHj
	 W7vEJebWd7UAacGrI0y2ufPN50Y6zLAfhh3GFdw5BIQh+zYOWuNarxNuRegL3m9ZRoMaS
	 VOwHSpEJ9KPTcqLGQB6aTP/3ExpSoBUo0UZwo58DF1n40z22nxOzaw84+qWr/3WcWgusD
	 YCvBwEFRb3cjkV8TtvjTIUGtVKxSMxpCo1iTtw2vZkVMVs8X5VXmd6mALCPDYI1M7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MeHJtGCB;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E622606A32D;
	Wed,  9 Dec 2026 10:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E622606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MeHJtGCB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 978B0C08C9F;
	Wed,  9 Dec 2026 10:50:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8D084601DE;
	Wed,  9 Dec 2026 10:49:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5191611ED0A2B;
	Wed, 09 Dec 2026 11:49:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813385; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=r4+aTVmR9VxKRtLqs9iMIVdF+3dV5vEivcok0G6svNM=;
	b=MeHJtGCB+29edJtG/uPKdnai3t9ve9gUvub+QzImBeR4WmfTAEW1IROSVgN1EcXGzJMw1x
	0gVv14MnE0yaS0PK5xDrbgJD+COSAhHtpJCnzgNnjF6VdKY8ZKv1Wpqsa/Dm1Vb/PhiVGp
	TIfSlemFXXa6hyzqn+l3rz6gVTaItT+0n2FkRQcOGt0RpTcOPV6AghjZhd6ZkS3D3zkKko
	d5bGn/sLuoQtEjbtK4XHsQPcfta0IuGFyQpdVpzsUedSEU4QCyqzTIMzdjZ8LaQkac4PvU
	xethsKNoC17YIU2AKzgAEyKEENRXGM3G3/szDs1CVCSaK7HlUq70ZwmKxtpHgg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Jens Axboe <axboe@kernel.dk>, 
 Jan Kara <jack@suse.cz>, Edward Adam Davis <eadavis@qq.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
References: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
Subject: Re: [PATCH v3] mtd: leave the device type unset when naming fails
Message-Id: <179681338094.2394714.5938616101833342563.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:40 +0100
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

On Fri, 04 Dec 2026 15:28:36 -0700, James Hilliard wrote:
> add_mtd_device() uses dev.type to reject a second registration of the
> same MTD. It sets that field before dev_set_name(), but the failure path
> for the name allocation leaves it set even though no device was
> registered. Retrying registration then warns and fails with -EEXIST.
> 
> Set the type only after naming succeeds. The later registration error
> paths already clear it before releasing the device.
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: leave the device type unset when naming fails
      commit: 4b3b2cfe822d5a3c2f01df899a4172c23ae20923

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


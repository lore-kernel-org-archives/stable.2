Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248507;
	b=3MOBlGyC4o5OdYBHtWEwl65mW7w3Rtw1ZFX+fBcWIFQL7hmQvg9hfFvQqYv4X4T7UEQe
	 7lh0+FicIUVgZ4dEUwHcprKK6lWwREOgg5i9EXHfrtDJgMBde9s1bmA2Myt17Vy67MVY1
	 sNJQTJP5VCn4gWAxHQIacd2cnrk9SOmYxll7XV8/MZC6Jo895opPEl7T4g4OqSwquDN9J
	 p+ObMHXxCP4n4svxlDRoy4MyZiVZ4KiSLCDzquK13UwOy2KzOd4mpOVUx1c2S0XKUaQH1
	 ysWIBnOci9IujjXY4lO6rjkCbJI+4Ouo8ELnYW3AtcndatYh0QvX9GntAsi1RaTSPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248507;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=dcHWWyZSz8gMughP/JCOXdXHRKrfooYqLBI1otQlT/M=;
	b=RMhk40wG7rD/dlB8MynzZCptu2LhGa5nZeLhnyjOm8qHHAaOkD4vM7eQvRf/WqG+TiLP
	 p9ncc8kN917hrsXnjTcQgliWX4mQG83NANO+IvGY1k2DTneMjvXNWT+3E0uwO+4BYrxUu
	 0L/h1GSe3nxfEFX2//efmQrwqjRQtQqnYTsXDRKWGW+nzBrC5Ck5H5TefWIY+YJ3H5zcu
	 23MQv89ngPU2fKQWDWgBM+xH9kxU5ZenhCxWRxvlxvsHZxrZseEOgl6c2dzHX2bFDWNpr
	 c0I7GvKWXRjvPrbsmA8FSztAJ5TAgjBBOaieELYEnGwVwh3lNN1pxBnCz1kIlWF6udQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pQnoaVqV;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377D0606A33D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 21:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377D0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pQnoaVqV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BA4D51A18F6;
	Wed,  2 Dec 2026 21:55:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 772E46075F;
	Wed,  2 Dec 2026 21:55:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7148811EA1DE3;
	Wed, 02 Dec 2026 22:54:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=dcHWWyZSz8gMughP/JCOXdXHRKrfooYqLBI1otQlT/M=;
	b=pQnoaVqVY9nGEJMjzJVdT6s71ID1G+ljGHtfhDHtWkJ0kBlJ1QW0Xugc+FFxQABCW9FKom
	ZVVDsbdP+hvbnKa51FdcOKGwHKdlvKwEUdtx/gNcrNyfZkcudRCdbmcK6hMsDygv1lVXuB
	AvmdF0cclzcVlXS0a97IKMgpx7wv+TJ6gOIK7ZvW9avVcscjDvq5zfuvLt2OpgrHVZMOBa
	CeiWRo8EDvX+nSjl8WRMFFxPiKVFGLawDCimM2WAuQ+LN7LcSWOQuitXarqLSneWjN98a3
	J1cH4bo81gbTAJPxcL/JyxE+2Jdh5Q6sguniyCu76QaZ8emOsVOByCSCL2hs9Q==
Date: Wed, 2 Dec 2026 22:54:58 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Zhang Yuwei <zhangyuwei20@huawei.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, chenjun102@huawei.com
Subject: Re: [PATCH] i3c: master: Skip IDR cleanup if bus ID allocation fails
Message-ID: <179624848856.684307.1781580049177782645.b4-ty@b4>
References: <20261116035317.132490-1-zhangyuwei20@huawei.com>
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
In-Reply-To: <20261116035317.132490-1-zhangyuwei20@huawei.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 16 Nov 2026 11:53:17 +0800, Zhang Yuwei wrote:
> Since commit 9d4f219807d5 ("i3c: fix refcount inconsistency in
> i3c_master_register"), an i3c_bus_init() failure is handled by dropping
> the initialized device reference. This invokes i3c_masterdev_release(),
> which unconditionally calls i3c_bus_cleanup().
> 
> However, i3c_bus_init() only assigns the bus ID after idr_alloc()
> succeeds. If the allocation fails, a zero-initialized controller retains
> a bus ID of zero, and i3c_bus_cleanup() removes ID zero from the IDR.
> If another bus owns that ID, its mapping is incorrectly removed, allowing
> the ID to be reused while that bus is still registered.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Skip IDR cleanup if bus ID allocation fails
      https://git.kernel.org/i3c/c/9ef8ebc89cb0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

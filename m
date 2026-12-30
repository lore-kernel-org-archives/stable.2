Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651829;
	b=hGiJRm65gTPjP0y5SvpBMz4LvhtjeUzRVwh19VOCn+Z5bG40zWDJW98BmE7tkatVTzG3
	 87qra1dqMTWRcX7bw6wiQ/o7VM1zZN/R1JBNPBfvAZ8+TIdxYo8RXx9WYkRnQ9XFpSHJu
	 ENa2sdAQoEdZDqBbNy7/YlQerJ1pSiOyStA+0i9tPB0TXIkHg1wOUbhnxQth08pDEbhkj
	 lC43OFgy+t+bIctgQ0y4wie+Zqy8Gj6V2B8Lcc31TNCuwMb/qtgLKjUop3UrboBsGkduW
	 CCjhcwmkhDQWOW2DmQHEqhUr6Rf/bX32DNwA0mW3NdhqQOb3Q+y1dNDay3w8B+DXoPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=4t8DBsaufazuuc2TE1tTGIQTAxDTXJYL+7nSCxQ8DXA=;
	b=Kvy+NSY3fnP6MopqdW+Q/Fbeno1DTM+UCm2WeJdjidhM5YdPzTte8EjChjyAEso05HS1
	 LzCJtEd3dBXx/ivz1A4WA6rf7hEnRkbUluDgZAhvwHJ9hDPauvXZ+KmIJm22alJbR+K+q
	 vw4DWdFkI+Kg0v7w8BQ+rR49+SX1lxzHVU8Hs9FF68qaoPzjN3MWxbjNdREP2ix9cFnuR
	 32a1PJZlO/YI1coWoxF4Wq9JLlQQa0/3Gniyu+Zr+vlHNiiA/GyGtEFYAf1H5eFRweMh3
	 hRjEKxleBFigQMwuMt7b5qoE7WQxC/etZmy7kZar3ViKPCRQVGY2fU+fKzpcRfImaMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNDbXF8F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81174606A31F;
	Wed, 30 Dec 2026 17:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNDbXF8F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA131F000C2;
	Wed, 30 Dec 2026 17:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651829;
	bh=4t8DBsaufazuuc2TE1tTGIQTAxDTXJYL+7nSCxQ8DXA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bNDbXF8FxHL1YraLMWhU7hKV9xP9TGMlaRz9DJFlLtmNRcsPI+bQC29KnBlcye0Q3
	 cNuzN2xAZldoswzGruTsPCFk1VEVYACEAcpfKZugw8rQQZtsj9lQUqI0siY83Tooz/
	 1uuYxLi2P+c/F20+tUuiPrTjCgxYPfxwqgVEnMbCKxy/TYGi8FpEuExhb9dsIM8X6k
	 NwkkcadgSEREmSbyEDzxPDjkHkCp/jfM7N/LBDGSHrQHpxdwLN+vOUJ7e1SpI+QSt9
	 1fYtEYfrrayzKJ3XLPO3v5uwQRcHWvlQRcbWgFw8dT3V9uXwJa3bIJn7fJKSK1o0km
	 tP1SAMaEYFW2g==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>,
    Oded Gabbay <ogabbay@kernel.org>,
    dri-devel@lists.freedesktop.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: fix double-free in
 vm_ctx_init_with_ranges()
In-Reply-To: <20261205100058.1569600-1-0xbeac@gmail.com>
References: <20261205100058.1569600-1-0xbeac@gmail.com>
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
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 19:30:21 +0200
Message-ID: <179865182113.70172.4932309489828455361@kernel.org>

Hi Yuansheng,

Thanks for the fix.

> +	if (ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] ==
> +	    ctx->va_range[HL_VA_RANGE_TYPE_HOST])
> +		ctx->va_range[HL_VA_RANGE_TYPE_HOST_HUGE] = NULL;

Comparing the pointers looks right to me. If HOST init fails,
we still have two separate allocations even when the device
uses a single range for both page sizes.

I tested that case in QEMU with a mock context. I also tried
failing DRAM init with shared and separate host ranges.
No KASAN reports.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin

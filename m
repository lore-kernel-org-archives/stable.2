Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341426;
	b=KfL0P4y/j1jUQSCQbYLUOMioMTegTXgnKuKh8Ajxvaoh+ylvG5n7j7jklCaKdaC+Q87t
	 3TO/Nr2LqRMVU/IGHai52pNIvUlm53boXKS9Kcj13hvr7ffvnCs94ZPTiOFE8DqRCf2aa
	 C8KjPUOPuwFCF61ZuZlql1PpGYCLdw4v7mosj34kWQ+68pPEPbQbjQXI2RasXf6kRVPcL
	 ES/7nixl7WKXha0kEZpxVC3Em+l+x6w3fMSkiSILVNH5Ndat+pqTN2RQmrJrL8RZmnuK+
	 DlinEHWc2fvhFi/9nOdP7A4Llqy6WH4UVvZqXAOPBJVOXvNjXBZyg7WiCzR2ZyvivmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AYuBX2CQQvYeY0SfWtQIZ9+v9kvTAnyiI+/BfBpVVZg=;
	b=bDPOssSHndRUUwarx4JN/1q4MWCEragRUWGHPaMVDzfsAiPU06ArRJugwl0uif7IfAxG
	 gZxxJdXFUE99XuuPMLAbzLfRv2AhtdhsBsBaS5ibavTX6W4HpQAS1aewa30QoWas9vjm9
	 0FcYc3H2g3viBEd35QCmCnQwrqBe2inau03dGVBFotKRxnBFZOCwF08qjWrdyQ3LdpOzh
	 ePn4KJIufX+8ujlMQa/6bjgXSDTtf5aFTdeMPFnKmoe5LEQmPIbrFV4LfVRoonmTHL9Ir
	 GiCz7dYt2Nt9AK/JLaTAPLaj2DnTnanx2PG0ytXyoP4RcKAlpHOwFztS/8KcT8Plsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQweEzhi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 40F5B606A326;
	Tue, 15 Dec 2026 13:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQweEzhi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 444291F01565;
	Tue, 15 Dec 2026 13:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341425;
	bh=AYuBX2CQQvYeY0SfWtQIZ9+v9kvTAnyiI+/BfBpVVZg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VQweEzhiUbGl3CJzze673KNP93fOQtcLDTJ42MYAODpSrbk592H1S6FksL7P9WlGF
	 fglA2/bFPqLi9X+UUa7o8UeMy7doHPGG641DRMRdWs/vqj5GRXTWmt+fNA3kfNiqV2
	 5mbwbL5eJOUoaaSHOzDYHTtnDeXCbAwfRgpC7oxjPllBR//GzFecRqC5OFJRTgVfLs
	 XR0Lv0iLTh9IhZkmoaTqy3r6gLh4abc0ntzGT/ZIhJ36J21//OgXH/P45Wm5Lhp3EJ
	 xbW9WkGn5daorBURKfRF/qTOeK5p7yyIb+4Qhup+T9Qj7ujnARN8AxRurCwkhi8JX8
	 oZtdmAPrHvI/w==
Date: Tue, 15 Dec 2026 14:30:23 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Linus Walleij <linusw@kernel.org>, 
	Andreas Larsson <andreas@gaisler.com>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: grgpio: compare the irqmap size with the
 number of entries used
Message-ID: <wm7wkmaix44qcgnmebcty6vq4e7wsx4yffiqiqfrx3jyur5p3m@n5zx3odjao7q>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com>
 <20261215121136.1731486-1-guozh23@xiaopeng.com>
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
In-Reply-To: <20261215121136.1731486-1-guozh23@xiaopeng.com>

On Tue, Dec 15, 2026 at 08:11:35PM +0800, Guo Zihao wrote:
> grgpio_probe() reads the irqmap property and checks its length against the
> lines of the chip:
> 
> 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
> 	if (irqmap) {
> 		if (size < gc->ngpio) {
> 
> size is the length of the property in bytes, while ngpio counts entries,
> and each entry is 32 bit wide.  A property that holds at least one byte
> per line but fewer than four passes the check, and the loop that follows
> reads irqmap[i] for every line, past the end of the property.  The values
> read this way are used as interrupt indices.
> 
> Compare the property length against the size the entries occupy.
> 
> A userspace copy of the probe, given an eight-byte irqmap property for a
> chip with eight lines, is reported by AddressSanitizer:
> 
>   ERROR: AddressSanitizer: heap-buffer-overflow
>   READ of size 4
>   0 bytes to the right of 8-byte region
> 
> Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---

This looks good but don't send new iterations in reply to previous
threads. Also: how are you sending patches anyway? Why is 2/2 in reply
to 1/2??

Bart

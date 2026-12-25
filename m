Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191318;
	b=oj1D8YinyZFqr28nNs6CazMC3YDPkO4AmKrqRXB3ekEW+s0uud44wMaQLtTyuKpsyKj1
	 WBtutm8tPwGEupQcs32ztWWD1OjqKB18UMfdQtqQ15gMejFPLrVhHV0esehdwvwaTcL7R
	 pi/EvKMBPgRAw34+pkzop9RxJ09rXtAW9yg8CmXw8RSjQjDchRwH1iJpQTn2MYyXsDlMH
	 ML67O9dvLQpuyh9TdIJC6VekxQOvfzllmY/UWpt74YWEP+gUvpYdICRyYmafyH7nSZT4P
	 qAqBJ9SuZEKds02mYW1Q8gtNnyB+5aPG9PL9ObNYclslNCUz2Wk6HyOPGPs8saeiGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zz71HshbOt1SdW3M/DBj1wyvkDeMLybyjMOgB3qrbeU=;
	b=23YP2iY6P7pebwUwjfmdr8nLKOJl78LUMENXp8GrjniTMZUC/ESjNDvPkyJfreVUrSgf
	 QQw7tcOGf+L7sln/YmCNhQQ4VcU11HEgPCdufeSbBQUna5jODbRnaRrNMj0Qcpdequ/Iz
	 aAGi4JnpTdKLKPAwWTwf/C99YbMCIYintcITQqFaNBNR1bl8+JnKKy1SVr9ZPok54qUHT
	 X+jhjDy0wbobgAcKMPgIzMAE0BTSsTy6tL4OLQsJ024e8kqNd8pLQdqddvHi2E6HCpxat
	 jYxCo6r3DW9cszPUm+1RpuPXAy5LhJZcbNDF+KTcY+WqduwUBYe+Npd48fgBxko0rfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFx+41A0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1EA606A31A;
	Fri, 25 Dec 2026 09:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFx+41A0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB3E1F000D9;
	Fri, 25 Dec 2026 09:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798191317;
	bh=Zz71HshbOt1SdW3M/DBj1wyvkDeMLybyjMOgB3qrbeU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IFx+41A0kf0rFF//4TtOgv3HM2+UwpXdqDuu7twkkUOU7aF9Wfep+3JSMzZsafbMN
	 xM0FcjTLVFTgSr0KkICVwRk3+z50430QRhvgVM/fLTtMKCEbkOnj4VckENBeB7Ap5l
	 HyXAlh17JgKN5wkR/0W4y/oYpFItMPTpKQc7wPFbRL3SJEi8de6/c37Hcvj9WGxM+F
	 ZjpntIRANprPd5CmxsFQZIGZpLpEYLsQwFJcl0U9MulU/2eZhNRMGM7vZYld2Hz64t
	 184+lOPQnAKBVznlfPVsapxv5k217gfKrtweS6alFRQ2jof/QFwcvnpmhB+Gv0RwsL
	 s0939DSNuFyRw==
Date: Fri, 25 Dec 2026 10:35:13 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Wolfram Sang <wsa@kernel.org>, 
	M'boumba Cedric Madianga <cedric.madianga@gmail.com>, linux-i2c@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: stm32f7: reject an oversized SMBus block length
Message-ID: <ay44U1ZSexVTcJQ6@zenone.zhora.eu>
References: <20261222084021.896686-1-liuwb@xiaopeng.com>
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
In-Reply-To: <20261222084021.896686-1-liuwb@xiaopeng.com>

Hi Liu,

On Tue, Dec 22, 2026 at 04:40:21PM +0800, Liu Weibin wrote:
> For SMBus block transfers the first received byte is written to the
> NBYTES transfer counter without validation. The remote device controls
> this byte; a value larger than I2C_SMBUS_BLOCK_MAX makes the controller
> receive more bytes than the smbus_buf array (I2C_SMBUS_BLOCK_MAX + 3
> bytes) can hold.
> 
> Discard the transfer when the reported count exceeds the SMBus limit.
> 
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.
> 
> Fixes: aeb068c57214 ("i2c: i2c-stm32f7: add driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

As I mentioned to you or your colleague in a previous patch,
I do not accept off list reviews. All reviews must take place on
the mailing list.

Andi

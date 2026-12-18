Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552737;
	b=v6D6LHh8jzlx/Rn+GDKR9Ksoq7mQkG3DysLoVEvmZKJOKWlGRyUSSIqYobo19UnBjQFA
	 3S7C4RINCmfcloDlI5loYpWjxQZ5yjh9rU522xlVmxz7qP6xHoEt94bTdtiY0ICiOjbcU
	 IYiN/jhbvyXcI7INCZo9bnowwglR1eHtL/wiRBAzL3Wv5vNcpphOnMEGCvLyUNy96i4gn
	 MWdC7XCE4FM30v+YWCT9ORKMSpxuif6cCCuHTCv9NK4X1v/NrddWgeiOnGcyArvPMd0I2
	 XApHelkHp9vrWYD5B38NBEgPzfcUZu5o9GylOdpoL6O/UnftlFiEWHNpQ6ew/D5Yhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5g7EEj4GAJlj48xFDPx+YwCD+tpH7Fk2goSJto2wMRo=;
	b=PkL0+7M3CcbPjQE7Y7Dx+avcza6rJPxo6O7csdonGrZMY9QkI5K/csPCYDJ6VXLLtAiX
	 A6IRxO4jmV/bwCZYpQUXntioIxVpCXMCjtMusiBs7Jr1gTuhy2szAzqEKq0EyPNvN7atn
	 VbSQWQpX1ChIoQ2KDsMYvI5q9M4IvDNYcEJtMbqv4yIRmQQ2C8YBfiS6g0XUtaU7tc6E3
	 t92ZHvgbi8laNcLzu4olEsqchergjmW1X1FRKlPaI9kXB6vgee1HhNmeLQDvWZIGjSaLm
	 i0H5a+exMOT9uFUJiKVl06uDzZscil4nZKw8V/P5KDRiXftoZA8LiY1x8/8DNCTzcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6P0f8mv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49712606A336;
	Fri, 18 Dec 2026 00:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6P0f8mv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D876D1F000D9;
	Fri, 18 Dec 2026 00:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552736;
	bh=5g7EEj4GAJlj48xFDPx+YwCD+tpH7Fk2goSJto2wMRo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E6P0f8mvDtOoz30+PDchHG32nxZxbWksUOLAhwBq6/B6rSEwXosrIrf9/rIEjxaqI
	 93XrRpRvhRLbPoSY0kca6XGYWKB/laLy/KQtxuN+WvKv35hYdqVmal4u0c3jGnRpfH
	 HRzRko/kfPMq8fvYxm4Vum4g23fSNk/+gKEjuYWxPhXfQZVsLTVy/wt07guhMdXgFx
	 9GmkGZVcQTgBjP/UneJlGQha2BcSeJc0fJ7xZtwUQ7f7/9Po/QiIkYqsKt3rT8dBg6
	 CMJZeVR1sZAz3wf9Q46YsqJV0d6ct+XgAcCW/HFlVjqo+qlINyvQ9oeH2fq00O5w3r
	 fcUaaLW7bmtfA==
Date: Fri, 18 Dec 2026 01:12:12 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Khalil Blaiech <kblaiech@nvidia.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: mlxbf: Avoid out-of-bounds read in
 mlxbf_i2c_smbus_write_data()
Message-ID: <ayR6MLw71XWvPoWK@zenone.zhora.eu>
References: <20261214181236.526590-1-irogers@google.com>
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
In-Reply-To: <20261214181236.526590-1-irogers@google.com>

Hi Ian,

On Mon, Dec 14, 2026 at 10:12:36AM -0800, Ian Rogers wrote:
> mlxbf_i2c_smbus_write_data() rounds `length` up to a 4-byte boundary and
> dereferences `*(u32 *)(data + offset)` directly. In
> mlxbf_i2c_smbus_start_transaction(), the read path calls:
> 
>     mlxbf_i2c_smbus_write_data(priv, (const u8 *)&addr, 1,
>                                MLXBF_I2C_MASTER_DATA_DESC_ADDR, true);
> 
> where `addr` is a 1-byte stack variable (`u8 addr`). Dereferencing it as
> a `u32 *` performs a 3-byte out-of-bounds stack read (and an unaligned
> 32-bit load) and leaks 3 adjacent stack bytes into the hardware data
> descriptor register.
> 
> Zero-initialize `data32` and copy `min_t(size_t, sizeof(data32),
> length - offset)` bytes per iteration with memcpy() instead, preserving
> the exact byte layout passed to iowrite32be() on both little-endian and
> big-endian hosts while zero-padding trailing bytes.
> 
> Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi

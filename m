Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741879;
	b=VvCnKNLfIUDSII3WzhCMvE5MmDVmSymq3txNOj/g9VUHvoXS8GaP5ZuwrvCQRm1zBPpi
	 WeBar0bLomuoCKmgJU/dA7vINwLMn0MgMYnjVAFmlUbjiIBQ7n25f9A9sV8ldt4D11Q+B
	 rGllzh+/pR8KucXu5LpirYCuviFO5702DT7Oucw2xaZnOi2Z4PNHwPw883EyhDxrlIrcC
	 sA+rl/S3+Odi88lSrHcEtGmIJRaqcxN1nSm4Fm1yns0qm9evEXIQH9SdOaEMYpREaM6ez
	 InM1L58XPIJkpnjKdeWA1Um8vkI+dbeGkH9lnQapm6LvH0Q4TJ0hVbfsELK2LVCbcpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741879;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=geDg1zzWTbNwTa/jGDGNHrKgwO8wdr6BcOGsRJHRCOc=;
	b=2roHbuCD0cCQBzsJRKAuVxspQ6HCcpyaIUPPJkJmGCWentb6ZUuPVPLxKXTIvnbe+Ts/
	 vLgifutHTr2TlU9jQOBB2N6zLase77/eeWh9PtJUJt6l4N9YW0S9nOcB8SLM9Fr7IvUe3
	 CdCvIkG5EhpC1xhPAllAcQj2fPOko6NvjiPgiXb+Qma7aWMo/5mW2Eh7xcWS8xpajZ+yd
	 ZvKcA+Q/Oz0TCvcrtN3R0fmrLCMO3PnagzohD/TP3+F8lbKOjrhEHsjEfmx6FoTvbeMXS
	 u8sNYXuCqxZno/S6Cck4zSi9cVkN5qqDFbfhzbZMjDowjNXWi5Ur6AgmeLUxEDoBUvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOOt+PDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9330360A2620;
	Tue,  8 Dec 2026 14:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOOt+PDF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F21E41F00A15;
	Tue,  8 Dec 2026 14:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741879;
	bh=geDg1zzWTbNwTa/jGDGNHrKgwO8wdr6BcOGsRJHRCOc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nOOt+PDFYo2Cv8MtR5WhBxUrTdjZm512wB54aLfFWX0ir2+0KYHZxTlJeOlAsRBLI
	 3TPWzpgB5MgPzuBYjbcSmGOt2ufkunegPVHc+M3reT9AkfdUd571kjhN+hwGkdbPyr
	 5vgi3v39u4vMQBzxyzqmMtpD0FnDghm25gMVwOF2v33cP7rMpmDTAikvgHcsz0VPyc
	 JEnwpUKY+BrzTKOUZwC6iteIl22RtKObk3AG2emODEc5pvKWd6jKnMHKYEbxmtsaAv
	 2hblmVsR/B3tBGv1aH6HTnvUKu/XD7rOW1AE6oITiivHYvhjiyFPTBEUlK66g+b4N7
	 FSMHP03h+6xTQ==
Date: Tue, 8 Dec 2026 15:57:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Khouloud Touil <ktouil@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH 05/10] nvmem: core: Serialise writes when toggling the
 write-protect GPIO
Message-ID: <ofmg2ic7qm4txy7wruecs6r65drg75xxnxpldl2e6vqqopyap6@btd2aixf5iit>
References: <cover.1796286324.git.lee@kernel.org>
 <e5b42495cbacbac740476fa383a26f80eee7bac5.1796286324.git.lee@kernel.org>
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
In-Reply-To: <e5b42495cbacbac740476fa383a26f80eee7bac5.1796286324.git.lee@kernel.org>

On Thu, Dec 03, 2026 at 08:26:06AM +0000, Lee Jones wrote:
> nvmem_access_chunk() deasserts nvmem->wp_gpio, calls ops->reg_write(),
> and re-asserts nvmem->wp_gpio while callers hold only the shared SRCU
> read lock.  Concurrent writers can therefore overlap, allowing one
> writer to re-assert write protection while another writer is still
> executing ops->reg_write().
> 
> Add a per-device wp_lock mutex to struct nvmem_device and hold it
> across the WP GPIO deassert, ops->reg_write(), and WP GPIO re-assert
> sequence whenever nvmem->wp_gpio is present.
> 
> Fixes: 2a127da461a9 ("nvmem: add support for the write-protect pin")
> Closes: https://sashiko.dev/#/bug/linux-d7d845df-786a-40cf-b43c-f4ce2e295c82
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 

There's a patch[1] on the list for that already.

Bart

[1] https://lore.kernel.org/all/20261117-submit-nvmem-wp-serialization-v1-v1-1-539d121f8f5e@gmail.com/

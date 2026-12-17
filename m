Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514387;
	b=RrmPGDWZdohQ4Sh8xj5lIEjC778E0NWXUbS9JTMJa2Z6E0dF7ymhYMOKlmXEDnLjHrsX
	 a6W7JYE/M3xhUDMu97orMZ1rdGwqfbRmAE+Y3+WGZpmhNZYYoEtlzQdOzluMhVWQrYjHK
	 6X0NjHWvsewcH61bhOzZeffnzPcRaY7huOKtnla9tKcELdxJkJodXuGjIa71eR6B5uNdq
	 VUW2YWOqCbKY3EZQyZSQSj1g/gpwN97DLYWDkxodhqDdUYz5lSpotwpUWkBVoYvkhbR50
	 m/cvRMuocNj1OznMBpGoS8oBaVoQmox+8cFYa72j+YKcoNh9/NgarOvmaqmu1Q5yY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514387;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4ZhUBz+vK9AaBbVYidDFCq7oSaD3zhYOy9R3QaDacTY=;
	b=DdHDPTjSfEXMVxIZrULv6cIz8UIgBo6o0F2tk8bEhSPrRv9I1NzeFNFUuhL/PFN/pHQK
	 IthPnoJ7rPUBPvmDDnrkNZ2uOlz3XgeUq9GN9eQVUwvnzSGRseeDRAHRbzLz+CW2rxY5e
	 VUGLBIGFHbil92EklSFCBwoaXsG3ROCiH6RsPLQZ2jh7dUIrhLi7tV6Vg0YEr/71SGiHy
	 FGqyplJulN3LtF+ujbR53a4id5NrizezRrCQYTDYF4Yf4m+CcCC7WWEvy3V9vg4xSF5YP
	 IUVmRPGLJmQUzmUmDwmqdAlNoPehgshoz4y0S4fR8+KqhBFoAJd6QteP10mLjx3cdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDkb+DAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB10606A323;
	Thu, 17 Dec 2026 13:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDkb+DAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAB7E1F00936;
	Thu, 17 Dec 2026 13:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514387;
	bh=4ZhUBz+vK9AaBbVYidDFCq7oSaD3zhYOy9R3QaDacTY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VDkb+DApBZ5HhG65ku/+oL86azB5q2IZQttuKRfX8yFja4SviyConoZ8gLFe0LUeG
	 teaN0KfrDbzum2BAqmfziHjsNKhKOArg+63bCL4atvus9xcAO65Xooto12s8XX+jRF
	 jOQYDNWxklC0GkQCRu2fDaV1Lc+NkxQHni1PvfB9s87xC4FZABGowO/7ipr1R+ADLb
	 1VfrGv/G5ALrULRYBqPB+bNiZOe2jyqH5CGldTm5vi1s9OGVXzVP09BG8JVLOXgM7q
	 drxrjCr7Pv5VoT9yDwlLlGgkjcuRWLkLT4bcSy1V61KUuBSxD0Gc5xXqm1yWbrOI5C
	 yNgJZ7NgnD+NQ==
Message-ID: <3bb2c5a2-e957-4e11-8d97-57fbb824a690@kernel.org>
Date: Thu, 17 Dec 2026 14:33:02 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3] pwm: img: Unregister PWM chip before disabling runtime
 PM and clocks
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>, Sai Masarapu <Sai.Masarapu@imgtec.com>,
 Andrew Bresticker <abrestic@chromium.org>,
 Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
 Naidu Tellapati <naidu.tellapati@gmail.com>,
 Thierry Reding <thierry.reding@gmail.com>, linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261217131719.2704773-1-lee@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261217131719.2704773-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17-Dec-26 14:17, Lee Jones wrote:
> img_pwm_remove() disables runtime PM and gates the PWM clocks via
> img_pwm_runtime_suspend() before calling pwmchip_remove().  While the
> PWM chip is still registered, a concurrent consumer calling
> img_pwm_apply() can access the controller registers with clocks gated
> and runtime PM disabled.
> 
> Call pwmchip_remove() first so all active consumers finish before
> disabling runtime PM and suspending the clocks.  Because the PWM chip
> and its driver data are allocated with devm_pwmchip_alloc(), they
> remain valid across pm_runtime_disable() and img_pwm_runtime_suspend()
> until devres cleanup runs after img_pwm_remove() returns.
> 
> Fixes: 277bb6a29e00 ("pwm: Imagination Technologies PWM DAC driver")
> Closes: https://sashiko.dev/#/bug/linux-b06bab8d-dbf2-4ba2-9f5d-c5e141076abd
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Makes sense.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

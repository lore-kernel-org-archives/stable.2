Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305027;
	b=3GldS8Rle5eWZO7qR889UZq72bITwk0kM/8SHg91/M67u1P3OnRNXDoEALrTsKoNdWg8
	 1aGR541be8uhbvCX2XY+xDFhpv7Bk20PtsmoFZ1/cM4++/2Y1izwXZzsiuGDAuTPoWfju
	 bc7EJcTCEPD5Xf2+0momZ3gELIWyD7ME5mES6RbD6prF7MJ6ANUf085Pk+olSplQsxC+i
	 gqj3Wsu3ydi+iW8kAzG7ULi7LD2Jbf6zAClnOT3ISHpuCNxQZvNbqn1hebC3/5A2pNsWq
	 xzs9bv+HrWE9C5UhUpysbq9qxffq7ib1d1+dGjW1byTr3jLBaWdVviAXYBRMc8nRrjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305027;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K0fmcDprBKpL1u+LAX5kzDOF7ZZ9fyEDjqp5kLjvmDI=;
	b=A4N+GAX/EQZQaHvtGZ+VabGAZ49D5ZrOWPqsbnTm6T9Xe4o3RMNb7gjuV6+ATP8w8jJL
	 was+uK+Fnl/hGNfDmJEKBZzYdNvqtqSrFnq42H3glYzKMFAqmX8AtfjatCu2jXZb5d3km
	 znq54VNbQ2IT7w9av4zuzEiJkGuWtyEWPPKVr0iXVLEQCoTufP7TC9Maw3QK2yEYDxacR
	 d0XAzvcz/t3VCv3pLdRyhRfwKxY4DkL94JN2OqlpNFt4ZwAReAnDzZF6wVYGUqdUoXcTu
	 IXU+T+Gv6VOHCHhXsQE1JMCQCP4LSTMTr+mjNt093/fd5viSchyzm4f7QQ/nXYjnnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm3 header.b=CKqHCcm+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="j/aazX3T";
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C37B606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C37B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm3 header.b=CKqHCcm+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=j/aazX3T
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8744A1400111
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:37:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Thu, 03 Dec 2026 08:37:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796305025; x=
	1796391425; bh=K0fmcDprBKpL1u+LAX5kzDOF7ZZ9fyEDjqp5kLjvmDI=; b=C
	KqHCcm+/90pBE5B7tY4UyTSFpZpNV/SLx3eXXNjYxgxWoU0Dl16uExPiVHH6LD5c
	+1hXcYfdR8zFzUCvtpGw9XgolIRq/C96O+qYibkHmpA6qbu1mtd5DXPvhN3c7vAu
	R98D3O9+C/YuFd9OStGSFHT7ZUqVbum1hBP/1aHKk92UAiwVYMRXI8dRXHjDfuku
	lhFA132NFDGLCso+N2tLMH8SssaHzo/x3tQCBDERsYVhj0qnev9wr5SSEBGkzRbZ
	mvTJaUe+uonRPWG5P36IGQUkg7B0mcs5uU5G1QNhy8HXf9+r9q6q6XdWfdBuFfCO
	BocmcuEoErhdgqqFhoULA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796305025; x=1796391425; bh=K0fmcDprBKpL1u+LAX5kzDOF7ZZ9fyEDjqp
	5kLjvmDI=; b=j/aazX3Tz1tuW1ykMWkCxglvj2QI3qIAG40Rr/GH537Uh07xtEU
	w4An9eXwAv/g/VYe8E0LEiKk2Wkmr3O8BgCQxJA9Mk86eB1c421fLvuX0UDS0Zth
	MhIZEGsnM/bUDVydP4KwW+Ysok5UGhEAGtK0+5VmF+fWisdvRMZEQlwoVwU6RlPm
	mHayplDri32QjcdhCMOQeY6tYrX1EX0zknZkEGwIVae9rUH49J3uQiPDR0pdorR1
	qJX6ZlNN71+4rEa2Gm3Hd6FQI1csSkBYHegRHCe5CJvuoR5G+4pM/aIBveM8fecy
	uQAOAIwhY48l9kiHSvSlBv4KhOWuQBwrdcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796305025; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YzcJbbw+uZSeF+vbfwG+dlfHJjXStHEeIr5RO7t23mNCS1b
	2n8l1JLmqtSakS1xuhuqj70hHipwkDW+4KBgInLDQZsOAAeiXhy5J2l1JDR4gEEP
	uwZKeH9D0fA7YAzuf1vUgFC4exsl+6hfYMudV33KwaP4elz9tOhXAebb0MRQAAcT
	lCjxd8X3NkS2gLQZ444JNP1KOyS0k20GjjzVv47KqAh79K2Fd51GZqfBUe853rUy
	nK3vStEadGr/n7Ot/e/jAsMNQXgq8iUiQhv8TRNxsRceRkYHUOOZhpeoaAUYsU1B
	/WO7gxAQK+VgNQ3bbQUkbCj9ki/AolNlTqftrVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:EII/2x7tW//sCMSbomFZHFLzMTittoFUVum5vbeQXGQ=:9CxE5DCP2Wk60Zlp6ZqtAaxLzMpMD24uXVEmXjNGMAY=;
X-ME-Sender: <xms:gXARa__akhBaq9KlTayziGg8xZLcqydOppW-D7dE0X-aoDLxRJWndQ>
    <xme:gXARa3Km8lIddo3Y0W6_KmlvKo0KO0dcuLXZMbgInTHqbikkaAA02aHgLX_ehb5NS
    3AQpVt2GosfkpsyPhRaGYzbj6KqxdmfMyiaxLJt7_sad8IiJwQuAK2u>
X-ME-Received: <xmr:gXARawhe3ifud5312gW1Dhjgfa1OmosW098l-9E-kwp4ThWU9f7QYx6OWs7GaQ9H6HDsPZ026qWGXCNP2mi7Jd9cCK9_ThM>
X-ME-Proxy-Cause: dmFkZTGKbn9eJ7EOZk0Ph/NJuSUg3DOlS5ZzVOuTYtSLZQP/nbTQM6OUJgUTCYjJyj2nMc
    AgVGnBr11Q+eQGgY8OeEH5JRqiC1F3Af7Qo11OdWP+kzt7VLTp2pZdsO4Ilammi1P6wNJQ
    HSv6eEUIUde3pEWYocdL5juYoIktGLjjrLhGrP28lttqf/CUTc92HNxnuWdSMF+xS2QhPo
    gRwM3nAOIQC3yMjCaaVrl49iWpX3M3XUTaePn9Yeb1wpEvNmcrSW3Ds994MCUJUSaMA+jm
    qmRDjMl5S/TQARqTT04ifXpL78Zsxaoyk3z2mvZ6Z336MWDQZZ/isB3KelOB+ucbf5uDqr
    bxoiIBbjIuZFPlZPlGdms+mu3gjY+uLObxA4oIRNTkQUbbx/10nr374UT7LCWzLRFH6bpa
    8T5urUve2E5LMFFEvVgnlxb2VL5UJOlKz+NF9zCcBhpvg+pzGbRqHI8q6AkgrhD8IkfwlK
    E9uj8Juru2qLWfYrBh0UplQNDYX8PWEebISNeBxSeIwpCLvaWAe84ZreCng+7Fj2vLUAaF
    vTQWMa/ykQAFGvvEZHEvB5a4QpizaiPyGcGeBOuGSRfqONICxHUcTYWYQDgKCDKc5eO5P3
    eWqTOlRksHN6jgbuwvqpojWqHtnK0K03BHsFEsJXp2wSmsvl6xOgAZxL000w
X-ME-Proxy: <xmx:gXARa_4ftny33IdENdorD0yyOfZPU6yUcSsgZSyhESvSIEi6m-iumg>
    <xmx:gXARawZmhB_ss62IAy2YiSZzKZyhg7OalftGPdVPykcm5Q1kncu2Dg>
    <xmx:gXARa87-MSbE3Snzhc0smpfiU7c6Bc82yNBCtyeScyOd4AM2G1QGew>
    <xmx:gXARa7BONO3KdgtLE6ED5EL1usAA29LE7QJSraZ5jRzmw0ISqiL6ZA>
    <xmx:gXARawtegeZskM3hR1aZZTKJt-SHMxNcM_CEIo5VuFEp_sybnPxDqDEy>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 08:37:04 -0500 (EST)
Date: Thu, 3 Dec 2026 22:37:02 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Ziheng Wei <zihengw03@163.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] firewire: core: defer old_rom assignment until kmemdup()
 succeeds
Message-ID: <20261203133702.GA389607@sakamocchi.jp>
Mail-Followup-To: Ziheng Wei <zihengw03@163.com>,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
References: <20261202110250.1641372-1-zihengw03@163.com>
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
In-Reply-To: <20261202110250.1641372-1-zihengw03@163.com>

On Wed, Dec 02, 2026 at 07:02:50PM +0800, Ziheng Wei wrote:
> In read_config_rom(), old_rom is declared with __free(kfree) and assigned
> device->config_rom before calling kmemdup(). If kmemdup() fails and returns
> -ENOMEM during fw_device_refresh(), the cleanup handler frees old_rom while
> device->config_rom still points to the freed buffer. Subsequent config ROM
> reads (via sysfs or refresh retry) then hit a use-after-free, and
> fw_device_release() double-frees device->config_rom.
> 
> Defer the assignment of old_rom until after kmemdup() succeeds, inside the
> fw_device_rwsem write lock where device->config_rom is replaced.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: b330f98ff238 ("firewire: core: use cleanup function to release cached configuration ROM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/firewire/core-device.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Good catch. Applied to for-linus branch.

> diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
> index a68100d3d..130c15b07 100644
> --- a/drivers/firewire/core-device.c
> +++ b/drivers/firewire/core-device.c
> @@ -797,12 +797,12 @@ static int read_config_rom(struct fw_device *device, int generation)
>  
>  	device->max_speed = speed;
>  
> -	old_rom = device->config_rom;
>  	new_rom = kmemdup(rom, length * 4, GFP_KERNEL);
>  	if (new_rom == NULL)
>  		return -ENOMEM;
>  
>  	scoped_guard(rwsem_write, &fw_device_rwsem) {
> +		old_rom = device->config_rom;
>  		device->config_rom = new_rom;
>  		device->config_rom_length = length;
>  	}
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> -- 
> 2.43.0
 

Thanks

Takashi Sakamoto

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588508;
	b=dqCzYk0B57SgpaRmhgqj48c66kwT4/EMgBZdffZzF8I1/jSOW5LZUtreqmIkYAmRv89A
	 fSwuswhdFShHAKRQ3RV9ws8NzLv0oHdcWBRkqkL+r0cAw6G73FHpUFl2HLET/l3SVaEgP
	 0b/h+mHn2v+T31TlxAAUHfB51pWx3jWYcJAz+k2zZOdWFVAeqzaWp24cgTZKnszcTncEc
	 qV3Jv5T6gJxuZ3syCOIuDgX6+cr1lpDrc91ijFiSeD5xhBteYaMPSo9qmi51euB/v6+64
	 LYNmbbt2WdI3ljQNptHWbCV1o+Zer/h+aaM1/mBBXOHjfYjVa2LuwzhkibjBl9KXkyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588508;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zC0Go8pwZozak1vvhHiyYgkxWIDnjuxe5UcbXQW1t6Y=;
	b=WWj9pu3ZRx7fq5f4KA+BRniW6s9KBs1vWpFmUT9w7OieCq/pz2MnbKi0XOcjacUQD14W
	 XIgC9F+8CMqjIJLb4zt0esGLCoEOMW7nv7Br4Nwln3dedZ+YPvks7o1631pnEUf3ZoyHB
	 cm7RjnmO7XeG/hhgJXWnHxEp8upjq4smdEX8UwkBeh+/FDm36IorJEsesI80eOGTn0+wH
	 BQud6Nbr1ifyYnVevfxF77ReyJTsEJByBEPnQtH7xsGjOJYi7/vwmeMsFM21LenblLmah
	 Y5zREhhnVdQe1eLnqMS37DjXwrJneO+ktXpDCek37uISKuY2bmUl4SqsXcXLE+adzsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NynPRTZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8A6606A33E;
	Fri, 18 Dec 2026 10:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NynPRTZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058271F000DB;
	Fri, 18 Dec 2026 10:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588508;
	bh=zC0Go8pwZozak1vvhHiyYgkxWIDnjuxe5UcbXQW1t6Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NynPRTZivjPuDNaURoCm64uMq8e4gylyaCStsLH0rjgy0vPUnk1HvGne0T5RC1vVU
	 DJ7NoWmksGwmpMP14R0eJd27+lsb8h+kv7JraypY/BOWKpUa73qX7k1BjE4WVB821b
	 pwQqfmf8YoGYsnbrPLxM2WQXmszPWhUxVy7ZbxkrFyr3ew4eGsDwIhRPBaQD0H3pBC
	 7jzA3fOe0v5Q8KJEwyjsxAbxWe+kfITBB6zB3WbEpE33clSTIFIc9zuwwFmPSarbiu
	 JaXjlCBhD5/TLvorKqT94WNzEy/N9AX1gycJFSoXuuhjgehoYsQee8GrhzaCcK2273
	 DYKrB1cSU2zTw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 10/10] tee: optee: Check tee_shm_get_va() errors in
 handle_rpc_func_rpmb_frames()
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-11-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-11-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.17313476777215895741.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1875; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=xAEwx4vVSOcOPh6di8P/wJUqFZXoqxMauhNUhOxEJdQ=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf8pX64skFws66Ch+iUsJafSTDsp56jCTqH6Pw6Bp
 ufs9ld3lLIwiHExyIopsqR+/TZtm9C/2lCrEzwwc1iZQIYwcHEKwERufmD4XxrmEzr/XcRuxT0H
 O+MkQ1p+miVKtVQ9Ovd/6qE9V8qqnjAyNJgb6ioY3UzY4eIS9nzjS8afF+VTFqgkM1g92PzFYt8
 1NgA=
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> handle_rpc_func_rpmb_frames() passes the pointers returned by
> tee_shm_get_va() directly to rpmb_route_frames() without checking
> IS_ERR().  If an RPC parameter carries an invalid shared memory offset
> or NULL shm, an error pointer is dereferenced.
> 
> Check IS_ERR(p0) and IS_ERR(p1) and return TEEC_ERROR_BAD_PARAMETERS,
> matching handle_rpc_func_rpmb_probe_next().
> 
> Fixes: f0c8431568ee ("optee: probe RPMB device using RPMB subsystem")
> Closes: https://sashiko.dev/#/bug/linux-29ab5659-1ca8-483f-b1fc-1515c3e50068
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
>
> diff --git a/drivers/tee/optee/rpc.c b/drivers/tee/optee/rpc.c
> index b0ed4cb49452..4e06ac9250bf 100644
> --- a/drivers/tee/optee/rpc.c
> +++ b/drivers/tee/optee/rpc.c
> @@ -393,6 +393,10 @@ static void handle_rpc_func_rpmb_frames(struct tee_context *ctx,
>  			    params[0].u.memref.shm_offs);
>  	p1 = tee_shm_get_va(params[1].u.memref.shm,
>  			    params[1].u.memref.shm_offs);
> +	if (IS_ERR(p0) || IS_ERR(p1)) {
> +		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
> +		goto out;
> +	}
>  	if (rpmb_route_frames(rdev, p0, params[0].u.memref.size, p1,
>  			      params[1].u.memref.size)) {
>  		arg->ret = TEEC_ERROR_BAD_PARAMETERS;
> diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
> index 0ed23fdbc39f..9ae7670a3c48 100644
> --- a/drivers/tee/tee_shm.c
> +++ b/drivers/tee/tee_shm.c
> @@ -639,7 +639,7 @@ EXPORT_SYMBOL_GPL(tee_shm_free);
>   */
>  void *tee_shm_get_va(struct tee_shm *shm, size_t offs)
>  {
> -	if (!shm->kaddr)

This is a TEE core change which isn't covered in the commit message. It
also fixes the NULL shm dereference in handle_rpc_func_rpmb_probe_next()
and other tee_shm_get_va() callers, so I would rather split it out as a
separate fix.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

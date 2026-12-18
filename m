Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588500;
	b=r5wgL1FNPuBa4vMHHKFWjq7ufqTslhf92yK38KaGZpeiMIkyarV2s6ksliXBoUtlQsRk
	 lxb0XOGmZJboOX6dP+TCGCMfY25borY36Kwe4CiMffTtHYJnyBpXSIo9CvvXKij/zCoqG
	 t2wvHT/ePTN/8xjlzfL1WZzW55P9b0EBQ78JB/gTFizHQ5hLpmohRGs7ga4RBXh8UvZzX
	 9rWaKzU9ZZ1+dGyVBJGxKoVb1gnwZMw3v2QbJp0F5O9CqEnx1qeBYna/Gda+O8x5DCkuJ
	 IltuqmVMAwpBhV4SkY5hC308krBsXxctt6c+fQ4QGMHK+p3AX420EIuDeL+Tz29+d3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588500;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NS1yz6OGaclUooXXeKXaqC/bzcXOYCUA4eJe8f8yzdY=;
	b=sf70UybbQKNX8wvr93gnBQPdNnFWPJz8c5kIJrAOtH/ru4EaoKKKQVfztHqXHT3M4F89
	 shCqpfna/Q4jpPvk9wrg60o9id95204nnTfTb+82Bkrj5vy5LFuJLqhNj12XTaXxcDtc+
	 9wubnDLahJ7TWMHq/iSkcC9512UzgKDNA98e/XYoVjSvDtL24/5AMEnWb7E7QkyB3tBrp
	 SnA+/xDNcHMbCYK90yv/YDbGoSg41yfGSzEI570DCcaDIAP69uSg+Ytrl023AbFXVwKiO
	 d569OeMPlgz+DabgEkYu6Psdnk7kzIULwDPYZsv+YzOn1D4BFCIqvTCbnVaiHo2JZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfYygy3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF4B606A32D;
	Fri, 18 Dec 2026 10:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfYygy3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3AD1F000DC;
	Fri, 18 Dec 2026 10:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588499;
	bh=NS1yz6OGaclUooXXeKXaqC/bzcXOYCUA4eJe8f8yzdY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lfYygy3tmSXt5UFBfPZPlQVy0N0vgnfL6ElZ0dagfddNYL9rTT2Uez4KroL+EroMe
	 A5TEsOuAGJgMpdZDvrSGbaYrzeLVr0mH5xF+AGYWUCJkO8MlsubqPIowe6XRtA+E/f
	 VLRC6IOk4i7wTKyk0cTalfdsmH7vdWyBxQ0Zv2TgFnYQnf8EjH/7VGZB/YpaTmeciU
	 /IY1ci80qf9LgvJaEBnJpZ6SvOpCgGpbZFCYUPNhd46Yfq3GR/5kqvPEBsBb1R+MxB
	 gElwSzMOnkUGIV+Pczh6zXii3cHR2T/HRciZLb5ISThwMIEKx/EmDtTPjekRTno4it
	 mEd0YQpVATqNQ==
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
Subject: Re: [PATCH 07/10] tee: optee: Serialise dynamic protmem pool
 teardown with refcount_dec_and_mutex_lock()
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Kees Cook <kees+treewide@kernel.org>, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-8-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-8-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.5327935450432446512.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1043; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=EbPLdCk4JTW5Qdwij26APc32s43dzsDkMkyzEd+oeM4=;
 b=kA0DAAoW1BqjeU3rPJwByyZiAGslBf2gNu4kOnOK9MhuYUetBRc+cyprZmEtuLbI/Gmjn7Rqs
 Yh1BAAWCgAdFiEEZfX2lrYS/n1VOsgM1BqjeU3rPJwFAmslBf0ACgkQ1BqjeU3rPJyVZQD7BRFb
 W/Fs6ASAkpGlxaq7kB34hSrxWtetDIUt3wCogjIA/0RjMo8QqgHuDOu2yM/yoONwemNHhD0Z432
 4466y5xQJ
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> put_dyn_protmem() decrements rp->refcount to zero before acquiring
> rp->mutex.  A concurrent get_dyn_protmem() can fail
> refcount_inc_not_zero(), acquire rp->mutex first, observe a non-NULL
> rp->gen_pool, and call refcount_inc() on a zero refcount while
> put_dyn_protmem() subsequently destroys the pool.  Additionally,
> init_dyn_protmem() publishes rp->refcount without release ordering
> relative to rp->gen_pool initialisation for the lockless fast path.
> 
> Use refcount_dec_and_mutex_lock() in put_dyn_protmem() so the final
> decrement to zero and pool release are atomic under rp->mutex, and
> publish the initial refcount with release semantics in
> init_dyn_protmem().
> 
> Fixes: 2b78d79cdf96 ("optee: FF-A: dynamic protected memory allocation")
> Closes: https://sashiko.dev/#/bug/linux-b5f17a7f-0f8f-4f04-918e-6dac8233df29
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

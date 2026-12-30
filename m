Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657408;
	b=vI/PmVDmqBIlEaAHmIX+dfDIwZiZN9TpJxqR7JZhzON2kVUCoAeWCzkFkaFVcEk7tU80
	 V1QivtY1gLzQjmYyLEEz2djNj49t3FkKAhZUigBwKtu7uNeR2wNYxgRUmZ4B9FNq/wqaM
	 LUW+wiyYd/YvmtBNKVqD2SXOTIniuYS/NPJ76OI6AjKKM5Hon6EqHH+2sW2OF9BY8VQ1p
	 dSuxJfqhwwU2AmxmnoIPHG9mez5GPKWQ8giDv31FpAoepYTNrCC0cTDmM1tGJHHp4+fFV
	 EJgPKld7JEkP5bTEZaIrG3joq0rGZ/jvg3gpHOZhbhyv1cqxACSDvHZkjNW7+PB+3Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657408;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5Py+Cv+UOxNTUUA3HaOCU9I2GJuR9Fe0BZ/IWXYCjh0=;
	b=u9LT5x20lmPtOigBOrUlwCyvmlCrR3Oy4JSvfl/s6V9XH8O0biFbYhynOIAF2oBrUYaG
	 SqlQTFmOAo/myVKVoakfB2LgAEBOmNDRQuK+fs0G29WbI8yO5+htp0pps32X6Dcm8Qgxq
	 IFAKUYdypqeOPXqdZWY75sZ+EMqwc0FGpjfwJdn8TLS0+9p5xCpZLMcs8KsC0gPi7vIcb
	 8+oHDGeQmd38GQ+/rjxuD9IU2SywDAczcYIWxkZYQBlghO8WijR2PLbnMwiYqfZOFeXZd
	 4Njc/m3Dy6NcxbXAaz+vm4RnMzqDDnl2owu6jvN6zCzsBtN7lDccG7VVve2mhvPod3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7uj2EjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECF9606A31F;
	Wed, 30 Dec 2026 19:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7uj2EjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3011F000DB;
	Wed, 30 Dec 2026 19:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657408;
	bh=5Py+Cv+UOxNTUUA3HaOCU9I2GJuR9Fe0BZ/IWXYCjh0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g7uj2EjZraLArq+V6Q/Zo+5azO+QQN68FSC8hXQTr6uBgVDu2HL1VWV42Ax2ghflh
	 4xyn8TXnr5Ck9wxWFo/WG+6RXc0jwhltGIQ947mG2tFXJgirh6jwHt2BDwfBk/NjDK
	 4zgvp67QbpBWn4bQVzdfvoHk2TIrA73Ko+mUHWWy/vM/8sGizEyGGapL9fW5b/Fulo
	 ce5JbVbRtwUwzC5LzY0knHA0f9snQsZpHOhKCuYDqs7m6PdiZAqfiKI8Vpq/4R+v22
	 IclBaYq/Q5Sq4du2kTZkBBLD2u8s34gv3pjuri6zFVEWsxZt5Gi417tq68MAbayyCJ
	 p35MDVg98Na1A==
Date: Wed, 30 Dec 2026 13:03:26 -0600
From: Rob Herring <robh@kernel.org>
To: Xiang Wang <2502644103@qq.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] accel/ethosu: Do not call drm_sched_fini() on
 drm_sched_init() failure
Message-ID: <20261230190326.GB249558-robh@kernel.org>
References: <tencent_54D4F4595477BE2EDB02853412F780F86A0A@qq.com>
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
In-Reply-To: <tencent_54D4F4595477BE2EDB02853412F780F86A0A@qq.com>

On Mon, Dec 28, 2026 at 03:03:03PM +0800, Xiang Wang wrote:
> When drm_sched_init() fails, it already unwinds any resources it
> allocated (freeing sched_rq, clearing sched->sched_rq to NULL, and
> destroying its own submit workqueue) while leaving scheduler fields such
> as waitqueues and delayed work uninitialized.
> 
> Calling drm_sched_fini() after a failed drm_sched_init() operates on
> scheduler state that was never initialized (such as work items and
> waitqueues). It may also destroy an already released submit workqueue
> and dereference the NULL sched_rq pointer.
> 
> All other resources acquired earlier in ethosu_job_init() are devm-
> managed (sched_lock, threaded IRQ) or require no teardown
> (dma_fence_context_alloc()), so return the error directly without
> calling drm_sched_fini().
> 
> Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiang Wang <2502644103@qq.com>
> ---
> Testing notes:
> - Build-tested only on arm64 (W=1, zero warnings); verified against
>   drm_sched_init() / drm_sched_fini() in drivers/gpu/drm/scheduler/sched_main.c.
> - No Ethos-U hardware available locally.
> 
>  drivers/accel/ethosu/ethosu_job.c | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)

Please review the existing series from me that fixes this and more:

20261029-ethosu-fixes-v4-0-4aa25e22578e@kernel.org

Rob

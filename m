Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911566;
	b=g4BbignUBGgUG6vpT3PzvZ3fhLjeg0U059htWFN6Avz6NFnbjH8Za6uaq2EgvMC/qTGD
	 w5t47d9GrdQFwPGwACQ8JS4Ppj/0DqbF0eHnhabdAONp5tFakkIBght3QnPDzlXQFH7Bg
	 4z2+MVRlMsy/NJZo7v715jt0qwQ929e+vrXCIzdk/jN7g9tLNWEQdh5uU0QGsFWIUagag
	 f0E4N+dxfnOt2kfKMw9qg6rm85LzNQnBvdeNEr0qtwHCNoywdm5KgLIt+jacO3dZk3vA8
	 oGdDJIWCpAxoUOXVmZsCNRiYXBznl8Fh8OyzrX9GmTXFAvqh0/30U7MDbnNLXtiAu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911566;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RPwx9aUBh/VPexBj4aVpwHJYaZmYst1E1Vv2JwJkgcc=;
	b=cjGv2tnRO97JUOoK19XY4dP61Sh8obihYt6vaoTbomh4kgxTjWB8faoWKVDRqFy0GMIe
	 dvkMkSwxW3eucd6EpkkqhC3lZeEcg5UY7c0NZ67iwLS5wSmU+Mg9OBmF4CqkoZUydRlCC
	 nU7u3sKM/myfdIN0RJMwmY9uhSZSN8I5N7hP4mpna7+olIrzZ6AuzWzLrlRYKUt5wwdqz
	 x6VrxmMlGS4oii/vBguhb/li9AiIWR9gMO1vPem14NvsUFPsqZIXoRwe3QZUblF4reHZw
	 g61Qa4dJRMt8ygCDEXAA8Rch9tvqzXzbjI6au8AnQ4y7pLREGcSejPm1e49JbHeHzpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKLRXCtZ;
	arc=none smtp.remote-ip=91.218.175.135
Received: from mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BA9606A690
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BA9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TKLRXCtZ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SbFkouCs/OtwGBwCdI8vDIuUg8enVQ58iBsTUJYXLSs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796911562; v=1; x=1797516362;
 b=TKLRXCtZxX0qbGmXxjvxTwUBGT8AA+KIRqkM8u0enNDwHCX+TJLnh1spbGg/nAk8TXoXhBoK
 2PqCvbbeOJ+aPwOcAYyEsfDFZl9pHDI7FG+FuvTWaGyN35yqjGLiIZs1dmTsHXZm+s8sZDqUYbC
 ehitXztUf8wzH3eB+/BfEmJo=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0858b47c8b779bfc;
	Thu, 10 Dec 2026 14:06:02 +0000
X-Mizu-Trace-ID: 0858b47c8b779bfc
X-Migadu-Flow: FLOW_OUT
Message-ID: <6b867455-4ae5-4b85-abe9-378f2715c381@linux.dev>
Date: Thu, 10 Dec 2026 14:05:57 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: phy: micrel: init PTP state before registering
 the PHC
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, netdev@vger.kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, richardcochran@gmail.com, stable@vger.kernel.org
References: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 12:50, Yuanfu Xie wrote:
> lan8841_probe() publishes the PTP clock with ptp_clock_register() before
> initializing part of the state its callbacks use: ptp_priv->phydev, the
> tx queue, ptp_lock and seconds_lock are only set up after the
> registration returns. ptp_clock_register() makes /dev/ptpN available to
> userspace before it returns, so a clock_gettime() or ioctl() arriving in
> that window reaches lan8841_ptp_gettime64() while ptp_priv->phydev is
> still NULL (ptp_priv comes from a devm_kzalloc in kszphy_probe()) and
> ptp_lock is uninitialized.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified micrel module,
> probed on a virtual MDIO bus. A test module held the probe thread for
> 2 s right after ptp_clock_register() with a kretprobe and called
> clock_gettime() on the new /dev/ptp1 from userspace in that window:
> 
>   BUG: KASAN: null-ptr-deref in phy_write_mmd+0x2b/0x80
>   Read of size 8 at addr 00000000000004c0 by task trigger/87
>   CPU: 1 UID: 0 PID: 87 Comm: trigger Tainted: G        W  O        7.3.0 #1 PREEMPT(lazy)
>   Call Trace:
>    <TASK>
>    phy_write_mmd+0x2b/0x80
>    lan8841_ptp_gettime64+0x52/0x100 [micrel]
>    pc_clock_gettime+0x99/0xf0
>    __x64_sys_clock_gettime+0xda/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> phy_write_mmd() reads phydev->mdio.bus at offset 0x4c0 of a NULL
> phydev. On a kernel without KASAN the same read is an ordinary
> NULL-pointer dereference; only a KASAN kernel was run.
> 
> Move skb_queue_head_init(), the phydev assignment and the two lock
> initializations before the ptp_clock_info copy and ptp_clock_register().
> They need only ptp_priv and phydev, both ready at that point, and need
> no unwinding on failure, so the error paths are unchanged.
> 
> The ioctl paths for PTP_EXTTS and PTP_PEROUT additionally read
> ptp_priv->ptp_clock, which this patch does not touch; it is still
> assigned only after ptp_clock_register() returns.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Fixes: cafc3662ee3fe29a0027e0a947e6c6493cccaf60 ("net: micrel: Add PHC support for lan8841")

It has to be short format of hash, cafc3662ee3f

> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/net/phy/micrel.c | 12 ++++++------
>   1 file changed, 6 insertions(+), 6 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> micrel module built from an unmodified v7.3 source and probed on a
> virtual MDIO bus answering the LAN8841 PHY ID.  A test module held the
> probe thread for 2 s right after ptp_clock_register() with a kretprobe
> and called clock_gettime() on the new /dev/ptp1 from userspace in that
> window, producing the report above in 3/3 runs.  With this patch applied
> the same test gave no report in 1/1 run and clock_gettime() returned
> normally.  checkpatch --strict is clean.  The lan8841_probe() order is
> the same on master b83b037f934ea2bc, where the patch applies.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
> index ac3a12d0e088..4954e702a186 100644
> --- a/drivers/net/phy/micrel.c
> +++ b/drivers/net/phy/micrel.c
> @@ -6071,6 +6071,12 @@ static int lan8841_probe(struct phy_device *phydev)
>   		p->func = PTP_PF_NONE;
>   	}
>   
> +	/* Initialize the SW */
> +	skb_queue_head_init(&ptp_priv->tx_queue);
> +	ptp_priv->phydev = phydev;
> +	mutex_init(&ptp_priv->ptp_lock);
> +	spin_lock_init(&ptp_priv->seconds_lock);
> +
>   	ptp_priv->ptp_clock_info = lan8841_ptp_clock_info;
>   	ptp_priv->ptp_clock_info.pin_config = ptp_priv->pin_config;
>   	ptp_priv->ptp_clock = ptp_clock_register(&ptp_priv->ptp_clock_info,
> @@ -6084,12 +6090,6 @@ static int lan8841_probe(struct phy_device *phydev)
>   	if (!ptp_priv->ptp_clock)
>   		return 0;
>   
> -	/* Initialize the SW */
> -	skb_queue_head_init(&ptp_priv->tx_queue);
> -	ptp_priv->phydev = phydev;
> -	mutex_init(&ptp_priv->ptp_lock);
> -	spin_lock_init(&ptp_priv->seconds_lock);
> -
>   	ptp_priv->mii_ts.rxtstamp = lan8841_rxtstamp;
>   	ptp_priv->mii_ts.txtstamp = lan8814_txtstamp;
>   	ptp_priv->mii_ts.hwtstamp_set = lan8841_hwtstamp_set;

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>

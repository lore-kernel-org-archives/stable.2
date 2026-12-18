Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588497;
	b=cyoOjxykwNwTQd0N50Q5J7LiUsfVgEJ3qX8EqPdaC8Tih+guyQAXemtjB5y5MeOf/v86
	 uLMWBWxxYSnzXb08sd9cxxxd+/xs6gxH0bjc91tRk3K+zf9jq68+2qvbsqJSfsHSF4XDz
	 C43OZxPFbsieqjRSuHCxgRkhzy4bj/XKX34JyC2UMIq+XP0U5wNGg9TObx1PCKv0MW01j
	 CNmSZDlBOmZS/VEE1Ca1iqjB1aR6a0CkaRvuJvhkqg5/lp8EsoXPSeWrJ3WYh72x4iYm4
	 zl3zBTeTVJdsU37m6ZrRCb8f2B0BI5o63B7Raotn/dVrw/+fSYvFNFjXVnagyYraaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588497;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bT/sRxQC/SJYClZmdR87NN0WwYKuj8wRZBB9o4jLXkA=;
	b=kkag3E/oO6kRHaEI+u0sFAA+ZM0s4+8cGhEldh/7SemPbJJ2Ks1SPTBGuchYujIRH4ty
	 sSf02vV5T5iW4UouWFButY5uSpDv9UpqV1ByChDmvc1+hF5HZvRs/oKcz1cAAg/odO+7A
	 VezXIiBbfJb+mqRjYLSNnmeN+haz4RX9JNcljKFg5e/D7FxK8NQ1TTAsfaqaFEyTszyGT
	 2vBNs+bz611G0QmiaHGRTKy4Ei7UIkWZRBHj7DWnta7IZRlW4bY69ATYOn3rcCNF7bcpe
	 pQnHUw0Z7O2lFCHsoeTbjG1Q9OGhjbl0foXE893oy37W62GK3GAnNsRjCqeeIC2rPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3VzBHXv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033D2606A331;
	Fri, 18 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3VzBHXv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AFE1F000D9;
	Fri, 18 Dec 2026 10:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588496;
	bh=bT/sRxQC/SJYClZmdR87NN0WwYKuj8wRZBB9o4jLXkA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=P3VzBHXvPM/s0UAMbb64UhqMjsAMD75ySOigRKBBmP7NQZDhYHNLDdDGHwB4QLCNM
	 NxyE9Qi19WNc7l3vKHu22cYfZhGxr4MvmCoJk2R8hMFMBYeeIA6PkiBj1QspzU6QuN
	 Y1bWAqLWi0v8hlOhN3VTTtrzlcXcV07DOLVqGHRGqPfQpMiVAWk9Hu7D2RoHhwH3Vg
	 Ev2Yvc+Y6cWCg8TXC1lPBFPGYSLU5ZVtVYBSxdC1oqM2pKolJx7x8ElhTHueviWeAV
	 opqR7f8fYq1OzPArZzHzDRCbxuEcxz7gVfle6FTIovHXO/jjgAAAXM5XaKYQgRmGdG
	 DKTIVJmeg+1Jg==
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
Subject: Re: [PATCH 06/10] tee: optee: Initialise scan_bus_work in probe
 and cancel it on removal
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Rodrigo Zaiden <rodrigoffzz@gmail.com>, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-7-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-7-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.10274972375395680598.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4040; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=TmIRYQIZURutmaYDmUB4SRZjwSxX0qUNay6ZCLfLYoY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf+01l72Nlgw4+IkW1ZFofNRWRdSFCbOmFGxY11mi
 cwHSyf3jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZjIrY0M/3QTJN4UBmX+TXI8
 oqByqVv2yKklJ1Sywr/4zH3rGBKpvIaRYbNF3+tnZperle+47RFSCozYu+fGp2uM29+smnvjjo2
 1KRsA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> optee_open() lazily calls INIT_WORK() and schedule_work() on
> optee->scan_bus_work, and optee_remove_common() only cancels
> rpmb_scan_bus_work without cancelling scan_bus_work.  A pending or
> running optee_bus_scan() can therefore run concurrently with or after
> optee_remove_common(), causing a use-after-free or racing with
> optee_unregister_devices().
> 
> Initialise optee->scan_bus_work during probe in both the SMC and FF-A
> ABIs before registering the TEE devices, and call disable_work_sync()
> on it in optee_remove_common() and the probe error paths.
> 
> Fixes: cab4a9bc06fd ("tee: optee: Remove redundant custom workqueue")
> Closes: https://sashiko.dev/#/bug/linux-fc7bfa02-c690-44cf-81db-92f6e154fee6
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
>
> diff --git a/drivers/tee/optee/core.c b/drivers/tee/optee/core.c
> index a52c1f498b99..a42dc6b1704e 100644
> --- a/drivers/tee/optee/core.c
> +++ b/drivers/tee/optee/core.c
> @@ -86,7 +86,7 @@ int optee_get_revision(struct tee_device *teedev, char *buf, size_t len)
>  	return 0;
>  }
>  
> -static void optee_bus_scan(struct work_struct *work)
> +void optee_bus_scan(struct work_struct *work)
>  {
>  	WARN_ON(optee_enumerate_devices(PTA_CMD_GET_DEVICES_SUPP));
>  }
> @@ -144,7 +144,6 @@ int optee_open(struct tee_context *ctx, bool cap_memref_null)
>  		}
>  
>  		if (!optee->scan_bus_done) {
> -			INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
>  			schedule_work(&optee->scan_bus_work);
>  			optee->scan_bus_done = true;
>  		}
> @@ -198,6 +197,7 @@ void optee_remove_common(struct optee *optee)
>  	blocking_notifier_chain_unregister(&optee_rpmb_intf_added,
>  					   &optee->rpmb_intf);
>  	cancel_work_sync(&optee->rpmb_scan_bus_work);
> +	disable_work_sync(&optee->scan_bus_work);
>  	/* Unregister OP-TEE specific client devices on TEE bus */
>  	optee_unregister_devices();
>  
> diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
> index 702da7d98fbc..6d15b40f929c 100644
> --- a/drivers/tee/optee/ffa_abi.c
> +++ b/drivers/tee/optee/ffa_abi.c
> @@ -1165,6 +1165,8 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
>  	if (optee_ffa_protmem_pool_init(optee, sec_caps))
>  		pr_info("Protected memory service not available\n");
>  
> +	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
> +

Rather than in the middle, can you club this init with other
initializations above?

>  	rc = tee_device_register(optee->teedev);
>  	if (rc)
>  		goto err_unregister_devices;
> @@ -1185,6 +1187,7 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
>  	return 0;
>  
>  err_unregister_devices:
> +	disable_work_sync(&optee->scan_bus_work);
>  	optee_unregister_devices();
>  	if (optee->ffa.bottom_half_value != U32_MAX)
>  		notif_ops->notify_relinquish(ffa_dev,
> diff --git a/drivers/tee/optee/optee_private.h b/drivers/tee/optee/optee_private.h
> index 94a4f251f5cf..28c002585fd5 100644
> --- a/drivers/tee/optee/optee_private.h
> +++ b/drivers/tee/optee/optee_private.h
> @@ -362,6 +362,7 @@ int optee_cancel_req(struct tee_context *ctx, u32 cancel_id, u32 session);
>  #define PTA_CMD_GET_DEVICES_RPMB	0x2
>  int optee_enumerate_devices(u32 func);
>  void optee_unregister_devices(void);
> +void optee_bus_scan(struct work_struct *work);
>  void optee_bus_scan_rpmb(struct work_struct *work);
>  int optee_rpmb_intf_rdev(struct notifier_block *intf, unsigned long action,
>  			 void *data);
> diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
> index 51624443359b..c6d1aad7954d 100644
> --- a/drivers/tee/optee/smc_abi.c
> +++ b/drivers/tee/optee/smc_abi.c
> @@ -1908,6 +1908,8 @@ static int optee_probe(struct platform_device *pdev)
>  	if (optee->smc.sec_caps & OPTEE_SMC_SEC_CAP_DYNAMIC_SHM)
>  		pr_info("dynamic shared memory is enabled\n");
>  
> +	INIT_WORK(&optee->scan_bus_work, optee_bus_scan);
> +

ditto here.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

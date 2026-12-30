Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657937;
	b=UkYQwSZuvvuXzYAI02avUoysqrGedqxUI/u5DgKjPYkrCRGkzMA22NoE+pzrs1+L1eEk
	 2oCHG433alLs2/CmO33ICITxUFOmB5L7XtQozzPLZtjdpmb2NX3G+NPHnNcG4TKp03ny8
	 VKp1s040h3GiyM8gJz43B1Cj5qEyP/UQmeltP8fn/HU2hk2sRrsbDM88+hoH52eaX8IyT
	 Z9VmSTx3Pwt3vbK5NbWAgXtTpKJxUFnmn4kCB4w6tiJWju4IKZSBaPppTFobs7u2MqZ8r
	 MtXlUH9b9j7CBl5bd8qZuiIIX9IJmQc8XpQ0ms0pin79FcciMHk9/87JLCsroBKGQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
	b=1wjTvkcIQfZWGgsmn8SJgGz6CuB+/i/V/tPOr0ZIoiOGAKAHo3Yi5uPg6WGRz0FVN0Aa
	 ybsFxm3fGHzEbBsqFrDOB3TUXZtiisRHyLJiWtRL1Q4/+bXMNUFfPXFr98BbF1ukanWc2
	 43vr/7Fj1yUh4mFVTKn0q/vsQB/FK29TdytmPr9YppexfZSwAfJFhnuX3qNXyp7J876CL
	 xyxR+TvEVkbB+Y11Ck6Gm4vAiSjITy11GSJlPYwBTJjNBGpXBIODev1UClyvzzBaB6V2J
	 9ek/1KeuyHJVHLkkmoIWUk367j+kms8HuLbyjhmVgLJ818lLxZQdqUOhUfR0wusLkkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EED606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so64073625e9.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657935; x=1799262735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=IH60zhtE+vJywn/Wh82KUowNGWGyi3VkHeLiJW2TQ9cC2pO9OaULhZHi7eqVy7cwcH
         JGEuTCU6lNaM9g9EbkpEkeL3hPb/wgPsVOA/MmCw6xn8SXpKL/BU9V9X3x5Q7Rb30A2j
         Vb/lJ/ghhtpgKEvdoIaO4rdfEdypokIP8hB/nAUZdKDd22dMFxkokkyWjYBE6EFzZIx9
         v+RGfEmO7dj7xUPOMyBFB5Bzat06/FyummqrwZwFAe+SSWhDbAhxmv6GPgaPZGvnbMqd
         wnPhp/99NfBj9b1DPBTW7wPss4QI50w3z0/8rQrrREsR6W2xpCBzrJRfkOsZtChA70if
         saWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657935; x=1799262735;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=j2iZ8w/lapAE+qqPNrVPQ+E8zBR3J+PBacykuIVwoOuXMuQbHGBpOR/BzaT58H4/fC
         RBE+WSBLN+w/wc0cKNqBcrwjpH2Jxb990iY8Qw2j/EJSwm8AIugYvbhDj14SsOrrXko7
         XWcTfmUzRuG42cuNE3tWx8mb698i1wv87y3dV0Iu8nXvEM/c6s2GfdiqQ0OsNXPralho
         LBvxTAqAr3pmzHs2Akp8eBU+OIKG1u3Agd1ZWT37o7f/OKGlirAQGQ52quZQlDoCf/0Y
         RelowOqqXN3FXdCjzUUddV6NFPgMrTl0PmSkt0KN2r+0OtvxnLKiYjToqTfWWve5NkX1
         BHkw==
X-Forwarded-Encrypted: i=1; AL+hErFWD2V3lR1h72lALB+h+vxUr1z4HwVyfcDgvsiO4LUuU8iPm6X5/tA3FzBluVdgVzOY+Sy52WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLAy7g4Z9Gp2FMuuwxdK9pmwO+dHgRk04dGX6K2R2iObUWkeCO
	2zDR0xKrW7EUsCvCHroST2nOGIw7wVAdCdMr7xh4PqUaXLZR2eCxFdGz
X-Gm-Gg: AZFdTZfidiyHF/hnuvjRL60Jze0c5wggkDPBPRppGf/2OIHtsosP4O5Qml+tM1PJ2QR
	D/Cl8Pxbo5Len5icctYuoeeVrUQTOVikd5szOumBaDAppQOeVguKTO0ndQZl0yCH+/Bd2eYlWvx
	QeLF/JSbmH8d/UzhdmKiC4ZaCW1o/1lmKWekeNn7hcsryBPx9eG1WBSg1bSV/nn0R2gHadRPS0F
	Zs/XGwbTMnd0Wvj38d8bTp+/nErPfkqNUXQtslXWEdzmhsGBqoR3Ut0K3KD9N60fdn+/cDl62R7
	WRbPjYwuKdmjZunMBQNd56OEMCefcVtpgdO4W70QPfChWkn5d7e2qfsZGSJvFeJIEPzuUivymSA
	sWLx+cgURbI+uwPNqmTUoTg44a8uWUUSbiVeAQzGhJGmoaXpvWP0lCuR6Ap+0yCU94vU/Ws5DX2
	7eB0FJh8wqBN6h6mDk/23y7fXBxtJFPifFcIzecUpa8MC9Bk/LLVMbbfM9L/PJERrRgD9s9VCOf
	2nT9sUGbdVrTlsGVsQfbIHoIF5KYG++Glg8CC9n+5FXFgg/4EkYuX6SMBmXTYVUlen0c7aPRfGe
	8sAyu78aYOZGRZe3DAwhwnXJctWiCy5Ed2JdyQfiuuGxXyupU6ZHZST5s4YRi/74SG24YNkvcq+
	EpRdzMnSfWW0348N9V7usNYWWwLlCAjgqf8gbt9wOIiiCNGg=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr436621395e9.28.1798657934847;
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773? ([2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1074220795e9.2.2026.12.30.11.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Message-ID: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
Date: Wed, 30 Dec 2026 20:12:12 +0100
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
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure
 failure
To: luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261224040801.486-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin Luo,

thank you for finding this issue.

While your patch AFAICS fixes the bug in tcmu, we still can end up with 
a userspace process holding fd and mapping to an already unregistered 
uio device, blocking further attempts to configure tcmu again.

I'm wondering whether we better should wait in tcmu_open while 
tcmu_configure_device has not succeeded yet and then check in tcmu_open, 
whether configure was successful?
Therefore in tcmu_configure_device we could acquire udev->cmdr_lock 
before calling uio_register_device and release it after having checked 
the result of tcmu_send_dev_add_event, resetting e.g. mb_addr in case of 
error.
In tcmu_open while holding udev->cmdr_lock we can check for successful 
configuration (e.g. mb_addr is set). If the check fails, return -ENODEV 
and thus refuse the open.

Best regards,
Bodo Stroesser


On 24/12/2026 05:08, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>
> In tcmu_configure_device(), uio_register_device() exposes the UIO device
> before tcmu_send_dev_add_event() waits for userspace to handle
> TCMU_CMD_ADDED_DEVICE. Userspace can open and mmap the UIO device during
> this window, taking a reference on udev->kref via tcmu_vma_mapped().
>
> If tcmu_send_dev_add_event() then fails, the err_netlink path unregisters
> the UIO device and immediately calls vfree(udev->mb_addr) even though an
> active VMA still holds udev->kref. Unregistering UIO does not revoke
> existing VMAs, so a subsequent page fault in tcmu_vma_fault() calls
> vmalloc_to_page() on the freed mb_addr, gets NULL, and crashes in
> get_page(NULL). Skipping tcmu_release() after UIO unregistration also
> leaves udev->inode stale and TCMU_DEV_BIT_OPEN set.
>
> Unregister the UIO device before dropping the configure reference, clear
> udev->inode and TCMU_DEV_BIT_OPEN, and skip vfree(udev->mb_addr) when
> kref_read(&udev->kref) > 1 so active VMAs remain valid until unmapped
> (freed via tcmu_dev_kref_release() or on a subsequent configure). Keep
> freeing udev->data_bitmap (under udev->cmdr_lock) and info->name on
> err_netlink so configfs parameter updates continue to work once configure
> fails. Serialize tcmu_configure_device() with a TCMU_DEV_BIT_CONFIGURED
> flag to prevent concurrent enable writes from racing on udev->mb_addr
> cleanup or double-configuring the device, and return -EBUSY while an old
> VMA still holds a reference.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Only defer vfree(udev->mb_addr) when kref_read(&udev->kref) > 1; still
>    free udev->data_bitmap and info->name on err_netlink so configfs
>    parameter updates (max_data_area_mb, data_pages_per_blk,
>    cmd_ring_size_mb) remain allowed after a failed configure.
> - Serialize tcmu_configure_device() with TCMU_DEV_BIT_CONFIGURED
>    (test_and_set_bit_lock / clear_bit_unlock) so concurrent enable writes
>    cannot race on kref checks or vfree(udev->mb_addr).
> - Update Fixes tag to 7c9e7a6fe11c ("target: Add a user-passthrough backstore").
> - Fix Signed-off-by capitalization to Bin Luo.
>
>   drivers/target/target_core_user.c | 44 +++++++++++++++++++++++++++++--
>   1 file changed, 42 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f..4c5af81 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -123,6 +123,7 @@ struct tcmu_dev {
>   #define TCMU_DEV_BIT_BLOCKED 2
>   #define TCMU_DEV_BIT_TMR_NOTIFY 3
>   #define TCMU_DEV_BIT_PLUGGED 4
> +#define TCMU_DEV_BIT_CONFIGURED 5
>   	unsigned long flags;
>   
>   	struct uio_info uio_info;
> @@ -2214,9 +2215,30 @@ static int tcmu_configure_device(struct se_device *dev)
>   	size_t data_size;
>   	int ret = 0;
>   
> +	if (test_and_set_bit_lock(TCMU_DEV_BIT_CONFIGURED, &udev->flags))
> +		return -EBUSY;
> +
> +	/*
> +	 * If a previous configure attempt failed while userspace still held a
> +	 * mapping, defer re-enabling until all VMAs have been released.
> +	 */
> +	if (kref_read(&udev->kref) > 1) {
> +		ret = -EBUSY;
> +		goto err_configured;
> +	}
> +
> +	/*
> +	 * Pair with the release semantics of kref_put() in tcmu_vma_close()
> +	 * before freeing the ring buffer kept alive from a prior failed
> +	 * configure.
> +	 */
> +	smp_acquire__after_ctrl_dep();
> +	vfree(udev->mb_addr);
> +	udev->mb_addr = NULL;
> +
>   	ret = tcmu_update_uio_info(udev);
>   	if (ret)
> -		return ret;
> +		goto err_configured;
>   
>   	info = &udev->uio_info;
>   
> @@ -2306,17 +2328,34 @@ static int tcmu_configure_device(struct se_device *dev)
>   	return 0;
>   
>   err_netlink:
> -	kref_put(&udev->kref, tcmu_dev_kref_release);
>   	uio_unregister_device(&udev->uio_info);
> +	mutex_lock(&udev->cmdr_lock);
> +	udev->inode = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
> +	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> +	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	/*
> +	 * Userspace may still hold an mmap VMA referencing udev->mb_addr.
> +	 * Keep the ring buffer alive until the last VMA closes (freed via
> +	 * tcmu_dev_kref_release() or on a subsequent configure), while still
> +	 * freeing data_bitmap and info->name so configfs updates keep working.
> +	 */
> +	if (kref_read(&udev->kref) > 1)
> +		goto err_vzalloc;
> +	smp_acquire__after_ctrl_dep();
>   err_register:
>   	vfree(udev->mb_addr);
>   	udev->mb_addr = NULL;
>   err_vzalloc:
> +	mutex_lock(&udev->cmdr_lock);
>   	bitmap_free(udev->data_bitmap);
>   	udev->data_bitmap = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
>   err_bitmap_alloc:
>   	kfree(info->name);
>   	info->name = NULL;
> +err_configured:
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   
>   	return ret;
>   }
> @@ -2346,6 +2385,7 @@ static void tcmu_destroy_device(struct se_device *dev)
>   
>   	/* release ref from configure */
>   	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   }
>   
>   static void tcmu_unblock_dev(struct tcmu_dev *udev)

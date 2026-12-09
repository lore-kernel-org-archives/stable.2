Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816212;
	b=WS3YuzEdAA5HchCaKrstCvXlV5vEvD73JWii5pV7vPK4kYf96ZfdX0pgc4iTZ0jMbaTu
	 wQialzJP9fM+uBsSGpo+XosZZA2wmD5u5EawXfFbKnLUZRoc/ynNTz75xvLUudikovaSl
	 xsrJxviCfHJEBRajmcLpLbf64HmiyZ2ds9n2VvsMxM5Gorrl1EPTNYAXFeR+LJTAcQEkT
	 wYjDpID2tyeHeDEr+wJ/5V0QPKaeW6tnLZd82iz3l+N1kMhi4QLnuj6/UnCGIjCJmuDph
	 KEmjtEBrTKsOWQpy12G0vWySdktNLb5jrPIzrMkkBf9b/xGI9+hO+gprh6Ra5dYJFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816212;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ciDEnZhXUl+EISRTr1zXL53Vg0QjrH8MR+i94L+94YY=;
	b=a5j57HxMJIrXd8kBt4novB2P1HIHJtDhx26Rm7vNE0t7bAGdocGWjckUs3fWfKRuFVhf
	 wTkc07UwVXcXGBeK0Wv4p6PT3dFUlpf5bB8uCrp+VZ9wa3QAoGGIdpZ4Fl/uBcxGpR3LV
	 psrEnmtQ8iUdXERRoTE6SQFS5GFke26osT3qxJkvGlSesMOuynj1LGl55ZSnyfkG0l1mY
	 u2tNPV4c64R7OOHNpV2L4EGQZBrvEIqRFpaMd2hXFE0pwuqiaA7iy3pqNuhopUcV6SJrs
	 /XjsigQ3x5GsoBfBF5aChLLycBRmZKMevy8SCyF9GQpSN7/aHAIMeSEZubLW8OJYEVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzvMlKhM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD31606A31D;
	Wed,  9 Dec 2026 11:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzvMlKhM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F891F00A04;
	Wed,  9 Dec 2026 11:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816212;
	bh=ciDEnZhXUl+EISRTr1zXL53Vg0QjrH8MR+i94L+94YY=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=SzvMlKhMgOjG+Uayx1Wl6HOICgPEyzW30qvHn+UyvcWbaLG2Pw9Bmg5+yxuchinEK
	 BQvxjjix6Ov4rZinwx+mIWbNInB4KBj7G9hdpyesoxdIHcuUikE//dMJL2AFXn1GZf
	 AV89WDpjVs6xHszUljfsItPiU+r3AoQs0SJHS/4yKZsf9cvqHqQns5s0LqemB59Yn+
	 cusORT1oT9dJfu7KYsfSRf1cCwPlI8rNySwkMsC6qYrXhaHVUHBj44pkOKETJvqiRF
	 V0t7bt9TE948ZXU7D3gw/Ul/d8tNYz7riZ1lyp4mxNcHfk0aLP3Gcb4gvBXCowDdgr
	 rvWhDijG4iGOQ==
Message-ID: <fd54bc61-e41e-424c-a8ab-15eb08e5255e@kernel.org>
Date: Wed, 9 Dec 2026 19:36:48 +0800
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
Cc: chao@kernel.org, frank.li@vivo.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: flush s_error_work on early mount failures
To: Kirill Vanzha <vanzha.kirill@gmail.com>, jaegeuk@kernel.org
References: <20261130170615.150247-2-vanzha.kirill@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261130170615.150247-2-vanzha.kirill@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 01:06, Kirill Vanzha wrote:
> f2fs_fill_super() initializes s_error_work early, but the only
> flush_work() on the mount failure paths sits at the stop_ckpt_thread
> label.  Failure exits that jump to labels located after it in source
> order skip the flush while still freeing raw_super and sbi, a pending
> f2fs_record_error_work() can run afterwards and touch freed memory.
> 
> A crafted image with a single-segment checkpoint area and zero-length
> SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
> main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
> reads checkpoint pack 2 at cp_blkaddr + 512,
> f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
> f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
> s_error_work.  Both checkpoint packs are unusable, the mount fails
> with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
> still queued.
> 
> Flush s_error_work at free_sb_buf before raw_super and sbi are freed.
> Also move INIT_WORK() above read_raw_super_block(), the
> sb_set_blocksize() failure path jumps to free_sb_buf before the
> current INIT_WORK() site flushing a never-initialized work.  On these
> early failure paths no background threads are running and the error
> worker does not requeue itself, so a plain flush_work() is sufficient
> and preserves pending error recording.
> 
> Found by Linux Verification Center (linuxtesting.org) with Syzkaller.
> 
> Fixes: ca8b201f2854 ("f2fs: fix to avoid potential deadlock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kirill Vanzha <vanzha.kirill@gmail.com>
> ---
> The patch is based on the bugfix/common branch of the f2fs development
> tree:
> https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common
>  fs/f2fs/super.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 0cbcc1bc9c42..e300e5445641 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -5245,6 +5245,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  	init_f2fs_rwsem(&sbi->quota_sem);
>  	init_waitqueue_head(&sbi->cp_wait);
>  	spin_lock_init(&sbi->error_lock);
> +	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
>  
>  	for (i = 0; i < NR_INODE_TYPE; i++) {
>  		INIT_LIST_HEAD(&sbi->inode_list[i]);
> @@ -5268,7 +5269,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  		goto free_sb_buf;
>  	}
>  
> -	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
>  	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
>  	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
>  
> @@ -5702,6 +5702,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
>  	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);

Hi,

     stop_ckpt_thread:
         f2fs_stop_ckpt_thread(sbi);
    -    /* flush s_error_work before sbi destroy */
    -    flush_work(&sbi->s_error_work);
         f2fs_destroy_wq(sbi);
     free_devices:
    +    /*
    +     * f2fs_record_error_work() may access sbi->devs via
    +     * f2fs_hw_is_readonly(), so flush s_error_work before
    +     * destroying the device list.
    +     */
    +    flush_work(&sbi->s_error_work);
         destroy_device_list(sbi);

We should relocate flush_work() right after free_devices label, because if enqueue item
in the work, and goto free_devices label and call destroy_device_list(sbi), then sbi->s_ndev
is still old value (maybe 2), but sbi->devs is freed. Then it can be used in below path:

- f2fs_record_error_work
 - f2fs_commit_super
  - f2fs_hw_is_readonly
   - bdev_read_only(FDEV(i).bdev)  ---> FDEV(i) is freed.

If we goto free_compress_cache label or later labels, it should be safe, becuase sbi->s_ndev
is 0 by default.

Thanks,

>  free_sb_buf:
> +	/*
> +	 * s_error_work may be scheduled on early error paths that bypass
> +	 * stop_ckpt_thread's flush, make sure it is flushed before
> +	 * freeing raw_super
> +	 */
> +	flush_work(&sbi->s_error_work);
>  	kfree(raw_super);
>  free_sbi:
>  #ifdef CONFIG_DEBUG_LOCK_ALLOC


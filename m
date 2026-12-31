Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738619;
	b=a8fMeL1ff1iLdiITbtBKxUlXt5T8JA3ycGtwe9qMxxakza2BePhqRMoYKa3PBJKQgFCm
	 6dGRfnDDsKtjrzLY1EoIx7Jm5UrXOAf19LapE1EQA+g6nirOtOJWm6/CHoV/lwuh34A+h
	 wBzjSArVfmL1mPCnXg+Tkt5fwzRUIspA4TPig8JTfNFLLajnno7jApt6E9Cm2ANqk4gqN
	 EmIvn6aZXSuJROkkDtbi8zSNypRqcZOhUQcW9TYYj9UyEpp5VQz0ra8z/wV/1vnbuI73X
	 4mkG0rxJg6i4NygvP7l7neJ4vp89WUsBSO1sUzAd0PigZ4UbPF8fuVlPLhn9UQYvsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nGAghdzuCZBct39EdsWwJ6AJtwZKZi162qBzW17Uryw=;
	b=VCDC3iRaPgGE9iL/eSWMFsUEua7s9phe6JyqefPQOavOALDN6tt9mn46Py7KRSsB89ko
	 cojLvTCrVsa+ymWjSeDmHnv/XqYUENpR5pZsC/vZwa2t7lyfLKKYYhu3LfJNA+gk3x6um
	 7ONuov/u3R5gaAghPTM0hc9V88BufVW36Y59KFsTnsO3DF9Mim/1vHcQRCEBGZni7fR9L
	 YPb00iZOyB54GFPqPYc+KhIwyVLDN2sOHZBl3x/VhYiqGoP3OStoSsZc195kkD7+vifqX
	 CG0/inJuDSxposrmmh+8cMCfeeeNFOyk91wKjhpZkqIuuOe12EXHab/oPgTZbtg0MFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZZ1VXnB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678A2606A31F;
	Thu, 31 Dec 2026 17:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZZ1VXnB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A0301F000C4;
	Thu, 31 Dec 2026 17:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738619;
	bh=nGAghdzuCZBct39EdsWwJ6AJtwZKZi162qBzW17Uryw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TZZ1VXnBVkPshmcfldHwqvER736xL/CL2hQkfoeK72ZRDxbngEbfVDzq8tXk7C+5Q
	 N3S9X5LAv1oq0JXD4PiG3AK0HSDBqBwFj3vjlBD+Eri6IC9BSkxTVk20FG0n8D7Mae
	 b+wuC19ga/GGwm7ZwsJu1b0ZchUlgG0SjVQXs0IQe5GaDwFIwMlP1xabo3mj8zvEnb
	 pJCDg4nZxkiBVmjqU5a+dOLRJlyk3BxWbyez9YTWCP3DQGSuPrw/Ejj8K8+w/myx8o
	 MQ15kc53iGb4lPym/GBGY2un7MbH82yRefwZugct01SAvrf46XVdCWH3bI4/ZRHmwX
	 +tiJv0HYJP1yg==
Date: Thu, 31 Dec 2026 17:36:58 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: chao@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: honor norecovery for orphan cleanup
Message-ID: <20261231173432.dfcb9ac51374@kernel.org>
References: <20261227081448.3016569-1-shawnq1@163.com>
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
In-Reply-To: <20261227081448.3016569-1-shawnq1@163.com>

On 12/27, Shawn Shao wrote:
> The NORECOVERY option skips roll-forward recovery, but
> f2fs_need_recovery() checks for orphan inodes first and f2fs_fill_super()
> always cleans them up. On a read-only mount this can temporarily enable
> writes, update orphan metadata, and allow the changes to be checkpointed
> on unmount.
>
> Honor NORECOVERY before quota recovery checks and skip orphan cleanup when
> the option is set. Use the effective remount flags, reject a read-write

I remember the norecovery mount option was designed to skip the
roll-forward recovery only, not orphan.

> NORECOVERY remount before deferred superblock repair can write to disk,
> and validate remount options before the read-only shortcut. Clarify the
> difference between disable_roll_forward and norecovery in the mount
> option documentation.
>
> Fixes: 2d834bf9ac8e ("f2fs: support norecovery mount option")
> Cc: stable@vger.kernel.org
>
> Tested: build of fs/f2fs/super.o.
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
>  Documentation/filesystems/f2fs.rst |    8 ++-
>  fs/f2fs/super.c                    |   97 +++++++++++++++++++-----------------
>  2 files changed, 57 insertions(+), 48 deletions(-)
>
> diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
> index 55798421f2c45..fb333a342de0b 100644
> --- a/Documentation/filesystems/f2fs.rst
> +++ b/Documentation/filesystems/f2fs.rst
> @@ -123,9 +123,11 @@ gc_merge		 When background_gc is on, this option can be enabled to
>  			 GC operation when GC is triggered from a process with limited
>  			 I/O and CPU resources.
>  nogc_merge		 Disable GC merge feature.
> -disable_roll_forward	 Disable the roll-forward recovery routine
> -norecovery		 Disable the roll-forward recovery routine, mounted read-
> -			 only (i.e., -o ro,disable_roll_forward)
> +disable_roll_forward	 Disable roll-forward recovery. Orphan inode cleanup
> +			 is still performed and may update filesystem metadata.
> +norecovery		 Disable roll-forward and orphan inode recovery. Must be
> +			 mounted read-only; pending recovery data is left on disk.
> +			 A norecovery mount cannot be remounted read-write.
>  discard/nodiscard	 Enable/disable real-time discard in f2fs, if discard is
>  			 enabled, f2fs will issue discard/TRIM commands when a
>  			 segment is cleaned.
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 1071059f2cc22..344c86153e2b0 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -1506,9 +1506,12 @@ static int f2fs_check_opt_consistency(struct fs_context *fc,
>  {
>  	struct f2fs_fs_context *ctx = fc->fs_private;
>  	struct f2fs_sb_info *sbi = F2FS_SB(sb);
> +	unsigned int sb_flags = (sb->s_flags & ~fc->sb_flags_mask) |
> +				 (fc->sb_flags & fc->sb_flags_mask);
>  	int err;
>  
> -	if (ctx_test_opt(ctx, F2FS_MOUNT_NORECOVERY) && !f2fs_readonly(sb))
> +	if ((ctx_test_opt(ctx, F2FS_MOUNT_NORECOVERY) ||
> +	     test_opt(sbi, NORECOVERY)) && !(sb_flags & SB_RDONLY))
>  		return -EINVAL;
>  
>  	if (f2fs_hw_should_discard(sbi) &&
> @@ -2839,7 +2842,8 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
>  	struct f2fs_sb_info *sbi = F2FS_SB(sb);
>  	struct f2fs_mount_info org_mount_opt;
>  	unsigned long old_sb_flags;
> -	unsigned int flags = fc->sb_flags;
> +	unsigned int flags = (sb->s_flags & ~fc->sb_flags_mask) |
> +			      (fc->sb_flags & fc->sb_flags_mask);
>  	int err;
>  	bool need_restart_gc = false, need_stop_gc = false;
>  	bool need_restart_wb = false, need_stop_wb = false;
> @@ -2886,6 +2890,12 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
>  	}
>  #endif
>  
> +	default_options(sbi, true);
> +
> +	err = f2fs_check_opt_consistency(fc, sb);
> +	if (err)
> +		goto restore_opts;
> +
>  	/* recover superblocks we couldn't write due to previous RO mount */
>  	if (!(flags & SB_RDONLY) && is_sbi_flag_set(sbi, SBI_NEED_SB_WRITE)) {
>  		err = f2fs_commit_super(sbi, false);
> @@ -2895,50 +2905,12 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
>  			clear_sbi_flag(sbi, SBI_NEED_SB_WRITE);
>  	}
>  
> -	default_options(sbi, true);
> -
> -	err = f2fs_check_opt_consistency(fc, sb);
> -	if (err)
> -		goto restore_opts;
> -
>  	f2fs_apply_options(fc, sb);
>  
>  	err = f2fs_sanity_check_options(sbi, true);
>  	if (err)
>  		goto restore_opts;
>  
> -	/* flush outstanding errors before changing fs state */
> -	flush_work(&sbi->s_error_work);
> -
> -	/*
> -	 * Previous and new state of filesystem is RO,
> -	 * so skip checking GC and FLUSH_MERGE conditions.
> -	 */
> -	if (f2fs_readonly(sb) && (flags & SB_RDONLY))
> -		goto skip;
> -
> -	if (f2fs_dev_is_readonly(sbi) && !(flags & SB_RDONLY)) {
> -		err = -EROFS;
> -		goto restore_opts;
> -	}
> -
> -#ifdef CONFIG_QUOTA
> -	if (!f2fs_readonly(sb) && (flags & SB_RDONLY)) {
> -		err = dquot_suspend(sb, -1);
> -		if (err < 0)
> -			goto restore_opts;
> -	} else if (f2fs_readonly(sb) && !(flags & SB_RDONLY)) {
> -		/* dquot_resume needs RW */
> -		sb->s_flags &= ~SB_RDONLY;
> -		if (sb_any_quota_suspended(sb)) {
> -			dquot_resume(sb, -1);
> -		} else if (f2fs_sb_has_quota_ino(sbi)) {
> -			err = f2fs_enable_quotas(sb);
> -			if (err)
> -				goto restore_opts;
> -		}
> -	}
> -#endif
>  	/* disallow enable atgc dynamically */
>  	if (no_atgc == !!test_opt(sbi, ATGC)) {
>  		err = -EINVAL;
> @@ -2983,6 +2955,38 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
>  		goto restore_opts;
>  	}
>  
> +	/* flush outstanding errors before changing fs state */
> +	flush_work(&sbi->s_error_work);
> +
> +	/*
> +	 * Previous and new state of filesystem is RO,
> +	 * so skip checking GC and FLUSH_MERGE conditions.
> +	 */
> +	if (f2fs_readonly(sb) && (flags & SB_RDONLY))
> +		goto skip;
> +
> +	if (f2fs_dev_is_readonly(sbi) && !(flags & SB_RDONLY)) {
> +		err = -EROFS;
> +		goto restore_opts;
> +	}
> +
> +#ifdef CONFIG_QUOTA
> +	if (!f2fs_readonly(sb) && (flags & SB_RDONLY)) {
> +		err = dquot_suspend(sb, -1);
> +		if (err < 0)
> +			goto restore_opts;
> +	} else if (f2fs_readonly(sb) && !(flags & SB_RDONLY)) {
> +		/* dquot_resume needs RW */
> +		sb->s_flags &= ~SB_RDONLY;
> +		if (sb_any_quota_suspended(sb)) {
> +			dquot_resume(sb, -1);
> +		} else if (f2fs_sb_has_quota_ino(sbi)) {
> +			err = f2fs_enable_quotas(sb);
> +			if (err)
> +				goto restore_opts;
> +		}
> +	}
> +#endif
>  	/*
>  	 * We stop the GC thread if FS is mounted as RO
>  	 * or if background_gc = off is passed in mount
> @@ -3173,14 +3177,14 @@ static void f2fs_shutdown(struct super_block *sb)
>  #ifdef CONFIG_QUOTA
>  static bool f2fs_need_recovery(struct f2fs_sb_info *sbi)
>  {
> +	if (test_opt(sbi, NORECOVERY))
> +		return false;
>  	/* need to recovery orphan */
>  	if (is_set_ckpt_flags(sbi, CP_ORPHAN_PRESENT_FLAG))
>  		return true;
>  	/* need to recovery data */
>  	if (test_opt(sbi, DISABLE_ROLL_FORWARD))
>  		return false;
> -	if (test_opt(sbi, NORECOVERY))
> -		return false;
>  	return !is_set_ckpt_flags(sbi, CP_UMOUNT_FLAG);
>  }
>  
> @@ -5502,9 +5506,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
>  	quota_enabled = f2fs_recover_quota_begin(sbi);
>  #endif
>  	/* if there are any orphan inodes, free them */
> -	err = f2fs_recover_orphan_inodes(sbi);
> -	if (err)
> -		goto free_meta;
> +	err = 0;
> +	if (!test_opt(sbi, NORECOVERY)) {
> +		err = f2fs_recover_orphan_inodes(sbi);
> +		if (err)
> +			goto free_meta;
> +	}
>  
>  	if (unlikely(is_set_ckpt_flags(sbi, CP_DISABLED_FLAG))) {
>  		skip_recovery = true;

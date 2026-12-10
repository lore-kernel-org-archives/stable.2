Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886979;
	b=OjgGki9idsQbWYuz2MeqMSAUyaUWemJIgCkse9ng+sle31EJPR7h5C8wyGR9oKbKhQLM
	 3sHzUuPmAH2M/8fnMGvzgOsEs6L98cFMdnVxFBclhjOqPl67N/JmWqMIZazlpYzadahO8
	 ZAqSO1Izx3IooFZD8Tnk+2JntPcHgXUnACd1RbVchhX272iuP7i4mj8zu2ZqY5L6f5uYI
	 YGGCQxDxjuqWfB2mbEO5gN/+k1ULNmW6alCoIH+8M/XkUfKIyq0bUI6dGj7ETmUwqCr/p
	 AL+kPt/LbEUU0H9mFnpupwaJhmpCACxHFcSWsfYNE+6gP8svh9DztEBnVCPPd53g4xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886979;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fC/db8lsTipThkb5Ua41p9I8yRriutvCrLuBZspU3jU=;
	b=fQFEKJ2sHZYBlALicWyMQoOz5RgmOGesBF8XUR0SsEHuGFFCeaW2PYXwzKSh+4DtGA6B
	 XmjDtVyJ9y/oPPd+Jkzcs6fTlH3R663+gxKY2hz3QtZ73nI5vGrGseX6QRg4QU4kObHz4
	 BCyrcE8nwv6KD4AlqREwJEz6b8qGtBOZ35I/DmDQn3YdlI5UjkhUnyvq5rj1/Elb3Ovu7
	 M1Yxq/dPN3Ixa4woFLJxDXNDOA37lNAYAb2YUzWRLVWR8qryG9X0DG7hfn2WmncPSCATB
	 QxLN6rOE+E5UIBDNoQ35AeMc0w/JMp/6+tIbOLwgTow0KUIG9gP3QUS7hEC7Sods/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMKPOf1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C640606A31D;
	Thu, 10 Dec 2026 07:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMKPOf1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE52B1F00936;
	Thu, 10 Dec 2026 07:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886978;
	bh=fC/db8lsTipThkb5Ua41p9I8yRriutvCrLuBZspU3jU=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=TMKPOf1EgKtGIKPxXmbXUP4C2dt56UQOLsxU+dOuzk3cZ3UKM9he2esJWrV5Uc7h3
	 HvfGnPRWdQSKZM/UW0dsyPKvuUT02aF3HTnhNadBGmbBAe0qkYlaKuaPvNuDhJg5QQ
	 6rEF+tjdXLU9hdpafqDy4zcccXmqj7pQU30ej+NXGkeFJY9C3SL3rXMkCd0bXgR6qX
	 MQqa9hac0wjPcF9EXUEV4/uAlVvbHCabz5FK0LRJKwRSe3+jlZOs7PRrTYUVKL93Jm
	 Pzh19bT3mozrsSojPiv7qcYVpXo3NDV/tvcbs5Fwqxal4byqabCltorN9frtbodZ/o
	 1ZF0csr/xNEYg==
Message-ID: <fa52aeae-e3f9-473a-ad1e-f47512a3b3c9@kernel.org>
Date: Thu, 10 Dec 2026 15:16:16 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] f2fs: reject non-directory parent inode during
 dentry recovery
To: Cheng Yongkang <teel4res@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261026105042.1148554-1-teel4res@gmail.com>
 <20261026105042.1148554-2-teel4res@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261026105042.1148554-2-teel4res@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/26/26 18:50, Cheng Yongkang wrote:
> recover_dentry() takes i_pino from the on-disk inode and uses the
> resulting inode as the directory for __f2fs_find_entry() and
> f2fs_add_dentry().  A crafted image can set i_pino to a regular or
> special inode; the recovery code does not check S_ISDIR() and then
> writes a dentry into a non-directory inode, extending its i_size and
> changing its directory-only metadata.
> 
> Reject the record with -EFSCORRUPTED and mark the filesystem for fsck:
> 
>   F2FS-fs (loop0): recover_dentry: ino 4 is not a directory
>   F2FS-fs (loop0): Cannot recover all fsync data errno=-117
> 
> Fixes: d624c96fb324 ("f2fs: add recovery routines for roll-forward")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
> ---
>  fs/f2fs/recovery.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/fs/f2fs/recovery.c b/fs/f2fs/recovery.c
> index 54b524660..3e8054324 100644
> --- a/fs/f2fs/recovery.c
> +++ b/fs/f2fs/recovery.c
> @@ -209,6 +209,13 @@ static int recover_dentry(struct inode *inode, struct f2fs_cached_block *entry,
>  	}
>  
>  	dir = fsync_entry->inode;
> +	if (!S_ISDIR(dir->i_mode)) {
> +		f2fs_err(F2FS_I_SB(inode),
> +			 "%s: ino %u is not a directory", __func__, pino);
> +		set_sbi_flag(F2FS_I_SB(inode), SBI_NEED_FSCK);

Needs to add f2fs_handle_error(sbi, ERROR_CORRUPTED_INODE) to record error into
superblock as a hint for later fsck?

Thanks,

> +		err = -EFSCORRUPTED;
> +		goto out;
> +	}
>  	err = init_recovered_filename(dir, inode, raw_inode, &fname, &usr_fname);
>  	if (err)
>  		goto out;


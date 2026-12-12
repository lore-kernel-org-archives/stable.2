Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062676;
	b=lJCjGs320cFtAKOs37SuXotE2rdcoArR3wMb0DgX2+csGFJeUrmTCr37wv25Fgxt47Vy
	 bD9bCjCc0nKP/U0UgM6BM8xrnbKp5Th1MQU0L6oF4zkOcxenGOQJAOLENlg4F9Zr8aIUj
	 JnE0ZeCpk/MmuoTIK8IvWptewXKIXs6sNBRuUvc6sXLgdAJlTcVYj/FdZ6aQc7r0HUx9B
	 dQ9ObZQjqG6nHbDY4EVo2Q/G288kkFnmI21mTA7XLzuu+Fm12MGp/+K/dqFgJUXo7UguB
	 LQO/kssaWuocCjCeA2EvQOGUlkBvN5yWfSQgCfOP+KC6cvL5QeAwu3vLjClaGMr73lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062676;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hNnzzpLFgTn6r1w5aiKhEAL/ihmn5GQgbfDIxDuewVk=;
	b=EzyFGD9TzBO6iiZBtDhrHW2H32acTOWGJ7W2sWSA5dhdt1FhMSXrfKXhfgFrV3FLKN1G
	 2myZL8Edr61dAQQXD5I/FO66T08+m0ZFJwKVEiVJj8INUF+v7GMvOhQzFC2sddCoksEwK
	 Wo5jeIg1zNzfIBr3Mc7W6ID361GKsAGTIlYvxpZAQPEsHJr1xk7niBr9mVLmrPEoWzAdH
	 knaKAzq9TyKBK09jG5GhHxKKz3Ca+zQLrNZwlix2UBsxDO+RAkH9YHoDanDdC4sqhvxCe
	 u+oQXz62/elZNqS8JExd2x0wWXQfXgm8WEbtf8KVWh3uj+NGsgddDrf3VT7w/iKuskg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwtw1bV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD713606A31A;
	Sat, 12 Dec 2026 08:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwtw1bV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615AB1F00936;
	Sat, 12 Dec 2026 08:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797062676;
	bh=hNnzzpLFgTn6r1w5aiKhEAL/ihmn5GQgbfDIxDuewVk=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Kwtw1bV80Tj67Z6h1fgoEGrtgKBgtSRaWmyE0l15ZMIViARAn3V/SlbCYKM78eDVu
	 NG2p32sI/m3f9chadxZFKKNFrbt6WVukWpSelyCSOSzTbjiVGpOiCZtgwWFPKVdKYQ
	 Rp9pVk/zNqBzaLhH638AW/QRWtmA1oJXGt0lDO/odref9ELFy8MvdyHszWXvMYUAUX
	 tS3AZxeFZ3yQy+olgp08lwv6PnSygQ8WuSC2SvpzSB9usEemmgbdbZlfOPkMg+inu/
	 SpEoqXwVRAsc7ZNH75xJBc+xqEj1ztSOuBCNylBBBxeFYrdQPDNT0QYHyo8J7rkgWd
	 igFH//OpTj66g==
Message-ID: <8435fa35-e3f5-4a8d-a940-7aaa579a2883@kernel.org>
Date: Sat, 12 Dec 2026 16:04:33 +0800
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
Cc: chao@kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] f2fs: don't hide a failed symlink rollback
To: Yifei Chu <yifeichu24@gmail.com>, linux-f2fs-devel@lists.sourceforge.net
References: <20261211124813.719943-1-yifeichu24@gmail.com>
 <20261211124813.719943-3-yifeichu24@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261211124813.719943-3-yifeichu24@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 20:48, Yifei Chu wrote:
> When page_symlink() or fscrypt_encrypt_symlink() fails, the inode is
> already linked and the dentry instantiated, so f2fs_symlink() calls
> f2fs_unlink() to take the name back.  The return value is discarded.
> 
> f2fs_unlink() can fail on that path: f2fs_cp_error() (-EIO),
> f2fs_dquot_initialize(), a failing f2fs_find_entry(), or
> f2fs_acquire_orphan_inode() running out of orphan inode slots (-ENOSPC).
> When it does, the directory entry may stay behind, pointing at an inode
> whose symlink body was never written, and nothing tells the caller that a
> name was left over.
> 
> Observed on 7.2.4 with the f2fs fault injection points FAULT_PAGE_GET and
> FAULT_ORPHAN set so that page_symlink() fails with -ENOMEM and
> f2fs_acquire_orphan_inode() fails with -ENOSPC: symlink(2) failed with
> -ENOMEM, the entry was still present after a remount, and readlink(2) on
> it failed.
> 
> Keep the error of the operation that failed -- that is what the caller
> asked about -- and log the failed rollback.  d_drop() runs for both
> outcomes on purpose: d_instantiate_new() binds the inode to the dentry
> before the rollback, which makes it a positive dentry, so even a
> successful rollback leaves a dentry that no longer matches the directory.
> d_drop() makes the next lookup look the entry up again.
> 
> Fixes: a6be014e1d28 ("f2fs: fix error path of ->symlink")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
> ---
>   fs/f2fs/namei.c | 13 ++++++++++++-
>   1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
> index 4f93e1e..451a0ed 100644
> --- a/fs/f2fs/namei.c
> +++ b/fs/f2fs/namei.c
> @@ -717,7 +717,18 @@ err_out:
>   		if (IS_DIRSYNC(dir))
>   			f2fs_sync_fs(sbi->sb, 1);
>   	} else {
> -		f2fs_unlink(dir, dentry);
> +		int unlink_err = f2fs_unlink(dir, dentry);
> +
> +		/*
> +		 * The dentry is positive after d_instantiate_new().  Drop it so
> +		 * the next lookup rechecks the directory entry after the
> +		 * rollback attempt.
> +		 */
> +		if (unlink_err)
> +			f2fs_warn(sbi,
> +				  "%s: failed to roll back symlink (ino=%llx, err=%d)",
> +				  __func__, inode->i_ino, unlink_err);
> +		d_drop(dentry);

Can you please rebase the code to last dev branch?

Thanks,

>   	}
>   
>   	f2fs_balance_fs(sbi, true);


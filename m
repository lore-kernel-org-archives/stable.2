Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886752;
	b=vPv5BWRhANTguq3k6B3/6oXXX+xoMbpRdy9pt5J2LpxCc25TCAfKgE+n8hw/HGtiywAm
	 qhjqgIm7RSa/+gcvJQGJXzfVSs+YBGr2kpPlyhq6GT1FX9yyTVBs4K4pCpXe5UT06t5Vg
	 ip0dElReIJhwWWrbuQSFbeBuiyTxTj7L+yYZ5D0zEWdwjIiFtQbpSRCrHmxFXAKI+YFYl
	 jNpEH1ef+Tj3kkf3EqzMJIn1aesDm10fd2Tcpz049/T5TI0O3PCXiRGrOqOVPgRKIqyTp
	 eoxkQZ0YrAnAatNfWx9mkvzKczkfdY63UduprfJyT2nEsxKN+d2joFam5oM1JXMXtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886752;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EuYf/jnm2B7/DaQF42joHxlNZ55sy1mpGoQ2Yine3CY=;
	b=KDjFjdE1NPfGf/ZXYsOtZKh1VbmgcwIScHezs8CW2BemN4T+YkZ0xYvyUA3QZs2GL7uD
	 OKmoW70Gqm59rslAnwQkb3nDUmUg3UEJzUEa5FyfpAb58E1qaQ8r+1NljKXkOpD5RCVBc
	 T/SSxEsrof+g8r9NSDp6fBwno/RsQf1gCAy2E8dUIArikUUptEbM9pfg6LbPQaCYRX3s9
	 YSv2VBSG8EXrepFziuTsXMnVKxWQ8EZaCQPE8EK+ixBNcPMZ6+L62vzwJbMBcJp8VzvDO
	 Fi/2aTSBAmJkWw0kK8dPCWc1PTG58AqfIPM0I4MtqNdpWkGkyI4f9/JmnOdUDd4E+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VELJtWr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AF0606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VELJtWr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2915D1F0092B;
	Thu, 10 Dec 2026 07:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886752;
	bh=EuYf/jnm2B7/DaQF42joHxlNZ55sy1mpGoQ2Yine3CY=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=VELJtWr3muerKaAfrKGllwrYa9cQPxjNDLL2mRDKIry0cIeH0XF7oO0eNEzENYxRV
	 QHiKoMGrQ9q9E7J/3NH2/pQdW0QqACHXEzDqWOwgtx0TZZlEUNbD02nuOGGltrhbfO
	 sTWz37OCc5ggc+m43NkFP2hj9jmBlwE6YxB2rnyLPvd+llKkmdvX4Lay7DJTiFMLHB
	 1sNrP6C2fA9WgbANBZCtFwf4/KiarhLLtAKOAkZyIn0WfdGyAZfbcU/JMlRrK9zrKO
	 is53p0OBu+b/zICv0d2sLLZ3ARH7/DfOB2c6JNRyOH5nq7PFGEdeNLJYlOFKAXITWg
	 +b0x6mAhzwpCw==
Message-ID: <30c84826-253b-410d-b9bc-371da7eb6c4f@kernel.org>
Date: Thu, 10 Dec 2026 15:12:28 +0800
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
Cc: chao@kernel.org, jaegeuk@kernel.org, daeho43@google.com,
 stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: disallow size-changing truncation on atomic files
To: bo cao <treebacker@foxmail.com>, linux-f2fs-devel@lists.sourceforge.net
References: <tencent_13F84AEDEBCC170BE121ADA2D44EA69CEA07@qq.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <tencent_13F84AEDEBCC170BE121ADA2D44EA69CEA07@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/30/26 15:30, bo cao wrote:
> ftruncate() (and open() with O_TRUNC) does not go through ->write_begin,
> so it bypasses the COW inode and modifies the original inode directly:
> it updates i_size and releases the original inode's blocks in
> [new_size, old_size) while the file is in atomic write mode.
> 
> 06dfe4a7eb69 ("f2fs: disallow mmap write and data-modifying fallocate on
> atomic files") rejected mmap stores and data-modifying fallocate for
> exactly this reason, but the truncation path slipped through: the
> ATTR_SIZE branch of f2fs_setattr() has no f2fs_is_atomic_file() check
> (compression, device aliasing and pinned files are all checked there,
> but not atomic).
> 
> Consequences observed with a reproducer (Ubuntu 7.3.0-9-generic, arm64):
> fill [0, 1MB) with a non-zero per-page pattern (page pg filled with
> the byte (pg | 0x50), so page 24 reads 0x58), fsync, and verify the
> baseline: 946176 non-zero bytes in [100KB, 1MB).  Then
> F2FS_IOC_START_ATOMIC_WRITE, rewrite [100KB, 1MB) with the byte 0xB1
> (goes to the COW inode), then ftruncate(fd, 100KB).  The
> ftruncate succeeds (it is not rejected) and:
> 
> - On F2FS_IOC_ABORT_ATOMIC_WRITE, f2fs_abort_atomic_write() restores
>   i_size to fi->original_i_size (1MB) while the blocks in
>   [100KB, 1MB) have already been released.  Note that
>   f2fs_i_size_write() skips f2fs_mark_inode_dirty_sync() and
>   FI_AUTO_RECOVER for atomic files, further persisting the damage.
> 
> - On F2FS_IOC_COMMIT_ATOMIC_WRITE, __f2fs_commit_atomic_write()
>   computes the commit length from the truncated i_size_read(inode)
>   (25 pages) and silently drops the 231 dirty COW pages beyond it,
>   breaking the all-or-nothing atomicity.
> 
> Reproducer output:
> 
>   abort:   i_size=1048576, nonzero bytes in [100KB,1MB): 946176 -> 0,
>            fiemap@100KB: no extent
>   commit:  i_size=102400, range [100KB,1MB) past EOF, 231 dirty COW
>            pages silently dropped, first 25 pages of original data intact
> 
> After the abort, the final state of the file can be verified directly
> with stat and hexdump:
> 
>   $ stat /tmp/a12-mnt/f
>     File: /tmp/a12-mnt/f
>     Size: 1048576         Blocks: 200        IO Block: 4096   regular file
>   Device: 7,0     Inode: 4           Links: 1
> 
>   $ hexdump -s 0x18ff0 -n 0x30 /tmp/a12-mnt/f
>   0018ff0 5858 5858 5858 5858 5858 5858 5858 5858
>   0019000 0000 0000 0000 0000 0000 0000 0000 0000
>   *
> 
> stat: the inode claims Size=1048576 (1MB) but holds only
> Blocks=200 * 512B = 100KB of physical blocks.  hexdump: 0x18ff0 is the
> tail of page 24, the last live page (its pattern byte is 0x58 =
> pg24|0x50); from 0x19000 (= 100KB exactly) the file reads as zeros.
> The boundary falls exactly at 100KB -- 924KB of data silently gone,
> with no extent behind it.
> 
> Note that the file is not sparse: the [100KB, 1MB) range was filled
> with non-zero patterns, fsync'ed, and read back (946176 non-zero
> bytes) before the atomic write started.  The zeros after the abort
> are lost data, not holes -- unlike a sparse file, where the extent
> table legitimately records never-written ranges as holes.
> 
> The committed file shows the mirror-image damage: every step succeeds
> (the 231 pwrites, the ftruncate, the commit ioctl), yet the file ends
> up identical to one that was never written to beyond 100KB:
> 
>   $ stat /tmp/a12-mnt/f2
>     File: /tmp/a12-mnt/f2
>     Size: 102400          Blocks: 200        IO Block: 4096   regular file
>   Device: 7,0     Inode: 6           Links: 1
> 
>   $ hexdump -s 0x19000 -n 0x100 /tmp/a12-mnt/f2
>   0019000
>   (no output -- 0x19000 is exactly EOF; the range does not exist)
> 
> Found by extracting the invariant of 06dfe4a7eb69 and diffing all 24
> f2fs_is_atomic_file() call sites (none in the setattr/truncate path)
> against operations that modify the original inode while bypassing
> ->write_begin; ftruncate() is the only uncovered entry point.  The
> analysis was assisted by an LLM and confirmed at runtime by the
> reproducer above.
> 
> Reject size-changing truncation on atomic files, mirroring the
> fallocate check added by 06dfe4a7eb69.  Return -EOPNOTSUPP like
> fallocate does.  f2fs_setattr() covers ftruncate(), truncate() and
> open(O_TRUNC) alike.

Hi Bo Cao,

Thanks for the patch.

I think we'd better to keep expand truncation for SQLite to avoid break
the existing logic like below patch did:

https://lore.kernel.org/linux-f2fs-devel/20261201110842.1825797-12-chao@kernel.org

For "post EOF" bug, I have a separated patch to resolve it.

https://lore.kernel.org/linux-f2fs-devel/20261207111801.3397360-8-chao@kernel.org

How do you think?

Thanks,

> 
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-f2fs-devel/20261010024133.2444761-1-daeho43@gmail.com/
> Signed-off-by: bo cao <treebacker@foxmail.com>
> ---
>  fs/f2fs/file.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index e2c0f5083313..5ed1f3176f70 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1165,6 +1165,9 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
>  			F2FS_BLK_TO_BYTES(sbi, fi->i_cluster_size)))
>  			return -EINVAL;
>  
> +		if (f2fs_is_atomic_file(inode))
> +			return -EOPNOTSUPP;
> +
>  		if (f2fs_is_pinned_file(inode)) {
>  			/*
>  			 * It may break section-aligned fallocate recovery


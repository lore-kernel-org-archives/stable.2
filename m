Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094743;
	b=HR/OE6PhhOSEgcQRaF5pJ4fUyaU1gduZWtbZWOY8FBPOWlvUp77cnHob35+zIpqa3OgE
	 Pd7A61K8FLna1e9hC65luPI0KMNrz5NhkK9K4ecobhYeEPSCSO/WqSYPge4PlDcr9/8aL
	 O1lSQtwWjdDAwrbylCew/56vVfe27dcoePNjUcP6XNY5aaG637Y3wbAn2pAutNbtPhypX
	 ein3MO05IjKAxO0TJNZrvcJAlZm8ikb/MpclXl5PbElj/9dBu4Q9Dp9pUS8jclYPyROV+
	 OSse3XtLIpHpwbs5VdIcXMLRdSNCEK1Aq/r66Oim9TlSDkN/D9uYTVmrGgTTV6v8eLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094743;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MEbDu3ew//ETFZ7eiVkSTgQgeTK5eR0a6R2XdLHTW34=;
	b=JEbQUDJZQT1mCZabrzOJobZTXqYc+Ox/+SoIB1H9IdBbmHmSOWWzqlSDjTcZ5ikFMv7O
	 c6UuYEpHVdqh1NqeWK3s4vOFOHUI4835qaAplj6KS3WWu7BUZBXG3QRtp5gIjt96YHVo1
	 LS3wyslZ2WGWLuzeKVqUbZ/J/NDwniz2cqsEqJt6SmFBpmYkmU8pf51cVy4eaTyOACvuJ
	 t7V63l9SH6MoRqcfyNIS4mm37Ekn9XH61pZomsoebfnBEVV9Hqi0rcTffj7lXnBt4a356
	 wt2QBpNWDPSfJIjfFcIKjiSnzY5//2YUIhQLrZhsYmUO9/ifegozwOmRTcwqS6cs8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XIyrRjLo;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73225606A31A;
	Sat, 12 Dec 2026 16:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73225606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XIyrRjLo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=MEbDu3ew//ETFZ7eiVkSTgQgeTK5eR0a6R2XdLHTW34=;
	b=XIyrRjLoMdyxJG8mAYyNX9gaysDGF9smabasx5Ns08iCXoEHf3zThIi8VYaQ0n
	I/M6l/P/vCo3o5HgccliS4y44KylyaMcDaJRxYY4h0K9kXxzYo/0HyzqFRkTQQ4a
	FIBOLIU3Xrq+yaWZmRJnjKEpVll3RIfRRMOnsJ1OWzGeE=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB3qCcufR1rn3NELg--.24030S2;
	Sun, 13 Dec 2026 00:58:24 +0800 (CST)
Message-ID: <4a3302cf-41bc-4d79-8c92-e7f23de61a9e@163.com>
Date: Sun, 13 Dec 2026 00:58:22 +0800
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
Subject: Re: [PATCH v7] ntfs: zero up to a page that a shared mapping makes
 writable
To: Zhan Xusheng <zhanxusheng1024@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ernest.borowski.git@proton.me, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, zhanxusheng@xiaomi.com
References: <20261212090157.2034968-1-zhanxusheng1024@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261212090157.2034968-1-zhanxusheng1024@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgB3qCcufR1rn3NELg--.24030S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3tF15Ar13WrW7GryftF4kXrb_yoWkuw4rpr
	9I9anxGrZIv34UCrnaqw1qqayFg3s5Gr4UCryfCw17u3s5trn0gFW5KrWruFWxJrZ3Aw10
	qF4q93ykGr1DZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Us6pQUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hKNWGsdfTJXBgAA3F



在 2026/12/12 17:01, Zhan Xusheng 写道:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> A write fault on a page of a shared mapping moves the initialized size
> to the end of that page.  If the page starts past the initialized size,
> nothing zeroes the range in between.  With clusters larger than a page,
> the allocated tail of the old last cluster then reads back whatever the
> disk held.
> 
> For example, with 64K clusters, write 4K to a new file, map it 4M
> MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M.
> After msync() and a remount, [4K, 64K) holds old disk contents.
> 
> Zero the gap with ntfs_extend_initialized_size() before the fault, as a
> write does.  The fault does not hold i_rwsem, so an O_DIRECT read could
> read the gap from disk once the initialized size covers it.  Write the
> zeroes back first, and check the writeback error sequence taken before
> the zeroing, since a direct read that writes them back and fails clears
> AS_EIO.  mmap() of a shared writable range extends the initialized size
> without i_rwsem too, so do the same there.
> 
> A truncate can lower the file size after the fault looked at it, so
> check the size again under the invalidate lock.
> 
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
> v7, on Sashiko's review of v6:
> - Report a write-back error that nobody has seen yet to the fault or
>    mmap() that writes the zeroes back, and mark it seen there.  v6
>    marked it seen first and dropped it: after a failed background
>    write-back, fsync() on a file opened later returned 0.  Now that
>    mmap() fails with -EIO and a later store goes through.
> - Keep the page of the fault in the page cache.  v6 dropped it, so
>    each store past the gap faulted twice.  63 stores 1M apart into a
>    64M file: 774 and 813 ms with v6, 296 and 385 ms with v7, on 4K and
>    64K clusters, with 63 and 0 major faults.  This also removes the
>    addition of PAGE_SIZE that could overflow.
> - Rebased on Ernest's end-of-file folio patches, now in ntfs-next.
>    Their two calls pass false.
> - Not changed:
>    - The read of the initialized size can still tear on 32-bit, as
>      most stores to it do not take size_lock.  A torn read can only
>      skip the zeroing, which is what happens without this patch.
>      Hongling's size_lock series puts the stores under the lock.
>    - mmap() still writes the zeroes back under mmap_lock.  Without
>      the extension in mmap(), the write-back moves into the faults.
>    - Capping a direct read at the initialized size it saw first would
>      cover the direct read, but not a failed write-back of the zeroes,
>      Baolin's case on v3.
> 
> v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
> v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/
> v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
> v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
> v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
> v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/
> 
> Tested in a VM on ntfs-next d885b1f17f38 with the free space filled
> with a pattern first.  With 64K clusters, 0 old bytes for the example,
> for a direct read racing the store or mmap(), and for Baolin's failed
> write-back, where the store gets SIGBUS.  The truncate race leaves
> 65536, and 200 gapped writes do no write I/O.  mmap, fsx, insert and
> collapse range, aio, partial O_DIRECT and the short write cases match
> the base.  No lockdep or KASAN reports.
> 
>   fs/ntfs/file.c  | 26 +++++++++++++++++++++---
>   fs/ntfs/inode.c | 53 ++++++++++++++++++++++++++++++++++++++++++-------
>   fs/ntfs/inode.h |  4 ++--
>   3 files changed, 71 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a041108cecf8..af8acebff8b41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1164,13 +1164,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>   		ret = ntfs_expand_for_write(ni, end);
>   		if (!ret && NInoNonResident(ni) && !NInoCompressed(ni) &&
>   		    end > old_init_size)
> -			ret = __ntfs_extend_initialized_size(vi, pos, end);
> +			ret = __ntfs_extend_initialized_size(vi, pos, end, false);
>   		filemap_invalidate_unlock(vi->i_mapping);
>   		if (ret < 0)
>   			goto out;
>   	} else if (NInoNonResident(ni) && !NInoCompressed(ni) &&
>   		   end > old_init_size) {
> -		ret = ntfs_extend_initialized_size(vi, pos, end);
> +		ret = ntfs_extend_initialized_size(vi, pos, end, false);
>   		if (ret < 0)
>   			goto out;
>   	}
> @@ -1211,6 +1211,8 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
>   	struct inode *inode = file_inode(vmf->vma->vm_file);
>   	struct address_space *mapping = inode->i_mapping;
>   	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
> +	loff_t pos, init_size;
> +	unsigned long flags;
>   	int err;
>   	vm_fault_t ret;
>   
> @@ -1229,6 +1231,24 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
>   		file_update_time(vmf->vma->vm_file);
>   	}
>   
> +	/*
> +	 * Making the page writable moves the initialized size up to its end.
> +	 * If the page starts past the initialized size, zero what lies between
> +	 * first, as a write there would, or the tail of the last initialized
> +	 * cluster becomes readable with whatever the disk held.
> +	 */
> +	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
> +	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
> +	init_size = NTFS_I(inode)->initialized_size;
> +	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
> +	if (NInoNonResident(NTFS_I(inode)) && pos > init_size) {
> +		err = -EIO;
> +		if (!NVolShutdown(NTFS_I(inode)->vol))
> +			err = ntfs_extend_initialized_size(inode, pos, pos, true);
> +		if (err)
> +			goto out_error;
> +	}
> +
>   	/*
>   	 * Serialize against truncate/fallocate which hold the lock
>   	 * exclusively while invalidating pagecache and changing extents.
> @@ -1271,7 +1291,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
>   			   from + desc->end - desc->start);
>   
>   		if (NTFS_I(inode)->initialized_size < to) {
> -			err = ntfs_extend_initialized_size(inode, to, to);
> +			err = ntfs_extend_initialized_size(inode, to, to, true);
>   			if (err)
>   				return err;
>   		}
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..250a61c095f1c 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -2608,7 +2608,7 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
>    * The caller must hold @vi's mapping invalidate lock.
>    */
>   int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -				   const loff_t new_size)
> +				   const loff_t new_size, bool flush)
>   {
>   	struct ntfs_inode *ni = NTFS_I(vi);
>   	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
> @@ -2633,20 +2633,53 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
>   		goto out;
>   
>   	if (!NInoCompressed(ni)) {
> +		/*
> +		 * Another flush of the range, such as a direct read, can
> +		 * clear AS_EIO before this one checks it, so check against
> +		 * the error sequence.
> +		 */
> +		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
> +		bool did_zero = false;
> +
>   		/*
>   		 * Zeroing skips holes, so discard cached uninitialized bytes
>   		 * before making them visible to writes or shared mappings.
> +		 * A fault or mmap() makes nothing past @new_size visible, and
> +		 * the page of the fault holds zeroes, so keep it.
>   		 */
> -		clear_size = max_t(loff_t, i_size_read(vi), new_size);
> +		clear_size = flush ? new_size :
> +			     max_t(loff_t, i_size_read(vi), new_size);
>   		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
>   
>   		if (old_init_size < offset) {
>   			err = iomap_zero_range(vi, old_init_size,
>   					       offset - old_init_size,
> -					       NULL, ntfs_seek_iomap_next,
> +					       &did_zero, ntfs_seek_iomap_next,
>   					       &ntfs_iomap_folio_ops, NULL);
>   			if (err)
>   				goto out;
> +			/*
> +			 * A direct read that is not excluded by i_rwsem and has
> +			 * already flushed the page cache would read the gap from
> +			 * disk once the initialized size covers it.
> +			 */
> +			if (flush && did_zero) {
> +				err = filemap_fdatawrite_range(vi->i_mapping,
> +							       old_init_size,
> +							       offset - 1);
> +				filemap_fdatawait_range_keep_errors(vi->i_mapping,
> +						old_init_size, offset - 1);
> +				/*
> +				 * This reports an earlier error nobody has seen
> +				 * yet as well, and marks it seen, so that the
> +				 * next fault does not fail on it again.
> +				 */
> +				if (!err)
> +					err = errseq_check_and_advance(
> +						&vi->i_mapping->wb_err, &since);

Hi Xusheng,
    Thanks for the patch.
    Here errseq_check_and_advance() reports the writeback error to the
caller and marks mapping->wb_err as seen, but 
filemap_fdatawait_range_keep_errors()
leaves AS_EIO/AS_ENOSPC set in mapping->flags. Unlike
file_check_and_advance_wb_err(), calling errseq_check_and_advance()
directly does not clear those legacy bits,so the next caller that goes
through filemap_check_errors() hits a stale error.

    On v7 over d885b1f17f38 with 64K clusters, after [0, 4K) is fsynced
and a gap flush fails in page_mkwrite() with SIGBUS,turning off
fail_make_request and doing an O_DIRECT pread() of [0, 4K) fails once
with -EIO before the second read succeeds.

    Could we use filemap_fdatawait_range() here instead while still
taking the return value from errseq_check_and_advance()?
    That clears AS_EIO/AS_ENOSPC once the error is handled here, while a
concurrent direct read clearing AS_EIO still cannot hide the failure
from __ntfs_extend_initialized_size(), and already-open fds still see
the error via wb_err on fsync().

    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> +				if (err)
> +					goto out;
> +			}
>   		}
>   	}
>   
> @@ -2658,12 +2691,18 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
>   }
>   
>   int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -				 const loff_t new_size)
> +				 const loff_t new_size, bool flush)
>   {
> -	int err;
> +	int err = 0;
>   
>   	filemap_invalidate_lock(vi->i_mapping);
> -	err = __ntfs_extend_initialized_size(vi, offset, new_size);
> +	/*
> +	 * A page fault or mmap() looks at the file size without the lock, so
> +	 * a truncate may have shrunk the file since: don't initialize past it.
> +	 */
> +	if (new_size <= i_size_read(vi))
> +		err = __ntfs_extend_initialized_size(vi, offset, new_size,
> +						     flush);
>   	filemap_invalidate_unlock(vi->i_mapping);
>   	return err;
>   }
> @@ -4189,7 +4228,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
>   		 * invalidate lock.
>   		 */
>   		ret = __ntfs_extend_initialized_size(vi, pos + count,
> -				pos + count);
> +				pos + count, false);
>   		modified |= ni->initialized_size != old_init_size;
>   		if (!ret)
>   			ret = ntfs_attr_fallocate(ni, pos, count, true);
> diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
> index f8bb90376846d..8930a0f3fb10d 100644
> --- a/fs/ntfs/inode.h
> +++ b/fs/ntfs/inode.h
> @@ -381,9 +381,9 @@ static inline void ntfs_commit_inode(struct inode *vi)
>   
>   int ntfs_inode_sync_filename(struct ntfs_inode *ni);
>   int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -				   const loff_t new_size);
> +				   const loff_t new_size, bool flush);
>   int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -		const loff_t new_size);
> +				 const loff_t new_size, bool flush);
>   void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
>   struct folio *ntfs_get_locked_folio(struct address_space *mapping,
>   		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);
> 
> base-commit: d885b1f17f3892fc1a065ddb7399d70e71b3c85e


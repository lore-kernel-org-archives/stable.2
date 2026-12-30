Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611438;
	b=axcU/KpbXVc+0xfyTl/kPXmTXhMJfwOgfuw05oBfHJfXnVmkVL6fizZdeFE1U45SOfql
	 wtVUnW/Hdwn0FOM3Lj7hBzLB+yEn4tPNHPOj1GN64yGr7hAPbDL3ivooiqtNLYAAvvJLF
	 B861NX+oQT1bPsvdGIB2m11VFrx/t9Y9hJqObTWrSIjn195H43syMK9iO2AOt9K1zkox9
	 ehhgjT9WWuJr27HIHYgl2fohhacO2oNtrDmmCTxNtLc/muvdiuMCB2f1bNjWxIZk1X2fk
	 N6rasRR5DAL6JdPfWTjA9/137AOlxF6syyPbxgsjzbCjKqjJavml/qKgWJ8t9xKn2qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611438;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=EmjAdeI0WWYpqrDxOiZ3CnBIVxRDGrVf6wkPiAKmxb8=;
	b=v36GDhJJOr/NBs5DHViWB2Buma7alxYXM/bD7dLAsUn/loMozESJE8Wpdcu5IvHz1Shc
	 F7ww3i3GUeplHShaHP/woQhGvebJVFQc+HKZaxDSe8S0HeofausPbshOJhYbwHxWwT5nN
	 /i/s1ndrnRfe7ukTOfUVZKK3Zt3Ct9W3EaIULgiGS2IhTGqf6x+QXVMhBjwZi73Aq+zuD
	 g7FY7hU5ocmbQ1P41T+LVOVVrkHBVOW8au95u9XFUx1Q3u1ZDxf3HoOBIt7zj+nvrDYNc
	 x+tAqf0J74eGWgvTZRdovPolPMOQlSl+2W8XoX3e4aBHlcTayXtyy7wXbgyq7u3ys7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BBUErNs8;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7679606A688;
	Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7679606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BBUErNs8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=EmjAdeI0WWYpqrDxOiZ3CnBIVxRDGrVf6wkPiAKmxb8=;
	b=BBUErNs8Tm2+SDx9DN4ZABRiMggsm2l/SEYxEBOSf3f4lfnSxOtYpqoBBgZCFn
	LmhTjcidNibuyqgiVR6DK+FZ90LptETv1zrUT/nPPE3NDQM/WbVqVu/5Cx0nuubQ
	HR9YOUG05uURu7HrTnOs8mF+5u9iGpqNpILNco5DXRdDA=
Received: from [IPV6:2409:8900:18f3:3cfd:f4a:2a87:7e08:22fc] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnj6jOoTRrEtHxOg--.30384S2;
	Wed, 30 Dec 2026 14:16:48 +0800 (CST)
Message-ID: <c2cc3793-a467-473a-a81d-b28d083f532b@163.com>
Date: Wed, 30 Dec 2026 14:16:46 +0800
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
Subject: Re: [PATCH v10 1/2] ntfs: zero up to a page that a shared mapping
 makes writable
To: Zhan Xusheng <zhanxusheng1024@gmail.com>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ernest.borowski.git@proton.me, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, zhanxusheng@xiaomi.com
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
 <20261229141230.1692015-2-zhanxusheng1024@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261229141230.1692015-2-zhanxusheng1024@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDnj6jOoTRrEtHxOg--.30384S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3tF15GF13tFWfCFW3Jw45GFg_yoWkCFy5pr
	9IkrnxG3y3X3srGrnaqw1qqayFg34kGrWUC345Cw17Z3yktr1DKF4DtrZ5uFWxJrZ3A3Z0
	qF4qkwsrC3WYv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Us2-5UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hCET2s0odALoAAA30



在 2026/12/29 22:12, Zhan Xusheng 写道:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> A write fault on a shared mapping moves the initialized size to the end
> of the page without zeroing the gap before it.  With 64K clusters, write
> 4K to a new file, map it 4M, ftruncate() it to 4M and store at 2M: after
> a remount, [4K, 64K) holds old disk contents.
> 
> Zero the gap first, as a write does, but stop short of a cluster that is
> not allocated yet: the fault allocates and zeroes that one itself.
> 
> The fault that allocates a cluster does not always zero all of it.  With
> clusters larger than a page, a concurrent fault on a later page of the
> cluster could move the initialized size over pages that nobody zeroed,
> so take the invalidate lock exclusively for such a fault.

Hi Xusheng,
    The exclusive lock does what this says.  With 64K clusters and two
threads storing at 64K and 72K of one unallocated cluster, the base
kernel leaves old disk contents in [68K, 72K) in 16 to 25 of 60 rounds,
and with this patch in none.
    On Sashiko's first point, the window is between
ntfs_cluster_unallocated() and iomap_page_mkwrite().  Writeback does not
take the invalidate lock, so it can turn a delayed-allocation run into
real clusters in between.  ntfs_cluster_unallocated() saw LCN_DELALLOC
and took the cluster for unallocated, so nothing zeroed [cluster start,
pos); the fault then finds the cluster allocated, balloc stays false, the
edge in ntfs_dio_zero_range() is skipped, and
ntfs_attr_set_initialized_size() still moves the initialized size over
the gap.  It needs a pwrite() into the same cluster first and the
writeback landing in that window, so it may be part of what the cover
still sees with pwrite().
    Would a second look at the cluster after ntfs_attr_map_cluster() be an
option, so that a page which is not at the cluster start zeroes [old
initialized size, pos) when it did not allocate the cluster itself?
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.
> 
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   fs/ntfs/file.c  | 83 ++++++++++++++++++++++++++++++++++++++++++++++---
>   fs/ntfs/inode.c | 68 ++++++++++++++++++++++++++++++++++++----
>   fs/ntfs/inode.h |  5 +--
>   3 files changed, 143 insertions(+), 13 deletions(-)
> 
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ab3cf142a005..0e68214b8af4 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1182,13 +1182,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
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
> @@ -1224,11 +1224,25 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>   	return ret;
>   }
>   
> +static void ntfs_page_mkwrite_unlock(struct address_space *mapping,
> +				     bool exclusive)
> +{
> +	if (exclusive)
> +		filemap_invalidate_unlock(mapping);
> +	else
> +		filemap_invalidate_unlock_shared(mapping);
> +}
> +
>   static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
>   {
>   	struct inode *inode = file_inode(vmf->vma->vm_file);
>   	struct address_space *mapping = inode->i_mapping;
>   	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
> +	struct ntfs_volume *vol = NTFS_I(inode)->vol;
> +	loff_t pos, init_size, limit;
> +	unsigned long flags;
> +	bool extended = false, exclusive = false;
> +	int unallocated;
>   	int err;
>   	vm_fault_t ret;
>   
> @@ -1247,16 +1261,75 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
>   		file_update_time(vmf->vma->vm_file);
>   	}
>   
> +	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
> +retry:
>   	/*
>   	 * Serialize against truncate/fallocate which hold the lock
>   	 * exclusively while invalidating pagecache and changing extents.
>   	 */
> -	filemap_invalidate_lock_shared(mapping);
> +	if (exclusive)
> +		filemap_invalidate_lock(mapping);
> +	else
> +		filemap_invalidate_lock_shared(mapping);
> +
> +	/*
> +	 * Making the page writable moves the initialized size up to its end.
> +	 * If the page starts past the initialized size, zero what lies between
> +	 * first, as a write there would, or the tail of the last initialized
> +	 * cluster becomes readable with whatever the disk held.  Check under
> +	 * the lock: the rollback of a failed write can lower the initialized
> +	 * size.  Past the end of the file, iomap_page_mkwrite() fails the
> +	 * fault.
> +	 */
> +	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
> +	init_size = NTFS_I(inode)->initialized_size;
> +	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
> +	limit = 0;
> +	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
> +	    pos + PAGE_SIZE > init_size && pos < i_size_read(inode)) {
> +		unallocated = ntfs_cluster_unallocated(inode, pos);
> +		if (unallocated < 0) {
> +			err = unallocated;
> +			goto out_unlock;
> +		}
> +		/* see ntfs_init_size_limit() */
> +		limit = unallocated ? round_down(pos, vol->cluster_size) : pos;
> +
> +		/*
> +		 * A fault that allocates a cluster does not zero it if its page
> +		 * is the first of the cluster and past the initialized size.  A
> +		 * concurrent fault on a later page would then move the
> +		 * initialized size over the pages between, so keep it out.
> +		 */
> +		if (unallocated && vol->cluster_size > PAGE_SIZE && !exclusive) {
> +			filemap_invalidate_unlock_shared(mapping);
> +			exclusive = true;
> +			goto retry;
> +		}
> +	}
> +	if (limit > init_size) {
> +		ntfs_page_mkwrite_unlock(mapping, exclusive);
> +		/* lowered again meanwhile: let the fault be retried */
> +		if (extended) {
> +			sb_end_pagefault(inode->i_sb);
> +			return VM_FAULT_NOPAGE;
> +		}
> +		err = ntfs_emergency_state(vol);
> +		if (!err)
> +			err = ntfs_extend_initialized_size(inode, pos, pos, true);
> +		if (err)
> +			goto out_error;
> +		extended = true;
> +		goto retry;
> +	}
> +
>   	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
> -	filemap_invalidate_unlock_shared(mapping);
> +	ntfs_page_mkwrite_unlock(mapping, exclusive);
>   	sb_end_pagefault(inode->i_sb);
>   	return ret;
>   
> +out_unlock:
> +	ntfs_page_mkwrite_unlock(mapping, exclusive);
>   out_error:
>   	sb_end_pagefault(inode->i_sb);
>   	return vmf_error(err);
> @@ -1295,7 +1368,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
>   			   from + desc->end - desc->start);
>   
>   		if (NTFS_I(inode)->initialized_size < to) {
> -			err = ntfs_extend_initialized_size(inode, to, to);
> +			err = ntfs_extend_initialized_size(inode, to, to, false);
>   			if (err)
>   				return err;
>   		}
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 33b23d66a99b..a6357f675a6d 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -2646,11 +2646,48 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
>   	return 0;
>   }
>   
> +/*
> + * Is the cluster that holds @pos still without clusters on disk, a hole or a
> + * delayed allocation?  Return 1 if so, 0 if not, or a negative error.
> + */
> +int ntfs_cluster_unallocated(struct inode *vi, loff_t pos)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	struct runlist_element *rl;
> +	s64 lcn;
> +
> +	down_write(&ni->runlist.lock);
> +	rl = ntfs_attr_vcn_to_rl(ni, ntfs_bytes_to_cluster(ni->vol, pos), &lcn);
> +	up_write(&ni->runlist.lock);
> +	if (IS_ERR(rl))
> +		return PTR_ERR(rl);
> +	return lcn < 0;
> +}
> +
> +/*
> + * How far a write fault may initialize: a fault allocates a cluster and
> + * zeroes it only after the runlist shows it, so no part of an unallocated
> + * cluster may be below the initialized size by then.
> + */
> +static loff_t ntfs_init_size_limit(struct inode *vi, loff_t size)
> +{
> +	struct ntfs_volume *vol = NTFS_I(vi)->vol;
> +	int ret;
> +
> +	if (!ntfs_bytes_to_cluster_off(vol, size))
> +		return size;
> +
> +	ret = ntfs_cluster_unallocated(vi, size);
> +	if (ret < 0)
> +		return ret;
> +	return ret ? round_down(size, vol->cluster_size) : size;
> +}
> +
>   /*
>    * The caller must hold @vi's mapping invalidate lock.
>    */
>   int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -				   const loff_t new_size)
> +				   const loff_t new_size, bool fault)
>   {
>   	struct ntfs_inode *ni = NTFS_I(vi);
>   	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
> @@ -2678,8 +2715,11 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
>   		/*
>   		 * Zeroing skips holes, so discard cached uninitialized bytes
>   		 * before making them visible to writes or shared mappings.
> +		 * A fault makes nothing past @new_size visible, and its own
> +		 * page holds zeroes, so keep it.
>   		 */
> -		clear_size = max_t(loff_t, i_size_read(vi), new_size);
> +		clear_size = fault ? new_size :
> +			     max_t(loff_t, i_size_read(vi), new_size);
>   		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
>   
>   		if (old_init_size < offset) {
> @@ -2700,12 +2740,28 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
>   }
>   
>   int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -				 const loff_t new_size)
> +				 const loff_t new_size, bool fault)
>   {
> -	int err;
> +	int err = 0;
>   
>   	filemap_invalidate_lock(vi->i_mapping);
> -	err = __ntfs_extend_initialized_size(vi, offset, new_size);
> +	/*
> +	 * A write fault looks at the file without this lock, so a truncate
> +	 * may have shrunk it since, or made it resident: don't initialize
> +	 * past the end or a resident attribute.
> +	 */
> +	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi)) {
> +		loff_t size = new_size;
> +
> +		/* see ntfs_init_size_limit() */
> +		if (fault)
> +			size = ntfs_init_size_limit(vi, new_size);
> +		if (size < 0)
> +			err = size;
> +		else
> +			err = __ntfs_extend_initialized_size(vi,
> +					min(offset, size), size, fault);
> +	}
>   	filemap_invalidate_unlock(vi->i_mapping);
>   	return err;
>   }
> @@ -4246,7 +4302,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
>   		 * invalidate lock.
>   		 */
>   		ret = __ntfs_extend_initialized_size(vi, pos + count,
> -				pos + count);
> +				pos + count, false);
>   		modified |= ni->initialized_size != old_init_size;
>   		if (!ret)
>   			ret = ntfs_attr_fallocate(ni, pos, count, true);
> diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
> index f8bb90376846..a18b2afd7c34 100644
> --- a/fs/ntfs/inode.h
> +++ b/fs/ntfs/inode.h
> @@ -381,9 +381,10 @@ static inline void ntfs_commit_inode(struct inode *vi)
>   
>   int ntfs_inode_sync_filename(struct ntfs_inode *ni);
>   int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -				   const loff_t new_size);
> +				   const loff_t new_size, bool fault);
> +int ntfs_cluster_unallocated(struct inode *vi, loff_t pos);
>   int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
> -		const loff_t new_size);
> +				 const loff_t new_size, bool fault);
>   void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
>   struct folio *ntfs_get_locked_folio(struct address_space *mapping,
>   		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);


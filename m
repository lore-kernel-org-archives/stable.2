Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709055;
	b=lxr3mXI//dDuM4rnEcdLPgjpviMuwCGbJ4UCNm3Ym+BnqZvfqXnBbq6O/fNQHyYgZ6b7
	 qTbtbTLO/4yp8xR47zDcMcCC3nWQ53nx6GqpXCsIEMYHoaAT1rNh01kyGPWChnR7QXdpG
	 wfEnBwxc8DjGr1zb/MmrtllQ3Z2I2ykPu8ronYAugF7KIe5w+PcaTm6o6p/8ISgs18q0K
	 z8USQt2y6tsSqzclEIysRofzY3rhcGxoBBWmLBEI4fJ7bi0DyVUU1rx0TbzqOEJ86sD+e
	 ItbEjEof0Gmz3A53MheIDvv5r0F+G1VCTJ6IwhlzG5zVS1HPARBrVXaKD4FrrXi1WQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709055;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=5wdqLgrOb/oDJZvuca3YquYRp/Q7DK7XMCPJhlhFgTA=;
	b=uOwlR/3THAUOoVZXQSMlvEQ8LpG/YzmR926mzPFrcjxpQwZGQf/BE2KkFOAp2dUXtoXm
	 CDeDe29Df7JUqW+C2TGGRqjZ9NwWCA7CA+YE4UOwXtqOmB9INHzAZT2dEgGs5ibpREd03
	 ZNsh0NtZemj9pdz5xrxxZGxKlQkk+/jfiRoK9TOeMmHtrgaWc0wGawX6JpxC6sARX3XVT
	 OFMXqM8qUDoytmE2+XChNQNXqxiX4Etyrnf+csQ7Dox0/4yU3lv9m+5tmTcgTM0x7400K
	 Jy/9XxYQ0ILCBRloq8pBo4+/pkf5ks6Wpg+b1SthkO0kz9hMlc6mkeubduIs+rZvy8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FzChwE3f;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C666606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FzChwE3f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=5wdqLgrOb/oDJZvuca3YquYRp/Q7DK7XMCPJhlhFgTA=;
	b=FzChwE3frd7fB3aaoA/29KkKptDYvrpm3GkuAkxuU8M0wI+BYrE2ZyCXVTibiA
	WlxXbJsQymSsLsPXgio0eRgA+pKAIo1TLDIZsm1spxqtw9c/B3T0wRm/5VkB2/pF
	90CW8VNKl8hUG2AAVfNj1LRA4E12TWhUZu57ubWb43VcU=
Received: from [IPV6:2409:8900:1a97:b353:811f:ee8:12a9:71f0] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3l3ylmhdrTNHBNA--.39409S2;
	Tue, 08 Dec 2026 13:50:31 +0800 (CST)
Message-ID: <c9f4b22b-ac16-48d0-b390-483e58615483@163.com>
Date: Tue, 8 Dec 2026 13:50:29 +0800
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
Subject: Re: [PATCH] ntfs: write new sizes before freeing clusters when
 shrinking
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3l3ylmhdrTNHBNA--.39409S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JrW3Ww4rCF4rXw18tw43KFg_yoW3XFW7pr
	ZxCr9xt3saqwnrKrnxt3W0q3WF9w1rKryjv345GF1xCa9Y9w1xWF9rK3yrWrWIyrZ8J3Z8
	tFWDJw47WFZ0vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gdwO2sXmqcB8QAA3X



在 2026/12/8 10:30, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_non_resident_attr_shrink() first frees the clusters past the new
> size and writes the smaller allocated size to the attribute record.
> After that, it allocates a new search context and looks up the attribute
> record to write the data and initialized sizes. If that allocation or
> lookup fails, the record is left with the old data size larger than the
> new allocated size. After a remount, the inode is rejected as corrupt
> with -EIO, and ntfsck reports the corruption. A truncate reaches this
> path through ntfs_setattr_size(), and a failed buffered write through
> ntfs_write_rollback().
> 
> Write the new data and initialized sizes to the attribute record before
> freeing the clusters. If freeing the clusters fails afterwards, the
> attribute is left with more clusters than its data size needs, which is
> valid. Drop the page cache past the new size after the size update and
> before freeing the clusters. Because a failure can now happen after the
> data size changed, make ntfs_setattr_size() restore the inode size from
> the data size in the record instead of the old size, as
> ntfs_write_rollback() already does.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c | 113 +++++++++++++++++++++++++++++++------------------------
>   fs/ntfs/file.c   |   7 +++-
>   2 files changed, 69 insertions(+), 51 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 54335472048..89a4ca63353 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4480,6 +4480,53 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>   
>   	if (first_free_vcn < 0)
>   		return -EINVAL;
> +
> +	/*
> +	 * Write the new sizes before freeing the clusters past them.  A
> +	 * failure after that leaves the attribute with more clusters than its
> +	 * size needs, which is valid.  Freeing first left the old data size
> +	 * above the new allocated size when the size update failed, and the
> +	 * inode then failed to load as corrupt.
> +	 */
> +	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
> +	if (IS_ERR(ctx)) {
> +		ntfs_error(vol->sb, "%s: Failed to get search context", __func__);
> +		return PTR_ERR(ctx);
> +	}
> +
> +	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
> +			       CASE_SENSITIVE, 0, NULL, 0, ctx);
> +	if (err) {
> +		if (err == -ENOENT)
> +			err = -EIO;
> +		ntfs_debug("Eeek! Lookup of first attribute extent failed.\n");
> +		goto put_err_out;
> +	}
> +
> +	/* Update data and initialized size. */
> +	ni->data_size = newsize;
> +	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
> +	if (newsize < ni->initialized_size) {
> +		ni->initialized_size = newsize;
> +		ctx->attr->data.non_resident.initialized_size = cpu_to_le64(newsize);
> +	}
> +	mark_mft_record_dirty(ctx->ntfs_ino);
> +	ntfs_attr_put_search_ctx(ctx);
> +
> +	/* Update data size in the index. */
> +	if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
> +		NInoSetFileNameDirty(ni);
> +
> +	/*
> +	 * Drop any page-cache folios that now lie beyond the shrunk
> +	 * attribute. The clusters backing them are freed below and the
> +	 * runlist truncated, so leaving stale dirty folios around makes a
> +	 * later writeback map a vcn past the new allocation, which fails with
> +	 * -ENOENT and loses the write.
> +	 */
> +	if (!pagecache_truncated)
> +		truncate_inode_pages(VFS_I(ni)->i_mapping, newsize);
> +
>   	/*
>   	 * Compare the new allocation with the old one and only deallocate
>   	 * clusters if there is a change.
> @@ -4551,63 +4598,29 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
>   			up_write(&ni->runlist.lock);
>   	}
>   
> -	/* Get the first attribute record. */
> -	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
> -	if (IS_ERR(ctx)) {
> -		ntfs_error(vol->sb, "%s: Failed to get search context", __func__);
> -		return PTR_ERR(ctx);
> -	}
> -
> -	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
> -				CASE_SENSITIVE, 0, NULL, 0, ctx);
> -	if (err) {
> -		if (err == -ENOENT)
> -			err = -EIO;
> -		ntfs_debug("Eeek! Lookup of first attribute extent failed. Leaving inconstant metadata.\n");
> -		goto put_err_out;
> -	}
> -
> -	/* Update data and initialized size. */
> -	ni->data_size = newsize;
> -	ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
> -	if (newsize < ni->initialized_size) {
> -		ni->initialized_size = newsize;
> -		ctx->attr->data.non_resident.initialized_size = cpu_to_le64(newsize);
> -	}
> -
>   	/*
> -	 * Drop any page-cache folios that now lie beyond the shrunk
> -	 * attribute. The clusters backing them have just been freed and the
> -	 * runlist truncated, so leaving stale dirty folios around makes a
> -	 * later writeback map a vcn past the new allocation, which fails with
> -	 * -ENOENT and loses the write.
> +	 * If the attribute now has zero size, make it resident.  This is
> +	 * optional, so a failure leaves it non-resident.
>   	 */
> -	if (!pagecache_truncated)
> -		truncate_inode_pages(VFS_I(ni)->i_mapping, newsize);
> -
> -	/* Update data size in the index. */
> -	if (ni->type == AT_DATA && ni->name == AT_UNNAMED)
> -		NInoSetFileNameDirty(ni);
> -
> -	/* If the attribute now has zero size, make it resident. */
>   	if (!newsize && !NInoEncrypted(ni) && !NInoCompressed(ni)) {
> -		if (!runlist_locked)
> -			down_write(&ni->runlist.lock);
> -		err = ntfs_attr_make_resident(ni, ctx);
> -		if (!runlist_locked)
> -			up_write(&ni->runlist.lock);
> -		if (err) {
> -			/* If couldn't make resident, just continue. */
> -			if (err != -EPERM)
> +		ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
> +		if (IS_ERR(ctx))
> +			return 0;
> +		err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
> +				       CASE_SENSITIVE, 0, NULL, 0, ctx);
> +		if (!err) {

Hi Ernest,
    Thanks for the patch, One small nit below.
    A failed lookup here used to return -EIO and is now silently treated
as success.
    The attribute was found a moment ago, so a second lookup failing 
would point at something actually wrong - an ntfs_error() there would
help.

Thanks,
Baolin.

> +			if (!runlist_locked)
> +				down_write(&ni->runlist.lock);
> +			err = ntfs_attr_make_resident(ni, ctx);
> +			if (!runlist_locked)
> +				up_write(&ni->runlist.lock);
> +			if (err && err != -EPERM)
>   				ntfs_error(ni->vol->sb,
>   					"Failed to make attribute resident. Leaving as is...\n");
> +			mark_mft_record_dirty(ctx->ntfs_ino);
>   		}
> +		ntfs_attr_put_search_ctx(ctx);
>   	}
> -
> -	/* Set the inode dirty so it is written out later. */
> -	mark_mft_record_dirty(ctx->ntfs_ino);
> -	/* Done! */
> -	ntfs_attr_put_search_ctx(ctx);
>   	return 0;
>   put_err_out:
>   	ntfs_attr_put_search_ctx(ctx);
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 31ff35176e0..de82f9de3f9 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -515,7 +515,12 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
>   		err = ntfs_truncate_vfs(vi, attr->ia_size, old_size);
>   	}
>   	if (err) {
> -		i_size_write(vi, old_size);
> +		/*
> +		 * A shrink writes the new size before it frees the clusters
> +		 * past it, so a failure can come after the size changed.
> +		 * Stay on the durable size, as ntfs_write_rollback() does.
> +		 */
> +		i_size_write(vi, ni->data_size);
>   		goto out_unlock_mapping;
>   	}
>   
> 
> ---
> base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
> change-id: 20261208-ntfs-shrink-size-order-93cf36f360fb
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>


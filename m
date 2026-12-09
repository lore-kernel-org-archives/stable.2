Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780417;
	b=3DW1DhxhXCgnQMOhIlmZjHTUcPVhMY5mGkpCaeddn12UDb2g8hpp/doTH6vDaG8E9y2L
	 rZwE+lqHYm84w39E/BBe3z/XKxXlbwoyxXJySrc66MffBopkHEK/3pD7XOUgJmNh2emS7
	 seHH7on5OOaA/xCNMx0mlthgJptPsjU+dfxJ24x1Vytq2w1+1GxH4GKun9aSKpoTKAi+I
	 +osyqARfSo5dra/SkZfi7VVX77YRmwXbxl0p3gaVMtuHQgPkrD54DgwV0VZ+U7VwFFMvM
	 p0Btvy/YBddxwz6MxDT+UtXvA9Gr+IIFKEatppxuGhqmNTQhZJMZ2hG3aFNw3gRHFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780417;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jGF9HLdFIel5cGYYDabtdDPfgcQxjAxggmmX51I3TRE=;
	b=rUTxxSbPqwtx4aK53ntBgXq5AU+ctUffZRCBrktOJ9496a/yjKhJvJ7+esRs5s96EXTZ
	 zVerOXBqs7pCDn6TkFAf/iN8Mjo+SKX0t32yADt1rBUmDcGjW4fthNVXAqGp1rQu9Ej67
	 G5+nvVVnVC6/aMNXFgyq2pSVLVycUiwzyNWEr4QROoPkng0DX8s4q64dYk6gyj/JyTdO2
	 y/26c3fzZmsSqarzYe9ySbF6aZNzQoHfpTXUeVyhkiQisRsfZxsJk8+SMQaVKSFGfJahV
	 pfWnaYmFUA2KujOoZibEKLW7i5kM3PdKsgU/hxi7+HUSNkaIyRMuM722xWoGDVFgvBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R7+Kjecr;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F795606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F795606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R7+Kjecr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=jGF9HLdFIel5cGYYDabtdDPfgcQxjAxggmmX51I3TRE=;
	b=R7+KjecrWydeAnd8j8mm0g2eiwvxBj2txxNDnCBXayD2R21tLpB4C1p68d3ivg
	iuU6pEIFfYMq3GpNtLXAaiP9+sRMLl7BGEDl5IAEhKT28c0uBZ6rvYtGafqJzJsq
	D20Claf4BCGdJEeuGGGL6+Efo/pag1KqK4a3/GQKSQIGM=
Received: from [IPV6:2409:8900:1a97:b353:811f:ee8:12a9:71f0] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHt6VesRhr6nwMKw--.58719S2;
	Wed, 09 Dec 2026 09:39:46 +0800 (CST)
Message-ID: <d5b7debb-aac6-4d05-b5d8-88c037f89897@163.com>
Date: Wed, 9 Dec 2026 09:39:41 +0800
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
Subject: Re: [PATCH v2] ntfs: write new sizes before freeing clusters when
 shrinking
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgDHt6VesRhr6nwMKw--.58719S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JrW3Ww4rCF4rXw18tw43KFg_yoWftr1fpr
	ZxCr9xt3s2qwnrKrnIy3Wjq3WY9wn5K342v345WF1xC395uw1IgF9xKrWrWrWIyrZ5J3Z8
	tFWDJwsrWr90vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QNlMGsYsWP6hgAA3i



在 2026/12/8 19:55, Ernest Borowski via B4 Relay 写道:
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
> freeing the clusters, and only lower them. The rollback of a failed write
> can pass a size larger than the data size to keep the clusters allocated
> before the write, so these sizes must not be raised. If freeing the
> clusters fails afterwards, the attribute is left with more clusters than
> its data size needs, which is valid.
> 
> Truncate the page cache past the new size after updating the sizes in
> the attribute record and before freeing the clusters. Because a shrink
> can now fail after the data size is updated, make ntfs_setattr_size()
> and ntfs_attr_truncate_i_locked() set the inode size on error to the
> data size in the record, as ntfs_write_rollback() already does. If
> looking up the attribute again before making it resident fails, log the
> error and leave the attribute non-resident.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> Tested with tests/truncate_shrink_failure.sh from
> https://github.com/xerrni/linux-ntfs on a debug kernel (KASAN, lockdep).
> It injects a failure at each allocation of a shrinking ftruncate(),
> remounts and runs ntfsck. On ntfs-next the file then fails to open with
> EIO; with this patch it opens with the old or the new size, and ntfsck
> is clean at 512 to 65536 byte clusters.
> ---
> Changes in v2:
> - Only lower the data and initialized sizes in the shrink. A rollback
>    can pass a size above the data size, and a later failure left the
>    file longer than before.
> - Set the attribute inode size from the data size on error in
>    ntfs_attr_truncate_i_locked() too.
> - Log a failed lookup before making the attribute resident (Baolin).
> - Link to v1: https://patch.msgid.link/20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me
> ---
>   fs/ntfs/attrib.c | 132 ++++++++++++++++++++++++++++++++++---------------------
>   fs/ntfs/file.c   |   7 ++-
>   2 files changed, 87 insertions(+), 52 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 54335472048..550e2a3db38 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4480,6 +4480,59 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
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
> +	/*
> +	 * Update data and initialized size.  A rollback can pass a size
> +	 * above the data size to keep preallocated clusters, so never raise
> +	 * them.
> +	 */
> +	if (newsize < ni->data_size) {
> +		ni->data_size = newsize;
> +		ctx->attr->data.non_resident.data_size = cpu_to_le64(newsize);
> +	}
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
> @@ -4551,63 +4604,36 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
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
> +		ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
> +		if (IS_ERR(ctx)) {
> +			ntfs_error(vol->sb, "%s: Failed to get search context",
> +				   __func__);
> +			return 0;
> +		}
> +		err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
> +				       CASE_SENSITIVE, 0, NULL, 0, ctx);
>   		if (err) {
> -			/* If couldn't make resident, just continue. */
> -			if (err != -EPERM)
> +			ntfs_error(vol->sb,
> +				   "Lookup of the shrunk attribute failed (%d), leaving it non-resident",
> +				   err);
> +		} else {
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
> @@ -5410,8 +5436,12 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
>   					ni, newsize, locked_ni, false);
>   	} else
>   		err = ntfs_resident_attr_resize(ni, newsize, 0, holes);
> -	if (!err && NInoAttr(ni))
> -		i_size_write(VFS_I(ni), newsize);
> +	/*
> +	 * A failed shrink can come after the new size was written, so stay
> +	 * on the size in the record.
> +	 */
> +	if (NInoAttr(ni))
> +		i_size_write(VFS_I(ni), err ? ni->data_size : newsize);
>   	ntfs_debug("Return status %d\n", err);
>   	return err;
>   }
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


Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


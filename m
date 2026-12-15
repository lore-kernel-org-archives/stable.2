Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336000;
	b=rgDZn8i9Ptmhb7r2h38KM1O8tErUvjn6s5uRE1IDy8ZuR0OsjtwWmcYEXQpdGMOaisxK
	 vWkRtDW2K9n9G+3WOqjuvDuAJkwVun6OJzvPtYVKqVa0XbwmySrw36x8PTtkBjlIpoUFa
	 nzJtBeJyhQeMsGmKhT2dzWwlfakr+i8ANebHiVntevbT1eXQw11X9BX0gzDEelDiZzBSI
	 +k61B5dv8vJxrH3gEDNFNawQxcAjjB/IMhv93Yt+5Ectpe1GfQQlnSlkvXd4apRMsnLTP
	 SaXRBBwTshUcQohAVoYiG8f4uRSH651WVPdKHH2HG3g3tx6KGnlpUsTN9gUETfJSlzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336000;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=2aUWZU9SiQFQlQ46hxUIb6dXD8g3Ye/a9p3NpIFr+Zs=;
	b=3AfWA6nMrwb0huf1EpfqQb9BZKQX200Dyz2XGBEABabL/I2aXtAgbs/BfljEgjF7uPP8
	 Za3DO3csFlGVT09xPOWneMZKBiVmWMFtXeovjch9JPsTJ1lcuT8spRt0neueRantZ0SE+
	 JAodsFoCYcOtQs25ghhUqYC2GGa8+Yk/VqDsZ2seLAtGDpOQqSby0eCAYdTO0U5+Jq4Jx
	 +znGnqA/gTQ8gKUZXeXVgCHFpe6IDdW1vUG44hjvLhg+hmAolPsPdOs41KIbocz6tkjE7
	 JlIoJaoUMCTX4wIf7QmY7RZplpIVnNAPv1eWcjjLJJN1AfanNF+Hqw8Epff39ooGYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n2XMT4Xr;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00709606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00709606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n2XMT4Xr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=2aUWZU9SiQFQlQ46hxUIb6dXD8g3Ye/a9p3NpIFr+Zs=;
	b=n2XMT4Xr5w/3RXjYlhcXj5HVTmyIdzMDGg4CLBnthAfsYSWQmAp2lg+Bbekx5B
	i4RaihuDFu0m6IR69vOqbgoriMdIcLXt/JcmKHrtLynH48L+bVp8a9DTMTIlbnTW
	Rx7s2jzBh8w6/LRUiFYx1uny6OFh6dBAhXcqfEcmbCoQg=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgA3cAekKyFrCNIULQ--.50969S2;
	Tue, 15 Dec 2026 19:59:32 +0800 (CST)
Message-ID: <8168a159-8db9-4abd-990b-0a52c692bfd7@163.com>
Date: Tue, 15 Dec 2026 19:59:32 +0800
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
Subject: Re: [PATCH v4 8/8] ntfs: restore the runlist when a hole punch cannot
 be written
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
 <20261215-b4-ntfs-compress-fix-v4-8-e1a889d07151@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-8-e1a889d07151@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgA3cAekKyFrCNIULQ--.50969S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jw43Cr4kCr48CrWxXF4xJFb_yoWxuw1fpa
	sakrZIvw4rXwsFgr1Dtw4DKrya9rn5J34kGr18GwnayrsYvw4xtF10kw4vva4rtrZrCryr
	JF1293y7WFsrZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uzc_hUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gUX4WshK6WkgwAA36



在 2026/12/15 09:12, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_non_resident_attr_punch_hole() punches the range in the in-memory
> runlist, frees the old runlist and only then writes the mapping pairs.
> When writing the mapping pairs fails, the runlist keeps the hole while
> the MFT record still describes the old runs. The caller gets the error,
> but until the inode is read from disk again the range reads as zeroes.
> After that, it returns the old data. The same happens when
> ntfs_write_cb() writes a compression block of zeroes, which it does
> by punching the block.
> 
> Reproducer (fault injection): punch 256 KiB out of a 1 MiB file with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE), or overwrite
> 64 KiB of a compressed file with zeroes, with /proc/thread-self/fail-nth
> set to 1, 2, 3, ... and the file kept open. Then read it with the page
> cache dropped and again after a remount. On ntfs-next, the punch has one
> fault site at each cluster size tested (512 bytes, 4 KiB, 16 KiB and
> 64 KiB) where the first read gives zeroes and the second the old data.
> The compressed write has one such site with 4 KiB clusters. With
> 512-byte clusters, where it covers eight compression blocks,
> 8 of its 41 fault sites leave the file different in memory and on disk.
> 
> Use ntfs_attr_replace_clusters() from the previous patch. It keeps
> the old runlist while writing the new mapping pairs, and frees
> the clusters of the range only after that succeeds. If writing the new
> mapping pairs fails, it puts the old runlist back and rewrites
> its mapping pairs. If freeing the clusters fails after that point,
> the error is logged and the volume is marked with errors, but the error
> is no longer returned, since the hole is already in place.
> ntfs_rl_punch_hole() has no users left, so remove it.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c  | 41 +++--------------------------------------
>   fs/ntfs/runlist.c | 26 ++++----------------------
>   fs/ntfs/runlist.h |  3 ---
>   3 files changed, 7 insertions(+), 63 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 0e2290efd69..b9e972966d6 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6166,11 +6166,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
>   {
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	struct ntfs_volume *vol = ni->vol;
> -	struct runlist_element *punch_rl, *rl;
>   	s64 end_vcn;
> -	int dst_cnt;
>   	int ret;
> -	size_t new_rl_count;
>   
>   	if (ni->type != AT_DATA)
>   		return -EOPNOTSUPP;
> @@ -6179,45 +6176,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
>   	if (start_vcn >= end_vcn)
>   		return -EINVAL;
>   
> -	down_write(&ni->runlist.lock);
> -	ret = ntfs_attr_map_whole_runlist(ni);
> -	if (ret) {
> -		up_write(&ni->runlist.lock);
> -		return ret;
> -	}
> -
>   	len = min(len, end_vcn - start_vcn + 1);
> -	for (rl = ni->runlist.rl, dst_cnt = 0; rl && rl->length; rl++)
> -		dst_cnt++;
> -	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
> -	if (!rl) {
> -		up_write(&ni->runlist.lock);
> -		return -EIO;
> -	}
> -
> -	rl = ntfs_rl_punch_hole(ni->runlist.rl, dst_cnt + 1,
> -				start_vcn, len, &punch_rl, &new_rl_count);
> -	if (IS_ERR(rl)) {
> -		up_write(&ni->runlist.lock);
> -		return PTR_ERR(rl);
> -	}
> -	ni->runlist.rl = rl;
> -	ni->runlist.count = new_rl_count;
> -
> -	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> -	up_write(&ni->runlist.lock);
> -	if (ret) {
> -		kvfree(punch_rl);
> -		return ret;
> -	}
> -
> -	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
> +	ret = ntfs_attr_replace_clusters(ni, start_vcn, len, NULL, NULL);
>   	if (ret)
> -		ntfs_error(vol->sb, "Freeing of clusters failed");
> +		return ret;
>   
> -	kvfree(punch_rl);
>   	mark_mft_record_dirty(base_ni);
> -	return ret;
> +	return 0;
>   }
>   
>   int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size)
> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 0f107d75c19..c9d8a801001 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1917,9 +1917,10 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>    * @punch_rl: on success, set to a new runlist of the runs the hole replaced
>    * @new_rl_cnt: on success, set to the number of elements of the new runlist
>    *
> - * Like ntfs_rl_punch_hole(), but @dst_rl is neither modified nor deallocated,
> - * on success or on error, and remains the caller's to kvfree(), e.g. to
> - * restore it if a later step fails.
> + * Return a new runlist in which the hole replaces the runs of @start_vcn to
> + * @start_vcn + @len - 1, or an ERR_PTR.  @dst_rl is neither modified nor
> + * deallocated, on success or on error, and remains the caller's to kvfree(),
> + * e.g. to restore it if a later step fails.
>    */
>   struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl,
>   		int dst_cnt, s64 start_vcn, s64 len,
> @@ -2070,25 +2071,6 @@ struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_
>   	return new_rl;
>   }
>   
> -/*
> - * ntfs_rl_punch_hole - punch a hole into a runlist
> - *
> - * See ntfs_rl_punch_hole_keep_dst().  On success, @dst_rl is deallocated.
> - */
> -struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
> -				    s64 start_vcn, s64 len,
> -				    struct runlist_element **punch_rl,
> -				    size_t *new_rl_cnt)
> -{
> -	struct runlist_element *new_rl;
> -
> -	new_rl = ntfs_rl_punch_hole_keep_dst(dst_rl, dst_cnt, start_vcn, len,
> -					     punch_rl, new_rl_cnt);
> -	if (!IS_ERR(new_rl))
> -		kvfree(dst_rl);
> -	return new_rl;
> -}
> -
>   struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, int dst_cnt,
>   					s64 start_vcn, s64 len,
>   					struct runlist_element **punch_rl,
> diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
> index c9ff6a7a1fc..6dabbd99f4a 100644
> --- a/fs/ntfs/runlist.h
> +++ b/fs/ntfs/runlist.h
> @@ -92,9 +92,6 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
>   struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl,
>   		int dst_cnt, s64 start_vcn, s64 len,
>   		struct runlist_element **punch_rl, size_t *new_rl_cnt);
> -struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
> -		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
> -		size_t *new_rl_cnt);
>   struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, int dst_cnt,
>   		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
>   		size_t *new_rl_cnt);
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797554;
	b=d1yU037sUZgtW1SSVIKON8FsVq7WAIJ8ijwMWFFG5CvPMBa7hfRZfHnmbWURKbdcKkan
	 q5VN9PrToc+M4bwfWxG0fBNNuVa5sgbd1ihVIKEaPX5nwnsGLhg3B0+DKwj9jI2u13yVf
	 PAbul3PJmLoWNlAfQ92yQlexe137xPq0WcnnjsQh53KMHA5+BHVpPliQtVXRFqmiyaarS
	 4qU2snp3tkBkLJNIZJ5Gm1lyXzNSwV2sPnT4NF/a2arRAqIzck3osqybwKyHfSpnnPopc
	 lG5ybM+ebhjKgoHcRh0XArTiy1FD1EoHIGbQbyp5dXbJ0tePMjvH7L2VIhdIR5IR7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797554;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Cx5j8kvtVWdqCSpTfNEq3s8egnDmn83s/ePNGelNGtM=;
	b=uU1W2azTahY/Pg2an1oRQVCyRKF+yM87hwhh+Y5pGZDtUCSl6ihKjw84yAtRBZyPP48L
	 rJFfV1ZNmC5K1WR/vPyMLaaV9de7IvFSOYiVFEm6GqkbXOL2IngKIY2sB/1XaMEAel3gq
	 WPxnt5rcwLGl8oOrNTWEZyodhdxAlEdf9iuFwE10malGxQaRkghBWfP0ygpQmYm+72yJ9
	 tHxOrDBxd/rDoEnUtgDV9YKFMJieSUT9w+aGdpqmMkScCaxrpfo5nEX8lJ294GbG030yr
	 Me8snm114SHij0Gyw8BXokjGVKom4TO0ljZcBdrYhZQmaIAtMfrPR9N8Srrdat1hQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=io6xU78d;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B694B606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B694B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=io6xU78d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Cx5j8kvtVWdqCSpTfNEq3s8egnDmn83s/ePNGelNGtM=;
	b=io6xU78dOszAJTAipXUQLPv7aK6tgt3FceOhGsBAcQHHn1a9FsMklewICuIfUw
	Fz/ypBt7noaSuaQ6boypM4lVbccEPOzSOVOu++lix12gBOAX1spF/Ef3hywSa/mu
	qbbF5H2G1oFr3AAC4AK65eQ1xIAirTtCkOnP5Rh+kJ1lA=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3P8feeDdrELtORw--.27022S2;
	Fri, 01 Jan 2027 17:58:55 +0800 (CST)
Message-ID: <36483990-d433-489c-9ffc-97366f9c8b28@163.com>
Date: Fri, 1 Jan 2027 17:58:54 +0800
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
Subject: Re: [PATCH v9 09/16] ntfs: keep the old compression block until the
 new one is in place
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-9-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-9-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P8feeDdrELtORw--.27022S2
X-Coremail-Antispam: 1Uf129KBjvJXoWfGrW5Gw1UZrWUJw1kAF18Xwb_yoWkCFWkp3
	sIyrZxtw4rX3sFgwnxtw4q9r1S9w1kG34UCry8GwnxJ3ZYqw4xtF1UKr4vqF4rtrWkJ3s8
	Xr4293y7Ca9rZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uw18QUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6R-9yGs3eN-7pgAA3l



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> Commit eb67671cd814 ("ntfs: write compressed data before replacing old
> clusters") moved the write of a compression block to new clusters ahead
> of replacing the old ones. However, ntfs_write_cb() still punches a hole
> first, which writes the mapping pairs and frees the old clusters. Only
> afterwards does it merge the new runs into the runlist and write
> the mapping pairs again. When the merge fails (-ENOMEM), the block reads
> back as zeroes, and when the second mapping pairs update fails,
> it is lost once the inode is read from disk again. Between the two
> steps, a concurrent read can also see the hole.
> 
> Reproducer (fault injection): overwrite 64 KiB of a compressed file with
> /proc/thread-self/fail-nth set to 1, 2, 3, ... and read it back after
> dropping the page cache. With 4 KiB clusters one of the 30 fault sites
> leaves the compression block reading as zeroes. With 512-byte clusters
> (8 KiB blocks) 8 of 69 do, one per block, and ntfsck then reports
> an inconsistent bitmap.
> 
> Do the replacement in a new helper, ntfs_attr_replace_clusters(), under
> one hold of the runlist lock. It keeps the old runlist, for which
> ntfs_rl_punch_hole() leaves its input to the caller now (and
> is renamed), writes the mapping pairs, and frees the old clusters only
> after that succeeds. On failure it puts the old runlist back, writes
> its mapping pairs again if needed, and frees the new clusters.
> If the old mapping pairs cannot be written back, the MFT records may
> still point to the new clusters, so it leaves them allocated and marks
> the volume with errors.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c   | 102 +++++++++++++++++++++++++++++++++++++++++++++++++++--
>   fs/ntfs/attrib.h   |   2 ++
>   fs/ntfs/compress.c |  37 +++++--------------
>   fs/ntfs/runlist.c  |   4 +--
>   fs/ntfs/runlist.h  |   2 +-
>   5 files changed, 114 insertions(+), 33 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 8c8d117c099..2ffb3c73e28 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6046,6 +6046,103 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
>   	return ret;
>   }
>   
> +/*
> + * ntfs_attr_replace_clusters - replace the clusters of a range of an attribute
> + * @ni:		ntfs inode of the non-resident attribute
> + * @vcn:	first vcn of the range
> + * @len:	number of clusters of the range
> + * @new_rl:	runlist of the clusters to put there, or NULL for a hole
> + *
> + * Replace the range in the runlist and in the mapping pairs under one hold of
> + * the runlist lock, and only then free the clusters it had.  On error, both
> + * describe the old range again, and the clusters of @new_rl are freed, unless
> + * the MFT records may still point to them.  @new_rl itself is the caller's.
> + *
> + * The caller holds the mrec_lock of the base inode.
> + */
> +int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			       struct runlist_element *new_rl)
> +{
> +	struct ntfs_volume *vol = ni->vol;
> +	struct runlist_element *old_rl, *punch_rl, *rl;
> +	size_t old_count, new_count;
> +	bool mp_changed = false;
> +	int err;
> +
> +	lockdep_assert_held(&ntfs_base_inode(ni)->mrec_lock);
> +
> +	down_write(&ni->runlist.lock);
> +	err = ntfs_attr_map_whole_runlist(ni);
> +	if (err)
> +		goto unlock;
> +	old_rl = ni->runlist.rl;
> +	old_count = ni->runlist.count;
> +
> +	if (old_count < 2 || vcn + len > old_rl[old_count - 1].vcn) {
> +		err = -EIO;
> +		goto unlock;
> +	}
> +	rl = ntfs_rl_punch_hole_keep_dst(old_rl, old_count, vcn, len, &punch_rl,
> +					 &new_count);
> +	if (IS_ERR(rl)) {
> +		err = PTR_ERR(rl);
> +		goto unlock;
> +	}
> +	ni->runlist.rl = rl;
> +	ni->runlist.count = new_count;
> +
> +	if (new_rl) {
> +		rl = ntfs_runlists_merge_keep_src(&ni->runlist, new_rl, 0,
> +						  &new_count);
> +		if (IS_ERR(rl)) {
> +			err = PTR_ERR(rl);
> +			/* Out of memory is harmless, the old state comes back. */
> +			if (err != -ENOMEM)
> +				ntfs_error(vol->sb, "Failed to merge runlists");
> +			goto restore;
> +		}
> +		ni->runlist.rl = rl;
> +		ni->runlist.count = new_count;
> +	}
> +
> +	mp_changed = true;
> +	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> +	if (err)
> +		goto restore;
> +	up_write(&ni->runlist.lock);
> +	kvfree(old_rl);
> +
> +	if (ntfs_cluster_free_from_rl(vol, punch_rl)) {
> +		ntfs_error(vol->sb, "Failed to free the clusters of a replaced range");
> +		NVolSetErrors(vol);
> +	}
> +	kvfree(punch_rl);
> +	return 0;
> +
> +restore:
> +	kvfree(ni->runlist.rl);
> +	kvfree(punch_rl);
> +	ni->runlist.rl = old_rl;
> +	ni->runlist.count = old_count;
> +	/* The mapping pairs may be half written: write the old ones again. */
> +	if (mp_changed && ntfs_attr_update_mapping_pairs_locked(ni, 0, ni)) {
> +		ntfs_error(vol->sb, "Failed to restore the mapping pairs of a replaced range");
> +		NVolSetErrors(vol);
> +		err = -EIO;
> +		new_rl = NULL;
> +	}
> +unlock:
> +	up_write(&ni->runlist.lock);
> +	if (new_rl && ntfs_cluster_free_from_rl(vol, new_rl)) {
> +		ntfs_error(vol->sb, "Failed to free the new clusters of a range");
> +		NVolSetErrors(vol);
> +	}
> +	/* The runlist does not have the range, or overlaps: a damaged file. */
> +	if (err == -EINVAL || err == -ENOENT || err == -ERANGE)
> +		err = -EIO;
> +	return err;
> +}
> +
>   int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len)
>   {
>   	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
> @@ -6079,12 +6176,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
>   		return -EIO;
>   	}
>   
> -	rl = ntfs_rl_punch_hole(ni->runlist.rl, dst_cnt + 1,
> -				start_vcn, len, &punch_rl, &new_rl_count);
> +	rl = ntfs_rl_punch_hole_keep_dst(ni->runlist.rl, dst_cnt + 1, start_vcn,
> +					 len, &punch_rl, &new_rl_count);
>   	if (IS_ERR(rl)) {
>   		up_write(&ni->runlist.lock);
>   		return PTR_ERR(rl);
>   	}
> +	kvfree(ni->runlist.rl);
>   	ni->runlist.rl = rl;
>   	ni->runlist.count = new_rl_count;
>   
> diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
> index 0415f817dcf..ced79b7869a 100644
> --- a/fs/ntfs/attrib.h
> +++ b/fs/ntfs/attrib.h
> @@ -109,6 +109,8 @@ void ntfs_attr_close(struct ntfs_inode *n);
>   int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size);
>   int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
>   int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
> +int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			       struct runlist_element *new_rl);
>   int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
>   int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
>   		const s64 i_size);
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 8b43f50e291..41de7f5b7a5 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1391,8 +1391,10 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
>   			down_write(&vol->lcnbmp_lock);
>   			ntfs_release_dirty_clusters(vol, count - got);
>   			up_write(&vol->lcnbmp_lock);
> -			if (n && ntfs_cluster_free_from_rl(vol, rlc))
> +			if (n && ntfs_cluster_free_from_rl(vol, rlc)) {
>   				ntfs_error(vol->sb, "Failed to free hot clusters.");
> +				NVolSetErrors(vol);
> +			}
>   			kvfree(rlc);
>   			return rl;
>   		}
> @@ -1507,10 +1509,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	static char twozeroes[] = {0x02, 0xb0, 0x00, 0x00, 0x00};
>   	/* more compressed zeroes, to be followed by some count */
>   	static char morezeroes[] = {0x03, 0xb0, 0x02, 0x00};
> -	struct runlist_element *rlc, *rl;
> +	struct runlist_element *rlc;
>   	int err;
>   	u32 cb_clusters = ni->itype.compressed.block_clusters;
> -	size_t new_rl_count;
>   	loff_t cb_pos, new_length;
>   	s64 new_vcn;
>   
> @@ -1596,36 +1597,16 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   
>   	/* Do not discard the old compression block until the new one is safe. */
>   	mutex_lock(&base_ni->mrec_lock);
> -	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> -	if (err) {
> -		mutex_unlock(&base_ni->mrec_lock);
> -		goto free_rlc;
> -	}
> -
> -	down_write(&ni->runlist.lock);
> -	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
> -	if (IS_ERR(rl)) {
> -		up_write(&ni->runlist.lock);
> -		mutex_unlock(&base_ni->mrec_lock);
> -		ntfs_error(vol->sb, "Failed to merge runlists");
> -		err = PTR_ERR(rl);
> -		goto free_rlc;
> -	}
> -
> -	ni->runlist.count = new_rl_count;
> -	ni->runlist.rl = rl;
> -	rlc = NULL;
> -
> -	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> -	up_write(&ni->runlist.lock);
> +	err = ntfs_attr_replace_clusters(ni, new_vcn, cb_clusters, rlc);
>   	mutex_unlock(&base_ni->mrec_lock);
> -	if (err)
> -		err = -EIO;
> +	kvfree(rlc);
>   	goto out;
>   
>   free_rlc:
> -	if (ntfs_cluster_free_from_rl(vol, rlc))
> +	if (ntfs_cluster_free_from_rl(vol, rlc)) {
>   		ntfs_error(vol->sb, "Failed to free hot clusters.");
> +		NVolSetErrors(vol);
> +	}
>   	kvfree(rlc);
>   out:
>   	NInoSetFileNameDirty(ni);
> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 7d8a609ad42..8b212195a4e 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1864,7 +1864,8 @@ int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
>   	return 0;
>   }
>   
> -struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
> +/* The caller frees @dst_rl, which stays as it is, so that it can go back to it. */
> +struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl, int dst_cnt,
>   				    s64 start_vcn, s64 len,
>   				    struct runlist_element **punch_rl,
>   				    size_t *new_rl_cnt)
> @@ -2011,7 +2012,6 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
>   	/* punch_cnt elements of dst are replaced with one hole */
>   	*new_rl_cnt = dst_cnt - (punch_cnt - (int)begin_split - (int)end_split) +
>   		1 - merge_cnt;
> -	kvfree(dst_rl);
>   	return new_rl;
>   }
>   
> diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
> index a61b73d736b..9a288ca9419 100644
> --- a/fs/ntfs/runlist.h
> +++ b/fs/ntfs/runlist.h
> @@ -88,7 +88,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol,
>   int ntfs_rl_sparse(struct runlist_element *rl);
>   s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element *rl);
>   int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len);
> -struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
> +struct runlist_element *ntfs_rl_punch_hole_keep_dst(struct runlist_element *dst_rl, int dst_cnt,
>   		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
>   		size_t *new_rl_cnt);
>   struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, int dst_cnt,
> 

Looks good to me, thanks.

Tested with v9: 92 rewrites of a 4 MiB compressed file against a reader,
none failed, and 200 rounds of four competing writers on a 4 GiB volume
with 48 free clusters, the three writers that fit succeeding every round.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


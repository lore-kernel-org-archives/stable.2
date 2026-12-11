Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977801;
	b=VpfOW4AmmAVjHHcbatMUqGY+addw1CU0upuNwevBMhWudRCFOn4y31JTB3c+RMG+/O0c
	 RIzYiCtrz/mR5zRTHvU4xXhPlaeYzWjZC64P4NJtXyKID/DD2Dg1HR5zaVjslajiW/FgT
	 1U0uYcjHroJYubWAYqWsZzlsNy8MsAD8MRJmcPXv808wLsGAVbZpD72Bd9fDhTbEqP6jq
	 hgQ8ssEy1wO+dKS6FRNybspD0Xu1ef9Yk7MEYXR210tjPG//knATnSbvG+vtKyBFgPvXQ
	 8LVCebyOWrpEo6VlMYj7ZDQLy4+bRoG2lMHZZmRSDyBgcSdSbzRgASpZo7y+PiDObKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977801;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qZjaEIh2JIm4wIk1XpzNV/qcvptRbMKlxAlnwR6aB2Y=;
	b=gcbsWk6bq/pFrpdtG4uE7fh84o872Cst+MJQ1ViHtwiNz/torr9zSMe9Wc+eYkng4gm1
	 QcmZy+PYtnl53Wy2H7lDWdonIR7DAm0zm15biFoQk9pwvmz2FeE4hRdoParSTfj0x49N1
	 xqwHwCTSnDLrwOaiMJtfhYlDZnBUYLrCEBlibHI0bovbLKTe4MQeTFFxbaRRHzCRygGyp
	 HGDbW3NJOavDJ5Ub0T1qLmWmYBzCcNK6FfgJuVIDw2zIG3zLao49AkVvbyMNjDcBbEfTG
	 c7pzZ0v8KB+mCNVShQPdPn3s9EihtXKHz7aRzJENW0bttacssDs6Rq/HbsWOfivxo+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PSVP4Pyx;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124E9606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PSVP4Pyx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qZjaEIh2JIm4wIk1XpzNV/qcvptRbMKlxAlnwR6aB2Y=;
	b=PSVP4Pyx0Pga2dbyOz40PfoP92FG3PO/nmLUHdSxn8fY6ripOYOFwqweDAXoIR
	+ZwrCcz0I0anZ7eQues1zEKsI9fompOI+DxzXaRClaZn34Iwqo8npWgpPa4VkuzH
	EAdNKrWXgTYfJX9zqz4lyQaPYpPNn9nwlme//ksIn4c3M=
Received: from [IPV6:2409:8900:1a93:1297:92ec:52c5:fd1f:3323] (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3dxVrtBtrC58OOA--.11995S2;
	Fri, 11 Dec 2026 16:29:33 +0800 (CST)
Message-ID: <b04a6152-28ed-4e9b-8166-bc3b704ca1a5@163.com>
Date: Fri, 11 Dec 2026 16:29:31 +0800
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
Subject: Re: [PATCH 5/5] ntfs: keep the old compression block until the new
 one is in place
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-5-e47c6b90a93d@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-5-e47c6b90a93d@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3dxVrtBtrC58OOA--.11995S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WrWrWFWxJF15Wry3Ww15Jwb_yoW3ur1fp3
	9Iqr9xKw4kX3sFqwn3Jw4qgF13uw1rJryUCw17K3sxJan0qw4ftFyDKFs5uF4YyrZ7Jws0
	qr4Uu3y7CFZ0yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g3ptGsbtG3wQAAA3j



在 2026/12/11 04:58, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> Commit eb67671cd814 ("ntfs: write compressed data before replacing old
> clusters") moved the write of a compression block to new clusters ahead
> of the replacement of the old ones, but ntfs_write_cb() still calls
> ntfs_non_resident_attr_punch_hole(), which frees the clusters of the old
> block and writes the mapping pairs with a hole there, and only
> afterwards merges the new runs into the runlist and writes the mapping
> pairs again. When the merge fails (-ENOMEM), the new clusters are freed
> as well and the compression block reads back as zeroes: the write fails
> and the data that was there before is lost. When the second mapping
> pairs update fails, the mapping pairs on disk keep the hole,
> so the block is lost once the inode is read again. Between punching
> the hole and merging the new runs the runlist lock is not held,
> so a concurrent read can also see the hole.
> 
> Reproducer (fault injection): overwrite 64 KiB of a compressed file with
> /proc/thread-self/fail-nth set to 1, 2, 3, ... and read it back after
> dropping the page cache. With 4 KiB clusters one of the 30 fault sites
> leaves the compression block reading as zeroes. With 512-byte clusters
> (8 KiB blocks) 8 of 69 do, one per block, and ntfsck then reports
> an inconsistent bitmap.
> 
> Replace the runs under one hold of the runlist lock: punch the block
> in the in-memory runlist without freeing anything, merge the new runs,
> write the mapping pairs, and free the clusters of the old block only
> after that succeeds. On failure, restore the saved runlist, rewrite
> its mapping pairs if writing the new ones failed, and let the caller
> free the new clusters. If even the old mapping pairs cannot be written
> back, the MFT records may still point to the new clusters, so mark
> the volume with errors and leave the new clusters allocated.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/compress.c | 122 +++++++++++++++++++++++++++++++++++++++++++----------
>   1 file changed, 100 insertions(+), 22 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index e8000b4f2c4..0effaf9e984 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1396,6 +1396,102 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
>   	return rlc;
>   }
>   
> +/*
> + * ntfs_cb_replace - put a newly written compression block in place
> + * @ni:		ntfs inode of the compressed attribute
> + * @vcn:	first vcn of the compression block
> + * @len:	number of clusters of the compression block
> + * @rlc:	runlist of the clusters holding the new block
> + * @keep_new:	set on error when the clusters of @rlc must stay allocated
> + *
> + * Replace the runs of the compression block at @vcn by @rlc in the runlist
> + * and in the mapping pairs, and only then free the clusters of the old block.
> + * On error the runlist and the mapping pairs describe the old block again,
> + * its clusters are untouched, and the clusters of @rlc are the caller's to
> + * free, unless *@keep_new is set: the old mapping pairs could not be written
> + * back, so the MFT records may still point to @rlc, and its clusters must
> + * stay allocated.  @rlc is neither modified nor freed.
> + */
> +static int ntfs_cb_replace(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			   struct runlist_element *rlc, bool *keep_new)
> +{
> +	struct ntfs_volume *vol = ni->vol;
> +	struct runlist_element *old_rl, *punch_rl = NULL, *rl;
> +	size_t old_count, new_count;
> +	bool mp_changed = false;
> +	int err, cnt;
> +
> +	*keep_new = false;
> +	down_write(&ni->runlist.lock);
> +	err = ntfs_attr_map_whole_runlist(ni);
> +	if (err)
> +		goto unlock;
> +	if (!ni->runlist.rl) {
> +		err = -EIO;
> +		goto unlock;
> +	}
> +
> +	old_count = ni->runlist.count;
> +	old_rl = kvmemdup(ni->runlist.rl, old_count * sizeof(*old_rl),
> +			  GFP_NOFS);
> +	if (!old_rl) {
> +		err = -ENOMEM;
> +		goto unlock;
> +	}
> +
> +	for (cnt = 0; ni->runlist.rl[cnt].length; cnt++)
> +		;
> +	rl = ntfs_rl_punch_hole(ni->runlist.rl, cnt + 1, vcn, len, &punch_rl,
> +				&new_count);
> +	if (IS_ERR(rl)) {
> +		err = PTR_ERR(rl);
> +		kvfree(old_rl);
> +		goto unlock;
> +	}
> +	ni->runlist.rl = rl;
> +	ni->runlist.count = new_count;
> +
> +	rl = ntfs_runlists_merge_keep_src(&ni->runlist, rlc, 0, &new_count);
> +	if (IS_ERR(rl)) {
> +		ntfs_error(vol->sb, "Failed to merge runlists");
> +		err = PTR_ERR(rl);
> +		goto restore;
> +	}
> +	ni->runlist.rl = rl;
> +	ni->runlist.count = new_count;
> +
> +	mp_changed = true;
> +	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
> +	if (err)
> +		goto restore;
> +	up_write(&ni->runlist.lock);
> +	kvfree(old_rl);
> +
> +	if (ntfs_cluster_free_from_rl(vol, punch_rl)) {
> +		ntfs_error(vol->sb,
> +			   "Failed to free the clusters of the old compression block");
> +		NVolSetErrors(vol);
> +	}
> +	kvfree(punch_rl);
> +	return 0;
> +
> +restore:
> +	kvfree(ni->runlist.rl);
> +	ni->runlist.rl = old_rl;
> +	ni->runlist.count = old_count;
> +	/* The mapping pairs may be half written: write the old ones again. */
> +	if (mp_changed && ntfs_attr_update_mapping_pairs_locked(ni, 0, ni)) {
> +		ntfs_error(vol->sb,
> +			   "Failed to restore the mapping pairs of a compression block");
> +		NVolSetErrors(vol);
> +		*keep_new = true;
> +	}
> +	kvfree(punch_rl);
> +unlock:
> +	up_write(&ni->runlist.lock);
> +	return err;
> +}
> +
>   static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		int pages_per_cb, unsigned int page_offset,
>   		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
> @@ -1406,7 +1502,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	u32 rounded, bio_size;
>   	int sz;
>   	unsigned int bsz;
> -	bool fail = false, allzeroes;
> +	bool fail = false, allzeroes, keep_new;
>   	/* a single compressed zero */
>   	static char onezero[] = {0x01, 0xb0, 0x00, 0x00};
>   	/* a couple of compressed zeroes */
> @@ -1418,7 +1514,6 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	u32 done;
>   	int err;
>   	u32 cb_clusters = ni->itype.compressed.block_clusters;
> -	size_t new_rl_count;
>   	struct bio *bio = NULL;
>   	loff_t cb_pos, new_length;
>   	s64 new_vcn;
> @@ -1531,27 +1626,10 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   	}
>   
>   	/* Do not discard the old compression block until the new one is safe. */
> -	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> -	if (err)
> +	err = ntfs_cb_replace(ni, new_vcn, cb_clusters, rlc, &keep_new);
> +	if (err && !keep_new)
>   		goto free_rlc;

Hi Ernest,
     This only covers the paths that allocate new clusters.
The all-zero case above still goes through 
ntfs_non_resident_attr_punch_hole().
If the mapping pairs update fails there, the in-memory runlist already
has the hole and nothing puts it back, so the block reads back as zeroes
even though write() returned an error.
    Fail-nth hits this on this series: the overwrite with zeroes fails
with -ENOMEM and the block then reads back as zeroes until a remount,
while the same test overwriting with data always keeps the old block.

    My suggestion would be to let ntfs_cb_replace() take NULL for rlc and
skip the merge, so that this case goes through it as well. The change
itself is small, and it would keep the three paths consistent.
    What do you think? Looking forward to your opinion.

Thanks,
Baolin.

> -
> -	down_write(&ni->runlist.lock);
> -	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
> -	if (IS_ERR(rl)) {
> -		up_write(&ni->runlist.lock);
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
> -	if (err)
> -		err = -EIO;
> +	kvfree(rlc);
>   	goto out;
>   
>   free_rlc:
> 


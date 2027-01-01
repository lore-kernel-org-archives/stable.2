Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797526;
	b=yn/d+e2of3L4Yvt1eZBpsnL6ByxEmkfqz718SzKUUgbmfXKLCeCFJbyBYd1tlGnmci6g
	 PNoE9afIsU/fKM+6NDVKKtTIBQ9F7yP0OdhPgpaWd4SckxPsY0aAJa07KBY9emH+gxLN9
	 mlo5bJ6uRfcQ7q/GXvQmxFoy+nt1OnrWMV2AXAePsFcbHeenDivSPxPpz0lQQRF7v9Pc6
	 2mZMm0EaUdhWUGAGIgpMcKtyYnBrDIElhQerhJIT62wXX9o59IqgdsJbSAyLso/juGoEJ
	 1Qske5EAjSrTc6DpkRlePXcgBchkfcvDq3vV/bNaLHO5oK+tM6U3JwFX+7nQTwXK4gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797526;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=fwZyefuzyoNUUkasU4hG/moIIEfCSRQh4pClwaEpHOU=;
	b=GppFnLAtWNQ9IO8jar8m+jTJ1gVvcVGEXRSisjtxRZ7utl0+xOg0FrA/g7/Rk4ckZwys
	 rBcJeZCoEREtCrhDaF1t9F/Hq4RPZanK2c9eCCdMiRP+MKhEDYX01N7cruvFiEJ5K+QGu
	 1q5H/PV+ozjBJ1C1ASTaFSi9m9QaaKHvcbUglt9f+fb5yKS3gcMqE+x0o5VNsIziQh6D0
	 UBKAm2I0hWJIP6yjQPx9dohvlJM7f3UEB+ZeX0Tyxw6ZiRSzLU0BxlHSoYt2CUmuySSkz
	 Ngo7j2kb+o4uFMDLD5JWgYFjMsL2O1rjmubjH94oKRUb0CEJmPNEO6RkrGg2jKAihRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dqrVly+F;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174D7606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dqrVly+F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=fwZyefuzyoNUUkasU4hG/moIIEfCSRQh4pClwaEpHOU=;
	b=dqrVly+Fx9s1UlnzQv6Wc0YXKiiYNP/l6RUA+ejaX37YtBHLJTxDLqRba2NIS4
	0bofGWNbicUXU1lW7Bt5jrDM9+5c1PXhhFIYJNHlOLK5PutlVhWyVpeVx59d1ev4
	cvfYGbAZj9m9PbuMxgfuYRkqP2gr+A1uAE3gFFl2K5OE0=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXzx3AeDdrGLQzOQ--.42372S2;
	Fri, 01 Jan 2027 17:58:25 +0800 (CST)
Message-ID: <3af3f3b6-e104-4016-afb0-9078c6526a1c@163.com>
Date: Fri, 1 Jan 2027 17:58:24 +0800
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
Subject: Re: [PATCH v9 08/16] ntfs: hold mrec_lock while a compressed write
 updates the mapping pairs
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-8-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-8-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgAXzx3AeDdrGLQzOQ--.42372S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWDXrW5WF1xXr4kGw1kuFg_yoWrAFyDp3
	9I9rW2k397Xr9Fqwn7tw4q9r4akw10g3yUuryrJ3Way3s0qrn2gFyUtry8ZF48tryxJa1k
	tr4DC3y7Zws0qrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uw18QUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QH2wWs3eMH5FgAA3V



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_write_cb() punches the old compression block, merges the new runs
> and writes the mapping pairs with only the runlist lock held. These
> steps change the MFT record and, when the mapping pairs need another
> extent record, replace the in-memory attribute list. mrec_lock protects
> both, and every other path that writes mapping pairs takes it before
> the runlist lock. ntfs_compress_write() takes it only later, to set
> the initialized size.
> 
> A lookup that holds mrec_lock can therefore run at the same time.
> ntfs_getxattr() walks base_ni->attr_list while ntfs_attrlist_entry_add()
> frees it, which KASAN reports as a use-after-free in ntfs_attr_lookup().
> Three processes calling getxattr() while a fourth rewrites a 4 MiB
> compressed file on a volume with 512-byte clusters and fragmented free
> space trigger it within 30 seconds.
> 
> Take the mrec_lock of the base inode, which owns the MFT record
> and the attribute list, around these updates and for the initialized
> size. The folios of the compression block
> are already locked there, and mrec_lock nests inside the folio lock
> as it does on the iomap paths.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/compress.c | 14 +++++++++++---
>   1 file changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 94c91dae88a..8b43f50e291 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1493,6 +1493,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		int pages_per_cb, unsigned int page_offset,
>   		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
>   {
> +	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>   	struct ntfs_volume *vol = ni->vol;
>   	char *outbuf = ws->outbuf, *pbuf;
>   	u32 compsz, p, insz = ni->itype.compressed.block_size;
> @@ -1570,7 +1571,9 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		memset(&outbuf[compsz], 0, rounded - compsz);
>   		bio_size = rounded;
>   	} else if (allzeroes) {
> +		mutex_lock(&base_ni->mrec_lock);
>   		err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> +		mutex_unlock(&base_ni->mrec_lock);
>   		goto out;
>   	} else {
>   		ntfs_copy_cb(pages, pages_per_cb, page_offset, ws, insz);
> @@ -1592,14 +1595,18 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   		goto free_rlc;
>   
>   	/* Do not discard the old compression block until the new one is safe. */
> +	mutex_lock(&base_ni->mrec_lock);
>   	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);
> -	if (err)
> +	if (err) {
> +		mutex_unlock(&base_ni->mrec_lock);
>   		goto free_rlc;
> +	}
>   
>   	down_write(&ni->runlist.lock);
>   	rl = ntfs_runlists_merge(&ni->runlist, rlc, 0, &new_rl_count);
>   	if (IS_ERR(rl)) {
>   		up_write(&ni->runlist.lock);
> +		mutex_unlock(&base_ni->mrec_lock);
>   		ntfs_error(vol->sb, "Failed to merge runlists");
>   		err = PTR_ERR(rl);
>   		goto free_rlc;
> @@ -1611,6 +1618,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   
>   	err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
>   	up_write(&ni->runlist.lock);
> +	mutex_unlock(&base_ni->mrec_lock);
>   	if (err)
>   		err = -EIO;
>   	goto out;
> @@ -1734,9 +1742,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
>   
>   		err = ntfs_write_cb(ni, pos, pages, pages_per_cb, page_offset, ctx, &ws);
>   		if (!err && pos + copied > ni->initialized_size) {
> -			mutex_lock(&ni->mrec_lock);
> +			mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
>   			err = ntfs_attr_set_initialized_size(ni, pos + copied);
> -			mutex_unlock(&ni->mrec_lock);
> +			mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
>   		}
>   
>   release_pages:
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


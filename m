Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588868;
	b=WA4CBQNQRyCGkN/rjZYhxoZi26xIr8AFzR3GpEtfNz7mVJv10f+eZO4cBMF5MUwS+eO5
	 A8fCSYBEbUTkiyqhShDnoF3peAcmX/8EN2cYuvtSm8vMrhilr0deHCyhaCzI0lkR8fcBs
	 xd/rZbRfvx/UOxnC5Rlp+KClHmKigr+m8hZ6awmYIjGQ1kJpM/BaAxXwtJxr6RmLcful8
	 2tZGAw+h4isoIA5h1I8tMlIQlNSLYEVm6H4XtJQCqmAOZ4q6L6ttIrR8XKohzENPCGowT
	 jCcCFBncLwWtmrAi4X/+NOUPQlGqexXNAx1XAg5BOGjv/u6DOQM3jvUKdyFaLBf4IMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588868;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NMshIvad0BGYieH7VAAhxoGNONaGHoBcqp/ii42+huE=;
	b=gdllNSvVuvZ5eH5hWlbNPi3QnWItHcOo0QxtJeWSxZYq3VUNjXOc1+83rPBnRdoEJl+D
	 SDXCgrC/k0AJ8vDAHBuL10bjViME0lvv9QtgrdW8qwiRTH/uPSjdTx8+/SaCEqGwmz1Wg
	 jYOBw5bRfBsDc4LWlg4ApXGsL84iL9g52wSUocuWEKF1qhGp4HcP/73AZGv0Da8rSWxp6
	 Oqb4vXXQixm3j/bWiQZsV34u0b6ZvkZUW+Js/is9eYkvZuD5dEiA6iQiveoTJpJDrEA2Y
	 w/TmiLidwQxoOfX36lRO0pI/nUZWcGcJNjSx2WxteiXumxK2i0dNUrQh5bHFW2HCRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gEtcBKOE;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8374C606A31F;
	Wed, 30 Dec 2026 00:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8374C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gEtcBKOE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=NMshIvad0BGYieH7VAAhxoGNONaGHoBcqp/ii42+huE=;
	b=gEtcBKOE/iVpt9ETVtwwJx2kYQwCS9nT1aj/yrJ02WUIaFRekvsePf1y24rFRq
	kVuM2eBJ3X17nzqSvf3CFnu6OnhSmIPp56aR8SQ8jHSmCtJ4VVkjtR4Z1ubHkRcx
	QbiLwe5tG25BrchB5tV8aSkvnVEWWs/nZFLzM6gMct1OM=
Received: from [IPV6:2409:8900:18f3:3cfd:c974:c18f:ecb4:1d46] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD356uxSTRrcvnKRw--.24603S2;
	Wed, 30 Dec 2026 08:00:51 +0800 (CST)
Message-ID: <cb23b675-9cb3-4701-a876-4c42ba7ba788@163.com>
Date: Wed, 30 Dec 2026 08:00:49 +0800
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
Subject: Re: [PATCH v2] ntfs: don't reuse an attribute instance number that is
 still in use
To: Wahid Khan <wahidzk0091@gmail.com>, linkinjeon@kernel.org
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261229075931.2862473-1-wahidzk0091@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261229075931.2862473-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD356uxSTRrcvnKRw--.24603S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrW8GrykAFWfXw4xKr15urg_yoW7Kr17pF
	W3Cr9xtrsxAr17JasFvr4Uua4Fqw4rW34UXryqg34akFsYqw1xtryftrWagF1IyrZ5Jr1Y
	qr4qg3y3CayDZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hNmMWs0SbPZEgAA3A



在 2026/12/29 15:59, Wahid Khan 写道:
> The instance number of a new attribute comes from the 16-bit
> next_attr_instance counter of the mft record, which wraps to zero after
> 65536 attributes have been added to that record. The new attribute can
> then get the number of one that is still there, $STANDARD_INFORMATION for
> instance.
> 
> ntfs_external_attr_find() matches an attribute list entry to a record by
> instance number, then fails with -EIO when the type or name differs:
> 
>    ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
>    mft 0x1b, type 0x30. Unmount and run chkdsk.
> 
> The damage is on disk. After unmount and mount, writing to the file and
> linking it still fail.
> 
> One unprivileged task hits this by calling link() and unlink() on a file
> with a few link names, after 150000 to 200000 calls, which takes seconds.
> The counter is stored on disk, so it also adds up over the life of the
> file.
> 
> Skip the numbers that are in use in the record. The walk stops at a
> record length that does not fit, as the records after the new one have
> not been checked. Under KASAN, the same calls then run past the point of
> failure without errors.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
> ---
> v2:
> - Stop the walk at a record length that does not fit (Sashiko).
> - Not changed: next_attr_instance can still end up below a live instance.
>    It already wraps without this patch, and ntfs-3g wraps the same way.
> 
>   fs/ntfs/attrib.c | 43 ++++++++++++++++++++++++++++++++++---------
>   1 file changed, 34 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c9e5e06a3fc..1daee9fdf02 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -1654,6 +1654,37 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
>   			val, val_len, ctx);
>   }
>   
> +/*
> + * Instance numbers are 16 bits and wrap, so skip those which another attribute
> + * in this mft record still uses. @new is the attribute being given a number.
> + */
> +static __le16 ntfs_attr_new_instance(struct mft_record *m,
> +				     const struct attr_record *new)
> +{
> +	u16 instance = le16_to_cpu(m->next_attr_instance);
> +	u8 *end = (u8 *)m + le32_to_cpu(m->bytes_in_use);
> +	struct attr_record *a;
> +	u32 len;
> +
> +again:
> +	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
> +	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
> +	     a->type != AT_END;
> +	     a = (void *)a + len) {
> +		if (a != new && le16_to_cpu(a->instance) == instance) {
> +			instance++;
> +			goto again;
> +		}
> +		/* The records after @new have not been checked by a lookup. */
> +		len = le32_to_cpu(a->length);
> +		if (len < offsetofend(struct attr_record, instance) ||
> +		    len > end - (u8 *)a)
> +			break;
> +	}
> +	m->next_attr_instance = cpu_to_le16(instance + 1);
> +	return cpu_to_le16(instance);
> +}
> +
>   /**
>    * ntfs_attr_init_search_ctx - initialize an attribute search context
>    * @ctx:        attribute search context to initialize
> @@ -2628,7 +2659,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
>   				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
>   
>   	a->flags = flags;
> -	a->instance = m->next_attr_instance;
> +	a->instance = ntfs_attr_new_instance(m, a);
>   	a->data.resident.value_length = cpu_to_le32(size);
>   	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
>   	if (val)
> @@ -2642,8 +2673,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
>   	if (name_len)
>   		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
>   				name, sizeof(__le16) * name_len);
> -	m->next_attr_instance =
> -		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
>   	if (ni->nr_extents == -1)
>   		base_ni = ni->ext.base_ntfs_ino;
>   	else
> @@ -2757,7 +2786,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
>   					      data.non_resident.compressed_size) +
>   			csize_len);
>   	a->flags = flags;
> -	a->instance = m->next_attr_instance;
> +	a->instance = ntfs_attr_new_instance(m, a);
>   	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
>   	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
>   	/*
> @@ -2779,8 +2808,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
>   	if (name_len)
>   		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
>   				name, sizeof(__le16) * name_len);
> -	m->next_attr_instance =
> -		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
>   	if (ni->nr_extents == -1)
>   		base_ni = ni->ext.base_ntfs_ino;
>   	else
> @@ -3641,9 +3668,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
>   		goto put_err_out;
>   	}
>   	memcpy(nctx->attr, a, le32_to_cpu(a->length));
> -	nctx->attr->instance = nctx->mrec->next_attr_instance;
> -	nctx->mrec->next_attr_instance =
> -		cpu_to_le16((le16_to_cpu(nctx->mrec->next_attr_instance) + 1) & 0xffff);
> +	nctx->attr->instance = ntfs_attr_new_instance(nctx->mrec, nctx->attr);
>   	err = ntfs_attr_record_resize(ctx->mrec, a, 0);
>   	if (err) {
>   		err = -EFSCORRUPTED;

Hi Wahid,
    Thanks for the patch.
    I reproduced it on 2e776dbff0f6 in a QEMU guest, with a file carrying
six long link names and link()/unlink() in a loop.
Without the patch the unlink() at pair 65529 fails with EIO and
"ntfs_external_attr_find(): Base inode ... contains corrupt attribute"
is logged.  After an unmount and a mount, every name of the file fails
to stat with EIO, so the file cannot be reached at all any more.  With
the patch the same loop ran 130000 pairs and, after a remount, 3000
more, with no error; the link count and the data are intact.
    Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


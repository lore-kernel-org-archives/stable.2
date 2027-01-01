Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779559;
	b=n5pAsuxShP02wDeZXcT6pxs1T2ofrUh2g6W7Z1/2tSZAKNCXYfSo5HiJ2Uba+XZbcXcG
	 TFmI5MuHzQEvnNySVYUXUGOzz4iGZZkJqcR+M8JB8yiftYWS8kQ6NlQGujDSPYMzpwP1p
	 nRIOoYsQvNxRa0Rx60orTN2as+jqGQ+u0zKkNWrPCJp8vjnzOpSkTbzUZE9b8Zui2jW8D
	 lk2dulJpgXO1aTnIasiSbAW/ZLps0lIAxDmXEqF/oJcUj9YjmznWIwVPiVx5pHuHrZ4cC
	 lAW5qFN16VPu4ppbUmvgxNrsobp1T8L5cRhdm8MWb3ZHIBweAdiQUFM8IdMbYxHE3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779559;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=E5aPvqWFm+fIPmJKiUg9xFAnO1bPh0iG78q0rnl7w7Y=;
	b=snbtApR8JLxU5D+laIGrC3WIUnfdhjsjqA7ODL4zfAGfl71DdBPI9LTpejv458G2b8Jp
	 8ZLNwRIeXf70a1QoJq+ThBlYmntuWPjicrqXPRegVOwVRN9YtTf4JIOeDc83gSxYpMTid
	 UT0/7HhxQ5EazwM10GgcqD5L/ydZh+I8O5+ui081KaBh/ET9m36ThWZg6Odp4uEff8coS
	 gOmMia5MyTbrCTv3W1VTkUlmO2Tm1Tmh1w7VZsslR2NU5cf3Cm/3j3jQ/TfUAU6Bea+nV
	 k+RP7B64PfDRRYB6LNhlDF/A8SktmewFZ+ZC3wdUESXMzKFZO/QPHmfUcAFM1vsFL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nm9ASVWi;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8FD606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 04:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nm9ASVWi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=E5aPvqWFm+fIPmJKiUg9xFAnO1bPh0iG78q0rnl7w7Y=;
	b=nm9ASVWiF2MSMHYJzAAnKITxHSINTmZzTv21PUPUZiLgNpsylQjEhslKG6EwnK
	xQVKxvhkNTuXiPsTgcf1xVVKI5qKHgIJjh3Q097sk9SZxcUuwReYz19deArjh4Va
	zU7TqVsXFyysV+3QZeWoGQT1evEBnL0l5yi119Lxoo9pY=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnv6WMMjdrEPIjTA--.31810S2;
	Fri, 01 Jan 2027 12:58:53 +0800 (CST)
Message-ID: <bd7369d3-9655-4317-a59b-743178f637fb@163.com>
Date: Fri, 1 Jan 2027 12:58:52 +0800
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
Subject: Re: [PATCH v8 2/9] ntfs: keep attribute writes out of filesystem
 reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-2-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-2-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnv6WMMjdrEPIjTA--.31810S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWfKFWDXr4Uur18ZFyftFb_yoW5ur17pa
	9FkFy3G3y0qry7Gr9a9F42vF4Ygay8Gr4jvw17tw1fA3WqqwnrtF9Yvw1jv3WxKrWxArWj
	qr4qkryakr1jqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2iiDUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g5YI2s3Mo4XHAAA30



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_inode_attr_pwrite() allocates page cache folios with __GFP_FS, and
> most callers hold an mrec_lock. __ntfs_create() and __ntfs_link(),
> for example, hold the directory's mrec_lock while ntfs_ie_add() writes
> an index block. Reclaim can then take the mrec_lock of an inode that
> it evicts.
> 
> Run the write in a memalloc_nofs_save() scope.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Cc: stable@vger.kernel.org
> Reported-by: Baolin Liu <liubaolin12138@163.com>
> Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
>   1 file changed, 31 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 33b23d66a99..44e4357a78b 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -9,6 +9,7 @@
>   #include <linux/writeback.h>
>   #include <linux/seq_file.h>
>   #include <linux/mm.h>
> +#include <linux/sched/mm.h>
>   
>   #include "lcnalloc.h"
>   #include "time.h"
> @@ -4166,7 +4167,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
>   	return ret ? ret : written;
>   }
>   
> -s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
> +static s64 __ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count,
> +				    u8 *buf, bool sync)
>   {
>   	struct ntfs_inode *ni = NTFS_I(vi);
>   	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
> @@ -4270,6 +4272,34 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
>   	return ret;
>   }
>   
> +/**
> + * ntfs_inode_attr_pwrite - write to an attribute through its page cache
> + * @vi:		attribute inode to write to
> + * @pos:	byte offset in the attribute
> + * @count:	number of bytes to write
> + * @buf:	data to write
> + * @sync:	write the data of a non-resident attribute back before returning
> + *
> + * Return: the number of bytes written, or a negative error code.
> + */
> +s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
> +{
> +	unsigned int nofs_flags;
> +	s64 ret;
> +
> +	/*
> +	 * Callers can hold the mrec_lock of the inode the attribute belongs
> +	 * to, for example of a directory while ntfs_ie_add() writes an index
> +	 * block. Reclaim takes an mrec_lock when it evicts an inode whose mft
> +	 * record is still dirty, so keep the page cache allocations of the
> +	 * write out of the filesystem.
> +	 */
> +	nofs_flags = memalloc_nofs_save();
> +	ret = __ntfs_inode_attr_pwrite(vi, pos, count, buf, sync);
> +	memalloc_nofs_restore(nofs_flags);
> +	return ret;
> +}
> +
>   struct folio *ntfs_get_locked_folio(struct address_space *mapping,
>   		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra)
>   {
> 

Looks good to me, thanks.

Tested with v8: lockdep shows no edge between fs_reclaim and the
mrec_lock classes, with the directory read under 658 MiB of memory
pressure for 420 s.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


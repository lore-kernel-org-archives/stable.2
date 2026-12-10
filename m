Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867989;
	b=m4JWWfWe2jxyRcl96+++dJTjPWnW8UK0MrhETyllYGQczabIj3bACVGrL68cm0F9RIFr
	 rcCTZdulelyTWjSHILGujQ9orPKuWLgQe3yIGFGX1L9EEH7Du0IJaQkTV7C345YUgJp0J
	 nyn9+BjXlo6pV5tWX2IsSNxMZNs9+/QR265MHcIIOgkoPdyhVpPdoeuYUatqi8I0FzEhY
	 K4+Uq8QYzMFfLYx4gTCMlSCz9UuNvHBDRvJmN+lOn7JnQKi2rOL8I5rUh2mxepoJvgi0I
	 5xATU/Jz7pQOpuG2GsDjFMoUsvvaLqo/1Z1mG23jecuYMXtcIIk4szFyC6yf2B0Eq5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867989;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=N+7ee/toOPKB/gsjLfX4EEJQxY4bnJrkfpPnJQVJ5jw=;
	b=GAAhfud0/ukeKZL7j68UlIUltv35c9Fzs+5tbpJjL0JDHYhlXtxnLfghN34HRicVGm6h
	 xkRBwHJ+ziACx5cNZCD+ImAVMNnp7lYXIPeR3dLEGZL22kNszVlUjzZXbzBYD4KWzDUOm
	 EYyW7Xq9aUSj3w2Yg0XtxmceErB/p+r4XudTjYhnnFa6C7csJ3ALVax63wLVdvtPXNHNP
	 4TxB8u14TmqJa9YOTMvrBDIGZFJcm+BeRTtBV+v0ykZBdg78g7W9QKh43XMHdwRqFnNqZ
	 4Fh37lJBgp7zDZFuzaa+rLdm89zeMC3OclTFPUZbAygOippM2gi1FsjeZhMolez8B1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yg6HunJr;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2D4606A31A;
	Thu, 10 Dec 2026 01:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yg6HunJr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796867985; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=N+7ee/toOPKB/gsjLfX4EEJQxY4bnJrkfpPnJQVJ5jw=;
	b=Yg6HunJrFW1N+0wPVvT0eAvJP8iKSuHSvzDtJIzeyb5qk/8SZvGW/J1hSuPDUJl6RlGMeB4bbO3PELnWuFd8EX3iVaHrAQs52zP5zxxf+B+d2Bc196PujNiYWg6lmtBmK1DYeyyF783eFjWANG/mIcnBm+iOTgC+LktynutJ2wk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGuvkzR_1796867983;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGuvkzR_1796867983 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:59:44 +0800
Message-ID: <7375fd99-f422-45a7-8c7f-b81900afb871@linux.alibaba.com>
Date: Thu, 10 Dec 2026 09:59:43 +0800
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
Subject: Re: [PATCH v2] ocfs2: do not reject an inline punch that ends past
 the inline area
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, Andrew Morton
 <akpm@linux-foundation.org>, Edward Adam Davis <eadavis@qq.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261207142319.1356204-1-hengyul@cs.unc.edu>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261207142319.1356204-1-hengyul@cs.unc.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 10:23 PM, Hengyu Liang wrote:
> Commit bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe
> overflow") made ocfs2_remove_inode_range() return -EINVAL when the range
> ends past the inline capacity of the inode. However, the data of an inline
> file ends at i_size, and a range past that is normal. It works on extent
> files and on the other filesystems.
> 
> As of now, fallocate(FALLOC_FL_PUNCH_HOLE) and madvise(MADV_REMOVE) of a
> block or more on a small file fail with EINVAL and leave the data as it is.
> 
> The issue can be reproduced on a default 4K volume with:
> 
>     xfs_io -f -c "pwrite 0 3000" -c "fpunch 1000 4096" /mnt/f
> 
> Before that commit, the call returns 0 and zeroes 2000 bytes. After that
> commit, it returns EINVAL.
> 
> This patch limits the range to i_size and the inline capacity, and returns
> early when nothing is left. Both ends then fit in the unsigned int
> arguments of ocfs2_truncate_inline(), so the overflow fixed by that commit
> does not come back.
> 
> Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
> ---
> v2:
> - Also bound the range by id_count, so the fix does not depend on
>   1524af3685b3 in stable trees (Joseph Qi).
> 
> v1: https://lore.kernel.org/all/20261207051500.949104-1-hengyul@cs.unc.edu/
> 
>  fs/ocfs2/file.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
> index 82c88fa8e98f..0448d157cacf 100644
> --- a/fs/ocfs2/file.c
> +++ b/fs/ocfs2/file.c
> @@ -1825,15 +1825,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
>  
>  	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
>  		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);

Have to guard the signed value before casting, e.g.:

	if (id_count <= 0) {
		ret = ocfs2_eror(inode->i_sb,
				 "Invalid inline inode #%llu: negative inline capacity %d\n",
				 (unsigned long long)OCFS2_I(inode)->ip_blkno, id_count);
		goto out;
	}


Thanks,
Joseph

> +		u64 byte_end = min3(byte_start + byte_len,
> +				    (u64)i_size_read(inode), (u64)id_count);
>  
> -		if (byte_start > id_count || byte_start + byte_len > id_count) {
> -			ret = -EINVAL;
> -			mlog_errno(ret);
> +		/* Both fit in the unsigned int of ocfs2_truncate_inline(). */
> +		if (byte_start >= byte_end)
>  			goto out;
> -		}
>  
>  		ret = ocfs2_truncate_inline(inode, di_bh, byte_start,
> -					    byte_start + byte_len, 0);
> +					    byte_end, 0);
>  		if (ret) {
>  			mlog_errno(ret);
>  			goto out;


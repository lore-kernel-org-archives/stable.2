Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648664;
	b=LQVU39jyYOKAuMpavYFNexZaV4iht3tQ2NlkLdJjSrpis4RsTlGGZF01NfeuK6iXni5y
	 oNu/ZX39QlI8T7KBftS0RqeQn/EV7zWapA4lXbX+QuhlZhJ2ZfQFoCN3YQ6HxhItwuZL2
	 5yqmylesS8YlT+C+YhH5Lo43B0L3tzoHem56IOpUu6jmSS5hg2+caKwFtzQK15UimrGAd
	 drYPAKZn3RR96AzBEk/WxLenrNGZhB6H70aXcjlLR5VJxVnmylQM5ZzDNT4fNuZcAA16z
	 k5+fQVorgCNo9X+tLVSwNk5DNfhRnNBBY870v6JVXEbYXovivSotkeoHkTSQSNnq3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648664;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2X8WEDS2mINyQmQRqRdseboy4Kv6j+LFtaOZ7VTs0qc=;
	b=cJXj3bgWjhKPtL+mu29fCRRNasH5w4HL+htjzJh7kl3YGDjock9b/dzg1oPEclF3CJAu
	 jR8EhIi9iJRG/JYE9+4uNDU8Rvfm+QW4IvdP6QWdLomCI0wqThvvjRODfvaBZnfqex1MH
	 vWJ61L7+LvEVYnvhOzNnBxuh6HNrjN0fwy9p/5mEOpJlCy9Y7h3W4VbySLuMu3LIAOT07
	 1NGxdfpihynp4uSyrB/7Y5YZySv8GOsRHQKyahxuGrH0gb9DfYMR4dbv2srPomtzDoaoV
	 lvsDpIbHJA7mAwx1Pb+slJVENK86taHrGggh3QtvwEr0mB9+2I5Tu2lFnC7fIvwGgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IUXhBlLQ;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BF0606A321;
	Mon,  7 Dec 2026 13:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BF0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IUXhBlLQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796648658; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=2X8WEDS2mINyQmQRqRdseboy4Kv6j+LFtaOZ7VTs0qc=;
	b=IUXhBlLQTR8NRz95HTFZWfz9ROn+dOXa0yHBBjjZmHiJhQyleGHqpcUbCv+TNOqwUQeUSDHWtvcuLMKzMBh4Oy++is6dlKYIH0fYilQz3qQXyZQMQThupE1O+zJv/UYeed56jtW060on+/kp+IR/5uovWmi/qVjaW62F0X7RNiE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R741e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGWrzHT_1796648656;
Received: from 30.221.146.93(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGWrzHT_1796648656 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 21:04:17 +0800
Message-ID: <8f70b29f-b350-4ee6-a1c4-bdf9fa796df3@linux.alibaba.com>
Date: Mon, 7 Dec 2026 21:04:16 +0800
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
Subject: Re: [PATCH] ocfs2: do not reject an inline punch that ends past the
 inline area
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Heming Zhao <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Andrew Morton <akpm@linux-foundation.org>,
 Edward Adam Davis <eadavis@qq.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207051500.949104-1-hengyul@cs.unc.edu>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261207051500.949104-1-hengyul@cs.unc.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 1:15 PM, Hengyu Liang wrote:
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
> This patch limits the range to i_size and returns early when nothing is
> left. Both ends then fit in the unsigned int arguments of
> ocfs2_truncate_inline(), so the syzbot issue stays fixed. i_size of an
> inline inode is already checked against id_count when the inode is read.
> 

So it depends on 1524af3685b3, right?

But 1524af3685b3 lands on 7.0, while is newer than the "Fixes" commit
bc0a2f3a73fc. So if LTS maintainer backports this onto a old kernel
without 1524af3685b3, it seems unsafe.

So either:
1. Declare the prerequisite, e.g. mark the Cc stable kernel version
which has the 1524af3685b3 backported.
2. Make it self-safe, bound by id_count as well, e.g. 
min3(byte_start + byte_len, i_size, id_count).

Thanks,
Joseph

> Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
> ---
>  fs/ocfs2/file.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
> index 82c88fa8e98f..08f701b3f34f 100644
> --- a/fs/ocfs2/file.c
> +++ b/fs/ocfs2/file.c
> @@ -1824,16 +1824,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
>  		return 0;
>  
>  	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
> -		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
> +		u64 byte_end = min_t(u64, byte_start + byte_len,
> +				     i_size_read(inode));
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


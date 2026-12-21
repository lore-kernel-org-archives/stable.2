Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815614;
	b=07bAIxlqwuqn/Rqg0R8TzIqoEizrqNaKipIH3vMpJv6btCDGeJlhBuB4dJzROiSWf/9I
	 nsL/B3G/F3tYJgTmRCzk4glTDLObRhbOoowXvAEpGV2LfVdYgdF5tgMJQPAbK7TlblBdU
	 vqBoMbr36uiKTBW2ZqB7dNHhvY9NDOWcGg9HG5zHi36EArrZYq769tlKTOpwOYUrHeGch
	 bmS18Y2GNEiL0vsMRuKY+UxMkB3R8tpJ7TLgiYGdA5yv0RtyNgzOW//VeAFR9N/WsmJlb
	 7xRMRkTVKQ/CxURLWQ6TwOh5yxQ4b9gb8KytT2JJMIKjvp2b+1JvgrAkIs7ehxhpwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
	b=ELBSH8S+zlk2FLeQLhh7onslO9FyQMK0ZLuLIIHZANch3J0XluD3dpbVQJk/L7GxiZEe
	 +atBWgqqo5ThJJVqlr8uOa1XDxByXQ5TwSniS5KCrV7ITrNmw9XgEJJ8Y264Pf0C4V2t4
	 o80eqtP6cLRu+SEofrlNsOU5wf6On/SX+Y7V4jJbwkvKVX8k7yqfspumjze4N6j/xf9VZ
	 H9M/0fzhkU9JpGHbcrQxe7nWYawJ0bjuh7v3rmD7fycRc9CFuc6GoX+Ifs81v1TXWJ8cx
	 Maenyhlz428NYlG6neUAzVi4KeC/SEESDc+301PgZ+L4geovOTvfCakssDid+c0BAKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DTytBJIv;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE44606A32F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE44606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DTytBJIv
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8910d8f6so4150845e9.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797815611; x=1798420411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
        b=DTytBJIvdIarnsx35o6WDvfEbFRf4OY/3gdViNuq8ZjVTLU7x8wM6hU+XSX6agYMBn
         3zYAo+/lcCgbzS7rin7m1eBbpznoEBofYvMGhiOPbDnM561TfpFhK/la8g47ooXfVZeh
         mGrNnZtdpJbSWg/x0DWZJu1c9PxEnoxgA90R9Nq8mJ1+jR9qhvvOe02bNbmcGoz8ko/E
         63cnm5OXURCbZ1bIO/SKXZBg9MJ1+TnGOyPFD9eerXJBIU99cLFMmr19gBC7urWBYVEU
         /lNiEhObCJn6Qdjinpzur2QkUd3CjDgzWD72ZjenfBa9hiujfkts62aFZDTlyNcBzB6G
         Nnzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815611; x=1798420411;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpRQlQ2919En637MZtgf60x+KCWTIQJsfrJadkAWN7U=;
        b=TFHZt6PJa3X3uC2f4mM/t1piPw4oA0u6mfT+gdLfQOkRnpCuQgAXBTgEH8+SEIqQcP
         dK4nTHxjDL7/pjs8hOuly/ipJkYm8iIhcrXn2Ppeczkzf5YFV9kFBaKjvdbmhYSIYzxi
         dYCtX1IIpdQVSTLt1SbVenpk2pwF23M8UV/4vqddcj3VPQknZOzWs7nJdDVAZ6iyhJlJ
         FkVaorwxdpJjxTlpvhFl2dyAmqRIpXuj5sErSQavRbPQfQY+Y1AdkehIR7eeu3/iRtbK
         lnGtlucAInm7Mna0YA6HYHMb/KDoEmS/asIFKV3/CfwNIwpcMYRmX6TUyEk7b8yFgEIr
         Wi8A==
X-Forwarded-Encrypted: i=1; AL+hErE0jC/q7VAjI293TLOnO/wGxzkATsCveN6G2bYF/l4G23Fdgj/ebuwUmM6tHOoPlFR8hi3WfsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmj3hj1fM8D0v0q/06rDKekgt3YV7ySsGymsCiH0S7sAgMC3x7
	dqrUeL8dzcnKpny5YGgckUvMtomZ6ER9/fegnqgm5KuTBq1Tj4DoQR3YAv2Pc9uDW7c=
X-Gm-Gg: AZFdTZfhWsSLHZxxh0TIMuC+iT9c4tmkPJVOhEvCPP35qQN1y5XxV8jX7VrciPSOS9U
	MeIfVIyEeSI/NUEQ+IlMhnCfcD+lVumno0eUl9E64XVG82CMDTq3CzlDf+Jz9LUf/8B5/qa8JYr
	UA7qy8UBem1UJw9pFPLW9iie7QK/b3/cZllvU2PC3SOQ18Iwa0aghq3xSDscXCaFvZz2fDjPVPE
	ZGAMJ3jrS0ey5MI96HqF83UwCCLy6CCXs2zpj8hp/W7LhA4dQIJF58XmV2VAgPembZz0R7ivdbp
	hAzwCzi4nXtNmHVru3UQtyAzgDaWN7hSMwKc1n8YmLDy+1u15kFBk9i8VYg7qcSHkjGaysrLkQT
	ZzIsZsgF+bzrehZQ7E4aK1QvJODSMgaPrK8O8XlLuaU0fmnEdsFFtU81cE0OW26bn9kMkdO+5wM
	ILAQ0O6gMTIkSPjBPe+5w4lMKS6wWzJ3vUsOQcQ9XUtnFeY3GWqGk0kVgo65flXo5JJGla1EmLc
	NAPcTWGWVhR3bV+buP0NTRhf+LtekBuGsy1OOoI2eGDKqd7eoR1lxtkB5u7/XrHxrPruJymRdcb
	o1+jp4vbFbdDUqbjG90aSw7lkiglMomTxDPETYqv0EeMrCISPfAL268e
X-Received: by 2002:a05:600c:620b:b0:4bd:b2e4:9899 with SMTP id 5b1f17b1804b1-4bdb2e49954mr90318875e9.2.1797815611300;
        Sun, 20 Dec 2026 17:13:31 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm4463864a91.5.2026.12.20.17.13.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 17:13:30 -0800 (PST)
Message-ID: <d1a2cc6e-be32-4181-86de-7eec1e199526@suse.com>
Date: Mon, 21 Dec 2026 09:13:25 +0800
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
Subject: Re: [PATCH] ocfs2: reserve extend credits in
 ocfs2_add_refcount_flag()
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Yifan Deng <cucdylandeng@gmail.com>, stable@vger.kernel.org
References: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 21:39, Joseph Qi wrote:
> ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
> split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
> transaction with only credits = 1 plus the refcount-tree credits from
> ocfs2_calc_refcount_meta_credits().  It never adds
> ocfs2_calc_extend_credits() for data_et itself.
> 
> ocfs2_mark_extent_refcounted() can split data_et and grow the tree
> (ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()).
> When the extent list is full, dirtying the root, the edge blocks, the new
> extent block and the suballocator bitmap consumes more credits than were
> reserved, so jbd2_journal_dirty_metadata() hits
> WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), returns -ENOSPC and
> aborts the journal, forcing the filesystem read-only:
> 
>    WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
>    ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
>    ocfs2_grow_tree (fs/ocfs2/alloc.c:1476)
>    ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
>    ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
>    ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
>    ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:3753)
>    ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
>    ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
>    vfs_copy_file_range (fs/read_write.c:1581)
> 
> This is reachable on a clean refcount-enabled volume with no fault
> injection: a file whose inode extent list is full, reflinked in a way
> that splits an extent.
> 
> Initialize credits with ocfs2_calc_extend_credits(sb, data_et->et_root_el)
> instead of 1.  That already accounts for the root_el / dinode update plus
> the suballocator and extent-block updates, matching what
> ocfs2_lock_refcount_allocators() does for ocfs2_add_refcounted_extent().
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucdylandeng@gmail.com/
> Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal file's extents.")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

Looks good to me
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> ---
>   fs/ocfs2/refcounttree.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 44a191f7e352..9aab4de178b3 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -3768,12 +3768,13 @@ int ocfs2_add_refcount_flag(struct inode *inode,
>   {
>   	int ret;
>   	handle_t *handle;
> -	int credits = 1, ref_blocks = 0;
> +	int credits = 0, ref_blocks = 0;
>   	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
>   	struct ocfs2_alloc_context *meta_ac = NULL;
>   
>   	/* We need to be able to handle at least an extent tree split. */
>   	ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);
> +	credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el);
>   
>   	ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
>   					       ref_ci, ref_root_bh,


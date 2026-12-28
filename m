Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444407;
	b=qZ9gnkEauHQro1DrKXezsyj1jOSfaE6k4sT48oMXnH1CQsMom9m/WJnnstUwoNjnEK+S
	 tTD+YSoWzgigBSsRmmu+KJdTnxBWuqe5zYNI/Su8XspFm4B6Hlr0+VWNtq8dIxviQcCIw
	 zA+bTXAoGVtLmlpEsC1DFb+tt4ExwVEf7BJNT8/Q94mcXvi1hhTzplrEREEpFfNcfu3s4
	 AfSP67RswPe+LMSlsQkyF79EV06gHTM6CdGXYjO/Of3MNx8mPsBcm41btzvB4z2u/OhZV
	 3kTg1nTC81RfDQ97Y846DuDUZIoWnSXWajMMQD92G5UUVHZPKxA5pIhbHTch4KDW5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+S8U3dE+6/WrkouPGHsxV4J1ISFUrm+mhRwQl0yjOUw=;
	b=tgM7sFFX0p+DUsqLafFRxpYe3A2du00HfgzfDYAXTiyA3PI0jkvqdJNERaUPWNA4sOJM
	 mibLctWWDw5s6ujbADsEvw5YpskKWENH+WkY8DVTPDs470MbKVpI0kswTGjC0C4oFjX9C
	 J7JZnJx3bWA0JLoD2ebIjUr7BV7ToSmelQV/kNSJp13mo+69Mof2eVNt2idgIw9O5nPTo
	 N6K9kruuXNvBgLvRsnzVWBZZYW+BRqutCQgoftBlN46HYQw6U7o55QtR5KgvJJKQfNY3p
	 hWIhi75mQlY5UvDHa8fXYTHfGPwB2cQfXrWVnxm1bCdc6FF8DJQqYkOMFzLOlTn/n+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UvC1FdeX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3235606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3235606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UvC1FdeX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so7131155e9.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798444405; x=1799049205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8U3dE+6/WrkouPGHsxV4J1ISFUrm+mhRwQl0yjOUw=;
        b=UvC1FdeXD6JakpOgBuZQNi+i4V0XWqylagt1uSdZqIzNq3gs/PHOJajozjWNY8im9N
         FrUJKiTmnR6oa+LpBl0xZhPPlge+lcgt3/YnajchJL/Z1+XN76EkU0DzTRkQ2FuqMGW9
         /Kf8WNtOPT6FwhG4K4kRWyvD6A0X/kMldqrGSgvpNJGXRpx7Sl81zooWktiUVicFcU4R
         DfjdyARk5LVhQL7uoYB8beeuTBXojTkcbvf+WNLQ08d+LJQv9h+mLgRgXqjWfeIsIdLO
         aPsAySQluWP98Gk154uEeQOWyKeVkL6MJq4E9zJReWI44p7iFpX0/uIGGE5WXriDtHU3
         vmyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444405; x=1799049205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8U3dE+6/WrkouPGHsxV4J1ISFUrm+mhRwQl0yjOUw=;
        b=HXPPOyjkyjktF5vDhFe7go/f9+U6Hu+ly31vM3cI5j6OW0DFEe9JUJjusUwZOyyBLi
         cbHXbiqP7AHQutSzUfl+N4PkK3l3BGzae9/R88If3KSgxeqz+VBHmgQNharvjUEMh4r0
         R84nGGHsBEiDlX/cT7kUifUybyT6wTP7wzbqvmLScWlK+5si9K86vjQxkW59riguUGiA
         3TjlHxWJEKS5TaONFtZ4oXPRL0rjKQgv4BLtITKImxBxCwX/Ip0NcIBY+dJ/Q7pdSjKR
         g4uohosUQ77ZoDxcOOgzJfAgPoSH+xrNVyDHuoWCzrOAd79IJxNvyhP9newAKwswwoMd
         +i7A==
X-Forwarded-Encrypted: i=1; AL+hErFfnUObSMmSl9r7hS3oPreZ2VcJ8tO21pJWumMnctq5+EMqQQowHbOf3iGw4L8FPhZOWEcJGZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6yvZF6aqHd0U6Iww+UQiiKzuKgyGbqtXcFz/jUsH2pRW2tIbj
	npajlWQdst9s+4m34w0SAdSNFIQhfIjgBbruER/YtO8W8L2oR6lL58F5p/Hn5OREOlM=
X-Gm-Gg: AZFdTZcJO4zVEjJMHTiCUkVkKRZj4mIPNKsXzFbULvo6ZLLsk9BTlUB9gvScsy8cCxt
	7jPtf85CdpIxv46j34G+JO+mE8c8REYCaor1D1sihu8l1jB7G4AqiBnYHIZpNp/PDYMbA5LJHjT
	QEJTYhTgadYJmczn08nYgyXhu73fdEaYbDC8QCEVHbOLLObYMkIcUORbs/zW4N92Yv0H0+HPUuu
	uLyHVWNKlYbnj2wEFmDqFh0Qg+9gG9KfYFgmHi9PKvKg3WNaSrSrcjhLQ6DSlOxXSOn5+lbwLbK
	D0QwHdUuL+UVqjVgHB+Tkt5GOIL2L9EBDXxOJslFBo1qLu2hstImClhPp3nuHSEF+DJHfwnYbXy
	seQg9BLfJWZPChjdmrzvejr3CXpzde1RQwreLftN+YLmsHtGRSXKj2dQrhXcRhqOZZfGgktS3Xt
	1sVeX1m1YGZ0dcIHgucqEsS57d+T1eCZ/KeID7RKKRW/Oapc5CF088gsCsoXW5EARPcxuhfr4/3
	s15FbsalDY1jkPPx4etahZBA2IaqNPcxTtHO292SaxkfqDQ7U8sz4cxz0dVT9hxO/LPkQE3AVMf
	CZrStoDJZ9I/jeyigIVwJ2ob6y0f5w9uH9Ptw6u2R5q3w9bXNFdnnmXWmc1D3KEXDwe2nuTibUO
	POg==
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr294442745e9.1.1798444405045;
        Sun, 27 Dec 2026 23:53:25 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm58679975ad.9.2026.12.27.23.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 23:53:24 -0800 (PST)
Message-ID: <e23e09fe-d2b3-41d3-b9e0-cd1897c840f1@suse.com>
Date: Mon, 28 Dec 2026 15:53:18 +0800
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
Subject: Re: [PATCH] ocfs2: skip reclaim for discontiguous suballocator groups
To: Michael Latman <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev,
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Su Yue <glass.su@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
References: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 14:33, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() clears a single range of bits in
> the global bitmap starting at the group descriptor.  It computes the
> length from c_total, which counts blocks in all extents of the group.
> 
> For a discontiguous group, this can mark clusters in use between
> extents as free and leave clusters in later extents allocated.  If the
> range crosses a global bitmap group boundary, the bounds check fails
> after the group has been detached and OCFS2 can go read-only.
> 
> Skip discontiguous groups in ocfs2_do_suballoc_reclaim() before
> removing the group from the chain.  The suballocator can reuse the
> free blocks in place.
> 
> OpenAI Codex helped analyze the logs, develop and test the fix, and
> write this changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
> suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>
> ---
> Tested in disposable VMs running Ubuntu GCP 7.0.0-1021.  fsck.ocfs2
> reported 1024 CLUSTER_ALLOC_BIT discrepancies in each of three stock
> runs and none in any of three patched runs.
> 
> In a separate boundary test, the stock module reported a reclaim
> length of 32538 against a bitmap group length of 32256.  The file
> system went read-only and fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT
> discrepancies.  With the patched module, the same workload left the
> file system writable with no discrepancies.
> 
> Mainline was build-tested only.
> 
>   fs/ocfs2/suballoc.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b50e..79cfa987f 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ static void ocfs2_do_suballoc_reclaim(struct
> ocfs2_super *osb,
>   	if (status < 0)
>   		goto out_alloc_unlock;
> 
> +	/* Reclaim frees a single physical range starting at the descriptor. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +
>   	main_bm_inode = ocfs2_get_system_file_inode(osb,
>   						    GLOBAL_BITMAP_SYSTEM_INODE,
>   						    OCFS2_INVALID_SLOT);

Thanks for the fix. In my view, a better place to skip the reclaim job is in
_ocfs2_free_suballoc_bits().
e.g.:
         if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+           ocfs2_gd_is_discontig(group) ||
             (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
             (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
                 goto bail;
         }

- Heming

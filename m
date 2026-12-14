Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268992;
	b=TRIIUFKZYWFPlSpnPYbo0oTjo/Eub4yH0xceJ8Ueauji8fy6Mr45eQqTZd8z5yCnPiZe
	 nSGRvCUynTKpuUFKMw0tu9mf1dIgNfx3odo3+VHLtz/6AYUUUCcKTNWB5It3r9vVdwz7G
	 lXVkJ8Qe8N3/d2zqY0yG0wPLQNxRSfUmTM+j72M0/54yIpDSJoyQ9HTn1YwhaIZriLF2Y
	 YXNWhoBJhaQBkjC019830aVG9e9e4pesEZi5IArZnzuejtyjRi6csHKlmv+BHu+ywAMO+
	 B4ZJCXRmhEncsrRFNOMF45MBR3Z6pFjixrFLQVDux3gYp6GmVN3ncDEjt6S6Ttc9YuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
	b=USn2zw5uIpJjwF/LAuQeUkI6WKqfeC4FOHFXwfp+w1XOoXa8LiLvQoXhu2CVFFxsioai
	 yGt00FEUW0gAWuSizjkUJdkQV7cd3x5jL0yjluPZwosqcASoT/rZc+JOswVsT4CwmhqDk
	 F9JDqT2sARvkR9Dj4cq/DA64rXGqshygXL8J+JmT+AQIkaZlYiwZ0kMS5GO17r/iWbzfm
	 uIqSzp7nuZGNvz6saePBpgKNpEv8Wqg5fOWHRua1BzbkKDOMUhvxvyk1mewFXVddDSLn2
	 DT1UnHqoRZqeihxnIbNSeoUyUAC+bdyw1L25Zg9oOKpp94VPclC1seTcTUDwGVv0ufg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=omnibond.com;
	spf=pass smtp.mailfrom=omnibond.com;
	dkim=pass header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=JctNbBDx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C7C606A685
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C7C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omnibond.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omnibond.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=JctNbBDx
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so2001015a91.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:23:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268988; cv=none;
        d=google.com; s=arc-20260327;
        b=DmQH393sqkB7lqJ7JbD2ADhDf3I4apNIiacTmB9Pk00MyiQqJwk+8ssQlGGayRTGgg
         ZSvm12DmVFR55BMLb81rmwretQWlE/0mUwFRdYCpssbZ2+45rJMovwLAj+aArxmnbpoH
         NjBwSJaSKXvI8jh6+B1i7ut/pvT7NF/aoDMxHmIFcd9Yb8FSmX+2H+yfjppnKfXjJ1Xf
         QHCkrZ1HBb6c8XLaBsH7tLnEoF7JpyybtWWJd12qTJH7g8fY/WUNvDM9qMJkJh7Q2slG
         OcVLeF2ENcNWZR0u8+nr8V9sXX5SBAoiRlJrxZe4yGpwLgBTgctGTJagm8+Nx+nL+L4O
         gCgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
        fh=h5j14CIoPcJqR+Y/JmsYZStYH+XtYGGnJvFSPsPAcF8=;
        b=nqeFrQ9mocqHqW8CQQAzcbJGJNXlx1zP4W4EYipzTskRSkc2YcWG9xzrE7+aGu48fL
         wOcsM4f2IudBB8H2TbFgeaElOsv/sDyeTVMGPL/do/OXY7zS8O3g70bKMrOrEngXPH4L
         x4h0fijygcGW+ww5dC3KG+94J9KZGZ7UF6mWv4WvZdYmHP2J/JGvlWVp1+O+SlqAIrLv
         lZEVP8PaHQG3FrgU/UP45taBb88Jz5gbbkovSsvNZ+mOG+oaT8JcgmMpFxz4jyEiROCd
         euLCF1oKGJEtwGzbQE6k3B9MUDEzUaVfMW/MfMuDAV23NERyhXEe2VQQf4vDtBlM6t3B
         PWlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=omnibond.com; s=google; t=1797268988; x=1797873788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
        b=JctNbBDxnlAQNV4nva7nWjP6aMXSqiDbLztxsiBvAu9PMZZWcwJ2ilQNRvrZn8jgSz
         CLKn6LV2rPjjNkUYXF4FejgGVoBQJGOQChYtBOEO+AbwyxqVnLLdfdZE/R8jin1jU0i3
         AoLFLjif7+c1jkijQkmkiFF6qsI1THgJFR2CA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268988; x=1797873788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
        b=o2jP4UXVx40vIrw2v7jA+UdpSKX2oBfSVMkucczO4GPElTdy3USO46+vb0o85VDrtK
         oyYUXIjnnDcAwNipp8lZ00AET82pktQCaGI2SBScVeI2aUcp1x4rrSh7/Qf1gres76jf
         gNxSTU9/tAEg79R6FaQlHOlcSUI3YBPx+i+wgPCbbZctv8/M42q0QGlf1uJL8fWyslbV
         jSi6D9LcrO7FntOXDTCR7CeUy+lfyk0xQs0G7eIszSD2C9iIiS8c8AC4NnQm4cqN+ld4
         HahxFgkISdvarmRiLPpn9wHAtkby895JqNJiZAD036mfTww/2eaKITL5IHCPKFckB5UL
         h+Wg==
X-Forwarded-Encrypted: i=1; AL+hErGNi+c1FS6KEgTFbyrqUxAI3BMnaLkoZRU8nimOf8uJFJ5BWuxYLm2dCE0YqlrZ2AOL0fcsRRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD+0zCN+VefzSnYc2btEypIdA7ikVdCd66yO0hERoSRh5u/24u
	uLHpAscoe5jm/io2VMtQfM0D8hwf8V4Imhvylgcmo2hRS5MfrhAGSHE9Lsszhgm/E/yMlhXvGKd
	MLli1AxwQvBCrYizf6ovzNubnq/fOAjs5cLyO36Ta
X-Gm-Gg: AZFdTZeqCD5/5wSKGcCnMpHatQvAFgNxkyi+aGFfWgfeMcbtLT9FX8KgGw5uLf7o7oS
	VLyC7b/GgRJosI5Hy1XyiRtolbLDrCMjlI2cd7S14xU1Q1UmtSsmQkU6pXrWrQD7WU2Oq4/zwdv
	F62J/TA7j2UPNfbNEU/+FecDGy7gqWroRcQhC3S5R5JjEhPh76IptwXC5eWy3r7u/FtfgnKzkwh
	LGRN4nBJ0qf3w/8aTh2tW/roBJMLlbWDgFysCGanPuCntgnbGcci6Amcq+vxNxlddEZyeBPXGnU
	yfc6nff96pz1C0nn0iAJ/IRakJwvby52PywY6H1S8UODVVoLc+EqQa4B/M7Sx71h4r+j++XEyDk
	hISH+Me8AAOmU49vqCTiokw/dl9VXWPzc2K0ZV3eaC0EPd+FDU6Q1xwbrYCTf7GhVPtWp/eHLGO
	QIzGXjvF79MVBrs3M=
X-Received: by 2002:a17:90b:2fc3:b0:3b5:4f49:b828 with SMTP id
 98e67ed59e1d1-3b8e0759aaemr6541095a91.67.1797268988296; Mon, 14 Dec 2026
 09:23:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214132834.228009-1-zihengw03@163.com>
In-Reply-To: <20261214132834.228009-1-zihengw03@163.com>
From: Mike Marshall <hubcap@omnibond.com>
Date: Mon, 14 Dec 2026 12:22:57 -0500
X-Gm-Features: Aa3M54qqD5Ca4rkeiMIo4V3hKftP0v07DWNTIfyrUnU7ORMExfI_SpDy0J-rwFQ
Message-ID: <CAOg9mSTKVCU2kbRD5wDAjYXooX3jmj2HSmbt2aF91W=roYFQQQ@mail.gmail.com>
Subject: Re: [PATCH] orangefs: free bufmap->folio_array in orangefs_bufmap_free()
To: Ziheng Wei <zihengw03@163.com>
Cc: devel@lists.orangefs.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Mike Marshall <hubcap@omnibond.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the patch. I have added it to my linux-next tree...

-Mike

On Mon, Dec 14, 2026 at 8:29=E2=80=AFAM Ziheng Wei <zihengw03@163.com> wrot=
e:
>
> orangefs_bufmap_alloc() allocates bufmap->folio_array via kzalloc_objs(),
> but orangefs_bufmap_free() frees every other array on bufmap without
> freeing bufmap->folio_array, leaking it whenever a bufmap is torn down.
>
> Free bufmap->folio_array in orangefs_bufmap_free().
>
> Compile-tested only on x86_64.
>
> Fixes: e61bc5e4d874 ("   bufmap: manage as folios, V2.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  fs/orangefs/orangefs-bufmap.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/fs/orangefs/orangefs-bufmap.c b/fs/orangefs/orangefs-bufmap.=
c
> index a557e1cf7436..968f868683e1 100644
> --- a/fs/orangefs/orangefs-bufmap.c
> +++ b/fs/orangefs/orangefs-bufmap.c
> @@ -193,6 +193,7 @@ orangefs_bufmap_free(struct orangefs_bufmap *bufmap)
>                 bufmap->desc_array[i].folio_array =3D NULL;
>                 bufmap->desc_array[i].folio_offsets =3D NULL;
>         }
> +       kfree(bufmap->folio_array);
>         kfree(bufmap->page_array);
>         kfree(bufmap->desc_array);
>         bitmap_free(bufmap->buffer_index_array);
> --
> 2.43.0
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
>

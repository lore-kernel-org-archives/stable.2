Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460193;
	b=RVJR+jc9yVg7iIs3yw2ST/YMo+GS1hmKpn48fA2Gq+CmJTYF278zpvV4aYwxFQ50Dj79
	 LPzdyWONYcp4ZXuqTiPzJei9sEqa96EYvLdlcY0ej6mHHGQ4yK3e+cC89PH4JcpwGMbDZ
	 AcAo7xfSQV/TelPntjLpodl7nW0UcFFT17kfsT+3BOMs9MUTfGAC40SUEn5xBhfAsc59r
	 ArExdn+Ls37FQi2APXvFcnRhSH7JpMZggztGeDmrsSA+2w6mun+Lxl6wl8btYzvR8FsAW
	 /Pcvw1ox0NFAnX1mM2JYHAnyk9jtpajWRKZrblx+AR5Pw+kxCIM4A/OTTMgLWkNfe8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lrzQJ82xG88Yguy2tbkH4TYr6HLZrkV7gyZszYTPmcY=;
	b=JVnYTzO1lV5UlZ5FIkfTmasi7abXOhLNhjTxeaRrjgo7PruaYg3yf9cZqB999Isaapa6
	 QpS7XsQsnS8dqZaNAmJIhr+HkqhP3BK2sL5/+tOu3ZmBqgSrzeK846oGPMTMw2WulBMnw
	 AGPLyx7SxFVnb007FOfxvv0hA3jU15sDDyLmuwNNUHy50jOytkLu9ZuKWmWyoc7LXEF1y
	 pIpqF/DzD8Zl4z+YrCLQcaIUiG6lCoa5HiGvDXRm0nc3AkS/e59ohioNQvaKN5/MgHE3Q
	 w+nfxs/RkYnBmCoNPdeiKXsz7tCgENVKC9hxqjUGLA9vvYAx8SRPstWgS/oh1UNsJ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LBgtE8J+;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5BD606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LBgtE8J+
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566239dd09so93522766b.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798460191; x=1799064991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lrzQJ82xG88Yguy2tbkH4TYr6HLZrkV7gyZszYTPmcY=;
        b=LBgtE8J+83/T4Asq0fkrctuX1/ao7RsdOv8FC2Xdg7S/CYWaFOhfL3opgLc6Y129gJ
         kBfUezMrB8tWGnj7QXxwCPgmZLCOMLkWEcFYOfxcJlzVGtYhyt+GYx4t8keKIpT4Cw0D
         6iFJpsaxHsE+I01mQwYQ/pvi7rCkT09Tk8MzFTNHb1BrwG+mttC5/CJzRHnschxqjeWq
         Zc81wv12Esy+TivdB/6cdryomzqBakeeGvEnT8g8wGWgw37eiFoDE8M4DE3v39Tqmv99
         FwNHklbFneARvQDfHIYOvf3ZFyIevHVtRptewosheiU3sbGdiS3FxKKeYoKU1HXOvtki
         8y+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460191; x=1799064991;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lrzQJ82xG88Yguy2tbkH4TYr6HLZrkV7gyZszYTPmcY=;
        b=a0UW9P09gYIqtrbsYjnhYneZdg5ALUQ15BL12OibspgOJ+O96Cnv6hAyaTI//egNZg
         3uR9hik9lna4isJK8hVXZJaJpmupgR+Le7OxZEY37MICTXkNgkoaYZdqWlko1Rk8Mw87
         ZAy+KUXZ2MBIkQZCGmCIa7c8DE8yT2OKe0LPqQhV5Kal88rof9lK+ech64wKE7I3s0Gl
         p0LvFdd44WNisSNMRS3OOBV07LwuwsO23MA9TbAhqA6I/KUcrr6FEC7bbU8OGha7Ieve
         aUxOqUEh9enEdAZJIL5G8dJ+VxsQjv3aTOtCXM5kp5MQ0mnseFyswE0lMFDqWvXt0TwZ
         7tzg==
X-Forwarded-Encrypted: i=1; AL+hErGt3PIAIH/BVMEsAXZpek0i1/cI83T9YyTLhT/lW9q1LHj4ZLlu/E9UUENxVVDN1X/X6Bhl0s8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJANbGahC/r6pqeC9c9E9AAaci+cGoN0a9bPAVne1o4/lu7+Nu
	s94YUP5igcWUoUloPzWH8JYW+ZBxhLuFdzWo6jStt6wM2AgqZND0OF+GHgKhBemWYLkrstQdDSB
	l+W5iUm4=
X-Gm-Gg: AZFdTZd92vJaNyueEm2IZS+Yz/roGZyasX0s8Pcgo8UwdmZpmWVhqCDrxfePUawgbBu
	e4jPRrzS3tUxoVNdtdyH1B8VfirCt1VXfKjmfDVOjezXd2/rrp46o/qS2nXtm5ZV496wKU4qjIr
	Jun0VwB3Gnx7Be2r//VD0YLTFAf45MGn/KQ676nq1veBvI9UnLHB78Q2hDRZydcGpdSNUZVg6m+
	n3M+6pNqOq/6/QUEYNDLspbU2am2IzZxGE9J6zCYTkVN1S1WcgLRY76G7JUnxoxGIlb6fwv+xEV
	MAtZgpdN2fe8wVWwh8GYs3oUqdp8q4uzqIPYLtv1pVlyN0wDkyZrovogMGwmhc4lzu1wJOCNV3T
	wwWZVlM4u0CKti0Iz7AWnz4uZ6SrbsTPKmZjvTo87w3YcDOOxKMxJtrWerKBJVDYU7bchzezeGM
	Jajf94TAZQdn91rFeH7M8Hq+IEvNYTHPNPqqCC/34ZWaqKI0EVzzPp8wq/h9TLsDUyNDN+cg515
	Zm+cCzgDx8kDnloHBmFu3Unb9T3vZPAWTfOOPhcMocaKTh3/276XlxXjynTWMnlYwDAL36+73us
	PLRo6fY1B796MgWVmxkfl0rbJDN+D6+dD78hGyNcY0ZU3JHlgF8/hqWMFi1Fi9mR+w9zAeWcHmE
	0AQ==
X-Received: by 2002:a17:906:e201:b0:c5a:905:128b with SMTP id a640c23a62f3a-c5a09051d91mr863325766b.2.1798460191507;
        Mon, 28 Dec 2026 04:16:31 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm20095111b3a.49.2026.12.28.04.16.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:16:30 -0800 (PST)
Message-ID: <d7343e7c-63aa-46d3-8619-e6eeace7a864@suse.com>
Date: Mon, 28 Dec 2026 20:16:26 +0800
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

Anther issue:
Sashiko reported 'Failed To Apply.' Please check what is blocking the patching job.
- https://sashiko.dev/#/patchset/CAM6z%2B4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w%40mail.gmail.com

Thanks,
Heming

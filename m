Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469839;
	b=s2aoDs9dy+wgE8HRtKbPOB1R/iMuwM+GYClr3YkDKTnNs4swR16WY3Nta+vpmQu1xP7e
	 RgGm9WVZmP+sgwQjB41Pjaa5+B4PJvEfwtFnYWvcIP5jWK/wchd5o3MLc3135Jzt1Zl54
	 1TUk2ahKXXigpQhDI8O99PoVyn0NFdzHEv/8vAl2l/AgH/P85CYn8f7IagQiZqODnhz8b
	 K3QdK8nqOetUr/qNLTcZUmahZS9l6Oc7Bp6OlTgRU4EchGM7PTcCrGJ657juhzkb2/hOm
	 SlDyiF6J/irzAJCcc00252OvYSfvWhhjFCzBcpoa74Rcn6IIG4uE0lIFYtoVFeMhakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hVFbfX6Qkx0k+yKIORWCdMD549YG6FBeFq1jsUwz5/I=;
	b=E4Q7YzUO9BsZo9j2cPmrKj8FT8AieMzJj1xq3bN9JqRdD01pVg7UulqNmFRDSC2Aa3J2
	 dl7nT9FRsIaJAucEYOgxOh+APE3XsqhRjJ4ykKGjm8oIHP/J0v9ggJpSK2+RVmNza5fnT
	 /jzvOh1SVnThfL3VBdMBfObuu3+kQR8k8vkxCDnFR+fW7nj0eO4qEse/XfOYp3tJwXXGX
	 iKEwAj76Rg19KFsUocAos1GPgj13eO1BQmGbehwCsHm5+SLSY8j2eJb2FI0N2XK0b09BJ
	 7RpHNArFpte5d/EXhRxcCm6XybkOTTOghfEaFmFYVw8K9rzZQrnJjKCBygi1pW13HZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JeSfWJO3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDE5606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JeSfWJO3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso297955e9.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798469837; x=1799074637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVFbfX6Qkx0k+yKIORWCdMD549YG6FBeFq1jsUwz5/I=;
        b=JeSfWJO3MlxxAzm7tFtN8DIKiuUh0WwyNh5RYurJUeRaQT/PuBNmH6oLct2wjycU93
         v43H28Y8F3que8cJ2pFWWNpZGV+mhMvZPn2tjznJphj0poLiZ3vNmTyZzmm0k959s+g8
         kmbSJumvKiG8cvkGiroPweergn7HFD0iR3S1F3s/bOyM72Xg8K7BIM0wpw8LroeWZZrK
         QMHDRhjb4qNS8cB8ORByx+L1u8/NmxltL9XN8VG0tx/Fk9DPXjdUAM8cJxoXa5sbEEpd
         BzyJhQK6b64k1LMbYA4ujmWB5Kc6X+DQMhlV47tCGxmN9C3n67LhJ9tZSUyPMj5UPfJW
         SE6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469837; x=1799074637;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVFbfX6Qkx0k+yKIORWCdMD549YG6FBeFq1jsUwz5/I=;
        b=PLh6A9ayWNgQ5sazB6BbUCEI7SuxhZZZaamonpnYuBMxggUD89vVOgl1gRIkdJV7K0
         WG51NWkeUQZk8FTbVXIyd+iBEUxNr83uEbXZEGCTYWQacsEHRWWyyBabk21MCgTyMwWP
         Z42ZzvXkTTBg79M31uWraANoEsZZb7f4HESi/TC1daJ3Uw6HjgxFt44MPxf5cW153lJM
         dqvml416Q0zEpB8mTsD+K6tXVw26NiUhTmw4nFUl551MP55tondFzy9O2tW1cED75Le7
         29etYiFFtRmtmSx2FETf2LvkqXcUIKy2hcIfpME9gX3skfwy/qWw4VQ3aXE94yXEVWZE
         6nyA==
X-Forwarded-Encrypted: i=1; AL+hErGrLZG+S6s/L3FTGXowu50O40Dz2hCJLGWQYr/BWFVU9FON8WFqzzwUSTPKzV4wQzJRRhhcoOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM26iXJMkYgQ2RlrxOHGqCgG3ifVPYmFX+WcfQ2VCt/B8YhRMi
	8C27JkUvdFgE+OxNEiVEcZAkqxnpYN5dnXHHLOZrzAAyKCE6Xrb0z05AP0yitS7Lwms=
X-Gm-Gg: AZFdTZfDsKQOxC/dSiC4kCxF384RM9XrlTFTfZ9vImAol/vyj7ff0GhFmCPF6ZdH12r
	bK2J0KLBp3H2BAIpC3KFqksj4oBiOC7X+iJI2BN1T3HlEIEHCZiDdlYdGVRDlrc/0eVZxSB3h4h
	MzaaWTQPMVLgAsPLWaRT+uT6BnxdeXgtIedS3E76YRKrLamPATwbEqh30YxBJByBTf9Ug+5ihFG
	sWZrGFHoKMmEqYE7PPTMTCY4R/w5JBtpTr6+rdjXc3PeTywRCTmqPKIJVwtlYBTB/NG8CigYN8I
	+XNTew8JQbWY2cvuB5PHPdGQSqxYYsmbczy2hnJNzoppFsuhZIYaAbNBBLc5o6Zl/JdMAWLKHUm
	SxeZUOdK50ioHVG5XUzvpIj9IcvZNvxruuTKInIbE0cFn8ibRv0+fCfQnKYPnyELH3G3Zce7voz
	Y0eGECxdmdAqbLyPapVF7vNAwjs5cm72vDTQlye6u95V/Y1G5wEgow6/RrCZG7OOZPB9i/gE3gU
	cE3QkJ8HIp6SxIROi/xpR7WO/R+MVjkzf3GYBa4d6GwJdT4LN609oN6Yi3T+p7PrcTy/z+Uqbku
	SXnIC/mSTSF1b8mn/qqUK8DXLdtO9NnVt7Gdh9zyyJHrkdhhXUs0iWPYFw==
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr235065645e9.0.1798469836886;
        Mon, 28 Dec 2026 06:57:16 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm22393753a91.2.2026.12.28.06.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:57:16 -0800 (PST)
Message-ID: <36d3cf56-d709-4c11-b508-048ac33ae9e6@suse.com>
Date: Mon, 28 Dec 2026 22:57:09 +0800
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
Subject: Re: [PATCH v3] ocfs2: skip reclaim for discontiguous suballocator
 groups
To: Michael Latman <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev,
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Su Yue <glass.su@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
References: <20261228142626.193626-1-mlatman@gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261228142626.193626-1-mlatman@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 22:26, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
> to the global bitmap starting at the group descriptor.  For a
> discontiguous group, c_total includes blocks from all its extents.
> Reclaim can therefore free live clusters between extents and leave
> later extents allocated.  If the range crosses a bitmap group
> boundary, the bounds check fails after the group has been detached
> and OCFS2 can go read-only.
> 
> Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
> suballocator can reuse them without queuing reclaim work.
> 
> Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
> work item identifies the group by block number, which may have been
> reused for a discontiguous group in the same allocator.
> 
> OpenAI Codex assisted with log analysis, code, testing and the
> changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>

Looks good to me.
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> ---
> Changes in v3:
> - Restore the reclaim comment and list discontiguous groups among
>    the exceptions, as Heming Zhao suggested.  No code changes.
> - Trying git send-email this time.  Hopefully the Fixes: trailer
>    stays on one line.
> 
> Changes in v2:
> - Skip discontiguous groups before queuing reclaim, as Heming Zhao
>    suggested.  Keep the worker check for stale work items.
> - Shorten the diff hunk headers to avoid the line wrap seen in v1.
> 
> Tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with a
> backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.
> 
> On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
> each of three unpatched runs and none in three patched runs.  A
> separate boundary test on each unpatched kernel left the file system
> read-only with 1024 errors.  Both patched kernels stayed writable
> with no bitmap errors.
> 
>   fs/ocfs2/suballoc.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b5..3eed05d 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
>   	if (status < 0)
>   		goto out_alloc_unlock;
>   
> +	/* A stale work item may refer to a reused descriptor block. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +
>   	main_bm_inode = ocfs2_get_system_file_inode(osb,
>   						    GLOBAL_BITMAP_SYSTEM_INODE,
>   						    OCFS2_INVALID_SLOT);
> @@ -3121,9 +3125,10 @@ _ocfs2_free_suballoc_bits()
>   
>   	/*
>   	 * Reclaim suballocator free space.
> -	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
> +	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
>   	 */
>   	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
> +	    ocfs2_gd_is_discontig(group) ||
>   	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
>   	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
>   		goto bail;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e


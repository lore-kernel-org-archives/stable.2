Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824443;
	b=PsrncejY6ho79+Lc+tqnlE5Su1b+Sexs3EvnsPEBHzBFDm9HriCdKIUZ7jje0Wf9L5ZA
	 /oMKO40YfLDCEVPonnh0up7Q+wlN2THlEUdJKUEC2ZR77z4U8OZP4nm1V4wDnrg6SDNek
	 yewdMeNvNleom2gMD0gDN1GaQ2+2Cj6g6SHB7XZyfBNdBNeRtJ5+OTTlPVlIc+xK35HO8
	 WtqlIdKAtXzyvaWWPjR/N002EdZIJyDh21p3ysbM+kXKu5HfUfmVxpnaTxQsxCWPf3+mv
	 fRM75rWhn3fGkNCspSWFMXiVi+nzNbEihAoZpGw/p8bZ0soiAT/GNnHKI/9oxLIS5vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QlAApDZzfs0fvTRwlBptJkhFO2iMBvGzTxYhp6WP7bo=;
	b=xp7pK9KAEpMLOSg0gF44kQzjcYkYTxzNK83xamQM+OKS4GCkYH4BppbrFjykG/8GyWWE
	 w61iDbrOAb+OA4TXShkka5xGDRcvfAIERRomvfldd7nddE1H7540+PGpsPlCW5OTQpVUE
	 Kv6jvnKIe3N/fsJmWra3XQv53QQN4mw53C1xaJGCJIfmDlhsPrBBgkPvAdEdw40Y5Kcrs
	 Zf6Jw3vVuLRRe3GcU9TWQkMo8KBi0lVm3JzREZrqAxTtXFaYeI2+9xTARXb5SRcP4qxdn
	 sTyqDC3mEk0KGIW2kJMlnwcTsCW6aFPiahrV5RuxF2PZp3UDlz+YhQMMEww+fbzOJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRqg1VN+;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F52D606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F52D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRqg1VN+
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02ee04378so8671925ad.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824442; x=1797429242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlAApDZzfs0fvTRwlBptJkhFO2iMBvGzTxYhp6WP7bo=;
        b=HRqg1VN+DHTWprLFzwnmYV4t/NChk2gsxB2V3COwib9nxINNSYk1Se4ufMJMqHxd96
         phCScsgOwCmR/gk7dGbXF0bs8BfX34QD6vO8PEC2T5P+MJnLBz7bLmxGN8YxnH2TAGHG
         TupxH38T0Eqcyx24LjgDc6IoCjo+gKVAZyeh5CVTXXhtpp27oz6mANMRXWOoIuQbNfh0
         Xl2xW7BdHB4W0Zem8OgTOojYAMOFwX7O8TKgTwp9JQigm1ADZBvT/8PTSUJeRk70aSd2
         Ha0/Ff9QI3VKQMTvkgCbD4X6/2dwWyruUzZxc75Y2a67+aBG5fH887itN97QtHZ/ptmY
         WSSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824442; x=1797429242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlAApDZzfs0fvTRwlBptJkhFO2iMBvGzTxYhp6WP7bo=;
        b=F5axcPf2cBEuwhGCsWRX7vWwpf6u37c1lLd6rU5r0XHJJ7DI+n0KnH+TXF0pL+6EJu
         2fHd5EjGHxW0o3WyqqFBoBR7JT8MGXgKpQzLqNQpr1cMb+B4RpMCLIEGR1jGq0e8KTyu
         9FDaIjM7+GOvdoq9fz0u38bl+A9AW7aw3La6y0p7qeQYAL9sR9QgZGX6DGJWJMOouGvf
         5z9bXgslKF3Ed3rslU9kJZYXcrzCHO5pOhZEqTIslTJJVDeBNwRHgtCE+xmQQQfFoGAP
         ljjqxZJVOPl5lDMzaNiGaquDyEDhN7f5ASi/onym40gQI9bLBiwqjSTxgbTomdNtf3+Q
         1vMw==
X-Forwarded-Encrypted: i=1; AL+hErFP0bwzEwi80XVwcIgmgFAcfad8r1DkHLAO2wTtoET9OSnluWjT52FymbZwqyEFMPa0Qh3fkBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8iFXM7+fIjKiVLdmtiMcB9gyglPwpkkSzc1T1lOlPdgRbDz8d
	/HdKI+sLDmODpexjhqC+VF3m7Gw5ZTB+nyJMWuFU9rYtLBITAcx8bi92
X-Gm-Gg: AZFdTZdzObmMW9cbYwf66xo0U2/5gw6M/btTc3Bm+zdvw9fal23EJUjSHatdhhIBO3T
	7cRcIQTrukfIUKzUkg4LvNNXcKpg8CVgPAeCv7Gw5l1GTCP4H1KINd9cxcElI7y2RRCtG6K3tmt
	W7lv20bhnSFo8Q757QRjQpa8rVvKtvtFCX+vOIF5sUAvZZzehHWxpf5qJ9uvA9zpvY0zS6r8xCv
	ReyLmfU0GHL1Sh1w/YAwEcys3p7MgDF76Izp3QnDBsUI6C7VXwvcsomauQuDEFb49JdSLUXkYIO
	fWq6Xc1kW1YyDHDPN/jb0mcDe4/qDW/6cxD+Kf3RLQTCKRdKaZ5LML9Rflb9zvVYyTmNMa5ZYLT
	dSuQ68f0d4nlBYGdvd1xt1gnWDgYjjAp7nvc8fFmc+Ee3cMcjhvgFpWJvwx28wFEKtyaJ1qrjn9
	SlyA7HISpHBp/Tk6q+p4Vvh52xyUnIQpS/WxS+LlOaWvtPhk22gRPZa1Sa0DW2ehsRsamI2DlL+
	U7sTgk7LWIhYqDVmf98OYKjbEiKhhhcPuE76GjbL4PvdVT7Y8nyyHSnf3bM0jBmd63hL1ccNRVx
	8W+Lot9MWf6kF6rgU8C7+gP7Zt/1NkEDhk+9sUQ8kJfssxko
X-Received: by 2002:a17:902:e54a:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f42c27cbb1mr32104565ad.0.1796824441985;
        Wed, 09 Dec 2026 05:54:01 -0800 (PST)
Received: from [100.125.248.95] ([124.70.231.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3319c3sm17438975ad.2.2026.12.09.05.53.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:54:01 -0800 (PST)
Message-ID: <e7f1af67-e59f-4006-ad10-6f703e2fb2ba@gmail.com>
Date: Wed, 9 Dec 2026 21:53:47 +0800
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
Subject: Re: [PATCH] ext4: avoid 32-bit truncation of writeback_index in
 ext4_do_writepages()
To: Jingyi Sun <1045704958@qq.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani
 <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/2026 8:56 PM, Jingyi Sun wrote:
> In ext4_do_writepages(), `writeback_index` has type pgoff_t (32-bit
> unsigned long on 32-bit architectures), while mpd->start_pos and
> mpd->end_pos are 64-bit loff_t byte offsets:
> 
>      mpd->start_pos = writeback_index << PAGE_SHIFT;
>      ...
>      mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
> 
> On 32-bit kernels with 4 KiB pages, ext4 supports files up to 16 TiB
> (MAX_LFS_FILESIZE), so mapping->writeback_index can exceed 0xfffff
> (4 GiB). Shifting `writeback_index` left by PAGE_SHIFT without first
> casting to loff_t truncates the byte offset modulo 4 GiB, causing
> range_cyclic writeback to start at the wrong offset and wrap mpd->end_pos
> on the cycled pass (potentially skipping dirty ranges above 4 GiB).
> 
> Note that ext4_iomap_wb_submit_zeroed_eof() in the same file already
> uses `(loff_t)mapping->writeback_index << PAGE_SHIFT`.
> 
> Observed on QEMU ARM32 (multi_v7) with a mounted ext4 filesystem and a
>> 4 GiB sparse file (writeback_index = 0x100010): range_cyclic
> ext4_do_writepages() computed mpd->start_pos = 0x10000 and
> mpd->end_pos = 0xffff instead of 0x100010000 and 0x10000ffff. With
> the loff_t cast, ARM32 produces exact 64-bit offsets matching ARM64.
> 
> Cast `writeback_index` to loff_t before shifting by PAGE_SHIFT.
> 
> Fixes: 1bfe6354e097 ("ext4: process folios writeback in bytes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Thank you for the fix, this looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>   fs/ext4/inode.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..7b9516d9d015 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3067,7 +3067,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>   		writeback_index = mapping->writeback_index;
>   		if (writeback_index)
>   			cycled = 0;
> -		mpd->start_pos = writeback_index << PAGE_SHIFT;
> +		mpd->start_pos = (loff_t)writeback_index << PAGE_SHIFT;
>   		mpd->end_pos = LLONG_MAX;
>   	} else {
>   		mpd->start_pos = wbc->range_start;
> @@ -3208,7 +3208,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
>   	blk_finish_plug(&plug);
>   	if (!ret && !cycled && wbc->nr_to_write > 0) {
>   		cycled = 1;
> -		mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
> +		mpd->end_pos = ((loff_t)writeback_index << PAGE_SHIFT) - 1;
>   		mpd->start_pos = 0;
>   		goto retry;
>   	}


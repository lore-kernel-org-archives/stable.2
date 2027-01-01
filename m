Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799484;
	b=mXyBMGY/FPVzV87DzCqX+UohlkcKx/kCsoV+UU1p8HrpEJQMffd3BjzkMOuI6Cy9VqrM
	 Nltc6AF1ctIM1Kp4eOJPNlgJhlxwMKD7tZBnJvGAKHY8qSnMPXClzvvP5rtXZ4jZLhmn9
	 kzOXlmBSM6zRNw0/1lUa+fPuD9g4NUglYKcH6xKuP3tRIDlrcmTScCqd+bY7IKQkOyY7X
	 LWpq/04+So5Oqa++Io9HOuBow9lOWQshN0YjhdlRX09UAE/5W6BgqO6/f+NJaGJDzMkx0
	 y0OesTcz3U7bpNp60ZPcIEzHRPYbuVucQwKAqYpnGhw7SQ8u+sEXqcC3y60JwNIXDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799484;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=c+IXZtHZ8mKn1A+KGekTePgqVno1gVe25ft1R7hgi+8=;
	b=1NCb3dJEeABCbGmpLhzGeh7VBeCkDLwFbT0xaLE+Dc+g6W7+OxM2RuRFZfxq8dEghj/U
	 fd66gw1tedhaMPWgtt97WV24Wdu4UBFuDuSfJ1D5aPQt7yN6oLL3w5PVwROHyd5ZxzBys
	 /O6AvxHKopOFvWhDZGnCVZ/igX499StDVkIKXuqBSUAMXZ5uPkccXVFGF/dkaFjp0MHyk
	 3yjIhafVCLwDMmrdQpYKnq/JWlmTBgAICOK8UlHahV/s9mQ3UGbQNAkYuiW0y1wSeRUjO
	 nB/rnHdwrFrqlhvSH37079oNllBeDJEv7lF3E4g5/3bVQptq1+J1hAYc/OIAgjxRzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PjqYYKZN;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9150B606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9150B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PjqYYKZN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=c+IXZtHZ8mKn1A+KGekTePgqVno1gVe25ft1R7hgi+8=;
	b=PjqYYKZNr+mKBNkbWupkAlt22N7lH8nXiyE6D3hBitatrdQSkUVqAviAbVYhz6
	XYDLPAxK32noEQD9UOvC6tMCJMLYng5cZwlAVfc8hjqvkXlDxFvJpp+QfI355cyp
	j9djNAm6+mif5PZ6HNQnsIg/rzbM3YtlYP5UrbQDb8zAQ=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3179mgDdrGM1TTA--.18106S2;
	Fri, 01 Jan 2027 18:31:02 +0800 (CST)
Message-ID: <dcdaf944-c996-4a15-a517-fbd0e3620651@163.com>
Date: Fri, 1 Jan 2027 18:31:02 +0800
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
Subject: Re: [PATCH v9 15/16] ntfs: do not give a small compressed file 4 GiB
 of allocated size
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-15-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-15-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3179mgDdrGM1TTA--.18106S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw1kur4xKFyrCF4DKFyDWrg_yoW8AFy8pr
	ZxCFyfXw1rZr17Gw4v9w1UX3WIkwn3Jr1UWa4Yqwn5ZFZxJrn3KF98trZaqFWIvr97JF4D
	X3yDZFyxXw1jqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uzc_fUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gfhrGs3gGdtigAA38



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_expand_for_write() rounds the new size of a compressed file up
> to its compression block. A resident file has no compression unit yet,
> so the block size is zero and round_up() returns 4 GiB. When a write
> makes such a file non-resident, it gets an allocated size of 4 GiB. No
> clusters are lost, since all but the first block is a hole.
> 
> Use the unit that the conversion sets.
> 
> Reproducer: create a 100 byte file in a compressed directory with
> ntfs-3g and append 700 bytes to it with this driver.
> 
> Fixes: fbd74e665e18 ("ntfs: file extension before write submission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/file.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 7ffbff08292..76d0db82737 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -869,9 +869,13 @@ static int ntfs_expand_for_write(struct ntfs_inode *ni, loff_t end)
>   		return 0;
>   
>   	if (NInoCompressed(ni)) {
> +		u32 cb_size = ni->itype.compressed.block_size;
> +
> +		/* Not set for a resident file, which has no unit yet. */
> +		if (!cb_size)
> +			cb_size = vol->cluster_size << STANDARD_COMPRESSION_UNIT;
>   		if (end > ni->allocated_size)
> -			prealloc_size = round_up(end,
> -						 ni->itype.compressed.block_size);
> +			prealloc_size = round_up(end, cb_size);
>   	} else if (end > ni->allocated_size &&
>   		   end < ni->allocated_size + vol->preallocated_size) {
>   		prealloc_size = ni->allocated_size + vol->preallocated_size;
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


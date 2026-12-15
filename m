Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335895;
	b=CbdoTBPUB64hM2dmOq0alITAnnxKDHJC8DOsDFpwDpvFkQJ6u61wMxfrdyqYA+8BgFy3
	 oQc1Rs5ttviYZdmnHoyLazXZpBc5AirxvK1HkKbhkSGdc2T7X5kgdL2zXp/h9x6cndGlc
	 ruiO63IbSVTv5zHwr2jhGmYc17UfngWvVpwLXRtP0CwV0ZueQLFebc7S7ixYG2G2JUlmM
	 6vCRUJkwVoZjF3C0wiNlbhWrPwtZBRo3mB8FIZWKjVAcWHw8On4gvXcp9j+zy6VtSuisv
	 TZa5m32Vu6mm0+LxiZqpVFQutBszjhvuaa0kE1yzTlh/9SMqZchJpwcSu5NhEySoW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335895;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GlIWfmWT0jXGz9JT4VF2wu1feW1rsdsRaz71nIISWdQ=;
	b=SFhLZh9qKSARAc6pHMwoS5FBprH1ZHwB3CfCkubtPBXO10DAffioNwal9ytZs9FWymek
	 uRDSWKvdulY/GAdm9gKnV69aY3kcPXTPncg/sVixK90R7Kn8C5lO0ywMiy8B+iiA6QCQ9
	 zAdxU2zSvQu7o3PK8qdW0mukHCTYunTyQOyGyVd9Q52nXMyAt66gYT93tFld+LLvvYZUc
	 smq71myl1BdolYpsg3KFQPwTjeox7xxmA4cjjnrMbydShzRaCqULmeoIZV8UbyI3D4oYL
	 /DeOZEzcKryPLg7GcHEJJhwv/7rihUbE7mU4MzYjnpUzXlptUtWgarR4o27p6ujXMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R6A8UXS4;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776A1606A6A5
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776A1606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R6A8UXS4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=GlIWfmWT0jXGz9JT4VF2wu1feW1rsdsRaz71nIISWdQ=;
	b=R6A8UXS4HTA1headzOQpl0thM52T9uLE4HJseXv70+M77n7dlUFIb+lSRmqQMB
	R98ztygdpBDu1aByHcdoVYUFjLccLxp3CFEdcUXYfcNi/S4Y4IgB26q6/8qGqXYX
	TpCT7CpOG0be6C7+2nsmyx1sdvaUjlqXvKEAopGLwos3M=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBHVQ41KyFrYpgULQ--.52501S2;
	Tue, 15 Dec 2026 19:57:42 +0800 (CST)
Message-ID: <a2c89a42-05e1-43ef-a21a-97f1553c2708@163.com>
Date: Tue, 15 Dec 2026 19:57:41 +0800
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
Subject: Re: [PATCH v4 5/8] ntfs: fix compressed writes past 2 GiB
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
 <20261215-b4-ntfs-compress-fix-v4-5-e1a889d07151@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-5-e1a889d07151@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgBHVQ41KyFrYpgULQ--.52501S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4UCr47Cw15uF1fCw13CFg_yoW8urWUp3
	9xCa4kJFs7GryUGan2gF4j9343C3yfJrWUJr1Ygwn3JFZ8XFn7KF9YqF1vqw4jgr93Aa1v
	v3yDG347GF1aqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U7nY7UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Rb6xWshKzaM+gAA3h



在 2026/12/15 09:12, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_compress_write() keeps the start of the compression block
> in cb_off, which is an int. A position of 2 GiB or more does not fit
> in it, so the page index computed from it is wrong. A write that covers
> only part of a block then reads other pages instead of the pages
> of the block. These lie past the end of the file or belong to another
> part of it. ntfs_compress_write() copies the new data into them and
> writes the result as the whole block, so the rest of the block is lost.
> 
> Reproducer: write 64 KiB of text at 2 GiB into a compressed file,
> fsync, then overwrite 100 bytes inside it. With 4 KiB clusters the other
> 65436 bytes read back as zeroes, and with 512-byte clusters the other
> 8092 bytes of the 8 KiB block do.
> 
> Make cb_off a loff_t.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/compress.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index b0483b1311c..76ff1ec7e4f 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1615,8 +1615,9 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
>   	struct folio *folio;
>   	struct page **pages = NULL, *page;
>   	int pages_per_cb;
> -	int cb_size = ni->itype.compressed.block_size, cb_off, err = 0;
> +	int cb_size = ni->itype.compressed.block_size, err = 0;
>   	int i, ip;
> +	loff_t cb_off;
>   	size_t written = 0;
>   	struct address_space *mapping = VFS_I(ni)->i_mapping;
>   
> 

Looks good to me, thanks.
Tested with 64 KiB of text at 2 GiB and then a 100-byte overwrite inside
the block, with the page cache dropped in between:
without the patch the rest of the block reads back as zeroes (8092 bytes
with 512-byte clusters, 65436 with 4 KiB), with it the block is intact.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


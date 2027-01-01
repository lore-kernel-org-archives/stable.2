Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797478;
	b=V5TlPdH6nPAypS4ffbK3jpIUv1ivVZe7juy/WKfU++rjSHY1x/BZenMmKGAZmjaDbBe5
	 jcJGLWrm27eAeF1BJ8Pp9yZEvPrIqAO25t4ozWLdWHXQKtHN6lDvNT6bk2z0bw9LQM9mm
	 BThayntWKpYt6YxwhkCwMUDadp/W07fSR5D7SZpgSWMAuPLDBZZSe/hfQPjCenX+9Thae
	 W2IfFHI+4bV6DtnHB9N1jUescEPxLnkNaACyFKfN/DFSr7L03Eb1TPdXbH669Ysgd5VUU
	 Gqeo2H6NdJ2Jot+wDJLCWP7KkOVNnXamMP2MDOInLjN9CG/xRIuely8yAZuAylOJWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797478;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/j8ayWmC396uqkeOZkamQG4+j1wTH9Jh2URIQxKKKEw=;
	b=3L+1RoQul7Q6kZeCZ+KIh4qA6p+nGyHMHkioyoy9Fe17+grM9jZ3L1W2Ch6OVeS1yawC
	 Tt+dEUtID3nJz6wP3UrZ4ZPsLdEsL2yj0HlksAnE4zEaswHmRh27Ze0ehNbo09eJjcjNt
	 SJcgWsKwwQhVqqduro+Mq+/QIvlg/1ELoNxynyXImqBQXWt/0rbcjjBTC6L6j3sQjnq17
	 T/F35GW5LPwd9qRwnlrNEyia9UZphSIs61oMtA21oYqW4nHAv7gAiqJGfYt1N/BiB7BXP
	 UTa46tVI5QCKVLQJuFud9i0FE1QiXEDdXNtMlNojGiO05zykWeQWdYFoj9kRlOoiWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gOfXmv39;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B1B606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gOfXmv39
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=/j8ayWmC396uqkeOZkamQG4+j1wTH9Jh2URIQxKKKEw=;
	b=gOfXmv39CKsV3G/++iDXubN/wXUsI1ILMpA2GA7sg4K8aptQ5fLepfSIhfTZod
	jUUPIDgup6fXhRdDU8I/hKKOr7oLyxCLSfArk1gavsPr+HolT0d1uJC4bbQb4AOi
	HF5ZWUoUYbNnoVsu5/3f6GnYYuCqlw5xOJB955SVrOFAc=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNxOOeDdrAhcmSw--.30503S2;
	Fri, 01 Jan 2027 17:57:35 +0800 (CST)
Message-ID: <15508be9-1730-4422-ace0-d26158061273@163.com>
Date: Fri, 1 Jan 2027 17:57:34 +0800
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
Subject: Re: [PATCH v9 06/16] ntfs: read pages past the initialized size of a
 compressed file as zeroes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-6-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-6-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXNxOOeDdrAhcmSw--.30503S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF4rXF1DtFyrAw13WryrXrb_yoW7WFy8pr
	W3CF9akrn7Wr17Cws3trsFyw1fu34rZFWUA34Sk34fAr95Jrn2gFyktrs5WrWjqrn7A3Wk
	AF4DAwsrCrn0qFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uwo7_UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g-ptGs3eI90iwAA3s



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> A write that extends a compressed file raises i_size before
> the initialized size and then reads the rest of the last compression
> block through read_mapping_folio(). If the old end of the file lies
> inside that block, the pages after it are now inside i_size,
> so ntfs_read_compressed_block() looks for them in the compressed data.
> When the compressed data ends where the old data ended, the decompressor
> stops there and never fills the requested page:
> 
>    ntfs_read_compressed_block(): Still have pages left! Terminating
>    them with extreme prejudice.  Inode 0x43, page index 0x5.
> 
> The read returns -EIO and the write fails. It fails this way every time
> when appending to a compressed file written by ntfs-3g, if the size
> of the file is a multiple of the page size but not of the compression
> block size. This driver compresses whole blocks, so the compressed data
> of a block it wrote does not end early.
> 
> Data past the initialized size reads as zeroes and need not be on disk.
> Limit the pages that are read from the compression block to the smaller
> of i_size and the initialized size, zero a requested page that lies
> wholly past that limit, and treat a compression block that starts
> at or after it as sparse, as one past i_size already is.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/compress.c | 49 +++++++++++++++++++++++++++----------------------
>   1 file changed, 27 insertions(+), 22 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 79f81ed7924..bd8dba3f615 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -476,7 +476,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   {
>   	struct page *page = &folio->page;
>   	loff_t i_size;
> -	s64 initialized_size;
> +	s64 initialized_size, data_size, data_pages;
>   	struct address_space *mapping = folio->mapping;
>   	struct ntfs_inode *ni = NTFS_I(mapping->host);
>   	struct ntfs_volume *vol = ni->vol;
> @@ -527,6 +527,27 @@ int ntfs_read_compressed_block(struct folio *folio)
>   		return -EIO;
>   	}
>   
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	i_size = i_size_read(VFS_I(ni));
> +	initialized_size = ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	/*
> +	 * Data past the initialized size reads as zeroes and need not be on
> +	 * disk.  A write that extends the file reads the rest of its last
> +	 * compression block after raising i_size, so such pages must read as
> +	 * zeroes rather than be looked for in the compressed data.
> +	 */
> +	data_size = min_t(s64, i_size, initialized_size);
> +	data_pages = (data_size + PAGE_SIZE - 1) >> PAGE_SHIFT;
> +	/* Is the page fully outside the data? */
> +	if (index >= data_pages) {
> +		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
> +		ntfs_debug("Compressed read past the initialized data.");
> +		SetPageUptodate(page);
> +		unlock_page(page);
> +		return 0;
> +	}
> +
>   	pages = kmalloc_objs(struct page *, nr_pages, GFP_NOFS);
>   	completed_pages = kmalloc_objs(int, nr_pages + 1, GFP_NOFS);
>   
> @@ -549,24 +570,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   	 * The remaining pages need to be allocated and inserted into the page
>   	 * cache, alignment guarantees keep all the below much simpler. (-8
>   	 */
> -	read_lock_irqsave(&ni->size_lock, flags);
> -	i_size = i_size_read(VFS_I(ni));
> -	initialized_size = ni->initialized_size;
> -	read_unlock_irqrestore(&ni->size_lock, flags);
> -	max_page = ((i_size + PAGE_SIZE - 1) >> PAGE_SHIFT) -
> -			offset;
> -	/* Is the page fully outside i_size? (truncate in progress) */
> -	if (xpage >= max_page) {
> -		kfree(pages);
> -		kfree(completed_pages);
> -		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
> -		ntfs_debug("Compressed read outside i_size - truncated?");
> -		SetPageUptodate(page);
> -		unlock_page(page);
> -		return 0;
> -	}
> -	if (nr_pages < max_page)
> -		max_page = nr_pages;
> +	max_page = min_t(s64, data_pages - offset, nr_pages);
>   
>   	for (i = 0; i < max_page; i++, offset++) {
>   		if (i != xpage)
> @@ -613,10 +617,11 @@ int ntfs_read_compressed_block(struct folio *folio)
>   	vcn = start_vcn;
>   	start_vcn += cb_clusters;
>   	/*
> -	 * A cb starting at or after EOF may be unallocated, so treat it
> -	 * as sparse rather than failing the runlist lookup below.
> +	 * A cb starting at or after EOF may be unallocated, and one starting
> +	 * at or after the initialized size holds no data, so treat it as
> +	 * sparse rather than failing the runlist lookup below.
>   	 */
> -	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
> +	if (ntfs_cluster_to_bytes(vol, vcn) >= data_size)
>   		goto sparse_cb;
>   	for (; vcn < start_vcn; vcn++) {
>   		bool is_retry = false;
> 

Looks good to me, thanks.

Tested with v9: hole punch under fail-nth 1..80 with the page cache
dropped before the read: the hole reads as zeroes and the rest of the
file is intact.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


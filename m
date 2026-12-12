Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057542;
	b=37Vm1AsQ3PiL/W9PSyc9QJNZaiR5aDWlBVouCBwxwKqnDExkxMqHDWjb4zMa6SjbW1RH
	 r7cg5PhcI2rkgKuxhVUXe4pp6x0/7gJg8vmSwWHMPyPV05Hd9A6I9dI+w3xTuXIcgoUBO
	 E1NYFmxkVSH8PLm0TrqliFcxNePqpkguBOXeTyaplwiKPeukFShW55BvEjjD09f/JFDNe
	 XXn31rjoBb43QsqQyi6ZrnjOlMSQroL3H0ooJunt3x1wGubScPqvm8VH5CTxlAUo7Xy3d
	 LzQVx7jt4Z8edHryeQ2WgDSJXeldfl06jyA/WxQEUnMDSRtcK7GaUQ5mnyhi0ezjZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057542;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zbFChtdIzIL/u3T6oz54QLUzeCsr3LxLyLgYlbCW8SA=;
	b=mp1POWP+dh95YHd5jFR5yp4+F7U3HpwytORAG5xcUYvPBOzxjmyFcz/uJ0pOC66nxe3z
	 CGqbV1Fg0DoTMY0Eyr6hRkseeIhG2bGoXyOZhvND9Wg+SIDK0o4/JXQK7GKx2u1r5FmFj
	 AD7jzu0ckcq6E/SmHgt26rfpyyKLA6r6AxRoFeiazUfMuUzvuocq+AWsoRWQ7OWzoket/
	 R8gydoIt2Ug4BsuOW6J3L8ThuX2UjB+LvMp3WVUNF6pcwSGEyo3JTuGf4BsbdIy+3THdN
	 dLR4g7HEbmo0fEm0ECfnMpVaxPlrrATbQzFVxq0Ahfl2rQMouKqUhY7L/KChtFnNA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hZyXONR1;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF23E606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF23E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hZyXONR1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=zbFChtdIzIL/u3T6oz54QLUzeCsr3LxLyLgYlbCW8SA=;
	b=hZyXONR1WZWeByGWUNFNxou/X7LjYFJ72a++Ag6H5DHwjQznnz1KgahX2Q+LAi
	PTk9qA18sfhAphV8ohxQj0ZpNxUd/MXB2RRMLnldlDT2icG7Gl8pcplbkK/kfBui
	kD3eXlss6khGXThqK/GLXjuu7xq+PYiPCqEaEH+yPA9Wo=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnToTm6xxryVOOLQ--.6388S2;
	Sat, 12 Dec 2026 14:38:30 +0800 (CST)
Message-ID: <724db9b2-f755-43be-bd34-e88e31e604b2@163.com>
Date: Sat, 12 Dec 2026 14:38:30 +0800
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
Subject: Re: [PATCH v3 3/6] ntfs: read pages past the initialized size of a
 compressed file as zeroes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
 <20261211-b4-ntfs-compress-fix-v3-3-bb0a356aa6e2@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-3-bb0a356aa6e2@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgDnToTm6xxryVOOLQ--.6388S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF4rXF1DtFyrAw13WryrXrb_yoW7Xw4rpr
	W3GF9akr97Wr17Zws3trsFyw1fu34rZFWUA34SkryfAr95Jwn2gFykKrZ5WrWjqr97A3Wk
	AF4DAwsxCrn0qFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U4yIbUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QcW4Gsc6+cWEQAA3k



在 2026/12/12 06:31, Ernest Borowski via B4 Relay 写道:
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
> ---
>   fs/ntfs/compress.c | 49 +++++++++++++++++++++++++++----------------------
>   1 file changed, 27 insertions(+), 22 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 657b0c600d1..eef9a21ac80 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -475,7 +475,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   {
>   	struct page *page = &folio->page;
>   	loff_t i_size;
> -	s64 initialized_size;
> +	s64 initialized_size, data_size, data_pages;
>   	struct address_space *mapping = folio->mapping;
>   	struct ntfs_inode *ni = NTFS_I(mapping->host);
>   	struct ntfs_volume *vol = ni->vol;
> @@ -526,6 +526,27 @@ int ntfs_read_compressed_block(struct folio *folio)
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
> @@ -548,24 +569,7 @@ int ntfs_read_compressed_block(struct folio *folio)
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
> @@ -612,10 +616,11 @@ int ntfs_read_compressed_block(struct folio *folio)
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

Tested on 188f19c76d41 (lockdep, UBSAN, 4 KiB clusters) by appending to
a page-aligned compressed file created by ntfs-3g and verifying the
contents after a remount.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


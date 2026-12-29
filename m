Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525257;
	b=JjEFS+naE476xJ3wHTiMnXCKgU+Yy8YFvlm8B92SzCrJ8iglSdD9zEst4uC9YccJWdrS
	 7skRO39uyHZKacJmezNvTKf1CL0Ow7Gld6srOz+KGy1EUhA3D3jo6eeTLypl12U8SzvA1
	 FwKiFLje0YEHjUvnOQaBGGM6NDt4h1OXResDgOYcE8PngVkNA/pDqSzZ4hsBJZWZBEs2W
	 FXVJ2as2frmg143ev8G/o7sl8q2eStgiiQiPuHQBqCQTNmk2m4P9oB2OgM+kK3QwteWiB
	 gDw2Ew5n5eCZYUCDH70ghkOSzPRs9lURIPTBPFdKgp2W25HsL84WWVilM2lwoYY2l5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525257;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=UR5yt6D8rOuKZLqwpP0fiIhUGqj48x+S5gD1aKDrktQ=;
	b=EKmlAW9pB4eP801TIwcCJwa0pFHIjjTuTEOpJbRizJtfMH/PnzqQxMelDMzFASHW5Iny
	 ln0j9L31RUyoH0NaRvB1E2e4mmmlOnEEr6vlcDvy8xiYFFWsGNyQ5knxcJWLiCajj4Kty
	 HlCtdpPvNELOA/WpwETZPpFAKPKg52fceDSIIJIZGlzBgtIOC6vqBy7Vf6LxO+RdtV6dI
	 jkiD9oe79T5It367CHTz/8lguB9QAeX5rrpeCvRNe79Yu/usSaG8+EMDIFr2DSnoTe3oX
	 eCkFxmmBzbvMr2/hoZqqAFTHqZkGzSBnPWwwNigSFKo+6gLi4mQRnJwzvKfLI5sb5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AEKBKrWQ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB295606A31F;
	Tue, 29 Dec 2026 06:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB295606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AEKBKrWQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=UR5yt6D8rOuKZLqwpP0fiIhUGqj48x+S5gD1aKDrktQ=;
	b=AEKBKrWQvI5OOHukABF+6obvN38FPvo53qq/84HrvyeT2WN8NO+Prds7kqnFi1
	2eRrdhcgGYr094IMry8N9ewNrGQSAP/3aN+tv5WHFKovvTuCjAeKjJQv49Cozmkl
	aNs6+vubyXlBh3CyPGgxCKVxXYEhsBoCP3/yIr67ndurg=
Received: from [IPV6:2409:8900:18f3:3cfd:971e:20b:1824:e078] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnv1wwUTNrUCUjTQ--.24863S2;
	Tue, 29 Dec 2026 14:20:34 +0800 (CST)
Message-ID: <3e519c4e-4ef5-4ffe-b38e-ddb6f0efe7b8@163.com>
Date: Tue, 29 Dec 2026 14:20:32 +0800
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
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
To: Wahid Khan <wahidzk0091@gmail.com>, linkinjeon@kernel.org
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnv1wwUTNrUCUjTQ--.24863S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGr1fXFWkury5AF1fJF1xGrg_yoW5tF1kpr
	W3Krn8trn2yry7Gan2ka4jgF1I9w48Gr43tr1xWF12vw1rXF1xKFy2gF1Fq3s3AFZ3JryI
	vFWDua97uF9FqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UxWrtUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RMI0mszUTO0SgAA3k



在 2026/12/28 13:53, Wahid Khan 写道:
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
> 
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
> 
>    INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>    Workqueue: writeback wb_workfn (flush-7:0)
>    Call Trace:
>     inode_wait_for_writeback+0x219/0x320
>     evict+0x2e1/0xa00
>     iput+0x680/0xb20
>     ntfs_writepages+0x2bf/0x350
>     do_writepages+0x234/0x560
>     __writeback_single_inode+0x128/0x1760
>     writeback_sb_inodes+0x6ce/0x18d0
>     wb_writeback+0x224/0x9c0
>     wb_workfn+0x126/0xc80
> 
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
> 
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback.
> 
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress run
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
> 
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
> ---
> v2: correct the Fixes tag (Hyunchul Lee).
> 
>   fs/ntfs/aops.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index 9705cf18215..b03d5f647e1 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -283,8 +283,13 @@ static int ntfs_writepages(struct address_space *mapping,
>   	/*
>   	 * Prevent eviction in writeback to avoid deadlock in
>   	 * ntfs_drop_big_inode().
> +	 *
> +	 * Not for a $DATA attribute inode: it can be unhashed while under
> +	 * writeback, and then our iput() would evict it and wait for the
> +	 * writeback we are running.
>   	 */
> -	if ((ni->type == AT_DATA || ni->type == AT_INDEX_ALLOCATION) &&
> +	if (((ni->type == AT_DATA && !NInoAttr(ni)) ||
> +	     ni->type == AT_INDEX_ALLOCATION) &&
>   	    igrab(inode))
>   		need_iput = true;
>   

Hi Wahid,
    Looks good to me, thanks.
    Tested on 2e776dbff0f6 (lockdep, UBSAN) in QEMU with 4 KiB clusters: one
thread writes a 1 MiB named stream and calls sync(), and a second thread
removes the stream while that sync is running. Without the patch the
flusher hangs within the first 20 rounds and every later sync() blocks
behind it; with it the same loop ran for 60 seconds without a problem.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


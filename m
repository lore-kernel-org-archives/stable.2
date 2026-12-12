Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057453;
	b=IlYNblYW0od3vAyzggw7+EDHXo6P2/Pne6eAXsMvSdFDcJXbkIuGfWGkNmm9clLn6nIB
	 RAWrR0heX/In3uoQsTRdekuTs3Y/Rmpl3PNVATMyfCgWHQiMxnqXxTEhBmpiOGMp/3Glw
	 b09cAlzD180ZTX0wgGOuhUp1+PTA59NMy6/Wipnws3sX755iUX1G1Tbq7SOeu8zpCLVdZ
	 qI/VssX8KhbPx36NobcNYc+xxoGksN5sksWsUe8xdLA+LJ+Fexr82d07rfZcxpiXCqyUJ
	 N9HL4hXaZqh0OtArR4d9Pa+WO5P8mI6QJ1/whS6i6I6s5UffrSQZ0cIqvmVqoZ7XntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057453;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=zy+QSjIt2AKo0X9MpkTadLrAjas3QiM444J9nuf1Qvg=;
	b=Zcb7nJD4A1OPkL+EgaL/xfH6cO4zFtsS4BipXsMuWT+rGB590dY2YweGXsML9X7EQ8q0
	 YuszuCg23BlH9xkbvt7uv2aKZaQO5JioqeR0RbQ2F1CyX4J8lzmXZKFRZrnEhrKAyckgS
	 jPESp3Q2S4pAaCy+FnLAALnnv/AO2nLRz0KjlMIzDhlGLRymUeaDto1fhqeDyR7KNcHTZ
	 +UZsXrw8OEQNzK6h26O1UhRBK2lZwBPJXqBMKtt105pCpH8KuXIvpOQ7OCmiLXdFyTdvB
	 A0V0oqGeTUDC8MMr1OjpVK7lY/ttUNRpPrysoES+HuV/SXS+BQNxJvLHtTbhVAOSvgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TZX0Asm0;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007FF606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TZX0Asm0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=zy+QSjIt2AKo0X9MpkTadLrAjas3QiM444J9nuf1Qvg=;
	b=TZX0Asm07IfBAqEdGTp9i+Qcw5X86Kb/qxeoJE6eERSXU0DN7aKCaMXgi/e4H7
	EGQlLxJMpYknvRiW7KIKl2udB7+Wc2+BBdA1ZlKOJCtdSWhszV7vDNG2QEkUjYra
	wYi4NYg5T+wGtR/GqHuQu2MLc7Ssolftj8MuSvw6rNT6Q=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H1+K6xxryiaeOA--.32537S2;
	Sat, 12 Dec 2026 14:36:59 +0800 (CST)
Message-ID: <0d7171df-fb3c-411a-bd45-6a4d1ca6b092@163.com>
Date: Sat, 12 Dec 2026 14:36:57 +0800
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
Subject: Re: [PATCH v3 2/6] ntfs: allow index root resizes in compressed
 directories
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
 <20261211-b4-ntfs-compress-fix-v3-2-bb0a356aa6e2@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-2-bb0a356aa6e2@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H1+K6xxryiaeOA--.32537S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWftw4UCFyrCFW3WF4xtFb_yoW5ZFW5pF
	ZrGry7tr4xZr17Kwsava1jga42934rGr4jgryj9r1vyFsYgrn7XFyFqF1vga1xtryrJw1q
	vF4qqF47J345X3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U24iUUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gv+yWsc64vzWgAA3o



在 2026/12/12 06:31, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> A directory marked compressed has ATTR_IS_COMPRESSED set
> on its $INDEX_ROOT, which on NTFS only means that new files
> in the directory should be compressed. ntfs_read_locked_inode() turns
> it into NInoCompressed() on the directory inode, whose attribute is that
> $INDEX_ROOT, and ntfs_attr_truncate_i_locked() refuses to resize any
> attribute of a compressed inode. Adding or removing an index entry
> resizes the index root, so creating a file in such a directory fails
> with -EOPNOTSUPP and logs:
> 
>    ntfs: Failed to truncate compressed attribute
>    ntfs: (device loop0): ntfs_ir_truncate(): Failed to truncate INDEX_ROOT
> 
> Windows, ntfs-3g and ntfs3 allow it.
> 
> Refuse the resize only for a compressed $DATA attribute. With only that
> change, ntfs_resident_attr_resize() stores the new size
> in attr_ni->itype.compressed.size for the compressed directory inode.
> For a directory itype holds the index geometry instead, so that store
> overwrites the index block size, and the next lookup
> in the directory fails:
> 
>    ntfs_index_block_inconsistent(): Corrupt index block : s64 (0) of
>    inode 64 has a size (4096) differing from the index specified size (528)
> 
> Update the compressed size only for $DATA as well. New files
> in the directory are created uncompressed for now.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 33ce9b81ffc..607caca193a 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5082,7 +5082,9 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
>   			/* Update attribute size everywhere. */
>   			attr_ni->data_size = attr_ni->initialized_size = newsize;
>   			attr_ni->allocated_size = (newsize + 7) & ~7;
> -			if (NInoCompressed(attr_ni) || NInoSparse(attr_ni))
> +			/* itype holds the index geometry of a directory. */
> +			if (attr_ni->type == AT_DATA &&
> +			    (NInoCompressed(attr_ni) || NInoSparse(attr_ni)))
>   				attr_ni->itype.compressed.size = attr_ni->allocated_size;
>   			if (attr_ni->type == AT_DATA && attr_ni->name == AT_UNNAMED)
>   				NInoSetFileNameDirty(attr_ni);
> @@ -5455,7 +5457,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
>   		return -EACCES;
>   	}
>   
> -	if (NInoCompressed(ni)) {
> +	/*
> +	 * On a directory the compression flag of $INDEX_ROOT only marks new
> +	 * files for compression; the index itself is not compressed.
> +	 */
> +	if (NInoCompressed(ni) && ni->type == AT_DATA) {
>   		pr_err("Failed to truncate compressed attribute\n");
>   		return -EOPNOTSUPP;
>   	}
> 

Looks good to me, thanks.

Tested on 188f19c76d41 (lockdep, UBSAN, 4 KiB clusters) by creating and
removing files in a compressed directory and triggering an $INDEX_ROOT
split across a remount.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


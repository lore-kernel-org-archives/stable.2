Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797454;
	b=lqkzxuhu2y0W4/mOne7ecXX+uWCtd9DBYf1gL7pvQQ02TMY/d11fON4hQipKf3vKO9L9
	 ZMB7HJAmlKTroXFKnEOLLogMcHNpg2dZHLMuf24vTSL3Q1yfhOOaXragOVKf/dnZ6tA53
	 d858h6xhHjuNEqA9lxnplTal1Jml94OrWA+bNj90j3aG3yzi7g9NVbNeb674yU51Wbxgk
	 f+jrkG1uOwztIUCiawtOf8Bj9BgOqxakq7445s8rB1F7jp8yvStSSfHG5rE3kw5QjC0gE
	 EbG9lzf1uI4vnP8tSqsrnLOprRbfu4yKWGB1kYDsxbzwaPnKjDZXb7QxYLLB9cCgn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797454;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Shd/3ghcaF1u5R+QsabiomTkRIh+KJk12q97luwgym8=;
	b=pSssTz+ZlbO/tgEzBOxZtVdRIaX+Dx41qpeMJ0myknSR6+Vp8vweA5Dd2PAwnxWboAaQ
	 73JSPpxForI9TJJVIE/pW7mQwvVT/EL842XYUwgMtxyh9V+PJClWLNR5ap9OGMCAWYMFC
	 Pre21LmplMTns/eUp+/nai87a11MtRKo4EouQ7whsmPFbMSSGHwqoSn1lAjHPqSLEE2wW
	 eG5nTyrSmaDfjfUbrtZBgMylRQTjhsNEwShyB7vKlj8oq3Sj9Fq/iyZ/9qBv4cPSel4wa
	 0BWYkwP4cbrcUUHxoqK0AYy3EUm276rOvNN1FAnqK5mKwT7y8UUDCjYQFlDHtinFv+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lGWs6lgW;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B72606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lGWs6lgW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Shd/3ghcaF1u5R+QsabiomTkRIh+KJk12q97luwgym8=;
	b=lGWs6lgW/8unLvkF19Akaynqvn8tBzzm205SeWY8YX+1PWBgRQ2zJVLLbAxGU6
	C0VH4Mre5pFY1BzNUZ3erXG7OfOSANg7AuHbSVtcNBNLQn45e7twigvV9N66e6KB
	e7rg9PZf0cknziIcvKOc35ghtBJcl3a31IcG9pBZ0OTYU=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3v7Z1eDdrrsWOPA--.22934S2;
	Fri, 01 Jan 2027 17:57:10 +0800 (CST)
Message-ID: <7db582f6-cdf9-42b5-bcc4-6c84f4146ec1@163.com>
Date: Fri, 1 Jan 2027 17:57:09 +0800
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
Subject: Re: [PATCH v9 05/16] ntfs: allow index root resizes in compressed
 directories
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-5-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-5-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgC3v7Z1eDdrrsWOPA--.22934S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWftw4UCFyrCFW3WF4xtFb_yoW5CFWrpF
	ZrGry7tr4Ivr17Kwsava1jga42g348Gr4jgryj9r1kAFsYgrn7XFyFqF1vga1UtrWrJw1q
	vF4qvFW7Jw1rX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uw6pQUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Rbjrms3eHbx9AAA3l



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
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
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/attrib.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 45c01b10a7d..8c8d117c099 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5089,7 +5089,9 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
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
> @@ -5462,7 +5464,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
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

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


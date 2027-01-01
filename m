Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799510;
	b=EGNpbuDP3T+hkYHV1B8eTVp3KGPYGy7PIPVOiTaf1LS8qOZ6otXw8BrrK2vJEXdeSuVh
	 8Mt9UDNVwvhQCZkuIIzJCH92BPrRb4GIXG6mnkbR9IHeUMox0hz4U9R7NPaGmUYEShhn0
	 zR0/uLNzWkAxwaxy3EB+XLcnB7szPIjglG6AjDoh8UVnV9TyL/LA5TuChwR6/rflCNzfH
	 5AlUnQ6pFYyPMGkXfEf9FRZqlMlY+L29yySC+1K6Iskueovl+fPhsod9uAGPcvvFPPEyb
	 St1+2Xqbc3J1nzBXFNIgp8yDgU1rmd6PTDw3In8r8kEewxOTEDUznlcLpZRNdAxGcNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799510;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Oy0wOYezEDGjMa90352Xai7pL4ET2S696vs6d+0gN4k=;
	b=HGb6dMAxqr7J0JcmdTmDYYO5NpACjjlSoXJIjmNErxASlFfMewFp7n24Dt+RZzMWxT1v
	 aVH03WjqvwV//t3FbcHWaa3eadhBTitnZt1XvXeCHk5VTpySGEdygN17FVTUHJxPSC24C
	 UkLF9x5dbFBqAlaqxi9PYhgvbRfVIjzbNIg20XTeyXGVkMGKdB0U2FH5EmAyt9+V33OLD
	 JVwrcSwHKEPfyRcfzl1IGxGn1Zb2/fYNo1zO/i14iNBkJdxYG9b49QQKQJ2ObqDHbyNpY
	 I59HSSb63L9XGtiJDJUM2UYr5COzNARFlcbXdt1bKr2NVg5PpYn89sr9NV2/MeLcgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ovRrxaKd;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD7E606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ovRrxaKd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Oy0wOYezEDGjMa90352Xai7pL4ET2S696vs6d+0gN4k=;
	b=ovRrxaKdz06WLl5CtzVOhdN4wgYQluML0U8YzpmH/J1CO8o7EP6QRQHXerN3++
	5+t+uECp7JjNwpGn3Euvf/AofWnPhon4S+PqTZnbcTF9dHrC9olzCPqiGmz5s/p1
	CXltLLG87AJ7fsuijabzwpJJFnl6jW6DifVjb6g7VfqOw=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnj7SBgDdr75P8SQ--.46297S2;
	Fri, 01 Jan 2027 18:31:30 +0800 (CST)
Message-ID: <f90a3e82-930c-42e1-b3ee-ac98de8be8bc@163.com>
Date: Fri, 1 Jan 2027 18:31:29 +0800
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
Subject: Re: [PATCH v9 16/16] ntfs: keep attributes resident that must be,
 whatever $AttrDef says
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-16-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-16-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnj7SBgDdr75P8SQ--.46297S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4UCw45Jr17CrWUKw4fuFg_yoW8WFWfpF
	Z3CF93Kwn8tw43Gan2ya1Uua4I93yrGw4jvr4UArn3ZrZ5tw1xJFW3t340qF1IyrWrJws8
	XrWqq3y7WFWfXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uw6pQUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gLos2s3gIJwPwAA3i



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_attr_can_be_non_resident() looks the attribute type up in $AttrDef
> of the volume. On a crafted volume, that file can allow a non-resident
> $INDEX_ROOT. When the index root grows, __ntfs_attr_make_non_resident()
> then converts it and stores the compressed sizes over the index geometry
> of the directory inode, and the directory code reads the header
> of the non-resident attribute as a resident one. Other types, such
> as $FILE_NAME, are refused by the driver itself when it reads them
> the next time.
> 
> Always refuse the types that ntfs_attr_type_is_resident_only() lists.
> Since compressed directories can grow their index root, they get here
> as well.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c9cdc2951e3..34e3eec90bb 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -1844,6 +1844,9 @@ static int ntfs_attr_can_be_non_resident(const struct ntfs_volume *vol,
>   {
>   	struct attr_def *ad;
>   
> +	/* Whatever $AttrDef says: the driver does not read them otherwise. */
> +	if (ntfs_attr_type_is_resident_only(type))
> +		return -EPERM;
>   	/* Find the attribute definition record in $AttrDef. */
>   	ad = ntfs_attr_find_in_attrdef(vol, type);
>   	if (unlikely(!ad))
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403809;
	b=tUNITB311WeN0zK337QyeP/sPu5rg4KTy/D60IbU5IHJ07y/TxGAtGLrYsPuuFbXV39k
	 tfc6nbn3CmDRSPQVraePHvzLjDzpSbT3jBFwH9YiDf6doVbb4dKhxp3EMvrVP9pgYHgH6
	 xLVeCW+oOglIqn4hXhbr9nxVSqE9MD7tiUOPAzgLPI6q3E+WURw6e+NWNZMjnMKVSzHL8
	 gUqwnX5FDQ8Douq7dvPkNoAl9m1TKjgdFVDZ30O/b89mcgd4XsXZyUB7VcCZnCyTvwgAH
	 excMRsD+xXWh4Q7v93j6LSfF0nO52mcMAhKdFtVcjhp3+VWplc7mnGD+t1cpxNT7sKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403809;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=HRpnnKXs19ZzP+0IsoNVxbxuZLLDZs/BVqttse20oKc=;
	b=ZeIR+urLfif2PuNRon8G32iagDvo5kUjgKUbPIse9PdbvK4aXrZo/9UeU+/XOk2EZFsQ
	 YzlrbgT0RV6zsMNCK168STj3QBcgg8itW19oEkjgwfGHJMZkUCO0ItvGQhRGDW/LRuvAO
	 5S+RC+dA/PyfWqqV4R9G2wQrXhu5FhKe0eGnu7pVwpjDmzhi1r9x0OHtzlo2eADGDk+8f
	 84yEETkZIvhJnKrWV1uztQHHUuIWYh9bley3pwoWAc2oeP8ZSGpYojUKzn9IEgd1gdOie
	 2hehHJ9h0ejpxN4HmTLtNHn87gZqB27Wb9XcqZzgzEoF/9GMQ1MPDTo6FniyhHIm6OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZA6X3F1f;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4B5606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZA6X3F1f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=HRpnnKXs19ZzP+0IsoNVxbxuZLLDZs/BVqttse20oKc=;
	b=ZA6X3F1fwLepTCn/Kk2JD1iw/DcR17X1yJKO2I4jTqPDpk70VMs6P3nxYgcNhq
	CeLjoe5KsIriseUc8lHq6BfctA7U9PH7cVNqDUHMvnrZCnNxET1/O6+/fBnPaKY2
	UhEtNcDzaFWDNdx3wUaC+SzcNmlV6hS1a7Y/tRMk9bKGk=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3bw6CNCJrQO1OQA--.58964S2;
	Wed, 16 Dec 2026 14:49:40 +0800 (CST)
Message-ID: <0e2be6cc-43e0-4c1e-97bd-0810acc35fe5@163.com>
Date: Wed, 16 Dec 2026 14:49:37 +0800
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
Subject: Re: [PATCH] ntfs: preserve write bits when the read-only attribute is
 unchanged
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261216011243.1293773-1-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261216011243.1293773-1-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3bw6CNCJrQO1OQA--.58964S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFy8tF43Gw1DXw13GFy8Krg_yoW8Ar48pr
	Z7Ka4jkw4Iyr1YkFsF9rWqvF409rn7Gay5J3W5X3s7Aas0qFnrt3s2vay0gr47t34fAr48
	XF1Utw4aqayav3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2-erUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gSRXGsiNIQo8gAA3A



在 2026/12/16 09:12, Hyunchul Lee 写道:
> Changing an unrelated DOS or NTFS file attribute such as the archive
> bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
> updates all three write bits whenever any file attribute changes.
> 
> Compare FILE_ATTR_READONLY in the old and new flags before replacing
> ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.
> 
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/ea.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index 64c9f81b7c11..1349b988e8d6 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -967,12 +967,14 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
>   		if (err)
>   			goto out;
>   
> -		if (ni->flags != fattr) {
> -			ni->flags = fattr;
> +		if ((ni->flags ^ fattr) & FILE_ATTR_READONLY) {
>   			if (fattr & FILE_ATTR_READONLY)
>   				inode->i_mode &= ~0222;
>   			else
>   				inode->i_mode |= 0222;
> +		}
> +		if (ni->flags != fattr) {
> +			ni->flags = fattr;
>   			NInoSetFileNameDirty(ni);
>   			mark_inode_dirty(inode);
>   		}

Looks good to me, thanks.
Tested on edf49e2d1190 with and without the patch:
toggling the archive bit through system.ntfs_attrib, system.dos_attrib
and system.ntfs_attrib_be leaves 0644, 0640, 0600, a 0755 directory and
a file under fmask=0222 unchanged;
without the patch they come back as 0666, 0662, 0622, 0777 and 0777, and
an unprivileged user could do it to a root-owned file and write to it.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


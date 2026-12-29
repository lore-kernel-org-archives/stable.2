Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525319;
	b=1iFLMgK0iB+D2gPxyG6GB2oPEAa4xu/zNd4qL9K2YmCiPbkFSA8uzUqotClKwF54bqDc
	 mRnP4gfzt7chSViabNoWvpnJOYF6Q1BAhR9x82PW1UXeqCxyjMMzr8MQW4im3lWUkk8q5
	 ofcPsvZ/vJQ65biyfO3qXSIg7KFcysTv/zYErXoQmitM1oTBSyeCPQBM3xKC8MKTf6w9u
	 hryAQY+hf9s9ZYuxe2mRM+Cd07D7UjYncTuDJnDz4b+BmPnIF3lUaHnGFszQz2LcNodGH
	 ZfF/+dE8J9zNdxOHByzm/Nw2U+Fa8mlVLeKOYjKGPqTIIeK165udAC77JJWvoR8O5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525319;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=cQS0hp3OCl9PRwB+l070nN574uMW0xWIyb6iVoYPEZ0=;
	b=OcLGjCvNWxJhNuDXWTv2pRMKEtzih1ZKj7y6lI9u0WKcAT68JBhMdVTSSpFGUoHZB8Iw
	 rxNBWbEaxGkPR+iHkjiAwJhHsxUDjdIP4s1msgiZedv2SIGwFaVntHFqMoCORAApAg80K
	 PDC5/Dvse1+15D7GHDPbg9tp2OVlUAKKG8byscNaWwwidL46dMCoJqGFJTz1QL747/M3p
	 e1shoEua2MI9OcvJvIhxHcsSFX60RiKPgEEpkN8V2IlmnWTauVUPkMkQQD3+YybIqUsaK
	 vs4jxvYesm/eQt1dYmNXdR2lkK1V4IEAVwVdapqp71QQemhg8OCbk0azSolJEEaGiqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Vrc/TWNk";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51531606A31F;
	Tue, 29 Dec 2026 06:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51531606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vrc/TWNk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=cQS0hp3OCl9PRwB+l070nN574uMW0xWIyb6iVoYPEZ0=;
	b=Vrc/TWNkOR9KWx0tt6Bx3mTA5cskw/xTwmmW9aMYxSBhdWSWIAp4DgrL0WICJQ
	1j8vUM+wtm/Evf5t09lw0yuuXL9QPS6kn2z9NNefVfvp5GxZ2JwDhVXXBxzovZAX
	V0yAd1KakWwTTLB5lqUbr3W13Sq08gxX47O/Q4ksLuo8o=
Received: from [IPV6:2409:8900:18f3:3cfd:971e:20b:1824:e078] (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBHT5h0UTNrQ9WVRA--.9039S2;
	Tue, 29 Dec 2026 14:21:41 +0800 (CST)
Message-ID: <abf22420-ff72-4e99-a6af-edd3d327511f@163.com>
Date: Tue, 29 Dec 2026 14:21:40 +0800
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
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in
 fsync
To: Wahid Khan <wahidzk0091@gmail.com>, linkinjeon@kernel.org
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBHT5h0UTNrQ9WVRA--.9039S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4UWr1xAr47Ww18XF4UCFg_yoW5Wr18pr
	ZxKr13t34aqry7G392ya10v3WF9r1fG3yjqr90vw17C3ZYqwnagF95t3W0qa40yryxJr1r
	XFWjg343Aay7ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRhL0wUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hUZ42szUXWeKgAA3N



在 2026/12/28 13:53, Wahid Khan 写道:
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
> 
>    WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>    Call Trace:
>     ntfs_file_fsync+0x576/0x1290
>     vfs_fsync_range+0x1ab/0x2e0
>     do_fsync+0x42/0xa0
>     __x64_sys_fsync+0x32/0x50
> 
>    ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>    code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>    4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
> 
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=windows and errors=remount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
> 
>    open("dir:s", O_CREAT | O_RDWR), write(), fsync()
> 
> Use ntfs_index_iget() for index allocation attributes.
> 
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
> ---
> v2: correct the Fixes tag (Sashiko, Hyunchul Lee).
> 
>   fs/ntfs/file.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 0e168ed348b..ab3cf142a00 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
>   				err = -ENOMEM;
>   				break;
>   			}
> -			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
> -						 name, ctx->attr->name_length);
> +			/* A stream of a directory walks its index allocation here. */
> +			if (ctx->attr->type == AT_INDEX_ALLOCATION)
> +				attr_vi = ntfs_index_iget(vi, name,
> +							  ctx->attr->name_length);
> +			else
> +				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
> +							 name,
> +							 ctx->attr->name_length);
>   			if (IS_ERR(attr_vi)) {
>   				kfree(attr);
>   				continue;

Hi Wahid,
    Looks good to me, thanks. The updated Fixes tag looks right as well.
    Tested on 2e776dbff0f6 (lockdep, UBSAN) in QEMU with 4 KiB clusters,
streams_interface=windows and errors=remount-ro: fsync() on a stream of
a directory with an index allocation, after a fresh mount. Without the
patch it warns in ntfs_attr_iget(), fails to read the attribute inode
and turns the mount read-only; with it fsync() succeeds and the mount
stays read-write. fsync() on a plain file and on a stream of a plain
file behaves the same on both kernels.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

Thanks,
Baolin.


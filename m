Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797379;
	b=gjIxf0s9mdh3bACPcmbyCmuv/S1SAOr6CSSxHJiaVP1+b3gD/664+LcOW83sYbVH+ywT
	 E5RzopRXMsJ9jHdeiUxe2l+GvQSLiWfmCJkwdELfgZE9E0NJ5S4hpoC3iOeASaamhS8q3
	 cOnmNlHHCEbSmUDFyDPLFKhFBhrqtRTSZsi5SE1NEUewh5xNqXpfkafyqCQM2w7Hvx/Tf
	 zfmRBwLkudpEKqz9jt48wlwQERacNUwZ1IWiJQk9itwaw2Kyc588wCl7JVcfmKvsmHEVP
	 6t9Zt5cuQYNVK594cJihL/pN5WxIiRtgf0z3kkPIamhMf+DbYO1hug+qxHdIPmJoJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797379;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=HWhCAgLX3McEWy2I4Z4tRa2fYXo32xt9B+NvwP1xh5I=;
	b=Pes9usBwcBIJCwdBvcblIw1gF2GWB7orm73Mm5bLINu3IEbMoes/BiSrLm4hDkjmQpNs
	 fqZ8bSTMc7k12xZdY0knltoITNejUE0cLCUFKO6+zONfjy3kQgVYFwk6NovSQmxqERuyT
	 NkmbnzVVIWzwsyWTRrQ2UWMTYJ6mQq185X5gU1C/bF9EpsgHO95pMO3l9xV03Q4oukP0p
	 VCuK1lIvLnGhEf/LGwuvD/pn8pkwoR6Bz6C3TxOhefdVXH4kNOltfDQJFVjL92ZAD0N7p
	 tJYMYqaHaAdzBsOGs9DkKTCZ2w8oCEcjBSk8VclV/5bHmpUlxLDeNoygde3MVjOz0Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pD1ZmxDs;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1319606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1319606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pD1ZmxDs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=HWhCAgLX3McEWy2I4Z4tRa2fYXo32xt9B+NvwP1xh5I=;
	b=pD1ZmxDsP/w6ekLGSvIgZWy9I79VDhxN+94IgFh6aYMgTmG2+3gk4rTnx3k2F4
	bWLyb+74lg8M368guszV/hcL00M3R0oIdSSoeZVT+4jvDkbBpQmw+lHBxAwxpMm2
	fnmYoAlrBXj+TN3QwF4q4utnZUiTHYzAQ45JR3HJQG6bM=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3X9seeDdriJK8SA--.13247S2;
	Fri, 01 Jan 2027 17:55:43 +0800 (CST)
Message-ID: <96541c29-375f-47d1-85a1-08da323e30e4@163.com>
Date: Fri, 1 Jan 2027 17:55:42 +0800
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
Subject: Re: [PATCH v9 01/16] ntfs: do not compress a file that has clusters
 allocated
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-1-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-1-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3X9seeDdriJK8SA--.13247S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWkJF4ktF4rXF1xWF1ftFb_yoW5uryrpr
	ZxKFyruw1xWw17WrsFgw4jgFy3uw4rArWUuryFqw10yrZxtws7Ga4DtFn5WFW8tF93X3WD
	ZFWj9rW7uryqv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QDOmWs3eCDqLwAA3-



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> Setting FILE_ATTR_COMPRESSED through the system.ntfs_attrib extended
> attribute is refused for a file that holds data. It is allowed
> for an empty file with clusters that fallocate() with
> FALLOC_FL_KEEP_SIZE allocated past the end of the file. Compressed data
> is kept in blocks of 16 clusters, and nothing makes that allocation end
> on such a block.
> 
> A write that stays within the allocated size does not extend
> the allocation. ntfs_write_cb() replaces the runs of the whole block all
> the same, also the part that is not allocated. When the data needs more
> clusters than were allocated, the runlist ends past the allocated size.
> The driver then calls the attribute corrupt after a remount, and
> unlinking the file leaves its clusters marked as used in $Bitmap.
> 
> This happens today when the allocation starts with a hole. When it does
> not, reading the rest of the block first fails with -EIO at the end
> of the allocation, and the write fails with it. A later patch fixes that
> read, so close this first.
> 
> To reproduce it, fallocate() the second cluster of an empty file with
> FALLOC_FL_KEEP_SIZE, set the compressed attribute, write two clusters
> of random data and unmount.
> 
> Refuse to compress a file that has clusters allocated. Also refuse
> to write to a compressed file whose allocation does not end
> on a compression block, because a volume can already hold such a file.
> This also refuses a first write of exactly one whole block, which worked
> before. Another later patch replaces a whole block in the runlist
> at once and relies on this.
> 
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/ea.c   | 9 +++++++++
>   fs/ntfs/file.c | 9 +++++++++
>   2 files changed, 18 insertions(+)
> 
> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index c3066941f37..f9ceac57eac 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -759,6 +759,15 @@ static int ntfs_new_attr_flags(struct ntfs_inode *ni, __le32 fattr)
>   			err = -EOPNOTSUPP;
>   			goto err_out;
>   		}
> +		/*
> +		 * fallocate() can have allocated clusters past the end of the
> +		 * file.  They need not end on a compression block, and
> +		 * they hold no compressed data.
> +		 */
> +		if ((new_aflags & ATTR_IS_COMPRESSED) && ni->allocated_size) {
> +			err = -EOPNOTSUPP;
> +			goto err_out;
> +		}
>   	}
>   
>   	old_name_ofs = le16_to_cpu(a->name_offset);
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 0e168ed348b..c3640e7e465 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1137,6 +1137,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>   		goto out_lock;
>   	}
>   
> +	/* Compressed data is written in whole compression blocks. */
> +	if (NInoNonResident(ni) && NInoCompressed(ni) &&
> +	    ni->allocated_size & (ni->itype.compressed.block_size - 1)) {
> +		ntfs_warning(vi->i_sb, "Inode 0x%llx has a partly allocated compression block",
> +			     ni->mft_no);
> +		ret = -EIO;
> +		goto out_lock;
> +	}
> +
>   	err = ntfs_file_modified(iocb);
>   	if (err) {
>   		ret = err;
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>


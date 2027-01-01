Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779610;
	b=GuZhLrmPR/eH6PaUkgsBK+WstirBVU8ww4uuxstsBYqsXMCWb4N1pMXU6f0JNYTKjTOD
	 S6XyFs/fn1AliuLF1LBofY8YoY1R5VsCCmPn4sNdey6lz0jVhwmnRaKFIxedmWwCSkehq
	 IoNUTNLQBFq5IPY8DnQLkDW7Cm0y8e3KD5E/vTNXZ+ZiCoab+g+80E4DCL23znP4G2EEV
	 cvVv7ocisul8D0laMmsQRi5NA4GamBpGO9lJlAJ+phEVGEyM/W2Vb86Hw0B4ZAt0fAkbk
	 bkenQOxKqfePvfiKwWtGVaU1mq8erCfv97o2lB5imHVfPlweLLeeAUcQ/pHh4BfOKUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779610;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=dx+HlV/uBAOBKRd4ahrGA0P7fvmOPrl5oPQc4O3eiJU=;
	b=Xr7SNpqBpRNXGK4GovVV8qQkwVVlpoa/ESBd3nPnojQSRiKmJNsyAkbraR4jfYFGxwMr
	 SN5ZOMg9cprRPLSJ1HIsTIXAXxdeuJtM7lWSeuErPaH9uejioNVBG3zzDMvairT601upl
	 mW5RwLbLvMDf860vnzgmCoPJiQ8PCI7FxuYNzeeeZG3D4kNTuYljPm0+o6VBd/kv6BFaP
	 iVIPAi9zIj6EBr3BK0//k02cclo2VyK/opjFrjzvd1BOD0f+INpW6DUEWqrEdnXc5XvKr
	 pSW6zIzNkYsiIK85oo3rICRMF1UHyGXeLCs7SV3amByZZNkelFlI5N6vRXlITV+4IFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hy9FLNtO;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8533C606A698
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 05:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8533C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hy9FLNtO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=dx+HlV/uBAOBKRd4ahrGA0P7fvmOPrl5oPQc4O3eiJU=;
	b=hy9FLNtOHw9OBtp0lQ3qD8ZZ5h6mKFgAixpROLdiWCypTjjQJqmJKpaYwSdnr5
	ETLiR5bcUQ4f0nFJZ8XcYhcFinopqZvN5JpGAW1Jp6VPINmQLGRfbuCh1BKk4hrN
	+iR/JTtve05CUgb1kAEr6iYZCxBFN56zhM29BCeTR19R0=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHR4+5MjdrnK9pPA--.18030S2;
	Fri, 01 Jan 2027 12:59:37 +0800 (CST)
Message-ID: <eb5e3185-2fe8-45e0-86fe-64eabe3ae90b@163.com>
Date: Fri, 1 Jan 2027 12:59:37 +0800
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
Subject: Re: [PATCH v8 3/9] ntfs: keep readdir out of filesystem reclaim
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-3-03cc4734122a@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-3-03cc4734122a@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgAHR4+5MjdrnK9pPA--.18030S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFW3ZrykJw1UCF18Gw1kGrg_yoW5Aw4kpF
	ZIkFy5KayUAr17Wrnaka12vF4Ygw48KF45Cry3u3WS9asaqFnrKF9ayFy0gF10yrWfAw1U
	Jr48tFZrXw1jq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2oGLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RpjLms3MrqaogAA3S



在 2027/1/1 03:21, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_readdir() holds the directory's mrec_lock while it allocates with
> GFP_KERNEL. Up to v7.4 it also copies names to the user buffer under
> the lock, where a page fault can allocate with __GFP_FS. Reclaim from
> either can evict an inode whose mft record is still dirty and take
> its mrec_lock.
> 
> Run the locked part in a memalloc_nofs_save() scope, which also covers
> the page faults.
> 
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Cc: stable@vger.kernel.org
> Reported-by: Baolin Liu <liubaolin12138@163.com>
> Closes: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/dir.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 3cf5274ed34..35dd60b26af 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -8,6 +8,7 @@
>    */
>   
>   #include <linux/blkdev.h>
> +#include <linux/sched/mm.h>
>   #include <linux/string.h>
>   
>   #include "dir.h"
> @@ -761,6 +762,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   	unsigned long index;
>   	struct rb_root ra_root = RB_ROOT;
>   	struct file_ra_state *ra;
> +	unsigned int nofs_flags;
>   
>   	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
>   			ndir->mft_no, actor->pos);
> @@ -798,9 +800,16 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   		return -ENOMEM;
>   
>   	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
> +	/*
> +	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
> +	 * is still dirty. Keep every allocation made under the lock out of the
> +	 * filesystem, including those of the readahead below.
> +	 */
> +	nofs_flags = memalloc_nofs_save();
>   	ictx = ntfs_index_ctx_get(ndir, I30, 4);
>   	if (!ictx) {
>   		kfree(name);
> +		memalloc_nofs_restore(nofs_flags);
>   		mutex_unlock(&ndir->mrec_lock);
>   		return -ENOMEM;
>   	}
> @@ -809,6 +818,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   	if (!ra) {
>   		kfree(name);
>   		ntfs_index_ctx_put(ictx);
> +		memalloc_nofs_restore(nofs_flags);
>   		mutex_unlock(&ndir->mrec_lock);
>   		return -ENOMEM;
>   	}
> @@ -1040,6 +1050,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
>   	kfree(name);
>   	kfree(nir);
>   	kfree(ra);
> +	memalloc_nofs_restore(nofs_flags);
>   	mutex_unlock(&ndir->mrec_lock);
>   	return err;
>   }
> 

Looks good to me, thanks.

Tested with v8: a 20000-file directory is read back complete with
20013 entries and no duplicates, and lockdep shows no edge between
fs_reclaim and the mrec_lock classes, with the directory read under
658 MiB of memory pressure for 420 s.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


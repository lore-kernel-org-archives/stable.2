Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970278;
	b=jECAsxQn4WunqG55G7S1YUjYh71qHvQL6XvQaqp7OrG3cpkcE8/xb+5kcAIl4H/keNe1
	 T2j9oyLTPfP0rPR4CAY6CRSeuZvahFTpmroSvwRuDVxglZNIMi2TQdklhATMmFhcX4u0T
	 7o+B62YbrEfFfL2zdrrZDTj/hu53B2ToalUOSf71Fyl6xptGKy7D7qD8XDVuDJprMnyay
	 hfvwfVPxumLq84NEC+4eXY1OxCNn0P59SqOKUq1bvsy5ciffMlGYQweQa8nH9gU5pxTCv
	 GoLoN5wgrm8cdllBikV0DbibIe2iYTddQDygXDpPZSOdgbQ6+FdnHjQfJRf3QflkoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970278;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Cl0OapxmxGLXuTyRl3+ArqN+UnetzOZIj9cGEFb0PUI=;
	b=CgFXBv1D0wKQDJHl4Em6XhNdUqhA29Qyn+mzKdzD1sKk4vMpsCzqhL9w1pHuNRA5AFIz
	 rOJuUDBDXjOZOWf8olsR/4H16RybjU6fMyehFPmHQuW/+17AKII1jOygwtn6m2R6dOB/Q
	 IBT4Bu3krPgyfuES+RYjVc2jawNuH+/f5ZEHf5a2sRUTCf1NWKxPDzBYQueMDHbYxleWx
	 BCfKptf+Y8MILics0vOuOULKmstKfa7dKv0GT4PEsHO5ujyz/wZzaE3Jqrgj6NJL1UOoK
	 aPQbkpYGEcQg/RB9wq3FOT2/KlORGQh3QXfrc/+4NWcxp04vUDLcg1Q23mn1NUH3R2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SRnp6t1Q;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CE5606A681;
	Fri, 11 Dec 2026 06:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CE5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SRnp6t1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Cl0OapxmxGLXuTyRl3+ArqN+UnetzOZIj9cGEFb0PUI=;
	b=SRnp6t1QFYRUosra1ldzhWrubv10jwTtePVlp+npW7hqjzBx17xQSw5Fp1r8Zt
	IBtDq9GqtwVX3TBZTjGx+jPjY9HlCZxpvwPFnd+96rHO6Yf9jY/MTJh5jc8rV/DQ
	I4BX1XNiJxUA2OiHdFGBZjHicQ92GELaLvPcWN4sf9ALE=
Received: from [IPV6:2409:8900:1a93:1297:92ec:52c5:fd1f:3323] (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgCXHuYKlxtrabQMKA--.30578S2;
	Fri, 11 Dec 2026 14:24:12 +0800 (CST)
Message-ID: <6bb624d9-c5e3-4b26-8c30-4daaffd7bf02@163.com>
Date: Fri, 11 Dec 2026 14:24:10 +0800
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
Subject: Re: [PATCH] ntfs: reject invalid compression units in attribute
 inodes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-b4-ntfs-sparse-cu-fix-v1-1-67ffcc84a73b@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261211-b4-ntfs-sparse-cu-fix-v1-1-67ffcc84a73b@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgCXHuYKlxtrabQMKA--.30578S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GrW8KF4fCFWkWF1UZF47Jwb_yoW3WF1UpF
	93Ka4fKr1kXr1I9w4xtr4YgFya9w1rtw4UtryfKF12yan5Jrn2qF1kKFn5Way8KrWrXan8
	Za1qqw1DGw4YyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gyKVWsblwxjiQAA34



在 2026/12/11 08:49, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_read_locked_inode() accepts only 0, the volume's sparse unit
> or the standard compression unit (4) as the compression unit
> of a sparse, uncompressed unnamed $DATA attribute.
> ntfs_read_locked_attr_inode(), which sets up named streams and the other
> attribute inodes, does not check the value of a sparse attribute at all
> before using it as a shift count:
> 
> 	ni->itype.compressed.block_size = 1U <<
> 			(a->data.non_resident.compression_unit +
> 			 vol->cluster_size_bits);
> 	...
> 	ni->itype.compressed.block_clusters = 1U <<
> 			a->data.non_resident.compression_unit;
> 
> A corrupted or crafted image with a sparse named stream whose
> compression unit is, for example, 20 on a volume with 4 KiB clusters,
> or 200 on any volume, makes these shifts exceed the width of the type.
> On ntfs-next, with 20 and then 200:
> 
>    UBSAN: shift-out-of-bounds in fs/ntfs/inode.c:1561:42
>    shift exponent 32 is too large for 32-bit type 'unsigned int'
> 
>    UBSAN: shift-out-of-bounds in fs/ntfs/inode.c:1566:46
>    shift exponent 200 is too large for 32-bit type 'unsigned int'
> 
> Without UBSAN the shifts are undefined behaviour and leave meaningless
> compression block sizes in the inode. The same value in the unnamed
> stream of the same file is refused with "Found non-standard compression
> unit", so the outcome depends only on which stream carries it.
> Reproduced with crafted images that store compression units from 0 to 4,
> 20, 31 and 200 in a named and in an unnamed sparse stream.
> 
> Move the sparse check into a helper and use it for attribute inodes too.
> The values found on valid volumes (4 from Windows and ntfs-3g, 0 from
> ntfs3 and this driver, the volume's sparse unit) are still accepted.
> 
> Unlike ntfs_read_locked_inode() and ntfs_read_locked_index_inode(),
> ntfs_read_locked_attr_inode() logs -EOPNOTSUPP as a corrupt inode and
> calls NVolSetErrors() for it. That keeps the volume marked dirty and
> blocks a read-write remount, but only when the refusal hits an attribute
> inode such as a named stream. Treat -EOPNOTSUPP there like the other two
> do. Besides the new check, only the compressed-attribute check right
> above it returns -EOPNOTSUPP.
> 
> The hunk in ntfs_read_locked_inode() changes the check that
> commit 87a548005f7a ("ntfs: accept standard sparse compression unit")
> extended, so a backport needs that commit first.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org # 7.3.x: 87a548005f7a: ntfs: accept standard sparse compression unit
> Cc: stable@vger.kernel.org # 7.3.x
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> Tested on ntfs-next 4c99144c5e44, debug build with UBSAN. The sparse_cu_crafted reproducer [1] mounts crafted images with compression units 0 to 4, 20, 31 and 200 in a named and in an unnamed sparse stream, on 4 KiB and 64 KiB clusters. On ntfs-next it triggers the two UBSAN shift-out-of-bounds warnings above (UBSAN reports each shift once). With this patch there is no UBSAN report. In both streams 0, 4 and the volume's sparse unit are accepted and the other values are refused, and a read-write mount and unmount does not leave the volume dirty. The other fs/ntfs reproducers in the same repository show no regressions.
> 
> [1] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/sparse_cu_crafted.sh
> ---
>   fs/ntfs/inode.c | 48 +++++++++++++++++++++++++++++++-----------------
>   1 file changed, 31 insertions(+), 17 deletions(-)
> 
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 3aac1d7d310..3ab6e99f7fd 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -729,6 +729,28 @@ static bool ntfs_non_resident_sizes_inconsistent(struct inode *vi,
>   	return true;
>   }
>   
> +/*
> + * A sparse attribute that is not compressed may have a compression unit of 0,
> + * the per-volume sparse unit, or the standard compression unit, which Windows
> + * stores in sparse attributes even when the data is not compressed.  Reject
> + * anything else before a compression block size is derived from it.
> + */
> +static bool ntfs_sparse_compression_unit_invalid(struct inode *vi,
> +						 const struct attr_record *a)
> +{
> +	struct ntfs_volume *vol = NTFS_I(vi)->vol;
> +	u8 cu = a->data.non_resident.compression_unit;
> +
> +	if (!cu || cu == vol->sparse_compression_unit ||
> +	    cu == STANDARD_COMPRESSION_UNIT)
> +		return false;
> +
> +	ntfs_error(vi->i_sb,
> +		   "Found non-standard compression unit (%u instead of 0, %d, or %d).  Cannot handle this.",
> +		   cu, vol->sparse_compression_unit, STANDARD_COMPRESSION_UNIT);
> +	return true;
> +}
> +
>   /*
>    * ntfs_read_locked_inode - read an inode from its device
>    * @vi:		inode to read
> @@ -1245,26 +1267,12 @@ static int ntfs_read_locked_inode(struct inode *vi)
>   					goto unm_err_out;
>   				}
>   
> -				/*
> -				 * Windows stores the standard compression unit in
> -				 * sparse attributes even when the data is not compressed.
> -				 */
>   				if (NInoSparse(ni) &&
> -				    a->data.non_resident.compression_unit &&
> -				    a->data.non_resident.compression_unit !=
> -				     vol->sparse_compression_unit &&
> -				    a->data.non_resident.compression_unit !=
> -				     STANDARD_COMPRESSION_UNIT) {
> -					ntfs_error(vi->i_sb,
> -						   "Found non-standard compression unit (%u instead of 0, %d, or %d).  Cannot handle this.",
> -						   a->data.non_resident.compression_unit,
> -						   vol->sparse_compression_unit,
> -						   STANDARD_COMPRESSION_UNIT);
> +				    ntfs_sparse_compression_unit_invalid(vi, a)) {
>   					err = -EOPNOTSUPP;
>   					goto unm_err_out;
>   				}
>   
> -
>   				if (a->data.non_resident.compression_unit) {
>   					ni->itype.compressed.block_size = 1U <<
>   							(a->data.non_resident.compression_unit +
> @@ -1557,6 +1565,11 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
>   				err = -EOPNOTSUPP;
>   				goto unm_err_out;
>   			}
> +			if (NInoSparse(ni) &&
> +			    ntfs_sparse_compression_unit_invalid(vi, a)) {
> +				err = -EOPNOTSUPP;
> +				goto unm_err_out;
> +			}
>   			if (a->data.non_resident.compression_unit) {
>   				ni->itype.compressed.block_size = 1U <<
>   						(a->data.non_resident.compression_unit +
> @@ -1612,12 +1625,13 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
>   		ntfs_attr_put_search_ctx(ctx);
>   	unmap_mft_record(base_ni);
>   err_out:
> -	if (err != -ENOENT && err != -EINTR && err != -ERESTARTSYS)
> +	if (err != -ENOENT && err != -EOPNOTSUPP && err != -EINTR &&
> +	    err != -ERESTARTSYS)
>   		ntfs_error(vol->sb,
>   			"Failed with error code %i while reading attribute inode (mft_no 0x%llx, type 0x%x, name_len %i).  Marking corrupt inode and base inode 0x%llx as bad.  Run chkdsk.",
>   			err, ni->mft_no, ni->type, ni->name_len,
>   			base_ni->mft_no);
> -	if (err != -ENOENT && err != -ENOMEM &&
> +	if (err != -ENOENT && err != -EOPNOTSUPP && err != -ENOMEM &&
>   	    err != -EINTR && err != -ERESTARTSYS)
>   		NVolSetErrors(vol);
>   	return err;
> 
> ---
> base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
> change-id: 20261121-b4-ntfs-sparse-cu-fix-5b8951742edb
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

Looks good to me.
Tested on 4c99144c5e44 with CONFIG_UBSAN_SHIFT=y,
running your sparse_cu_crafted matrix on 4K, 32K and 64K clusters.
Without the patch the named stream hits both UBSAN reports;
with it there is none, 0, 4 and the volume's sparse unit still open,
and the volume is not left dirty.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321286;
	b=XBeDiZ1SCTd7fAC/F0+J5fmfexOiNtIXwu3tehKbSqUqJKelC1j+I0XM7R2l3ym8M2IP
	 yAF6+QlV+/33dLQ1//PzvA5x1NArW891KaolmfoEET90X1nNxWHd5UUq5saM3cMXiUlUo
	 fpNFDbyuwdlqV+htUOtxalG2mfURU/zct/AROgvm6kaTK906BPQHxpGhH/ezopvdFeBs1
	 462jjwYI7NJKiVa0ekMDL0sf/StzJ4mN5HNg1JAk9n/BndqP2xF3YtikU0nVNVtjvFlsQ
	 WQVaKylJxc+N98vSYCBjtpYMpFNW4ULUaGZhk3iYYPcaPaKekAzPQrMqocmZI62hu+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
	b=oQfDd75TdWLZOu8bkZ6KaonjpBzVaUoEKucUrRdSf98pNyGmpdiXHnxJJjKrdiayNXUy
	 XeXkzr1MZHrrNayJ/rdFT+tFYi9oepbJyf0xVMe3ooPbSG3CYmHhQ1Ih+SS9nk1or2EwX
	 ZDKSq36SCUvTXuGlWXcUdX7oAKm4hWNIrjjh7wV17FkmFuBc6SfgpmuM0LUWCFQ/eEuWh
	 eo8yjavS0Vg1/9IGpymtZ7g6Ocb1EvpHZL2OS609kTSAP5mtkzgx00hEDDkgobFDleCUv
	 IeDdeEfBjJwn75KOf6QKjROC8YctJU33Bm+4UGQipaaSFnkLiDVaKyVO9773/wlz6ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/z4HOib";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D45D606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 18:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D45D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/z4HOib
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so1137805ad.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:08:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321285; cv=none;
        d=google.com; s=arc-20260327;
        b=R/+d4KH2g6V8Adk90xbc10avi84tCNY+EDhpvib/EJ5o5+UYTTfKyuesCN6gz7YKaL
         Q0cGRUTa9tLUWlqdXZJypIIl47bOoDIq0/+TqKIyka0u+r+dUH7a5emsb3oiLf3sPNTx
         RBu4qjBXiM5rRRFXl1etSD4+5yR+ef06Nc5AP9W51rHacHiPbhtJ4m/vi9nCjjTFIhal
         +xBPk4SY5VQACjuriB3fPKE7CY3sst5yVuzIz8Trc1HTgSrypwvvESO4slHBqkVYKfZ2
         8ITbColpex0Jjy97FFiJbU10gXXzC1+RkOZ+B6eVxeuxs5NJdX8dJUthx+7xuv3ULyq9
         0K5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
        fh=AWopnxdptANHMsQ/iaYbigtjcAXnlfyLT218D5KyJYQ=;
        b=UP1BJnI8+Sk6K5hr80+jY5FRGBpnN6pApHooNPSAcjdoA+ZhDK3awaP1f5gqSfFY9d
         ZtvkGXtNkbHcKpRoS3qdWrP0WgURm/Y96dkbxrfvZOmRITeR8FHA5BgQW+JGxE+bAH3m
         gzgxGZB6ib4zevOrxmmYDXUNQqMoABFSYbjmlFLYBEtPTRnNN+bnsvY+MGZyM6TuvOXT
         rzfkdvHQpG9Xh2aG6UaXxaifPth0RpHbUBYbulBVQ1Xqd7Oa+v49PSxcWnm/oMppddG3
         57ofFuBCmLckOW7jVEdnRrt1NvNwXT3+06TmRva1wMKVN9E66IHcUGp8dGT57oMKLUu2
         1wdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321285; x=1796926085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
        b=Z/z4HOibyxV1q4eMcPv+XQH2NJT/p4bnjNCH0vctCWn0WX0P7JKLyd8T6UIF+/x/pG
         GiXR1/h8LpHnl/HCT2Na0n7j9GKS3GtzjBPZgG6AB9EwvEVpQmLKDiUMAVwTOb6W3h/V
         2I64b3YTevZVDy3jte7jwmAF0Uvlfaq97znN231iYyZGekLH+PvaFUid297UxUruHKFP
         tNXTxdpvgqE+2MJ1defEegSlLH76j54lDbKDCvj71ZMlatDU8RIvoG1WRYfZm0VPdJQa
         9EnRVv7Fx5hiAgCsJqetksKS3o0IMah/8fMKBPjVvYf7TehIPwSytMvTP/2IE93gpUJv
         M6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321285; x=1796926085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sF+XiSM+LaaI1xrwD9tLGbw/dDRU63W4uDwkGNuZcN4=;
        b=nHF41edI9bR+GHaXwaibYMuPN4ozt29Gk5kcv906B6FzuqlRahySHx37hEfuxPn+MI
         hEucVyOlPr6LyiUnIdJiHf69yO+JC5spDXIor5QYhcdEOnfOqpuhynUTyrmAIhrC7DX5
         2pCHbFxipX6M7kD3ubslXiXIHw45B7Z822jVzmAVqNqeI3QAMG+oeST88fkpl6FDV8Rl
         BvyS7The97tuhMQcBuUBDju0JV6A1gvfIWkEsgXCXZ0YDZEEvDQ4f8qX7hrzRepbv1lO
         zkqH0ZHA0SZKp+/rzl1okgiBNJpOFsFIUJiRNeQG6Z9ruYtYjpgGo6U4Y7ddnUBTn0mt
         UWng==
X-Forwarded-Encrypted: i=1; AL+hErE6KmrChb/G6igNiX1HDphUAGpl1bi7DcWZjUlNjbBKRNP3UYUMDto7X9SzXq3lDsAmaIQgHuA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nAc5AmTROXf5Bb9V8mb6wwYCVTYVzK3YcHuI/MXHRMRRuj4EC
	OsXOAgFXk5dnsL1KqFfoy3boWYVbqyxsCuNU/PmYWQF9XHsQ8enaINcSOwdVt74p3ChlhiL7M+B
	EyQhWHKuSTK/efpnZAKQpkkWDeerqRd1NPFa5
X-Gm-Gg: AZFdTZf6xpTmaY1/SJr9O593aT2v2Euya0AkEEtZ6RArGMekC3CuNvquspRfdGGtpQA
	GZh1j0MhJjI1XHU2NNjUoFnDbC2sw3LILxf5Yz7SHuqYv0nFPvKojJpxroOBRQ1Md/mc+Cz3y2y
	ezpjXFSAtTOH/y6Pf4zgzFtpHSNOvebwT17aG0RCzGnqN5XCdZDv9h0Jcab+45bBMsSqSBTtRgD
	aWyPV5LMki+rXpmWJej4a/9yz9hkqqn1ZTfTDWNVsCCDe+2dgXF3Zumd/NrFjrfEaiL1TS0gWjA
	rSdsB3C8O9bVO9izhym9PYXskjYHdZQIeMpo//27JyLO/tLe8XCBtPV0dBv4qZVnkrCjb3sHeDG
	QV/RdIDpgEQ2WIrxy79EwwNO1YwmHOjmKm3rxX7aVaE7C+qY8+eQfAqbFsvX4QPmHIfz8rOZ4RJ
	UCDSkE7D2DnuShs1wawq9CNRY=
X-Received: by 2002:a17:903:acb:b0:2f0:25ea:8fb7 with SMTP id
 d9443c01a7336-2f03f0c19f1mr431908685ad.3.1796321285491; Thu, 03 Dec 2026
 10:08:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org> <20261201110842.1825797-11-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-11-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:07:50 -0800
X-Gm-Features: Aa3M54o7xY4K4Nky_x-88ZolHBPMvMYP235po6eOCRs60zlrW_D21RfywqdxGt0
Message-ID: <CACOAw_y0dgnQNowTXcGCwbiYTdzgV8utuXoXGQH_9-zLNrHuXg@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 5/6] f2fs: atomic: fix to avoid preallocating
 blocks in original inode for atomic file
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:10=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> f2fs_file_write_iter() preallocates blocks in the original inode via
> f2fs_preallocate_blocks(), and calls f2fs_truncate() to free blocks beyon=
d
> i_size if the write fails or is short. However, blocks of an atomic write
> are reserved in the COW inode in ->write_begin(), so preallocating blocks
> in the original inode is useless, and causes two bugs:
>
> 1. In atomic replace mode, i_size of the original inode is reset to zero,
>    so f2fs_truncate() after a failed write frees committed data, even w/
>    commit "f2fs: atomic: fix to keep committed data of atomic file in
>    f2fs_write_failed()", e.g. w/ 4KB blocks:
>
>    write 512KB, fsync                     committed blocks 0..127
>    f2fs_ioc_start_atomic_write(truncate=3Dtrue)
>     original_i_size =3D 512KB, i_size =3D 0
>    pwrite(0, 100000)                      written to COW inode
>    pwrite(600000, 8192)
>     f2fs_file_write_iter
>      f2fs_preallocate_blocks              preallocated > 0
>      f2fs_buffered_write_iter
>       f2fs_write_begin                    -ENOMEM (FAULT_PAGE_GET)
>        f2fs_write_failed                  keeps committed data
>      f2fs_truncate(inode)
>       f2fs_truncate_blocks(inode, 100000) frees committed blocks 25..127
>    f2fs_ioc_abort_atomic_write
>     i_size =3D original_i_size (512KB)
>
>    After the abort, 103 of 128 blocks of the original file are zeroes.
>
> 2. In non-replace mode, blocks preallocated by a write beyond EOF are lef=
t
>    in the original inode after the atomic write is aborted:
>
>    write 64KB, fsync
>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>    pwrite(65536, 32768)
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    st_blocks of the file grows from 128 to 192, w/ 4KB or 16KB blocks.
>
> Fix it by skipping f2fs_preallocate_blocks() for atomic files, then the
> original data is intact in 1., and st_blocks stays 128 in 2.
>
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Cc: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/file.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 10c198117f57..5ad772a41f9b 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -5747,6 +5747,10 @@ static int f2fs_preallocate_blocks(struct kiocb *i=
ocb, struct iov_iter *iter,
>         int flag;
>         int ret;
>
> +       /* atomic write reserves blocks in COW inode in ->write_begin() *=
/
> +       if (f2fs_is_atomic_file(inode))
> +               return 0;
> +
>         /* If it will be an out-of-place direct write, don't bother. */
>         if (dio && f2fs_lfs_mode(sbi))
>                 return 0;
> --
> 2.49.0
>
>

Reviewed-by: Daeho Jeong <daehojeong@google.com>

Thanks,

>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

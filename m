Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835362;
	b=ebQsqssnbomJyb64V8SY36UjqZBVK70xeiU0fRoSrHUcMLO5hUpH8e0g1PLwDZATO6iM
	 PBkRhgwr05RAc2SZ4DOXUeSbMmq1LRzBJA6AZPNsnbsSJaZIfn912R1TA0c0G2LgLMylJ
	 iQgSxRIRTCEJLy7jz2fOLaZHdKrVClx8PaNXWs2nMq5zbXW+AbGruycR8Bl8eOhJX3Uip
	 HO5N1CIG/6ndl79vD1MJZEC+ftbFtdt9ioeU7wcM8OXD5AM8DAcDhllxEftXpEJdQx32j
	 39L/UBnzYgZdLtH5WZOwMqt4qjdWTwfu1qgDULCXalKgcbiIUvQVFWnAyJqcJfn3ihg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
	b=odiZ7hisdoYTHMT6Opkfq9MArhmGlzhmZaQ7fUC0c3leH4uyRBYwaGmcq3Tvn979VE9z
	 da9cobFQyHv7YurGb09USduBYyBU/YBXlii4IW49Osu2mHDs1AeL5NZr11/y3p4exg286
	 u6mPiI2g1UE5r8OtiI3/pJWXjmsI6NlK3KHCnbzcG/HobHZHo2B7nSekr+HeWN5i+uonS
	 Vejv3oMt5HIRRRz7qL52I6NzWNvKKE33i+g+xHammCqSzOuOEuBxLH6iDwFqA+TGKkAQj
	 9Ra3jdWcSg4DQ1f8J6B+IK7DJiVqAF0rNhnZFRDqpGeNpDwEwt1kZzboFrnkRy56lXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3+ouhjy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85931606A684
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85931606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3+ouhjy
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39d5028deso852215e87.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835361; cv=none;
        d=google.com; s=arc-20260327;
        b=IGUqGMhuX4Aea/Isf6rDpAgoy9GEwyZg0vynD3rujWTECP0pZIEMtaJvJZg+QbjMDX
         sKWpi7aoSTVYkMI6fpEzQi3RqQZjyCTyGG1k4lcdTWxx5r70bb9EmXzgSI1PuNsxJNEw
         MuNC/m9b5JavF1g2zxwKK3IZm5FaSMm0bniZ69BMa0NoetoFWuDtdSeBY+x2RV15H7xf
         Iot6MjIFh+IcupndVDSbxfrs2xXQWt+tIqwl13oQ7ouarFKXMeiw1GHq6lwhHhrAsxc3
         ZHncxkf1/UUJvCeT0ScaznXm3LXZjFrnb7hdRaODGYhK14c1fKR0l6SoVsxBJyABzGKi
         16TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
        fh=gce+IBByuXfe5hprlytH+VY7SHXKgalAhV3ezv/XgtY=;
        b=NeeUAj92mshYaqKzdflW6cLCDsx22PAE51UQgxVCdwLKFHwaoTyBC66ELf8K6bghzM
         g8uHodKH658PrW1CRKQ+3jcVN0CFmuNsjEBR3Or2+WXP0No6OlMnIsoAJo9XMwrAi/HX
         z7dgH3HxGAeJgyYtRiR/jmsSdVwtTjUpX6zhfix3sqOmBc2sCHvy5Ab1CVWo1Zv4aluo
         FHTGqE4+S7/j00qiBAhTP2NbvcVivE+Mklfpzd0jfxtLmR2Glxm+A9KI2W2xUe3vnN4X
         OXOJUNy7D/ytfKF57Qd5NtCP2zqVx7j+AKXc7TxuvGOkrm28IVAidR9phZIJQt3cEPuD
         K52w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835361; x=1797440161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
        b=K3+ouhjyMJQpv6zbWxrHIiKLLoN+Qn1ZYB2pYiLqAlm1rkiiAPICPRzvMuru1dpURP
         FC2GubEEOQCBeMF7Gh5Ix/niHaqFsJpyI7SPeHgSZjlJs0XwyQ+X7gCILBdyPUP+0mWD
         XDeaoBJEoUAbX/OveZC/PL2ttmhiA6h8ysAMNbYp6wqTDYTRknHUtMyIVQuzjfmbu8Eo
         m2a77bhUhOdskdIgDsc1+Qi7kSH5cBk5osBNIzFRa1jgdN9nRLQwSvkPa+jzgd5tZujX
         4p14P+Byp+CEPZtASQYVHuRMP9xP20NVvQecEQi5MHqkQt1Gd4BtE3q+O/Oobeo9PLI6
         GMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835361; x=1797440161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
        b=xSp9fXfvTiRed9axWY3lGWrxUzabHBW1ueADFEQ4QiHfEsLfErNFD1feJG7Y/53AGV
         fF/Kw78smx/F31zZlQIup0RKhc3MeM6r1LjoFUZT5OKWrQT9qb2mLvI4EkIU6JARaN5w
         /HQzDLow7URskGa/dAKkuB6aTOXoC8nvpP/Ur+W406Q70JNqNaQwNMlKO8eTV6T9Pcxi
         7vmaTpz2mpRb3f36U0/tTnugZ44RgmcGo/4RpxfJpyGW0C02X+V8phqgkbkKY0rd8Dq/
         hp6P0+MrzTm3t1riPfCoaIR9mzGK1CiLN+9apsmVPs2BD+TDdTWT8+osQpnw774wnB57
         2/3Q==
X-Forwarded-Encrypted: i=1; AL+hErGZWqOkfSff/Km45eXmUkZ/X3hb/1Y5W9j4Zvd0FAETDvq1S1YuXs9TdIxrpQUH+P+7RHAL+e4=@vger.kernel.org
X-Gm-Message-State: AB4q+uErhPOb9huLh50b8Gqd9WbzsJaU6h2sfa8em4uzrl4dq2abqmYb
	ygfY+s3is4QptgvGDtNrGmOQtK/ksCZ6MgmQwv1wvLnB7YJ5WK2Jl5aorkyUDbreDZtG2anYVbT
	EC7u012IHqyH5JtEkVhWQ1BXr/I8X7x8=
X-Gm-Gg: AZFdTZcMXvQJawSlD9GmhcTWFRFrz5vFdSn/KIyAZicw3oWqnFGIl58THYSmIcd+MKF
	Khr0/uCQZ+jBc+eKgLsulS5+8Lc+yq9UGu86A3HP+nEAhnEzk2Upv9M1eSPrTCweolQu2WUeZ4H
	dHI7Gnn3+PDZDcfbZ27QaGNqEjiQd4UO/GafPGZNnZXPh9reFxlri7giCIAvlhoV+vL4+WG83Pu
	3GxhpN8uBW0G8YZ4l2U5KbomVbQrO29SqCELe05Hqw+jPCNjWaxZHYnKWfxsdA+V5QkJeB0mH9P
	0XQRXcYds402Tk8GB081jLe4+F/+mqvIcEHKdq5VVUc9vSqtogIsDbQxFWaxufuIcVbZekloLHJ
	+txPT2HklbGvro/gGvOvBSIz2Bm6kHhkqwjer8QiRdH6aFdYwdiSMPxyKH+Fl76lCVOWtlik3tf
	k/aWJfKXy0QsJX9DbLG7vGhndhldw=
X-Received: by 2002:a05:6512:252b:b0:5c3:9e8c:3f92 with SMTP id
 2adb3069b0e04-5c3b4b7cc2dmr1055221e87.53.1796835360351; Wed, 09 Dec 2026
 08:56:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208085814.1779213-7-chao@kernel.org> <20261208085814.1779213-12-chao@kernel.org>
In-Reply-To: <20261208085814.1779213-12-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Wed, 9 Dec 2026 08:55:47 -0800
X-Gm-Features: Aa3M54qOIvClYxXF9X1bsd_0ip9JVAs08fflqKTOIW12j6eTEphihnBsZVr0KtA
Message-ID: <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:59=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> In f2fs_setattr(), truncating an atomic file to a smaller or the same siz=
e
> calls f2fs_truncate() on the original inode, which can't be rolled back b=
y
> aborting the atomic write:
>
> 1. It zeroes and dirties the partial last block via the original inode,
>    while the folio may hold uncommitted data and have lost its atomic fla=
g
>    after it was written back to the COW inode, and it frees committed
>    blocks beyond the new size:
>
>    write 10000 bytes of 0x41, fsync       committed data
>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>    pwrite(904 bytes of 0x55, 4096)        uncommitted data
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ftruncate(5000)
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    After the abort, the original file has 904 bytes of aborted 0x55, and
>    one 4KB block of zeroes, w/ 4KB or 16KB blocks.
>
> 2. In atomic replace mode, i_size only covers the new data, so even
>    truncating to the current i_size frees committed data:
>
>    write 512KB, fsync                     committed blocks 0..127
>    ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size =3D 0
>    pwrite(0, 100000)                      written to COW inode
>    ftruncate(100000)                      frees committed blocks 25..127
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    After the abort, 103 of 128 blocks of the original file are zeroes,
>    w/ 4KB blocks.
>
> SQLite, the major user of atomic write, never shrinks the database file
> in an atomic write, it only shrinks it after commit. So let's return
> -EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2fs:
> disallow mmap write and data-modifying fallocate on atomic files") does
> for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
> f2fs_truncate() when truncating it to its current size. Extending an
> atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in 1.,
> and the original data is intact in both cases.
>
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
> v2:
> - add RVB tag of Daeho.
>  fs/f2fs/file.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 5ad772a41f9b..fcf326e3d19b 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>                                 F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SEC(s=
bi))))
>                                 return -EINVAL;
>                 }
> +
> +               /*
> +                * Shrinking an atomic file would change the original ino=
de,
> +                * which can't be rolled back by abort, as for fallocate(=
).
> +                */
> +               if (f2fs_is_atomic_file(inode) &&
> +                   attr->ia_size < i_size_read(inode))
> +                       return -EOPNOTSUPP;
>         }
>
>         if (is_quota_modification(idmap, inode, attr)) {
> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>                 }
>                 truncate_setsize(inode, attr->ia_size);
>
> -               if (attr->ia_size <=3D old_size)
> +               /*
> +                * Nothing to truncate for an atomic file w/ the same siz=
e, and
> +                * f2fs_truncate() would change the original inode.
> +                */
> +               if (attr->ia_size < old_size ||
> +                   (attr->ia_size =3D=3D old_size && !f2fs_is_atomic_fil=
e(inode)))
>                         err =3D f2fs_truncate(inode);
>                 /*
>                  * do not trim all blocks after i_size if target size is
> --
> 2.49.0
>
>

Hi Chao,

dev-test has "f2fs: disallow size-changing truncation on atomic files"
(ab95d49c8188) now, which rejects any ATTR_SIZE on an atomic file in
f2fs_setattr():

It comes before this check, so on dev-test neither hunk of this patch
can be reached, and extending is rejected as well.

You mentioned that SQLite extends the file via truncate during the
commit phase. If so, ab95d49c8188 breaks it and should be replaced by
this patch. If not, this patch is not needed. Which one should we keep?

Thanks,

>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821759;
	b=CULphOxha/fyfT/o4X3uqCDChmyWYdkC2d0c7+Diid0Qb0StWLHlBV/qKpEssJylO8h/
	 NFBFo4WNtXsQIHlAuKvioumeBONhYHNV3DcMr5fFmEXNXqzjx2AxihxVWa+IcKN5ic/ZY
	 EQEWC8FZMFdYC+YubMDIccvvJurUnQ/PFMLEEF91bKuOBkgvSdeRCUzy1A2DiRZu/q+pr
	 4iXEJpH7RFlKsj6WMGF8av7pyzCS+6IY8LQQtV/ICM/lLVftN9M5KkLtHvlH6kRZ9vkPY
	 WNHpYpjgPYfEb1uEK0DhEadvM60TLVHlVmFwzKFvDeVgnz3elbQzFKSo3ItYiN2Qtxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821759;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RhEKPjNv/kCnGuhfbMCF8VbWJGDs9CSXlDJj2vLY/6M=;
	b=GIF4f6P9gcDEhdeHzUmqC0LGs+aqn9WPPDW1erFKtH2fTwr9Zb+67Ud3WPbzcdyTTFbp
	 hO3PVwSvqxTXrT7d/8qXk7hCit5gZDzVX6ZIKtLYp3EClZUS06ivrKc9tOvNeNDJ6OpjV
	 4IJ3pf65zrr9raanTPOW1rq/Eg5VcgM45kOIOo8FuknKJIAD8PuwEKB8b6gMgJHJ7Guuc
	 BLvkDhW6LSCQO5yXl6jf8DgSyUCRy+S8sHLwo6Zrj5PtJC4Z27pQuDKW/fSUCmLNRI/+L
	 ii4lPmEXEshaIBNAH9vKOpDTefyAU6h2aVnHa/h29bpsB7XXbCMRrI2gSLsKpnrVFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKkHedXE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B01606A685
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKkHedXE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D682E1F00A1D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821758;
	bh=RhEKPjNv/kCnGuhfbMCF8VbWJGDs9CSXlDJj2vLY/6M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NKkHedXEp2It8ITa++9EpwDFnHkFv/wlPuPKXiE4C+Xr6qOefWWzlnp4BzX6KRW5f
	 RWrGC6qz3fKAwfb4ATtU253yzPH/PQlVjOMF6wU62/K3U6JCDRd5lL7d8za+jl7L4K
	 4lhdzXqElcfGZcej4t5C+w5O/myrXoD8sZeUyRXTVF2zZjRBQjfJp3oCmcLkYPVtrB
	 9bPwU4dV9kSL0q4tfprEhPf+Lwxc8i9kOWvIxc9f/h2zY6zRMGzDIR1xHDTzXmQX8Q
	 AFLzyBE+NAxg6dTaFVMukIG+dVkSMFj5FYbBIRAnkF7Sa2PAkf17dU0esv3JgGG2tb
	 zsy1IluRE79aw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso6225671fa.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:09:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3NOBBCfbCtaRwpDfLc9VkENGd4HfX/3M9CYQ7Ls8hMcQW98HUxKG/XItLfmTpxWXCSMM7hdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbt6JVbLXgybATn0WxfAG+1S5lKuPAS3ykkeK7QR3SI7zhqMeu
	G+ILbrVW9Oc7qZ0VxVUFQoQ5MyKe7fN6gh08nimQRbPO/b1mRwC1jt2DPEy3GDMkycPDQG/r/2O
	tCfMmCPNM4CglgprFcphKKXHXFLjDTzE=
X-Received: by 2002:a05:6512:4508:b0:5c3:96ed:8117 with SMTP id
 2adb3069b0e04-5c3b4bc6499mr670193e87.15.1796821757248; Wed, 09 Dec 2026
 05:09:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn> <20261208195739799JhnUEUoZOFLzraxTpSQ7O@zte.com.cn>
In-Reply-To: <20261208195739799JhnUEUoZOFLzraxTpSQ7O@zte.com.cn>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 13:08:41 +0000
X-Gmail-Original-Message-ID: <CAL3q7H5BYFa378EjKhR7dqMu-21oUnYVGH9o_pg-4oF_ZE4p9Q@mail.gmail.com>
X-Gm-Features: Aa3M54rGh7efR61jA5OVhAh0pxQ0HxoWtTej4kgjOhJzlTa90KDy1lHOQ0WGbs0
Message-ID: <CAL3q7H5BYFa378EjKhR7dqMu-21oUnYVGH9o_pg-4oF_ZE4p9Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] btrfs: defrag: set the compression incompat flags
 with a compression level
To: shao.mingyin@zte.com.cn
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, neelx@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:57=E2=80=AFAM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> BTRFS_IOC_DEFRAG_RANGE takes a compression type and a compression level
> (commit fc5c0c582587 ("btrfs: defrag: extend ioctl to accept compression
> levels")).  Both are stored in the same 32-bit union member of struct
> btrfs_ioctl_defrag_range_args, with the level in the second byte.
>
> btrfs_defrag_file() decodes them into the local compress_type and
> compress_level and uses those for the rewrite, but the code that sets
> the incompat feature after a successful defrag still compares
> range->compress_type against BTRFS_COMPRESS_LZO and
> BTRFS_COMPRESS_ZSTD.  With a level the union value is type | level << 8,
> so the comparison never matches and btrfs_set_fs_incompat() is not
> called.
>
> A filesystem can then contain ZSTD compressed extents without
> BTRFS_FEATURE_INCOMPAT_COMPRESS_ZSTD, for example after "btrfs
> filesystem defrag -c zstd:9" on a filesystem that was not mounted with a
> compression option.  The superblock feature set no longer describes the
> extents, which user space (dump-super, sysfs features) and non-Linux
> btrfs readers rely on.
>
> Compare the decoded compress_type, as the rest of the function does.
>
> Fixes: fc5c0c582587 ("btrfs: defrag: extend ioctl to accept compression l=
evels")
> Cc: stable@vger.kernel.org # 6.15+
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Will push it to for-next on github, thanks.

> ---
> Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=3D-1) with a 512 MiB
> btrfs image created by mkfs.btrfs 5.4.1.  A static PID 1 init mounts it
> without compression options, writes a fragmented 1 MiB file and defrags
> it with BTRFS_IOC_DEFRAG_RANGE using COMPRESS | COMPRESS_LEVEL, type
> ZSTD, level 9, then verifies the data, counts FIEMAP_EXTENT_ENCODED
> extents and reads the incompat flags with BTRFS_IOC_GET_FEATURES:

That information is irrelevant, really.
It's a trivial bug, we don't care about btrfs-progs version you used,
that you used qemu on x86_64, that you used a 512M image, etc etc.

>
>   base:  fiemap_encoded=3D8  incompat=3D0x161 (no COMPRESS_ZSTD)
>   fixed: fiemap_encoded=3D8  incompat=3D0x171 (COMPRESS_ZSTD set)
>
> Both runs compressed the file into 8 extents and read the data back
> unchanged, but only the fixed kernel set the flag (kernel log:
> "setting incompat feature flag for COMPRESS_ZSTD (0x10)").  Both used a
> fresh image and produced no kernel warning or crash.
>
>  fs/btrfs/defrag.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index c6482aefa2a5..6de6571dc346 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -1490,9 +1490,9 @@ int btrfs_defrag_file(struct btrfs_inode *inode, st=
ruct file_ra_state *ra,
>                                      &inode->runtime_flags))
>                                 filemap_flush(inode->vfs_inode.i_mapping)=
;
>                 }
> -               if (range->compress_type =3D=3D BTRFS_COMPRESS_LZO)
> +               if (compress_type =3D=3D BTRFS_COMPRESS_LZO)
>                         btrfs_set_fs_incompat(fs_info, COMPRESS_LZO);
> -               else if (range->compress_type =3D=3D BTRFS_COMPRESS_ZSTD)
> +               else if (compress_type =3D=3D BTRFS_COMPRESS_ZSTD)
>                         btrfs_set_fs_incompat(fs_info, COMPRESS_ZSTD);
>                 ret =3D sectors_defragged;
>         }
>

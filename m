Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822618;
	b=uzkZGOF74KDLE/23IcYvC9x8w7dibsIpUeKdI8gpb970dtjdQBeJJR33LsUWCzw79+rH
	 +qXdJ6//gLP8uPx8oDFyQAvQxESchL/teki9kkh6HG5pJUg/20nclHMfyE1F5f9yeVnyY
	 YnQccOSo3TVy8ZQQfkL/hXk7LDn25IgJAvYxrDJ719JYyXPNIn8akz92LCPQlbrg5TFsk
	 nT2XkKdfuI4Z8ZdQAkEEOnwEadQnx4VUfmSBfh4dQqUUaLCFkM3fc+Qbf+u9thpwMqnqe
	 +/ibLjr4eencW1GLOptIgSnPmbU1BTWiYWMjSp1fohPYp3OCgTpuPARYy3Yseh2g+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822618;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Xtf9Oj45iHKW5T9godRJB42FBfv6vlVsFF5IyBoHFwQ=;
	b=czZ3vNnvR56LFmrCu6SCQWUcbhiap6mIpfkgjXiWCWWw8E6h6nxRfJuCysVZc3iNFPE6
	 QpCvFgLe6sn4trxgS9cqRbO827DAAiNKio9bqdlhulmB/SuUKKIHLEQ4NwrqlsRlSocnw
	 +QHypU3+JJxrCkQwibicdMc6kuszgABdBEKj9xGb28KtPD+I6z9Fd1VuVNz/3LJTgcotc
	 YEhfVdGKasSxEvp4u+uw9KoFl3hWbRAz4JpGo0czPN8TcTGvhG5GlNJmRo0cTBhcP/Tym
	 9gzHObkFD6ykL5qHtqQQeNXeKmhG6mDiyd0K5v7298U9pmaxVTYmtpHDUWKECKCG8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KNfci7/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C19606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNfci7/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1533D1F00936
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822618;
	bh=Xtf9Oj45iHKW5T9godRJB42FBfv6vlVsFF5IyBoHFwQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KNfci7/W5CV2kdNzNpVjv5r7sOuWUoO1NGaK4lc9grGHU/S87+nJ8f1H3MuS0CZbV
	 gN/25oul0qYsMAZARmZQAC9SqjAek8xn1FjgJiXYMLQVXOU0+k9pzqH+/pU3JaFooO
	 IvwNvCEYVA8jRkd8uc88hnq/lyn3pP8VAQlQKDahcrQw+lGwt3xoRWNrL6ytdgfcVs
	 GBzX97LTuu5pWvueX7bd0ypeA7Kk74Bmg90ks9S1tvSjysSmkfB21L7qKjMJMeAOtX
	 hvdJ0XQRVpwL/omLXPiFA4ZEAKTMF2FJf5SsVmwD78Qw3Nk8xRc7CRo8t5IeAy5MLN
	 o09PWmLUepI7g==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so8595061fa.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:23:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFb7aDJEbOmVY2m5UVyEopABEUT8G4Dtg3rJo7nCcMOk1kv5b4DtlRq1hqGiYJDtMATiWZ1IsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPuX9T1aRLzJYk4TQQ0VVyh99sg2nLaeykXAQ4s27gT+9oH4pT
	rf686jcJNVSCMJqXdiZX8GAZ14XA9h4DickteuvdPS5fBQDnEwUf1VD2tf4wCXd1hx9ELIZ0h2k
	jQnA8d38ctoMNWi4xefLaXYVf47Ym1cg=
X-Received: by 2002:a05:6512:308e:b0:5c3:a326:5e70 with SMTP id
 2adb3069b0e04-5c3b4ba7d24mr792597e87.11.1796822616505; Wed, 09 Dec 2026
 05:23:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208195732424zyGzfhOMSB4-jQm4y2Ac2@zte.com.cn> <20261208195744289Vz-1d4NUTtNDis_gYAnip@zte.com.cn>
In-Reply-To: <20261208195744289Vz-1d4NUTtNDis_gYAnip@zte.com.cn>
From: Filipe Manana <fdmanana@kernel.org>
Date: Wed, 9 Dec 2026 13:23:00 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4AuVnjVVyXb9ypUK24N55_sYDjga3Rr4YA-6sVnc9QWQ@mail.gmail.com>
X-Gm-Features: Aa3M54o-RH-vYgr3JHTMRMBBa6godEAK03gGSSdxnm-BUeuEwisIOtW3o0d3kl8
Message-ID: <CAL3q7H4AuVnjVVyXb9ypUK24N55_sYDjga3Rr4YA-6sVnc9QWQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] btrfs: fix swapped PEEK_FIRST and PEEK_LAST of
 subvolume sync wait
To: shao.mingyin@zte.com.cn
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, neelx@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:00=E2=80=AFPM <shao.mingyin@zte.com.cn> wrote:
>
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>
> BTRFS_IOC_SUBVOL_SYNC_WAIT provides two non-blocking peek modes so that
> user space can monitor the queue of subvolumes waiting for the cleaner:
> BTRFS_SUBVOL_SYNC_PEEK_FIRST returns the first subvolume in the queue,
> i.e. the one that is being cleaned or will be cleaned next, and

No, that's not correct. The first root in the list is the next root to
be deleted/cleaned.
It can never be the one currently being cleaned.
Take a look at btrfs_clean_one_deleted_snapshot() - we take the first
root in the list,
delete it from the list and then do the root cleanup
(btrfs_drop_snapshot() call).

I'll correct that before picking this to the for-next branch on github.

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

> BTRFS_SUBVOL_SYNC_PEEK_LAST returns the last one, i.e. the most recently
> deleted subvolume.  The documented way to wait for all queued deletions
> is PEEK_LAST followed by WAIT_FOR_ONE: waiting for the newest deletion
> implies that all older ones are cleaned, because the cleaner takes the
> queue in FIFO order.
>
> The dead roots list is FIFO: btrfs_add_dead_root() appends with
> list_add_tail() and btrfs_clean_one_deleted_snapshot() takes the first
> entry.  But the two peek modes read from the opposite ends of the list,
> so PEEK_FIRST returns the most recently deleted subvolume and PEEK_LAST
> returns the oldest one.  Waiting for the id returned by PEEK_LAST then
> waits for the oldest deletion and returns while newer subvolumes are
> still queued, and a monitor that samples the queue reports the wrong end
> of it.
>
> Swap the two list lookups so that the modes return what the UAPI
> documents.
>
> Fixes: 6c83d153ed86 ("btrfs: add new ioctl to wait for cleaned subvolumes=
")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Tested on QEMU x86_64 (TCG, 1 GiB, 2 vCPU, panic=3D-1) with a 512 MiB
> btrfs image created by mkfs.btrfs 5.4.1, using a static init as PID 1.
> It creates a subvolume with 5000 small files, snapshots it 80 times,
> deletes the 80 snapshots so that the cleaner has a queue to work on and
> then samples BTRFS_IOC_SUBVOL_SYNC_WAIT with PEEK_FIRST and PEEK_LAST:
>
>   base:  peek_first=3D336 (newest)  peek_last=3D257 (oldest)
>   fixed: peek_first=3D257 (oldest)  peek_last=3D336 (newest)
>
> The 80 deleted subvolumes have ids 257..336 and the first deleted one is
> 257.  On the base kernel the two modes return the opposite ends of the
> queue: PEEK_FIRST returns the most recently deleted subvolume and
> PEEK_LAST the oldest one, which is the subvolume the cleaner is already
> working on.  With the fix PEEK_FIRST returns the first queued subvolume
> and PEEK_LAST the last one, as documented.  Both runs used a fresh image
> created in the same way, printed exactly one RESULT line and produced no
> kernel warning or crash.
>
>  fs/btrfs/ioctl.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 570f794d3fa2..431827e2a280 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -5124,10 +5124,10 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_f=
s_info *fs_info, void __user *a
>                 return 0;
>         case BTRFS_SUBVOL_SYNC_PEEK_FIRST:
>                 spin_lock(&fs_info->trans_lock);
> -               /* Last in the list was deleted first. */
> +               /* The list is in deletion order, the first one is cleane=
d first. */
>                 if (!list_empty(&fs_info->dead_roots)) {
> -                       root =3D list_last_entry(&fs_info->dead_roots,
> -                                              struct btrfs_root, root_li=
st);
> +                       root =3D list_first_entry(&fs_info->dead_roots,
> +                                               struct btrfs_root, root_l=
ist);
>                         args.subvolid =3D btrfs_root_id(root);
>                 } else {
>                         args.subvolid =3D 0;
> @@ -5138,10 +5138,10 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_f=
s_info *fs_info, void __user *a
>                 return 0;
>         case BTRFS_SUBVOL_SYNC_PEEK_LAST:
>                 spin_lock(&fs_info->trans_lock);
> -               /* First in the list was deleted last. */
> +               /* The list is in deletion order, the last one was delete=
d last. */
>                 if (!list_empty(&fs_info->dead_roots)) {
> -                       root =3D list_first_entry(&fs_info->dead_roots,
> -                                               struct btrfs_root, root_l=
ist);
> +                       root =3D list_last_entry(&fs_info->dead_roots,
> +                                              struct btrfs_root, root_li=
st);
>                         args.subvolid =3D btrfs_root_id(root);
>                 } else {
>                         args.subvolid =3D 0;
>

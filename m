Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989765;
	b=gnzhII66tw+yiC1LIuboClxLy3WdLitgK2+yC+svW7Slm7Mbol9t5NL5rnCjl3F73ziw
	 uZcVezVejKTM9JTqzICqvqNLshUYMYEOMrmry5Ny+OzOi6ag8SShQQfrfZ9Dy8MDly//z
	 OEwRw1Q+LYvj69AMuQxFl8mfztW0b96hfpmrf5mJkO/UbdCPg9Iews/bG8NzrN/raJ+Be
	 9uPRzCJmwepyqTVo+W+RNSQlIkj2M0j0FmBvhLmdSyaeZfwjLDgR35VshQZW3Zt2sWK6a
	 NawKIuJOhO3io65Qi9zDF7fr1Ry5ApLDkYMDCYEp7BwIGlm8m/yNCP6QG42/gcrv3ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989765;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=anJsL4I6i5wNt9APX/dRcH03F1pdJq0hspWDX5uXf2Q=;
	b=E4XExfGLFZsuL6mAaNM8HlC+GJ6voqKb5iqDdcTpdjHK1aSz2+PO+B6Ux0ukKSuehHqM
	 5IUCKsVtC2G+IzB/cTSona3QDGGbRCUtFXX2VRsb9XKlMlljtK08KXU+N5y9ar1v3MnQB
	 DHAuAe48nAvegeTIJcJrGoRnw/+Uo9jGEydzzNjudn1bPDO1+k7GU3CQgJHPyrjOeLryL
	 rZYdY8BT1WY0iZ0bAH9FZpBI0okJTS0EBMM5T++IU/SSjgM+iMEXGD+cfcz0ojQxryPdB
	 Gt+gTgvUFjzMGM6ssNXGioFg2lKntOrQ168STVuPa45FW4gr9cMycmvIhz3bPPmxRTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdaxA+AG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652B9606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdaxA+AG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429101F00A10
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989765;
	bh=anJsL4I6i5wNt9APX/dRcH03F1pdJq0hspWDX5uXf2Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AdaxA+AGE85jfldqW2jlnhAC+9qo75FKD+v9Kby0rAd5WQGQgcZWe0qccFwGwjtCH
	 XMFCRWfpzHH6ZTS+hHSNZGW/ezpTKMP1XACrKs78cZyzUCMVvdeLucU/Fv4KHJH2iy
	 fJW7L/Gmi07w6WomIU4yfX8RCbk6hISh0LSlJwmH2M5WNhPdqIAAqkWedNAESq+ns7
	 zRN53O/PVsxgXkSul9Q92I9qr0301q3U5YOcmC9gVYzGpHAxFooRttYqUdu47B7KrW
	 3t3Ib6ojhN1Gam2cQAT3Z0pm2CG4oYOy4ipa66KkckmarApirkNAJctOZAFmreM423
	 +H/7B9WQnW1uA==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ceef2408so127306166b.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:49:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFN1hQ8teVnglQJ3vMEkYB0+7z23Zk05J8TbhOuPSLBcdpzwWa19E1GsKL9tnRwQWxRiMtGzo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSEWNZucjEVL7qdo5Z8qxbxIb72txlBLAtGja75IddhcSi2C0p
	6IZRls9Cg813ByP7jl81YqSeeIisasfIyfSE3RPPx063zJGNnEuadBmJ1yJZs5L4B9dU4PoJav1
	LdRwXux0lPGrh/6Mth7QHpQUxOsK0ct4=
X-Received: by 2002:a17:907:d1f:b0:c55:a843:44f8 with SMTP id
 a640c23a62f3a-c55d1111249mr165318566b.11.1796989763790; Fri, 11 Dec 2026
 03:49:23 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ntfs-sparse-cu-fix-v1-1-67ffcc84a73b@proton.me>
In-Reply-To: <20261211-b4-ntfs-sparse-cu-fix-v1-1-67ffcc84a73b@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 20:49:09 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9JNHPP=5Q1Tq2xOz-K0_+Z==RiWH=qy7TpMhMvmcD5mg@mail.gmail.com>
X-Gm-Features: Aa3M54pbTk_2_JmKEJBhHHvpbS9mbXOfXGHlvySG9ugBuJxI3AYkJJLl5ZzO1Uw
Message-ID: <CAKYAXd9JNHPP=5Q1Tq2xOz-K0_+Z==RiWH=qy7TpMhMvmcD5mg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: reject invalid compression units in attribute inodes
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> ntfs_read_locked_inode() accepts only 0, the volume's sparse unit
> or the standard compression unit (4) as the compression unit
> of a sparse, uncompressed unnamed $DATA attribute.
> ntfs_read_locked_attr_inode(), which sets up named streams and the other
> attribute inodes, does not check the value of a sparse attribute at all
> before using it as a shift count:
>
>         ni->itype.compressed.block_size =3D 1U <<
>                         (a->data.non_resident.compression_unit +
>                          vol->cluster_size_bits);
>         ...
>         ni->itype.compressed.block_clusters =3D 1U <<
>                         a->data.non_resident.compression_unit;
>
> A corrupted or crafted image with a sparse named stream whose
> compression unit is, for example, 20 on a volume with 4 KiB clusters,
> or 200 on any volume, makes these shifts exceed the width of the type.
> On ntfs-next, with 20 and then 200:
>
>   UBSAN: shift-out-of-bounds in fs/ntfs/inode.c:1561:42
>   shift exponent 32 is too large for 32-bit type 'unsigned int'
>
>   UBSAN: shift-out-of-bounds in fs/ntfs/inode.c:1566:46
>   shift exponent 200 is too large for 32-bit type 'unsigned int'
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
> Cc: stable@vger.kernel.org # 7.3.x: 87a548005f7a: ntfs: accept standard s=
parse compression unit
> Cc: stable@vger.kernel.org # 7.3.x
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!

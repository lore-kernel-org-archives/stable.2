Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989374;
	b=VUo4N/EuPQr7LpvPt0XhpHoSEcXpuAY2c2WWHlT+GK6L00POKS7h5HeCgPIvOBR6Knkp
	 +mqAzfh5GJ/WXJG+DK9wjN1vVrmR3qoyrXXArEOGDB75al3juz8uZslCGNEqBjTp7djO9
	 uPqo26l9Zt4twAXphcEdiWD39lkTEqqNRIqTZvdQizddapA0eSISIi4P1Yil2N6jrEX+E
	 Styi8U/5jxL6jiOFT6MEZsrOqtprd4XcBQkvDXIYOqS7WmF+yFdCHPU/I6P/cZ3+s0pSm
	 I2smtCLBT6c0PChMQePPZG+FZdb2LDaBFGLiPTZ8wPSOP9RiTenTheEyM5nUbowD+qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989374;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2A/m4kA4XsGw1XLibu8HOSfDxYF6NJtyQgRM2aNQRw8=;
	b=Cjs9eicIlaj4eG8S/GenvaZqGxW1PmxsSVCJJvVlA7xHL7VDYXorcd9otmZ748wXYge3
	 O7vBCVSrdrIrgnkAPuGoeGLEexfWSJOhubWrBlusRdJ3oennvbuKQQraf5wJYS+PXbSJB
	 AP8Ke0vzFYjfZO7nt2f6r7vZ7L+spVoyc3J4jD39a4LjPOaVk2x/Fi41cVyDDEetJUmvf
	 f2Tffd8Re2eOtK4kaZ0vH/GC6bwjjAPcRCdjQj+Mz9ilEJtFBbqDQbd6rC2flO9ZNIQ5S
	 9MZBtbTQKKwCCKxphxRKp5fM227xYj4nvV2uOoRjU+wSxMrbM2/5QkczBJRiACb7Qbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8NsMlA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A394606A329
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8NsMlA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD94E1F00A04
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989373;
	bh=2A/m4kA4XsGw1XLibu8HOSfDxYF6NJtyQgRM2aNQRw8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=C8NsMlA48gbERioMwMGDRckbjkf2n8BT13i37t5Fc4Bt0O5pc+qsoJ3CIDTGca23+
	 YRqNAl9otofQ5s04qpZSwmHrGAIOUlYCO1arTwfnsl5NKVtAnxp6R1ODut1EG3Chux
	 vCR5XKl4r7QxwJSpUn67klBf00lNcUhysIs4Rusxs26AGoRiqLgHRHbl7/Ch0V+5Ak
	 H6GJHCsBQEID8AjdG1RdtfpRV06cMNHpmZLVPmoBS1cqoTU8waHvURqgI89VoEW/ql
	 AAQtjpGbPok8WpTShLinnB6zNPpQ5sfcMhUXrHZghFDT9vrxfCKByOwgbPS3i6m5zv
	 y3a5vInuQg5hw==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so882580a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:42:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHR4zaH6PcK9yltsV3mu2r9bdgCL9vKKBBoZvU+9UHv5MnnYPii5UbKiZnkR1BjuU2kEQCA+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr0qNZZnRxaK7Jt0z2WtASOQk/FDN/p6VmdqNQ1wSOB1kexCOL
	meRh0dh72M+mimahCFdOuTGcx+NsYdcEwYq985sAcLI0ooBl9gPYWCV+8GCwaMU4DySLERxhnS9
	7Deyt4EsH8VgnIslCZtOWQyijObzxO5g=
X-Received: by 2002:a05:6402:1e92:b0:6b5:8695:f838 with SMTP id
 4fb4d7f45d1cf-6c16d65458amr1432825a12.39.1796989372526; Fri, 11 Dec 2026
 03:42:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
In-Reply-To: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 20:42:40 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9E5gkf=SkrGrsffpz9OcPZe-xqXuMSuXD9qAKyujjrzQ@mail.gmail.com>
X-Gm-Features: Aa3M54rI5I_3xyJ4BLkjvfnurpAcrlPxv2sxQwZxEWu7DwgTpv37X0ESmajBSAg
Message-ID: <CAKYAXd9E5gkf=SkrGrsffpz9OcPZe-xqXuMSuXD9qAKyujjrzQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: rename the extent inode slab cache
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
> ntfs3 has created a slab cache named "ntfs_inode_cache" since
> it was merged in v5.15. This driver creates a cache with the same name
> for its extent inodes. Kconfig allows both drivers at the same time
> (ntfs built in or as a module, ntfs3 as a module). When both are loaded
> on a kernel with CONFIG_DEBUG_VM, the one that creates its cache second
> triggers this warning, added by commit 4c39529663b9 ("slab: Warn
> on duplicate cache names when DEBUG_VM=3Dy"):
>
>   kmem_cache of name 'ntfs_inode_cache' already exists
>   WARNING: mm/slab_common.c:111 at __kmem_cache_create_args+0xb0/0x410
>
> The cache is still created, but /proc/slabinfo and slabtop then show two
> caches with the same name, even without CONFIG_DEBUG_VM. The classic
> driver used this name too, but the warning came in v6.12, after
> the driver was removed in v6.9, so it only appears now that the driver
> is back.
>
> Rename the cache to "ntfs_extent_inode_cache", after what it holds. Only
> ntfs_alloc_extent_inode() allocates from it, and inodes for the VFS come
> from ntfs_big_inode_cache. ntfs3's name is left alone because it has
> been visible to users for years.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!

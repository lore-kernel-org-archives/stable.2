Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532541;
	b=NgU2C/5cVSxswH4huo4nxNNsX9zlkFHdVAKMYiTHYBIymPtnaTHBElnt0ne9++uVBc9v
	 C7QD7EzC6NghzkdIhLsXr75dkuGzzDv7UU+XdlZEsEEtDc/caKxg/134bfKngZhSo5hG6
	 Iurk/GQnO8lpKZWPm6plTC8FIefAM5SkGzZ7oPSQIm4YEvlIbZ8QhSX/LpO+xZspn4p3p
	 c+WsMGD4PIXUbv4+1MRR8rFwyul5m8vaF0PGhe9EVaBuqbCos8Pif/mqUENlmGPAwaVly
	 dL/SpqeQsI9I6pkIcTbedfQurELklpuJCowN359MDz3WT7OOwBIGyOiwSE0j73RNUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532541;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fvQr9QPlRrITKWbSW4PtvLVWEOfd2mrBv57gdVwPrOs=;
	b=vKO/JxwWQGBjhs7a8P561ugvCfCm3ZqhOSgAGrNOC/xEFhDb04uhIOy+kdVFWSeNkSbs
	 eIxMoAoomLN1IMXBvJqxdhKSsqZzuUJUz+PUecNKjwFcadiGvrqehErKfvq6o77FAq6OX
	 cMOqNprt4zTwD3UaVRANvVd/NnfJkdfVF+ZwKnENnhCVE+Th81kfOJleluA/Lbn/dJNfj
	 AIe9CbjBGbBSKW1cL9kcMujZgLAQ7QCcmPUbuYPivmnfsWlr8VHcd7zvJMxmAacwdz27a
	 IiceOzdwuB2Mro2ns9/4M70ySl4M5rmZIqL4Nejwmzd3U+Mdc2mx6q8t/z1oZ6U09oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7Lk5New;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4755E606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7Lk5New
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFC3A1F000DA
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532540;
	bh=fvQr9QPlRrITKWbSW4PtvLVWEOfd2mrBv57gdVwPrOs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=I7Lk5Newno+osBXILWX+O/ppWw1YmbJCUMJF+ymdEwpQh8mK8La9Jt9Jk1ZF/yDOV
	 z/BFzestMVCm+i3Szk559PKWzXbhrKkCAZa1ZBFb1YJ326/XbotpLmyWoDhvCGw2Aa
	 FB5nCq6+lp9sC+r2D7HhzGMFTo7OdKcIjsdILE2fP8O+2Xn639bO4qfJ78G5tglZ9W
	 Q+dWdUHM8uQG13q9Sc6cpJwg4wvRSmt6t+SWRHCWWCcrkCUS2vb9joapYWeQmxd8Bc
	 9Ouzjqa73QkX5SUli8nZ1sx3yI2eWubqMmjjOBQ754uwdWVM4kOLO/83HAWSXJwlrD
	 Cy40l/1+aZh6A==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6de557d8be2so1413170a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:22:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTXoFCiTRzoa4tQjaWiNXXjZlERpgqXB3+uq0ZQixGE6flSbqqJ1TagCN9fSZ8LE4/SYT0vgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJZ8vbkSlzw+nEz1MCBsTVuvTj/mN4cCkx82GA2fQXl53SFdXL
	t6KgLK8cR/n0gCOwv0MZZ1qIlly3C1Lw0UFAw8PbJosDwV+uOqf4fV6nWPO7xNxDpBTIz9uHnW9
	/wEiQM8QBGFGAA7EuVS1j3+1jnoIy9A4=
X-Received: by 2002:a05:6402:190b:b0:6d3:7e3a:36d with SMTP id
 4fb4d7f45d1cf-6d37e3a0f36mr10953978a12.27.1798532539486; Tue, 29 Dec 2026
 00:22:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229064602.2823059-1-wahidzk0091@gmail.com>
In-Reply-To: <20261229064602.2823059-1-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:22:07 +0900
X-Gmail-Original-Message-ID: <CAKYAXd965by1fQgehZc2_MMpgsyk=4oP6PkgTRmqs2EHyjsbyA@mail.gmail.com>
X-Gm-Features: Aa3M54q8ZUA_MXw6tdL1gS9khCJ4uCWibLY9ZMLFTDlWdHlYpiPdbUoJv7zq0uY
Message-ID: <CAKYAXd965by1fQgehZc2_MMpgsyk=4oP6PkgTRmqs2EHyjsbyA@mail.gmail.com>
Subject: Re: [PATCH] ntfs: free an inode's name only after it is unhashed
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 3:46=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> __ntfs_clear_inode() frees ni->name from ->evict_inode, while the inode
> is still hashed. A concurrent lookup of an attribute of the same base
> inode runs ntfs_test_inode() on it before it looks at I_FREEING, and
> compares the freed name:
>
>   BUG: KASAN: slab-use-after-free in ntfs_ucsncasecmp+0x188/0x1c0
>   Read of size 2 at addr ffff888005485c00 by task init/85
>   Call Trace:
>    ntfs_ucsncasecmp+0x188/0x1c0
>    ntfs_names_are_equal+0x68/0x140
>    ntfs_test_inode+0x410/0x530
>    find_inode+0x1b1/0x900
>    ilookup5_nowait+0x84/0xc0
>    ilookup5+0xa9/0x160
>    iget5_locked+0x33/0xa0
>    ntfs_attr_iget+0x12e/0x2e00
>    ntfs_ioctl_stream+0xeca/0x1870
>
>   Freed by task 1:
>    kfree+0x1b7/0x550
>    __ntfs_clear_inode+0x1a5/0x210
>    ntfs_evict_big_inode+0x201/0x10b0
>    evict+0x362/0xa00
>    prune_icache_sb+0x185/0x2b0
>
> An unprivileged user with write access to one file can hit this with the
> default mount options by creating and removing named streams with the
> stream ioctls while inodes are reclaimed.
>
> Free the name in ->free_inode instead, which runs after the inode is
> unhashed and an RCU grace period has passed. Set name and name_len at
> allocation, as ->free_inode also sees inodes that were never set up.
>
> On ntfs-next with KASAN a reproducer reported this 663 times in one run
> without the patch, and not at all in two runs with it (the
> ntfs_writepages() fix was also applied in those).
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!

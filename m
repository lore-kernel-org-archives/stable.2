Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531947;
	b=noLZ5ST63MC8fhLb9oK58yrBZ7WD0q4ds4rmAi2bopw1o4iVnlpCpG/Y+SmCR7dSpco7
	 anwKrV6zEG0y/r7WD7XBSzAJA2boGMdxuHTmspo09jsDlgaIDmY6QgNGoGavGvX1XavaD
	 oqZGESf24NKgxwhtofPenTOa0eSc2G/vM8H6LR0efgrZbdOFa3bElQ3KeutAQ+qmC6DYy
	 vXmOfKKajZCQ8QOPWjRRHM649duZg3Sbl7RnvjWCVyjDo+H+hYw9rGfb+eLWeTvyjFOzl
	 B/n7rz6PfPHVysgCx1r1kXe3st9gSNcBNsGJnYOPBXhJrFREbX1FiaISyoEnwsBpinA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531947;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WM/MYhR+CXtiycyAAkw7V46BKCipZ43dORqkImtQ5ng=;
	b=vP/9f2a7ZOpjwClNeEi2cpTmTUUVIgn5zix1Jypmu81bytW7oKro0LRXqZq9vFy/2BuT
	 HqKKRFVX0+7C3+Ci4Wd2Xpx375azIWYMgb1P5Hw56oBD+EMOdbIFBpqw1DHHy5pAwEA16
	 hmomBqEohVyKRHp+wjjYlXiUwO6zLonpCzCXX++faqxLij6DNDfkdICI16s/7QMkyagWq
	 DXxg4uwJgk/4rMIROHfBqLwKcMYlEkFjnJERflHXLD1JxyRabzaUQ76UkTRjyWAK2tiqM
	 C7qTxrXxxOdKHYQXFEJZvnqdW/N8DaX5h622vAQwtXZpwqN+7byXnfRiulRwzOmdZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxRnaIfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44600606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxRnaIfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220D81F000D9
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531947;
	bh=WM/MYhR+CXtiycyAAkw7V46BKCipZ43dORqkImtQ5ng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cxRnaIfg4XrLfPH5Tdsf0xY49cncwWEZpmL5YXY3VXgGLDJG5dxaPztZHMNgm9mH0
	 hK7KBf2exd0PcYqF2WP6ad2LQ8sXDVx8yynxo0tkHk0sPT39fDCSXS0cjyyv7TTsZc
	 0+PvUYgMs9uKsKy3rRxZNGn0rN3pxmn1nUsLPzK5NyB2NX1T+Zw23o1tmcSRTo/P/k
	 OQOLRFUxeiJ7iEsgqANV5vW0yfLvX6KjU3OkYbKJDfYrFcATGehSimzYIJovX5ptli
	 Na4iYSUAtrTZsj8peTwlxAEPTcVK++ysXTkEzwIVLcsS5/GwzViwBAtZGw8qwTMZs1
	 GpFK1+keW24gA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c566b9e2899so969032666b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:12:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3jU8ClrRlXb8D/ecJolzN16OC9NxQwdfmDmMh20h+44nr62q91MAQzel4rvebPEuFzpolvks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj6xCWJpp2X3k/pDeZNKJIp6eyNv2DZ92AM4WOHiAvfsJj/VkE
	GrUFmlEoE4c6RpDSe1Ucv1fAMi0KUj6OzJI55uBBbyHyjJAixaNzFoRQsNiRpBpLNvR+eQtijde
	N+gevhw1HipFtN5osclQ+ae60GgbkNw0=
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id
 a640c23a62f3a-c59ea804db0mr1334794966b.8.1798531945835; Tue, 29 Dec 2026
 00:12:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:12:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-CDfiatZv0OqiPL9y9RSNmbikNdcpr0uA25YPTt5DVBg@mail.gmail.com>
X-Gm-Features: Aa3M54rhLtiXNMNE663eb9GZp0_FApYsAFCqQJswtnph0bStfnQExd7meRc1zs8
Message-ID: <CAKYAXd-CDfiatZv0OqiPL9y9RSNmbikNdcpr0uA25YPTt5DVBg@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in fsync
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:53=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
>
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
>
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
>
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=3Dwindows and errors=3Dremount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
>
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
>
> Use ntfs_index_iget() for index allocation attributes.
>
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during strea=
m fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!

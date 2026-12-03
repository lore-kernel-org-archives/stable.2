Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309304;
	b=oplhCdVUPsiwjV7F4DtPF7yE5JAstnTwke45C4jaTKF8JdBpBde33DY6svyjMuLgeWxb
	 dePW93Pb4fz7lghmch08ffPSLHapzNSP/keqt3zOOsH9UykhJYtFmmVl0L6xB1T0mQwbx
	 dhNpQYGEbjkLm07ZzFdyFMguHUfdFjHfv/29li6LvLzhgb4AFxvZqj3tKLyvbf5DkfyB6
	 8LIsuiqNwKncTkCo+ub5PJWjYIYplDSEO9w01Cm1z0mV3ZyY1HbQ5BSuw4/cPoEAtXe4x
	 dT8Xvp790t5sVsFavUEmbZuMIlgTGkntOqUC97OzNVy5FddTzYqSptk3BRHxUNWh3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309304;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QUT7nCfoLiFXDILbE4WvZQJqDxtsoJXEyvTXJSv3Qrg=;
	b=GIjvXctLBLFyROMZX1Gy/O1joKvb5mCsL9FPm2iJeTtymM9LxsyAtCEa11YSRW74OxOn
	 7A1kOl3Cw73BpSMbz3C2S+2v/IOyuhB8EuWfhMrxWVIh+iAxoS0HS9QEUkXoudb4hXLnk
	 E/iSeDLQIwOvVk53qwQ0nHGXMEU5d5bj17b6O5dQAjp0NOB0MKc29yFLWnsDCjr/nb3NP
	 PjV38L3EmNwQOcITjSXyWJi+h7oxwS2MsOF275yRrAT+JGFmYHDiYaPlHTrkHZSNwgSW8
	 FWgbvHK9dhJLF/4jD6QkqH+3tTD8Xs0ZAY/uDUvVgMAdaj6Hq5WYi5t6U93IzFIGRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2yB5STP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD1E606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2yB5STP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8894E1F00899
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309303;
	bh=QUT7nCfoLiFXDILbE4WvZQJqDxtsoJXEyvTXJSv3Qrg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f2yB5STPbeO6jiTYYg2gTr/v6AOJQ2AtcGtoPFxgDg4/XPAgq//UDtbftCiv990fR
	 hdLvg2vJkR85t0/bkVdB6T8RiynJHWNYvm5Qo6304Z9VlYLTNqDhkyh0UKinKuCDNa
	 3z/J+qEYMJzAhq3dLddDuud9lRe1jEtv0266VzPvY4d+p2zQSnNYMXosFTAQUOyf7z
	 gsCcq/MJyzyAWV8tH8/QQ3VRK7K1keQh4iz38193J5O+u3yRakPguENK7oCs8u3ZN8
	 XFQxIefhh5YXGrsEF1LBIxP2KILiFsSji/YIDTXRd37ijAtlt5vvq4QcqeiqJ41eSF
	 0jLPdhOJvWELQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c523a954b36so271423566b.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:48:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhU9b9nShu4tNXqXPsP+T6qQU3KYNYtnEF7lTe8kOOxlN9R8Lw+8BAojISZCsY72HH+HXiArM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1sW0FMtMz5eboJFTbRJPT9SPQfRsDu5sttVS6uFMbq9MQIGmZ
	Vgyh1cIJrFpbuJ9ngWYUq5cDejld7DXVcKNoaWZ6KkMfvs/j5Z+BGV3Krm0D9NKpjDJwCWN9Jhr
	lBHe1tRt4NN59f25GESDIhsc8K+Jinq8=
X-Received: by 2002:a17:907:9627:b0:c52:1ac1:9cbb with SMTP id
 a640c23a62f3a-c521ac1b6ffmr1044327466b.0.1796309302194; Thu, 03 Dec 2026
 06:48:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 23:48:08 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8o+9qTZNs8fBqTY9-3NurWe17n44zaZALdGuTsD9_cQg@mail.gmail.com>
X-Gm-Features: Aa3M54oWa97hVJNKSKXmBwwEb_O0sE5LW1mWtelnQ708SLfI2o6I3Co_h70hFT0
Message-ID: <CAKYAXd8o+9qTZNs8fBqTY9-3NurWe17n44zaZALdGuTsD9_cQg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: map a read past the end of the runlist as a hole
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ernest.borowski.git@proton.me, 
	ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, zhanxusheng@xiaomi.com, 
	syzbot@syzkaller.appspotmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:24=E2=80=AFPM Zhan Xusheng <zhanxusheng1024@gmail.=
com> wrote:
>
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
>
> ntfs_read_iomap_begin_non_resident() maps at most the rest of the run
> holding the offset.  At or past the allocated size,
> ntfs_attr_vcn_to_rl() returns the end of the runlist, whose length is 0,
> so the rest of the run comes out negative and is returned as the length
> of the mapping:
>
>   WARNING: fs/iomap/iter.c:39 at iomap_iter
>    iomap_readahead
>    ntfs_readahead
>    read_pages
>    page_cache_ra_unbounded
>    do_page_cache_ra
>    page_cache_ra_order
>    filemap_fault
>
> Readahead gets there when the file shrinks after the readahead window
> was sized from i_size.  "ntfs: trim the sizes after a short write"
> makes that easy to hit: a write that runs out of space is rolled back
> to what it wrote while a MAP_POPULATE mmap() of the file faults it in.
>
> Map the range past the end of the runlist as a hole.
>
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Tested-by: syzbot@syzkaller.appspotmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Applied it to #ntfs-next.
Thanks!

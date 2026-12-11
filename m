Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953520;
	b=WExxst0ECSplToZH6m1A4EvhXmikbzJ0IViqlnug6r//W+fHged9pbGRGIRs/FkEun2B
	 sVGBsqdmvcSO/MeVDQsR5bdutsLnnabrKuuXS9GXtjdPiAoSDamZ9NUXwg+Mu8zTdRug1
	 tES4VOJI2mnFQ6ndT2nQCDFzpLmcpFpJ/dmFM9olXBcjM8yMh9umUw7tb0HvFZi3ajtpv
	 x2HUBwr4FbN77Bet0J7YVyJ4D3TT9lGdHUK/6C4S6ThjX1nPmQPuQgMQ4OHav1gtxuBKD
	 7yyGEREl3EnPp5OEOpF0BCdSBx02KtbdNBtLY0qj2fM6WePbCIaI5osv1M50MY7vGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953520;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ICuFWq0hvjDiurYHTWEBfK8ZDAK7cQgLLQLEhGGtkrg=;
	b=y6cFEe9Uan5je1xOQcYTlRpe1Fsw1Gu6Z7vDegdQe4Il3QVf92C8J66fajzBK/D0bZk4
	 B1VNhtuFMT8YFl4GaDieH7LxqCtByC+8LEEttgOt6r4I8I/sxZqLmvHX59Vu9GRZtX4+7
	 6N6S1Xq5g4Jt6GYZ2wUAdmFlDZrr/AVcAoud1WzyfZny9q/pWRPdLMZXDL6DuKwlhLGBz
	 rndzzvafa3yZfpHIGbYhlXwbrh88efWzk59kSiv6gUAjVWk4NDDx+dOBWlr6ftN1fpwJJ
	 890CSAI/cmBvGRwg8E6I55Fr0kZHt6WsIgEf4Yi8fz5Uou2nipTmFKHMBhQTrxuR+Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5ibNWHG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC770606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5ibNWHG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BB231F00A06
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953520;
	bh=ICuFWq0hvjDiurYHTWEBfK8ZDAK7cQgLLQLEhGGtkrg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=S5ibNWHGpgnNa4McsoVj5ZETPHLbqlkG6D9uCNDi/pKuUNyWEDH3zHi5A/Kg4nCAt
	 dktlvtKE6k3uz6CXEudUHBPjuMtijXAZ6X6CGm3GZtKLNzh5XZc1ai6FWgbBlkkA0h
	 /eZ1IKcTRudUvzo60DjEdw2XfGAiPXG6zWfUUgzFh3pZ5U5zmAAyODIBpN17bJw5Bg
	 hlfPBuf3Y60X7BFjIZERCS12bfd/nRjTD/JdxqqS5ISCV/5kl88L81xw5I7x53Il/F
	 4Q1Xnpy3cQfyghAHrCP5WrJHNUp+xQxgMWlSerPVxEtnveaM/PZhbsIZ51EO05Kt+P
	 ZpxJSsIn2lsSw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5545be03b2so74859766b.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:45:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4hZCOplaqe9/7aiHFMHKlLyhPPJ/WpWgDRALaGCjHe2ZFRNtVR/pcfA9j47JvvJcgICCNtSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZcjKmAbFvJbdwTyTpchTBYm2f8U4wNmi0jsUfzjFKNQz0Gxhx
	V1JKCS+k5wjNa0DWap14OBGxlNHSAqAtZRIrEgRr6K8lbXkGwUjQHi+M6Upg8dPYz2leRhtJo4V
	VqpmX0ZVAFGG5RoNqIm/UnaiGp+Je5ng=
X-Received: by 2002:a17:907:2d0d:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c55d118648emr59656266b.28.1796953519230; Thu, 10 Dec 2026
 17:45:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me> <179695136536.1302860.3681054584904657198.b4-reply@b4>
In-Reply-To: <179695136536.1302860.3681054584904657198.b4-reply@b4>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 10:45:05 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8wtKny+tWse3n31=YX5UBzHF+ivwsDMyC2o+vnWhmaAw@mail.gmail.com>
X-Gm-Features: Aa3M54o9NZu_-_mSK3HTQqEkZ5QSBVi6Kt6eWTAuDucfQcp98OC8N2RaF3OuKLY
Message-ID: <CAKYAXd8wtKny+tWse3n31=YX5UBzHF+ivwsDMyC2o+vnWhmaAw@mail.gmail.com>
Subject: Re: [PATCH 4/5] ntfs: do not consume delalloc reservations for
 compressed writes
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:09=E2=80=AFAM Ernest Borowski
<ernest.borowski.git@proton.me> wrote:
>
> Hi Baolin,
>
> This patch makes the same change as patch 7 of your large folio series
> [1], which you posted a week before this series. I missed it when
> I checked the list before sending, sorry about that. The reproducer [2]
> gives the same result with your patch alone on ntfs-next as with this
> one. In both cases the compressed write no longer takes clusters
> reserved for a buffered write.
>
> Since it fixes a bug in released kernels and your v2 is waiting
> on my delalloc series, I would like to put your patch 7 first
> in v2 of this series, with you as the author, and drop my patch 4. Your
> patch applies to ntfs-next as it is, and my current patch 1 (patch 2
> in v2) then only moves the fixed call into ntfs_cb_cluster_alloc().
> I would leave your code and commit message unchanged and only add Cc:
> stable@vger.kernel.org and my Signed-off-by. You could then drop it from
> your v2. Is that OK with you, unless Namjae prefers to pick your patch
> directly?
That=E2=80=99s fine with me.
Thanks!

>
> [1] https://lore.kernel.org/all/20261203040352.1161120-8-liubaolin12138@1=
63.com/
> [2] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/ntfs_com=
pressed_write_errors.sh
>
> Thanks,
> Ernest
>
>

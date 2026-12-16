Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423585;
	b=fqxdwBp3aSi6qVbVw8Tn3Ztx656zAceJRTmFUGDlKHZ/YlR4OK535HFZZ3/ayDG+kFEt
	 +5UeJ0kAQyOqkygV8Ufw+RvdpkipdNPcfpWNvETo49p9H8127jt7zbGdx4AQL+i8dwmcn
	 +0CIClaK+h+ybpBL50TE8SJiAYwdNZTt/+P8Abn9nMYvwD8HzFkr812VH613j2DGOByHq
	 wjReDABNJ0P2XWB3pJs+0AhOKA5wr2kTgaE8gLCZ4d9NzksJR/qpVJmlkCVn2C11Fk+Nn
	 BqMn9nXWgncG9HpDqsJDDrtAeoMQrjc3AAJEh8U8hJjrh/D9qXzHonG/0lZ5CZCzzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423585;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g6HlPc0Jy14cSRWO9UIlJcJgw/vYIKLqXB6i2/p0J+k=;
	b=To++nSMyN+GBFjUGMO4SzsQJwWdxpHxpCQRmNONCMNiRvZnHgHfdwf0al9TqVIVkTaOj
	 atIryL091goUBfyTq4Y66eL2etUoYlldBTws0VpdeTohiqe+NzFdy/XbSGnyGg5U1p1/5
	 pg5M+m5fhswP42k3L75a4oG7Lzv+SvAhjeEocr8fuNlBt6pXLy3vczeHmgjMgtUiE0nzz
	 WL3e0Mc00xIb7CW3A0Bc9KR2j+RUWrFavYMEyvkNnXsbapXkX9RgVQHhrEt4EBT50u2yf
	 j0jxV+iRpK4yszjihlU3gaKEC5yhYIukzQNtpdxRqYar/VOffdlaGWG8PbHU0JIUXIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiMwf3WE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B77606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiMwf3WE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E7F1F01565
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423585;
	bh=g6HlPc0Jy14cSRWO9UIlJcJgw/vYIKLqXB6i2/p0J+k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MiMwf3WEeDhIbUe92WpdEXefs4RjxJft4Mo5TkHgr7YMMV710QTE3D0eQkJY5TIal
	 6gN7m3tbu50gautoc3oFnJ7FnootaWn3/f1ddAsak16CLtOsTGqVXo1utZjhIpMzkf
	 +hnob7XLgxDyP/jhJuPztiyJk34hADzmj2QUt0dzlM5G6RpF7MF7EHvdyijZyg7EVR
	 93mWOJoAIgCUQLVeluKVrpjeDJTyhxgJTzcsWriw2GGXc2ouAoAWAo4NTHt02m+Cqk
	 btDwiTY+CpHV1bJ3I1JuYZmrEfwg01teugZb4iD1ePP4tpMXokpKGKFm3yppwEN2hE
	 KEPTXXkSBHzaw==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c553eed3da8so261417166b.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 04:19:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFhdKkhx11Kqi4bTpIGYSRZ3gCabSTpI1Wymk4dWjxW1GCN9swfEuPi5Mnhd6V5IqJRlAadUSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDeHeljEyelOA8InJXyPFMcDaPIypVZ1oJEvqD0yYZxIs4Wcjk
	telfZKSgrRNbbaKQzbieF8HN0OX7kSvQsLtcKGxPPAIn1sN4qwUrCl6GS0cKBM69bI4JgWcqVyP
	ch5GbbYX0rUKH53CgDJ4TdYBYU8iZRbY=
X-Received: by 2002:a17:907:728c:b0:c31:fb29:a137 with SMTP id
 a640c23a62f3a-c5675041fd0mr164337966b.21.1797423583986; Wed, 16 Dec 2026
 04:19:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216011243.1293773-1-hyc.lee@gmail.com>
In-Reply-To: <20261216011243.1293773-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 21:19:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9bUz+nguZwyVCj1+fL2Wz=38doZmxCPgKbgTEUznE=Wg@mail.gmail.com>
X-Gm-Features: Aa3M54q00vbc7iIVR3LLjcffUyYcvCxddrwCUwExUjXxe97sueDEqmN4YcvVCXE
Message-ID: <CAKYAXd9bUz+nguZwyVCj1+fL2Wz=38doZmxCPgKbgTEUznE=Wg@mail.gmail.com>
Subject: Re: [PATCH] ntfs: preserve write bits when the read-only attribute is unchanged
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:12=E2=80=AFAM Hyunchul Lee <hyc.lee@gmail.com> w=
rote:
>
> Changing an unrelated DOS or NTFS file attribute such as the archive
> bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
> updates all three write bits whenever any file attribute changes.
>
> Compare FILE_ATTR_READONLY in the old and new flags before replacing
> ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.
>
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it to #ntfs-next.
Thanks!

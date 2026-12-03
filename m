Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334878;
	b=uhyJNJbPcNvA8fd//oQQ2gAsh1tCNMxoCQaof98V3avbDYHuqx6cII3n+lKA2dh1I5ka
	 Ik6ShtKoTIcs0BorWAwEhOPTxZ6iri2QWECEbRjOi2VZR4nzJ84veP473EhxySgH8Y9z6
	 z4UXa0HPdECwOICL65clAH/R8+4JFboCktaAdU1EslRcD0qNCmqbMQ41yZjJrSxesHApi
	 WnOu2ocN6vhwO4yWLGYGd/+q4s1BS7cjXDFyeGzZAl+o0KplwWqtNPXLk1laW2NfndRVT
	 iGQ+ROJ3EwGZeJMthEG4bOmihQUZoTAropWXLABncjGQUdPkGFTKitgzdzzW+LMGN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	b=aJFXu85sDbVzCm+OGyGqjeoiWOh8ZfpM+esPjkfLXk5p21RvA+hJuB7rTZajOtfW18q8
	 pxSXG+JMeSLAiQdqOkYT+JZxH6qWOFv6UHLnVeGZpS9VYprntbRNJM5hSLXiQlxlLcgrB
	 2VTu/mLQxKZYLGaltX5cccJy/lzPovxas02DKdVpuuIk8LMFFdq+btwO+WcGXgcCGmOtk
	 iuWhf/TB0s7OZTwfqRX0TPFyDhAms5/FhUBSH7HDbfba2Tby3ke+Sa2FiIFV8yKYspvit
	 64jUBjNALp26XW7xc7D545Qv55fn7Q2fAXT4qxz67+79XazZAom7IgHNPyL6ldHD3SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A20606A332
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEgXURd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A70A1F0092B
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 21:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334878;
	bh=7RKfEgmVCAhcJm0h/lx/MzLr3wvucMsYBvXf2lIP2rA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dEgXURd7lhgsHpa8JGkGrFg4g5uVMREULDtqPuF9bd/zZJkJk406oO4ZozewOlnLi
	 BLCpDuLFia5f8OMZgn34lykyAxC/V3d8JJtNwk90hXqpo6213zJtIl2pKjFYGVlIF/
	 Dsd3Q7/wZw/yZACDzXeWVjEUXN+jrgVbsWAephbQMU8sdDW4hVc/9v7OoiYBnxVe13
	 rJZJ+BG9/0BdCLItIVRgc37Zyx/Z4lddsFeQ3UzMZsCo797XqWcgpx3YCdkWhcOHQI
	 2fCv9V7iQSu+YTeYG+TEIHqCs/Uy1si8spYDsiO0fkobAHeuoXbohEpjX6oJeOC7hX
	 unoGJ+Z9lAEbg==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so62943566b.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 13:54:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHA5X9UgfUwmLZhXo+9H9rfxjAnwe8ELEsY/40lepjr9y6FAIcplUF2mEcW8aM7vqsvBYWmfec=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vZMMt+kB/oOiNxInzF/5WsOxWD+uCMyl7zckO/HExip/PruCi
	uiNh6iLZ7Df5nV9o5KUDs2V13CPxadqq2PmoigaX2v+a5P26TW9dmeVeY2ho/IUexF+aCobOMKN
	HbC7zlFfUEgO5GomZROd0si9zT0v7vR0=
X-Received: by 2002:a17:906:115a:b0:c1f:983f:d8a with SMTP id
 a640c23a62f3a-c513a89ec1emr2754941466b.24.1796334877048; Thu, 03 Dec 2026
 13:54:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127031053.3695758-1-zhanxusheng1024@gmail.com> <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
In-Reply-To: <6b11712d.3ba11d86.1c9c77.004c.GAE@google.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 06:54:24 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
X-Gm-Features: Aa3M54pWaABbIcru-CJsSIltA7dIu6-EanUuWTzQNj2Iftft0EyLPEuU_bO23-Y
Message-ID: <CAKYAXd_L_Zgg+5KpSm+zkHjaqu7sydMUNDUr-bej=+KgB5obsw@mail.gmail.com>
Subject: Re: [syzbot ci] Re: ntfs: trim the sizes after a short write
To: syzbot ci <syzbot+ci21b2d842c5457359@syzkaller.appspotmail.com>
Cc: ernest.borowski.git@proton.me, hyc.lee@gmail.com, 
	linux-kernel@vger.kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, zhanxusheng1024@gmail.com, zhanxusheng@xiaomi.com, 
	syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

#syz test: https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git
ntfs-next

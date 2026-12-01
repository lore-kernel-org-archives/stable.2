Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135704;
	b=uuO772PRmroziykWuLRqfkRYNDAAIg954GJzpcq9YzGZTlwNKTmO82+WasHQfcRPzU9k
	 c/YPdPHocDyJKnFMCWGnobqEYGzJWUtZc9DsuXV6ZlqkpimOzjSYPAczfcxXiT4SOT9i2
	 F0Xmcqckvra7Rgxmbkw9TeXNBv1grYR6lmZmklySuj3u9chE3LCnCef4VrQA4Bgo0wUBi
	 pSgb2d0nUZPTC/T3LjBS9rooxPTYWEdiy4i1uEaJh+55HnHpjeNla1J2dwDcJKdD+VBtu
	 ItqLUBDseVxZ91wFRaZYwuWft+IXW2zjeat7JpYf71uiojSeNVFAvn+of7iZgjhF5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135704;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9fy1LKTLSSDpKkpTnChAeAhgPVD0aNxv4QZSiIxBmkc=;
	b=JgAqKmnbOanBB+uxgt0MAfnZDG2qgK/bgQod9BJnZk2gm27dtWd09awih81YpSa53ARJ
	 EzJdvAaoXzEpmhmLPqfVJQ7q2dK4HuJrXNJSpwBGbNliEfEY4dF1wwpp/Ty9gw/p6o4qc
	 CLLrTevBMAJ2U97pPpVhEJyN1r0JYeMCW4zIPP7juEu5pZf8WygkDffi1oATon7BftejD
	 jTMZOZ08ql97MESRwa437Kguc7E7w/FTa5t5SVTommY4l9LTNCncbhA7nooMLJs+Vj/RS
	 3Xno6s6Y+V2K5DyHAUCbxr1vC2jrSqU9kVDzpaLA4wnwtA+2OICgA42RcuPkvaGP5Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYDzVTov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE01606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 14:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYDzVTov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83DA91F00893
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 14:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135704;
	bh=9fy1LKTLSSDpKkpTnChAeAhgPVD0aNxv4QZSiIxBmkc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hYDzVTov9fJWVKc1Cz9Nxzk0+ABItk7vOjmmuBw7jj5alCJOlqE6AIVTnMwmhIMOQ
	 UDhY+diPHvdnKEj0vlEg8SaSiG0c6fefyZFYJktBtflKNsoW3mtSukx8+5aZeyQYFc
	 qHUNQltSutc/F/L5rYz7Bcrpbr3M/GHDjr/+eJYB+L9YjgQM20CxxPrhlQfMPEgejd
	 qdZPnWlmrSSQZsCwIk/kcDfCG7WbEIgro+DgpwfvVLBWM7RBXI9i+c+sbLO6hdDEGm
	 bNmB6rRobK6s7Z/Irsl0hRs0Xs6bpu4QzItOa9upeflYb0Ta0DZiBz+rsQ215DVm8U
	 dfTv5+2VKp70g==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50e26763a4so1046793266b.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 06:35:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMd4mJ3p8nD3YaE6/XEB4JQWhnIg7rvy6f0XP9zVY+7xbrsBnjHJkA6SLTjCFy7rsm35JVex4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qapc/wQDC4KqiIVfRmMHq/Q/W9PTw5zj3fXOy9ZAX0kamP+QR
	NUDke8Ntzkw9Oto7zlF0sg+8CQW/ONqeqSAR+GxZqcmLqxRusHoDfbjhUOq5HoBYmCr6MaHWggm
	ZgZQgzPLLCfP7/gS07TmM402TQZdVdHA=
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2380726166b.9.1796135703242; Tue, 01 Dec 2026
 06:35:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201041029.2181504-1-icb@fastmail.org>
In-Reply-To: <20261201041029.2181504-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 23:34:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
X-Gm-Features: Aa3M54reRB9lh78BTjLIJXWyqoGqkyVzuK7bZsDW36VO5ilYkKyw07dFgQeJGPQ
Message-ID: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	gael.blivet@gmail.com, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:10=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrote=
:
>
> A delete-on-close open of a named stream sets a flag on the inode
> instead of on the handle. The next stream handle of the file to close
> takes the flag and deletes its own stream. So when another stream
> handle of the file closes first, that other stream is deleted, and the
> stream that was opened with delete-on-close is kept.
>
> The stream is removed with the credentials of the closing handle. A
> user who cannot write the file can open one stream with delete-on-close
> and make another user's handle delete a different stream on close.
>
> Record delete-on-close on the stream handle, as
> FileDispositionInformation on a stream handle already does. Deleting a
> stream never removes the file, so delete-on-close of a stream no longer
> makes a new delete-on-close open close the disconnected durable handles
> of the file.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
With this patch, closing a handle opened with FILE_DELETE_ON_CLOSE
removes the stream xattr even if another handle to the same stream is
still open. The stream should be deleted only when the last handle to
that stream is closed.
Thanks.

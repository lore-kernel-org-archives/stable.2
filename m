Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817637;
	b=oq8jlkESdvUsW76zpRd1OJ3FL4IKhbjF4ipz8FmsqdQep0OMP8RPxm0mSHa5wUSYttmn
	 PmKFB0mfuHbJFi1cW5PYeMkFf9ldj+rsjX8LYnZlRMUO7AQMrh5Cjes8jaSfMTl/Jtuzy
	 riY0MyGJhR7ZN6JdMXr8lNlXowXqlgtvyh7h5kpevtd5jX3BPOHev9QcNTB74UK7S8a76
	 skvtAyrS1qCYTcnqd7rskzFfEoBd22Q8PUOc48lNUwRIW3cQZoLS3TB0qg525rLmGbmfx
	 XBkRzbS0ldsb6Q8O8yz1MbhINNroI4TLX9L7LygH27w2qAMfW3ANyM1npQOYvPRdWlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTjw+VajbGOMBcUCpknC2DPfNF86bhwygxQ+eryLvSE=;
	b=jBcXhf4cg0e//m+xhPVm9/skA9EUvD0d40ljEFP7F0eBWCaC8GhIqsoUEluD2oKF8/+s
	 a/Yiad1Lee9OtBsiiEyvyGSXrhfo0gZAryxW0cww4LeuJBcVaMFUiMHKmY9/NzX8dJGOP
	 oU9KfVS0oqaWhtwXKfUYbK+vFPZCKMBqzCEfh77RW4BGqxoUQRYPzPMAp77EVXz3YhIvK
	 b4FHOku/HZCCv5xrsKA6LfcFc4+jOeCxDhTKtGoRCTXZZ9zjFuNiYkePDn+6ASzgzSbCY
	 Of6X+xwCrvKYU44KvVaS3eSFvpw/uKD2fQzMOPsr96swqjEOIf7MnjztUyFn80B6xYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfh1OMES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76450606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfh1OMES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C8B1F000DE
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817637;
	bh=UTjw+VajbGOMBcUCpknC2DPfNF86bhwygxQ+eryLvSE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vfh1OMES0KyIf+TpuW1rYOViHPO+0FkhyDSsz0mGWK+rlEZuTRbBp/zOV8YvepmOj
	 2G7iGzImDtUYj8hT/V6GiaoDnz8hjPcfgu8I/ByRVfh8JH4E0rFmZmBZD/ZhRTPm0y
	 ZRsKmYn9zgyUAmMK9juJGZZ3IfM63RO5n5kJefRnZu/bmyK9DzCqzxa2thA9TYnLJn
	 3WNxN0FuB5ldt81+beYtHIRU0RMyCV2VIJPIVlT6fptPxhIMZdAIFsAnMgrYqT2V13
	 eWOsJtMOuL5uXe8YTmLWsE+C/bAMsnn/SZZOBLbtefGN0xDHNETW4TEzb7zGk+A0Sv
	 IARGa8XeAJNeA==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso5432132a12.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:47:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEq0iXQkR3SXItt7J1rg1D2CRst+9F5lnDsgeNMb4f0Q70at8Th3mIfJzyZ9t0VxObt2zptXLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnXQdic59KEeKcZyuyKtVy3vxlZ8+qViKS5u24GCCaNFCLn5Ev
	WIOgu1+pH1IHis0b5CYX8lW9RtZ5HpelVar2XFsy/lq+axQJf3dSWQeNd9y91kIB2Kzpazuhojn
	HiGH9F6duEXvwVSltWRvAoJw4DZr/Qn8=
X-Received: by 2002:a05:6402:1d48:b0:6d1:4fda:be9e with SMTP id
 4fb4d7f45d1cf-6d14fdac095mr202848a12.37.1797817635761; Sun, 20 Dec 2026
 17:47:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220092856.917494-1-andrey.misyrov@gmail.com>
In-Reply-To: <20261220092856.917494-1-andrey.misyrov@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 21 Dec 2026 10:47:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-_y-=ut0Mt56Gvfd6GjSqZJ76wU+NGQ-rnmntTW2JXYQ@mail.gmail.com>
X-Gm-Features: Aa3M54r0MPrmtFi5EnNgd2TmWtE_ON2txL3T7y61pvhMBwo9RAyZmDj3CNmlvHg
Message-ID: <CAKYAXd-_y-=ut0Mt56Gvfd6GjSqZJ76wU+NGQ-rnmntTW2JXYQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not overwrite a delivered ipc response
To: Andrey Misiurov <andrey.misyrov@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Steve French <smfrench@gmail.com>, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:29=E2=80=AFPM Andrey Misiurov
<andrey.misyrov@gmail.com> wrote:
>
> handle_response() sets entry->response to NULL before it checks the
> response type, and it allocates the new buffer without freeing the old
> one.
>
> The messages of one netlink sendmsg() are handled back to back. If the
> waiter in ipc_msg_send_request() has not taken ipc_msg_table_lock yet,
> a second message with the same handle still finds the entry:
>
> - a reply of the expected type replaces the first reply, which leaks;
> - a reply of another type sets the response to NULL and is ignored.
>   The first reply leaks, and the request fails: the waiter gets NULL,
>   and may sleep until IPC_WAIT_TIMEOUT first.
>
> ksmbd.mountd sends one reply per request, so this needs a buggy or
> misbehaving daemon with CAP_NET_ADMIN. kmemleak reports the lost reply
> when a duplicate login reply arrives in this window:
>
>   unreferenced object 0xffff888042ed1e00 (size 192):
>     comm "python3", pid 20399, jiffies 4299988025
>     backtrace (crc 5dc9dc02):
>       kmemleak_alloc+0x61/0xd0
>       __kmalloc_node_noprof+0x4e5/0x750
>       __kvmalloc_node_noprof+0x15a/0x210
>       handle_generic_event+0x32c/0x640 [ksmbd]
>       genl_family_rcv_msg_doit+0x216/0x340
>       genl_rcv_msg+0x4bc/0x850
>       netlink_rcv_skb+0x150/0x420
>       genl_rcv+0x38/0x60
>       netlink_unicast+0x5b2/0xa80
>       netlink_sendmsg+0x8b2/0xea0
>       __sock_sendmsg+0x1ab/0x200
>       __sys_sendto+0x1eb/0x300
>
> Check the type first, and ignore a reply for an entry that already has
> one.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!

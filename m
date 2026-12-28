Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460174;
	b=gpxJeUd+mVqr6SL3s+dGxCxdKLLguBhlmOwVnLSqRjc7v6hzxbnn2p03DizmafW9g4Kl
	 M/bFdt1e65Ljzcu+W/8iNcuD33KC5d5n0iSnrjVo7Au8iSYXWolnfirpH/hDX8c5NGbc2
	 AEe4zAZh3RZV464bTpdKg+BEn6J7YZC0eficHA7S4i4bPclFQE62X7uQb5CRMQUqo/y4q
	 6TA8W4oXwI3Gk0u6S58p9zI8FvmUaju7mCe1RbMqDRWjZ6VVW20y7BrE9dECEpmJHtZ1x
	 jAPrF2ValWtRhQTRMLQfW54GnAuLnrku++WiD8PvT8aAPeYY9jciOFGMPlUn9UT5Phg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460174;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fOfOAyViBMtxdk0IMm1geqwYVk29xzVg/61v/nQz6EY=;
	b=WhdwLGHseMOypFHmmWFmJGW4sA/F3DWrRONHMsm95JYE/XiSSouuxOT6RweK6T3AIpLm
	 dJTOko4icHyb2QV5ZeOPhbjKWs9fergUTp5gHk165+Pa5PH0ZtDPW43lVcRpqQfW2zfqa
	 R7XgykMLcPuClVsd8QUIwiYQuNz0PhCk0SNSn81KqAFFtIxfgHUfNMbmrMA2kCLjEcLuQ
	 RDAdPBvRQGgFZaBEBg5FLK+VNbEHuvugc8JhKRJH6oCSKbLvEyWvdYaQpqzev89fEDYU3
	 MVKp6YTx9GJN8wBeF3pqJKNuHX8ZKDBRkn4SAosjaPKOj6jxLHml1e9u3QTVbN1jbhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSZA4dyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A19606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSZA4dyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1432B1F000DE
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460174;
	bh=fOfOAyViBMtxdk0IMm1geqwYVk29xzVg/61v/nQz6EY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cSZA4dynajvQedZCWu3n1MKruiYMLV5jmvYvIEgWPrFwatzNYV4GDXgT75CpGIKBZ
	 Bra4cpmsdDuUimuuNUOQLiN9ztEw8LoG2Nam16k0KvOWIC+yZUDq1e+iEGeME+pSYD
	 dyEBrJgHww5JEhQuVpLPWW89xYqFryqmBt5StqtEI27N0leBfjef88fRd7yg54E5Am
	 rzL2sOdrh+J8UbXVf8wUpu5MeIyGT7Wa/FesDAs55xkhDr2SGfBmaSCXGlL46VNnJq
	 Pjeg3C6qCVosxgcKaO4OCrhdy2ThzBsbJ8gPY/6S0+GvKN+DYVKVWxZZBupF9UzRzo
	 jHVRqAgbUdfug==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559e9bf774so670443666b.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:16:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHqhT3DmpeM6FEbbdgRGWrej1rF0WaLWJSvzvHWeVXi/kqT5E96qtOewAIXYAUWFw49YXlbftU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFQZVhypfzO3eGt9obpnxivM9m1KQzzEOvnR5laN1oItcmno3Q
	u7+Vh0CapYce2FSE+yyPvptFSCBjsag9PqNe8aPBDtFH/t8VzTx7xyyrx8Z20jWWwBL/kSgzlXx
	W8heGGJFbx1iNm+YV96U2Xu9dibLXgMg=
X-Received: by 2002:a17:907:3d15:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c59ea5e372fmr1115950566b.3.1798460172751; Mon, 28 Dec 2026
 04:16:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228061625.227764-1-ng.contact.secure@gmail.com> <20261228063004.236756-1-ng.contact.secure@gmail.com>
In-Reply-To: <20261228063004.236756-1-ng.contact.secure@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 21:16:00 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9ZWYTD4sKrnpoaXOaPX93cCtOsDw60mMNOFp40EHqCCw@mail.gmail.com>
X-Gm-Features: Aa3M54pW0Ha024J1KpTwER5w-sN_yaSxXg3OEa7aVWLbYKClZkK2NhvLCsfH3do
Message-ID: <CAKYAXd9ZWYTD4sKrnpoaXOaPX93cCtOsDw60mMNOFp40EHqCCw@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: always initialize struct msghdr completely
To: Nicholas Gould <ng.contact.secure@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 3:30=E2=80=AFPM Nicholas Gould
<ng.contact.secure@gmail.com> wrote:
>
> ksmbd_tcp_readv() initializes only msg_control and msg_controllen of its
> on-stack struct msghdr and hands it to kernel_recvmsg(). tcp_recvmsg()
> then reads msg->msg_get_inq, which was never initialized, so KMSAN report=
s
> an uninit-value in tcp_recvmsg. The ksmbd receive loop runs for every
> incoming SMB request, so the report fires on essentially every connection=
:
>
>   BUG: KMSAN: uninit-value in tcp_recvmsg net/ipv4/tcp.c:2968
>    tcp_recvmsg net/ipv4/tcp.c:2968
>    inet6_recvmsg net/ipv6/af_inet6.c:652
>    sock_recvmsg_nosec net/socket.c:1152 [inline]
>    sock_recvmsg net/socket.c:1174
>    kernel_recvmsg net/socket.c:1199
>    ksmbd_tcp_readv fs/smb/server/transport_tcp.c:424 [inline]
>    ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
>    ksmbd_conn_handler_loop fs/smb/server/connection.c
>    kthread kernel/kthread.c:436
>
>   Local variable ksmbd_msg created at:
>    ksmbd_tcp_readv fs/smb/server/transport_tcp.c:404 [inline]
>    ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
>
> struct msghdr has gained several fields that in-kernel callers must zero;
> initialize the whole structure, as commit 78fbb92af27d ("nbd: always
> initialize struct msghdr completely") did for the nbd driver.
>
> Fixes: f94fd25cb0aa ("tcp: pass back data left in socket after receive")
> Signed-off-by: Nicholas Gould <ng.contact.secure@gmail.com>
> Cc: stable@vger.kernel.org
Applied it to #ksmbd-for-next.
Thanks!

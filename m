Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723228;
	b=X4HF+ZkOtf8JFA54938J+xTfFxanV34Hz9zS+i55Fwn7QGDN3PBP1jy8I+OLMnyvyIxi
	 AOXIphGTl6yM+lAXEPwaiCT2o+KxenralxhPZEzwmvKA+Ln5Fn+8VFjxgt92SRxG6/9vK
	 VdX+h56eFToLwnTNo6k+vWn+ncnqTMdg9he4zlYhN4hy0ejDPR6OV49R3rSseee84wYKx
	 EfkgWLPscFyF40ndBCg5lpG8jCabtvOA81RsFz8JScteYh6+Xxr+O8VL7udK4cYk5o3nw
	 WF6MEXc7yvnrdJ75YdV7wvPVbZ/Kv2CHSllipRyp4fe7YUxv6u+W15Ag9AGcCNsW7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723228;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WfaarB8oAq2+XURvPyce3YrclDze8bcEsvNAGoNPTZc=;
	b=qqIPk/U1mrrF4sabH5C16uAh9DwIVBTQ7sbwktRyO0Y44mKmjZQjDMFyQwXmT8VE9LrR
	 WT7v+s19JaqaYGWKz7rVTiZv/bKOeYdm0ZS+puUTkc8NeUwOGbhsZWjy44I9/Ud/whqhL
	 +Uo/bhwlgOiVukDdzwGz/XPuz9WBwreG+cZUiGoBy2/T6m4rh419z66SNMIlaXE2wQHSN
	 VNJdRolDTm4NtW3eFdrvQHJhyGj19akLiGco40xcC5UTcZE9+0/365Hf4fuYgstyyYmij
	 owJmZg1w2yeJiyg2uJoEsRo/EFmzhHYRMKr80dl1nfMQ4KHp/d7b+lr2hkeE5qMF+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbEmEc9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F350A606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 13:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbEmEc9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8060B1F000DA
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 13:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723227;
	bh=WfaarB8oAq2+XURvPyce3YrclDze8bcEsvNAGoNPTZc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WbEmEc9MNlqa7kAhskDOTO3TbrW/zMiJzNnLhHi/mM6QCZ6xS+l/i+YxsNGP6bkiR
	 7Hm6qjfRuzAP1XnSfHOUw018gfR1+8KCPYUB6JoVF2Ub4zmG/ephOJDFmOpsgzGLgF
	 hnkzR26/0VSmCW/HEsuFV37SgoPKURjlPPSF8ot4cLLrC/uO9XbSvSerBE+n2KNrau
	 OXj7VJGf0wUmKtdcjOu9Z7aG3vpuM5H5QsFwBlICqaOUXXc76P/uFWirRCxxshPp9t
	 XNzNKDnSEcqrhB2iCtaz1C58SQ3uw/l7omjBAI6ZTsBmR6xqFW/saH7Vq/z6ItrNID
	 6IaLn87k5DftQ==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso8379540a12.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:20:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE68kmg8haUOxRrJ4/qIydy/Cmr3aZQzPFRz7ab0h4XszRkISjAZnHvCmGFNjPPFwBwdQzWTQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVvDvblyGsZ6sHiHND3yChtQk33Gu1mEQRv91yx1quIFhOlPaQ
	huIY9AnQIzZx7owSQ6OossDwh8G0fWt5N9vj+95L28lzqdj2Dt0G4lPSQ89N0xo4JDU40uuVy5J
	+nQUpZat3NPHTQQc7Htt+znRT/6IgvDk=
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id
 4fb4d7f45d1cf-6d30e9bfb5cmr13370346a12.40.1798723226177; Thu, 31 Dec 2026
 05:20:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231044723.429369-1-rosenp@gmail.com>
In-Reply-To: <20261231044723.429369-1-rosenp@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 22:20:13 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9JN05f9Usn73pkeojWpA3AkT_faK4H9NB3hDbUL5q2zA@mail.gmail.com>
X-Gm-Features: Aa3M54qWvrCmByoHq8V6aXsH5EugVxMJ6YdL6rZlS8XyRsc48-ZLToG8wNK_hPE
Message-ID: <CAKYAXd9JN05f9Usn73pkeojWpA3AkT_faK4H9NB3hDbUL5q2zA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: pass the client address to userspace again
To: Rosen Penev <rosenp@gmail.com>
Cc: Steve French <stfrench@microsoft.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:47=E2=80=AFPM Rosen Penev <rosenp@gmail.com> wrot=
e:
>
> ksmbd passes the address of the client to ksmbd.mountd in the tree connec=
t
> request, so that it can check "hosts allow" and "hosts deny" of the share=
.
>
> Commit 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client
> IP") removed the kernel_getpeername() call which stored that address in
> conn->peer_addr, but ksmbd_tree_conn_connect() still uses it. It is now a=
ll
> zeroes, so userspace gets "(einval)" from "%pIS" instead of an address, a=
nd
> KSMBD_TREE_CONN_FLAG_REQUEST_IPV6 is never set.
>
> Released versions of ksmbd-tools ignore both parameters. With support for
> them added, access to every share using either one is denied, as the clie=
nt
> can't be identified.
>
> Set peer_addr along with the other copies of the address when the
> transport is allocated. Unlike kernel_getpeername(), this can't fail.
>
> Tested with User-Mode Linux, by mounting shares over loopback from
> different IPv4 and IPv6 source addresses, with ksmbd-tools patched to
> support the parameters. Without this change, no client can access a share
> with either parameter. With it, only the intended clients can.
>
> Fixes: 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client I=
P")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!

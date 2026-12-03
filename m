Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266025;
	b=rS8s+/gjJbPcTHm1AN+eIiF3Z+4w/mgcTyuBwl8zAArNB8itWuoSjJ2dVL82Sbqmdwme
	 C2zC60oumQrcKbt3VtMCO0R2G++jgfxKIC3AJLfAfsBNIFeJR+pxceOVyezwoMHvnp6q6
	 xVUW848yMae3MxQpfa+1Crp1sLfWOveWtIXTxP++6ZzZfSQwnWSaBIdVZPc02Eqd4gHSJ
	 c+L0zCcUHCP1/3IWEB/lVev1VOiZkpoH6TwCmTEH+lhpbwE5Yxcx5hoEAoiM+E6iggaR+
	 Hr+FdvfSd7AhifpOrliQLv9SwA8XXw22YTy7yWcFbr3HePWqA0x1sEqYDllXseeFvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266025;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=84tszUpafMX63TP89jpgpwTGgpaSFWbx58xxGF/qr7Q=;
	b=k1csmLNZhdHwe18c1+sO8OiOVaZKME3w147hZCCjP8O5jrL/ktYp1YNqcIYCXpoQFCB2
	 soBUSA1AN4mQK7+qbUvXPVMpaO8uxEqU+37kDkVeHWN5C4G5Rkq2YlEtqzLRwo+Zbu8s/
	 V3IKuBEm6rJNN7soMwbzWgXLbg0DA9Q+NXjNjOAE77TwJWn8QLhZsI0vDJqibJiwRHJzp
	 utiOBjd2xqW/tSEuh4E44zTfi7RAsambPL2xMVzkNoNvtrxnZ4uzXv5ro4gnk591r9TAS
	 LiZl3shp/OlNzOBO4p201Jjm/8sJIj4UUyNDyp2wnM3nXSNPI/Ni+NF6AQ6WEC06xWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZlHSu8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C90606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZlHSu8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE821F0089B
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796266024;
	bh=84tszUpafMX63TP89jpgpwTGgpaSFWbx58xxGF/qr7Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fZlHSu8fZLDWmoPWFbIf7lSXSxyhWbGkgVqOVBPm3+eTiPImxKtI9bBqoh6Ae3beM
	 9y7dft59Ky14g/Ggjj/z5I+rGQNPBRAS9EQX0qMHBSdjxE/sDd5rsICICWvOpJoHhH
	 TMBrj1vBFBGRA+vMr+FFKKcid2d6nknxPz6fBCbo2bpj3U1Ljc4mWcIbX4zQK6LxBT
	 dBqj9w/fXKmnzhX30AawEswt+tjgk3alBegp9qDSW8ok9HqEuLoZJvBIhFeaZoweJi
	 aj4UaA7x7dh4gEfHvGFSR7vKkbF80TspkdPBl5j670SgnVIIKGXHrqinb7lP7+OqJC
	 UnmvrHfOIYsCA==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso796079a12.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:47:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFF3PHv1HrSgak3GAe4sbYWU4AMic3ts6NYCiUdASdkxzPJh5OlvMvt8YwQzVofdYcuX9ijO6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jscMwzIwjQXjzmWq92OteUgg1mLuD+eQDhZbqzlR+xnElRh24
	t6axVVoAQyfC/HSHgQocElU+e05mQhgDc5AktKxuwR4n641AGhK0haznWuUMnxG2Rc6p56Tos4O
	WkFnK/eJLBsnmXhSgveIjnY2DWelrhsU=
X-Received: by 2002:a17:906:eecd:b0:c42:bc58:f21 with SMTP id
 a640c23a62f3a-c5248fddd95mr40800666b.15.1796266023320; Wed, 02 Dec 2026
 18:47:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796244426.git.metze@samba.org>
In-Reply-To: <cover.1796244426.git.metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 11:46:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
X-Gm-Features: Aa3M54r9wW_JYWejymQoJa1MnR7qnB76RhYep6PIFagTu1MCFIJxiUbgWJyMZLw
Message-ID: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] smb: smbdirect: don't use the iWarp port mapper
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:49=E2=80=AFAM Stefan Metzmacher <metze@samba.org> =
wrote:
>
> Hi Paulo, hi Namjae, hi Jason, hi Leon,
>
>   - "RDMA/cma: introduce rdma_set_iwpm()" lets the upper layer decide
>     whether the iWarp port mapper is used for an rdma_cm_id. If iwpmd
>     is running, every listening and connecting iWarp cm_id gets its
>     port mapped, and a connect asks the remote iwpmd for the mapped
>     port of the remote listener. For kernel users with a well known
>     port, like smbdirect with port 5445, that's more harmful than
>     helpful: if the iwpmd state on both sides doesn't match the actual
>     listeners, e.g. a listener created before iwpmd was started, the
>     connection goes to a mapped port nobody listens on, while it works
>     fine without iwpmd.
>
>   - smbdirect uses rdma_set_iwpm(false), so iWarp devices always listen
>     on and connect to the requested port 5445.
>
> Jason, Leon: the first patch is needed by the smbdirect change, so I'd
> like to take it through the smb tree with your Ack, if that's fine
> with you, like "RDMA/core: introduce rdma_restrict_node_type()" for
> v7.0.
Looks good to me.
I=E2=80=99ll take this series through the ksmbd tree once they have acked t=
he
first patch.
Thanks!

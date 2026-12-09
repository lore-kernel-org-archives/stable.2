Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855710;
	b=ceX5OOoV1XN5pRAnuxpRfvQP6B6X/VP3gcX2oo7QnSBFhBHe89akjuOBtMXWLH+XoIxc
	 GLokvG4p0XtIQSHN0r3+DP2YA0j4HYMSsW2A6EGtvUgvXO1UXYw0RUBEzPLzsKuQJ6G33
	 D99xTZR1w+aEv9BVihMY87bvFrTYPce+MiIWlPWR7UaRYwTHitpdjHdDsGwMqDKtoeSSe
	 13cPymq/W6Lc5Ez7PgI3sLwVc4Z1XXtDuyGVHEhFwcV4eZFuni60NQDsA8JG5TzR/Kpt7
	 ILncLpmTw/NvT3R1015e9rtDgKPCQSZf1yf0SM3dfVYyzJMI3Tn+uyblrNZVp55E9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855710;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tjlNfMSQAvdTh59HQvdRZYZUta1u4XleHTnT2pq/Lsw=;
	b=A0TcbMd1SRieC7maznzqNP6cAkq2zT8BHeIVBP8G8Hp4/8/0guCFa5ZK33Aav+21mD6M
	 X+pkVHyjnLPKVTX2wCY4aP/1pbvW2VX/k92SCrgbMQ1T4acA2kefrf2MQgu6yYat0qkFZ
	 WjlnwOiXVG0vnP1+Shl0u4gOb27lpWMBC9ZT9W4h3I8YEG5cFUe2Ax8JyYAYemV5IMro+
	 hEbJ9IQSOAsi2ShAXLwN5bELA4Ij3tXrR+iVGiYibdMBQ9XnG2Q9Tp+68WUVxbEMDryiA
	 2C/sdVktDcf1dYbbzh4ZveWBwYJZU1WqQvZzguNxaGquQTxWmo72duU7XQct2AKLa3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNo54L7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD18606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNo54L7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A391F0092B
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855710;
	bh=tjlNfMSQAvdTh59HQvdRZYZUta1u4XleHTnT2pq/Lsw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eNo54L7WOp4qlWoZrKsrp6A7YpEI9l1177R6h8tmKUeV0utBk8jTV8VXzeCtKTTD6
	 beGTiUC0dTDD6ZRlnXR6CYaUSip2CPSOf/AJsaHK0R1sxIjqAFs1h1X6tMKxKBM140
	 qLNKCaWKtDSgtc52BTvqmaCfVZm0xFuzN0DB686cgKtBmwmgKOjhQd4saSTjMgDAJO
	 ZSWWpWmtDOdYz4qSS/c/kT+8L5zSNH/AqNCeQriqhslfqhZMS9eBFcObi1vaTN7zUD
	 NK14hBYCpaRg/maWNFGL4VNJgrLO0Si0DJDTwAvWUb2CLJzGX7RPECPs9Zw3OK88OG
	 8bkD5glKYzIBg==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1972115a12.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:35:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHKvrvWiI4dk9DCwk6LXAO9U2xeBbhpIRVwkqLfL6ZbK0k8zTScUoKYMoohiCjzUPfSm8OfetA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxRBLmU8PBNnRE3zXHrOllwu25y9EcprCkvshtJcG0ByAA1PzF
	Jlcx/VKjaWc+9CgzBWJPtsD3E2TGSm5d/sgQRFPxtu38tjgpEn1dAzi99ezXRG3hFIs2NtuYbdW
	/h1MHSUj5i6Dl98csY2/clavzYiuNgRA=
X-Received: by 2002:a05:6402:2350:b0:6ba:85c8:9fd3 with SMTP id
 4fb4d7f45d1cf-6be65fd7fa8mr2865532a12.31.1796855709163; Wed, 09 Dec 2026
 14:35:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796819475.git.metze@samba.org> <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
 <7035825505d625368819e8238d6aa678@manguebit.org>
In-Reply-To: <7035825505d625368819e8238d6aa678@manguebit.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 10 Dec 2026 07:34:56 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_u=rGhKN_=joPHJNXafC+Of_tfh0+FgO66N8QfVpfgQg@mail.gmail.com>
X-Gm-Features: Aa3M54rgLbPZilH19VjL1zIE6URaSRTM28YBT-U8eKmy1aKgOYCzkarz7s61cy4
Message-ID: <CAKYAXd_u=rGhKN_=joPHJNXafC+Of_tfh0+FgO66N8QfVpfgQg@mail.gmail.com>
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and umount
To: Paulo Alcantara <pc@manguebit.org>
Cc: Stefan Metzmacher <metze@samba.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Eduard Zateev <hackerowskiy@gmail.com>, 
	Aurelien Aptel <aaptel@nvidia.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:51=E2=80=AFAM Paulo Alcantara <pc@manguebit.org> =
wrote:
>
> Hi metze,
>
> Stefan Metzmacher <metze@samba.org> writes:
>
> > This series needs smbdirect_socket_set_status() from ksmbd-for-next
> > and is based on the client fixes from cifs-fixes-7.4-rc6.
> >
> > ksmbd-for-next is still based on v7.4-rc4, so there's currently no
> > public tree the series applies to completely: on ksmbd-for-next only
> > patches 1-12 apply, patch 13 conflicts in SMB2_open() with
> >
> >    d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file=
 without O_EXCL")
> >
> > That's also the reason Sashiko is not able to apply the patches,
> > so there's no Sashiko review of this series yet.
> >
> > The following smbdirect series depend on the same combination, so
> > having ksmbd-for-next on v7.4-rc6 would help for them as well.
>
> I don't think you need any of that.  linux-next already has all the
> commits you need for this series to work.
>
> You probably want to use the 'base-commit: ...' tags to tell sashiko
> where to apply your series on top and then perform the reviews.  AFAICT,
> it should work.
>
> Additionally, this series should go through #cifs-next with reviews from
> Namjae on the smbdirect patches.
I=E2=80=99ll review the smbdirect patches once Sashiko=E2=80=99s review is =
complete.
Thanks.

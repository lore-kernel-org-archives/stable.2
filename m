Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632579;
	b=R75RM3nrBGrbOjF1maU9rQxrizv/q93BCKxKBUZGvqQ+tqTKEr6ibRpwFXAI1aqTeLHj
	 jwQOylZ9JUwlFslspZgEmTntdT2E4Xu5irgRzErN67FU0/V2RU87cunvdBlP6tnPLJwUN
	 pZCk90ECXlGOsHygk2ab2+joYlHgbBXXCsc2qgaY4IhDv/qwsT02hFxlGIsrGvclEBvD4
	 AM7qIWw8kINtzcYpb3he1zl1x/UslErQGCdAC8bFjIZ4fWOwSEEUzxiWcIL3TtY4SEcDK
	 PIwxAqEE+DOxNmEez42Wyc0XQ6bdzTuXq3IIlLJvAA6rPMAkSFpJLUu/Jmt1IvtimkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632579;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ys783UFe0N+fb+1nk7tXsbEipHP2BF1oVkocUNonO2s=;
	b=IA0xh3H/KDQoS0NH/wx5vJoSNdNBh6Wg2VQln53MZLWS04WPeFBK3PoB2bwCxCA06jMc
	 dvBYiDs/8CxWfHp1cm+EEWc89VN/WEnNDUusYARuSg9yfHuIbR7qJueLsQB5i27TB+fGb
	 glPT0Ka0Q7urSK4MFZuM61b1aUsTksGx8FTsFe9D0KVgmTOK0O9q4a+ghQ+g4FJBZR0F9
	 UgwM6wndE+qL2PzIMQis2o6UDzQieK661R0Mevdi1v+VWWDqBH2kui7DHlYCYRaVhS8xF
	 /4FiMrBlL2kPj3jQWlb796SxijyFVWghWJlOtnUMWNkET7qpqbYaV7Ux7lPiSiLQe1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaku96cy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B471F606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaku96cy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920071F0093B
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632579;
	bh=ys783UFe0N+fb+1nk7tXsbEipHP2BF1oVkocUNonO2s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Uaku96cyv94kO/6XYAznDPzPE88VL6O1BKGgAMoMfVdynwlZom85Wp4KnD+psiRqH
	 eyivSdvVOwoNPk2eJkH03SRdiwgDMYEwxS7VYRF4WuXRqUQEL8jY9lRSVEyC2shNnX
	 BWvyKuQE74hf6XLngQqt+wwlCO9Ob9kzXh1PWoQ23rIOtvA35LIxE/lhaVaGG2K2Mc
	 XRNc1Slq0L2MxTFAfA7o29rE4ILZva2Fib0CxhftRoSK1YDuP10u11jyOS7s7ud2LQ
	 7gl7wRxTxEXxEP3o7unBfHAgC/9bwSlQRitM97LImWqmx232dWB5Y6/lghwmCilfD6
	 sKXILIzvNdReQ==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so459130966b.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:36:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEfCoo3H1vJLGsHVjcQ5FVruHBUE4sTB0mo5n35CY5zIYoFC8Sj3jHDC6PsFxZ9/14maY1R+5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J6xXgxzLzE6TpM3SyzLv8XN5YJ/VEG6ITY76ztC/W8lrAQ/MM
	3EepNFJFmYfDNdUgUqnkit72UUe+EpPP6lybWNBvQRjBJro/o++No5Tn/X/Yuqi1BmE5zdrIP/6
	og+nDrTdEtQpnlOuRKTylIbPLVnBcQXw=
X-Received: by 2002:a17:907:5c5:b0:c2e:317e:d711 with SMTP id
 a640c23a62f3a-c52624738a9mr574518866b.27.1796632578290; Mon, 07 Dec 2026
 00:36:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207044845.814798-1-hengyul@cs.unc.edu>
In-Reply-To: <20261207044845.814798-1-hengyul@cs.unc.edu>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 17:36:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd82C5jW3Rgu+yoLjUaL-oPRassEJosUhdcCx_mmjGQDqg@mail.gmail.com>
X-Gm-Features: Aa3M54qtICbi0OPGEYuBcf8GIhrQXyPrS0HF9tN5heOzcKnpPbLLtqVH4pQ4jGc
Message-ID: <CAKYAXd82C5jW3Rgu+yoLjUaL-oPRassEJosUhdcCx_mmjGQDqg@mail.gmail.com>
Subject: Re: [PATCH] exfat: do not change the volume label of a read-only mount
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Ethan Ferguson <ethan.ferguson@zetier.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:48=E2=80=AFPM Hengyu Liang <hengyul@cs.unc.edu> wr=
ote:
>
> Commit d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
> added the FS_IOC_SETFSLABEL ioctl to exfat.
>
> However, exfat_ioctl_set_volume_label() does not ask for write access
> to the mount. As of now, the ioctl changes the label on disk when the
> volume is mounted read-only, and when it is called through a read-only
> bind mount.
>
> The issue can be reproduced with:
>
>     mkfs.exfat -L OLD /dev/vda
>     mount -o ro /dev/vda /mnt
>     xfs_io -r -c "label -s NEW" /mnt
>     xfs_io -r -c "label" /mnt
>
> The result is:
>
>     label =3D "NEW"
>     label =3D "NEW"
>
> On xfs, the same commands give:
>
>     label: Read-only file system
>     label =3D "OLD"
>
> This patch will call mnt_want_write_file() before the label is
> written, as FAT_IOCTL_SET_ATTRIBUTES does.
>
> Fixes: d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
> Cc: stable@vger.kernel.org # v6.18
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Applied it to #dev.
Thanks!

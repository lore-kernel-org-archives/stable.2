Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327916;
	b=i+VGxCxaPFhn5iZ5plVxOtz2FlIJQ/VLNMgUesDI8cP/jbi6uLQkDvH8K7AMsxDJH34o
	 J3mT/9RcPKjMEBMVmejTYwWnMSjuNuSQNKYmAhoNp0aTVdB8m127iHJzT50xDPJI8tmS3
	 5+03qqowj6BtkcPG3aCu3AzfE1pSKjLai6eRBptd4T0KvUxbcIZ6EsNLUls8stUp1YVd9
	 2pMkaKWPWvPbzJLYtunZIaNfTP5Mkj2WKdJY6BoSmdFAkPc4djlW22h6dKLIq9St5VRz2
	 SPvbaDMGLyCIG7b2tZEabA+YYshhnfVVk0pAygttZjFW5SKU+zXat8tm0VoTnNvT1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327916;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=khXQqDZOk184+vl10Zi+4Ld0olrngS0QzOlC4JPl1yI=;
	b=R8hIO8eAvK+iVk0OH11PjUNWGi6ZgTsFLCu0GzwenRqE7mVwvb/Yk9yzxViMiufhYzjO
	 +3rce5WlBeUHavVlBChrAmW6PhhS/I81qEYMaElFs7biY45zvssdYTS5g+jLl5vc3y+im
	 hiJFs6uL4Uy9azBgV6gBJ5K3pa/7D/ukEo3rpBN1i6WHio7iqa7ogwhDRs9FlWdt34WBc
	 fWyJtjPVzz3dZY/b9ttKIJBHYXpx+0wQZcZwD5z6ixG10TvqNyup/bjEc0Uw1PiZuYR+S
	 mgjq7R4brqjDMaA24jQERmLVObAchPMogYk4RQyNBARpLwWnKMEA9HgIjd1Jsl2Hh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=u3lwlCsL;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40D0606A322;
	Tue, 15 Dec 2026 09:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=u3lwlCsL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797327913; x=1797587113;
	bh=khXQqDZOk184+vl10Zi+4Ld0olrngS0QzOlC4JPl1yI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=u3lwlCsLTWGmomjafvmQ0oxnMxw77Rfq9uh7OeCVxowfrpe9gi3BruVdaFIhZS/dy
	 DhdN43spwnW6OPBWEp5Uob5wqmgAQJhuiggiDkZsUVbUjJlNSQM1k0DcNHQfwiRBVo
	 Fi2LRGSOsF/72jks61/vhkrHZ2VNtUSz3QDjoyI5J4q0KGjK7CxfMAdnsLPQcfxKA+
	 A+Qn3gXNjj7e54iqZ6yDtw7l5WABhiIqzGm15cA/kaSm9JnHjnGVBR9nJ6ckKPR6hK
	 ztTB8a5wa1jD3kYEtkSSmYRr5HUlokmgPuNzF6bgIdM0RKBV0zqS1MYwTjX+2vesNW
	 XvAbCh369476Q==
Date: Tue, 15 Dec 2026 09:45:07 +0000
To: karpacho8@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
Message-ID: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 5d5b966728222a6dd2c426eda99eeb9639723d7b
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 15th, 2026 at 11:11 AM, Karp Arabachyan via B4 Relay <=
devnull+karpacho8.gmail.com@kernel.org> wrote:

> Two crashes in mtk_drm_bind() and the crtc it creates, found while
> bringing up the display of the Samsung Galaxy A13 (SM-A137F, MT6768),
> whose bootloader keeps its splash screen up when it starts Linux:
>=20
> 1. The OVL interrupt is left as the bootloader set it until vblank is
>    first enabled, while the vblank callback is already registered
>    before the crtc is initialized.
>=20
> 2. The bind goes on when the mutex device exists, whether or not its
>    driver has bound.
>=20
> Both were in our tree for the phone on v7.3, where the display binds
> from the bootloader's state. The OVL patch is the same code there. The
> mutex check ran there together with a second check in mtk_mutex_get(),
> which is not part of this series. The series is rebased onto
> next-20261214, where it builds without new warnings with W=3D1 (arm64)
> and passes checkpatch --strict.
>=20
> The MT6768 display support itself will come as a separate series.

There's an active mt6768 effort [1] for more than a year, with initial
support already on the list [2], and display support in the fork.
Before sending any mt6768 patches, please coordinate with us instead
of duplicating work.

[1] https://github.com/mt6768-mainline
[2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2=
447e@protonmail.com/

Best regards,
Roman

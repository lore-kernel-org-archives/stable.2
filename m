Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351871;
	b=O5CZWyuxq7xDqYRqOET6fzRTTlE+g/WSSeYfiWs6ZxZdWddG30sl6xcLyPSNHoQQL1EB
	 McW71F6rLaEQwFzNkx72tfiwsBOQ3Zcb5CBgTtZ1vfAnpgV+vXzGHHJ3kPQzy3M7cEqed
	 fW4Q72+QP9/pgcGi7yBwiDxBQZN1EMFpy2KAbxRy9g4N/tVI+F8WBw5YVaH86EwTm7CyM
	 cYcUq5tgKAzDIKlEB+HStWop4Y3m3+j2fcSuN/9A0PYSgQe2/4byJgrKdh6QzwMbLKHAX
	 6yA7Q8C3I2t5HoFjSCjCtpMEClVXbOKEIzHetJbFuzqHgMg+c3/iq+m3oJWOz1bT+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351871;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=vrk9i7MDlSfmIU6WRtHnBJ61NS/nmDoSMiBBcTrJgQw=;
	b=Cq23doJPOOhOIl2glVqUhoPB6rAeSQhTZii/SuY0t1KLyxpsBOfhdvDXFVAgAZ1y02rn
	 cHUR8J37i1O20xp/sczNeYnxAlEcbadde4EOScXURlN9fZ1QfYlmgHAOecUujreD0XeQH
	 Xro+6tu60xofe+t08k+vUs9MDo98ERXJvzC6ZEyjC2FuWbynCSmgYrz+PbM+J0g0x7GDm
	 LNuWKqOq0kDCgrF+SdJgXts973fu5IVcq4RFIvR+w2VydCuFL1DADo9g0D1wx/SFOTwb1
	 j+3FXkwf2fu8FlA/jgU2x2NXnFftEu6Cu9MveIoB1T+cWZD9Mq9xghXYzgLxJRD1hog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=UkBvSebE;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=eVPEvLhh;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95F4606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 02:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=UkBvSebE;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=eVPEvLhh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796351870;
 bh=vrk9i7MDlSfmIU6WRtHnBJ61NS/nmDoSMiBBcTrJgQw=;
 b=UkBvSebEev2X1QvDlSeiWScbrkGjav2FaGttYa1Pguc1l3fEpntKX9BLdi1gfx5Bbyp2hIgDb
 M0D5PWZd+KoT9EsSWQiII8pDqMO+Hxc1cy1Cy3TajOoK0rvTyvO4wYX2miH2kc1xeJtQv++p7a6
 M5CYCqXKTgDPIC0bF2PkfeU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796351870;
 bh=vrk9i7MDlSfmIU6WRtHnBJ61NS/nmDoSMiBBcTrJgQw=;
 b=eVPEvLhhg+TtKj379ksNh6wOpr41lH4l4fJeiohpcUywkasNeRMJPANCeMRV27p8HoyNMOUim
 MEAIJhr4Ybbwrd6P83oj0xrKgmZloPIPo/ze+UY7MGvpVhnySk7j3TssxxqdI2BHqmbgSy7K1Rx
 KWKNJ/p+xGO+VyaUhtfky8I=
CFBL-Feedback-ID: 6b12277bd6840ded548fe9cf:91f430839a31b80ab0a6f5ec91fa09c9
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b12277bd6840ded548fe9cf
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <e56926b90b6deb4de4b507cce463e68182999ee5.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/gsp: Set the registry value length before
 copying it
From: Lyude Paul <lyude.paul@maintainer.cc>
To: arina.kharlamova@mbzuai.ac.ae, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>, Kees Cook
 <kees@kernel.org>, "Gustavo A. R. Silva"	 <gustavoars@kernel.org>, Timur
 Tabi <ttabi@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-hardening@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 03 Dec 2026 21:37:46 -0500
In-Reply-To: <20261129-s2p-c18-v1-1-d4809e8f064b@mbzuai.ac.ae>
References: <20261129-s2p-c18-v1-1-d4809e8f064b@mbzuai.ac.ae>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in a moment

On Sun, 2026-11-29 at 11:27 +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> binary[] in struct registry_list_entry is annotated
> __counted_by(vlen),
> but add_registry() copies the value into it before vlen is set, and
> the
> entry comes from kmalloc(). With FORTIFY_SOURCE and a compiler that
> supports counted_by, the memcpy() is checked against an uninitialized
> length and can trigger a fortify panic for string entries given with
> NVreg_RegistryDwords.
>=20
> Set vlen right after the allocation.
>=20
> Fixes: b58a0bc904ff ("nouveau: add command-line GSP-RM registry
> support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API
> specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> index fe590a045d70..e10e41879639 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> @@ -426,6 +426,8 @@ static int add_registry(struct nvkm_gsp *gsp,
> const char *key,
> =C2=A0	if (!reg)
> =C2=A0		return -ENOMEM;
> =C2=A0
> +	reg->vlen =3D length;
> +
> =C2=A0	switch (type) {
> =C2=A0	case REGISTRY_TABLE_ENTRY_TYPE_DWORD:
> =C2=A0		reg->dword =3D *(const u32 *)(data);
> @@ -443,7 +445,6 @@ static int add_registry(struct nvkm_gsp *gsp,
> const char *key,
> =C2=A0
> =C2=A0	memcpy(reg->key, key, nlen);
> =C2=A0	reg->klen =3D nlen;
> -	reg->vlen =3D length;
> =C2=A0	reg->type =3D type;
> =C2=A0
> =C2=A0	list_add_tail(&reg->head, &gsp->registry_list);
>=20
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-c18-0874cdd482b1
>=20
> Best regards,
> --=C2=A0=20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649698;
	b=j3B4GwHayMviSYMAblBaZUkQZkOig9Vh5a/A2RVF4qIhGcGA4mgTHrFJ7QSDk4F6pj2D
	 TTeoWy8iZj616mosTaaEEQ5qOw1Za9RhiQRtdXfBwz2N2XKNHIyO37uPJ+zq6OTDSx9nU
	 RfKvFvAPtgyan7xAsauJwSDIEyR/ueaeU1ta/s8lY3vZaiN95JtbVXQujchwUoQ7wtdXt
	 BlMcdklzPZRPY8wvd5udIgImrhwRj3zfd9l/UYE/idVQwsxMshm+KpVDViCe85v/30Gk4
	 lLpR2cpLE8p/9NsAzdK3Qilx8+Eni/+EZVDfi6UpQGldiLaqDzUtBu+iCUWtWRfJZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649698;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization:x-ms-reactions:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-purgate:X-purgate:
	 X-pfmilter;
	bh=I7HF0GEnr5CgLs4qyzhj3kmzxvNbAkdlwELwc/ZyrWA=;
	b=hMyQ0S8olIPZ9Cd+UZoc6nCRvydFgTfonyl5KnFFjnSvJGdJEj1KRM2innBKeFwRpv+T
	 n/rvo1ulq08KPnMZPos9xVWhjrpe2nPve9N2YwF+iLaKaelc+GJeqDS0LXMNJSLCSL5Ja
	 qPiUY0iTzu3oIU1ZS1LS0Pp3ikxE90TR4wdzDOEml72dLQteu6wEExYGHqBr8rfQyw1HV
	 e+7UMQ+H048idfO9mPVs27rgCVMFoJ99nEcfB0tjCx+gmyGvOoSIBA+6OtQQFaw7h4nX9
	 3ZOJm7n/IGjCa61Yrt38K1x3nrT69vDlpN5nuRkevZJ271CRq6T3RTivVErBJquGc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fritz.com;
	spf=pass smtp.mailfrom=fritz.com;
	dkim=pass header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=ilDPiTk3;
	arc=none smtp.remote-ip=212.42.244.119
Received: from mail.avm.de (mail.avm.de [212.42.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C0A606A31F;
	Mon,  7 Dec 2026 13:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fritz.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fritz.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=ilDPiTk3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796649687; bh=nQMDah5T0LU3DfuHkkJeYlQ/pOXC4ahw3KNXP7vglts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ilDPiTk3a2GpigVVovQsZNNegBXgIixzgtmJiJAzRTtWubeQBNoripzw7ovqNZmzQ
	 aMU8/0iVPgZ07+OM3D0eroYI12lO9jLXGF8gGh7zny26G3OPwtdB2crMIFRNXlTrp7
	 98/ET36nVU1EaSfAsI/gr5lT8Jw0kcPMOVnIdX/+ovSUY8bp1yLZiE9mS7N9+I1hrD
	 6NKCUqtwpOALmLK3UP9/mpsPRTDE7FrhPev89h4WVpbS8cZtfeCo+5B/6hxb4rLI6C
	 tMELk7ktPyVqPFFOsWzhgj9arBcngLeDJX2AX3KR7yq657Z6Jt9bldBm+UM9XLpJW2
	 DWf1moMRDfTHw==
Received: from [2001:bf0:244:244::78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b16b2d7-9684-7f0000032729-7f000001c9c6-1
	for <multiple-recipients>; Mon, 07 Dec 2026 14:21:27 +0100
Received: from mail-auth.fritz.com (unknown [IPv6:2001:bf0:244:244::78])
	by mail.avm.de (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 14:21:27 +0100 (CET)
Date: Mon, 7 Dec 2026 14:21:26 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: HONG Yifan <elsk@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-kbuild@vger.kernel.org, linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH is
 set
Message-ID: <20261207-sophisticated-fine-starling-1818ae@l-nschier-aarch64>
References: <20261204232102.1380500-1-elsk@google.com>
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
Content-Disposition: inline
In-Reply-To: <20261204232102.1380500-1-elsk@google.com>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796649687-DBDB4B72-06A7E1B2/0/0
X-purgate-type: clean
X-purgate-size: 1714
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-02  mail-id: 85772A0536  external: no

On Fri, Dec 04, 2026 at 11:21:02PM +0000, HONG Yifan wrote:
> When HEADER_ARCH is set (ARCH=um), the headers target spawns a recursive
> $(MAKE) -f $(srctree)/Makefile HEADER_ARCH= SRCARCH=$(HEADER_ARCH) headers.
> This re-runs $(version_h), scripts_unifdef, uapi-asm-generic, and
> archheaders a second time.
> 
> Because headers is in no-dot-config-targets, the recursive sub-make skips
> include/config/auto.conf and drops CONFIG_WERROR flags (-Werror and
> -Wl,--fatal-warnings) from KBUILD_HOSTCFLAGS and KBUILD_HOSTLDFLAGS,
> causing scripts/unifdef to be recompiled on every prepare build with
> CONFIG_HEADERS_INSTALL=y and CONFIG_WERROR=y. During parallel builds, the
> recursive $(build)=scripts scripts/unifdef also races with the scripts
> target even when scripts depends on the outer scripts_unifdef.
> 
> arch/um/Makefile's archheaders target already invokes
> ARCH=$(HEADER_ARCH) asm-generic archheaders, generating the required
> arch/$(HEADER_ARCH)/include/generated/uapi/ headers. Invoke $(hdr-inst)
> directly for include/uapi (passing SRCARCH for include/uapi/Kbuild) and
> arch/$(or $(HEADER_ARCH),$(SRCARCH))/include/uapi instead of recursing
> into top-level headers.
> 
> Investigation, verification, and patch drafting were assisted by Gemini.
> 
> Fixes: 268d191abc57 ("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com
> Signed-off-by: HONG Yifan <elsk@google.com>
> ---
>  Makefile | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
> 

Thanks!

Reviewed-by: Nicolas Schier <n.schier@fritz.com>

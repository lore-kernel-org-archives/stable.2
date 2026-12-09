Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.116.240.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824898;
	b=cHELYwA0cxut00dZHqXrRHYlryYH8SJOXgxpWSbP22DeK/E6owiDHTIOlcuMOGT05MG2
	 n1wbZJdp78meZe6diYldMzxFsQodp8tNDxbYbedueFj9nmO5vxyaP7+9wk0Y34McYefNv
	 W6ESkwD8FPFdqWlx3VX6L2ABn63h1CnfIuvIxeClIB9Dkuvj8od37XGx3KeExEaE1gRHU
	 6VjFRg+iopvInPzY39lp0UvSZXRIdoQaQoplxdRPjcdu0CTly5aLSw9DGHZDh7Pn7fVLT
	 DaTM1ZK8iJ4AtE+R8QqL/JZ7ZrBihP8DyBzJbPnmzJ02BwTn4IPkKJ7Q1HsJBlDNJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824898;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=7NCXpa+6UNKoHD4HHplBJUQn2aFFgslFFXX5t2BOZlc=;
	b=S2QxclV0oEcTfqgAj2w2QVrhmnNLenMZLyuJxb+jGNb5a6kVESymvtWMk75ZsEMsF9SX
	 IAgWlenCirIZ2ekelFkFzdRYhejKb53A+CcCoUGI8JhubKo76+Pb3hthOsxv9TV423niX
	 EkexHLRPd/FMyb1CUaJ4pQIzzStG74Yw3ksiu0fV4YWtDxVT956hrWI7hTLmfCQQluT+M
	 hLTtHJj7+1d6BaciyxGUe4HV/8v+aBvzADPQseeJi1ZBaFTHtccFfg1Fm8YUYYUdXGXMu
	 cSzYSNsIHA9QlEghmrrld94uf4ddEu920lB8naFp639UzDwZgM5NChA2WVXalTEJ1Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arkamax.eu;
	spf=pass smtp.mailfrom=arkamax.eu;
	dkim=pass header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=R3DmXkrN;
	arc=none smtp.remote-ip=128.116.240.228
Received: from arkamax.eu (128-116-240-228.dyn.eolo.it [128.116.240.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B375F606A31D;
	Wed,  9 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B375F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=R3DmXkrN
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=ZURopJJELMJANK
	e0xR5OHYOi7nW7CAKlzqY2xV1pIEk=; h=in-reply-to:references:to:from:
	subject:cc:date; d=arkamax.eu; b=R3DmXkrNARzL8qNP7HiRrcAjRNcApeCVUrn9y
	X3VWBY0F+6yOunm9GuxDIErsKS70Sods/wP5VQFnb98HUUz0THK2+Yo7R8NvDYmSYOMutc
	fv6ik2epS+korPkxGnJOazE2MAoXDBtKwEwmU739Dks+zYPdT7LgYUnl8iWYstlLWaejaq
	L1VUebB2Thrp8482xJ7mFLMMJq1b6ghzLaAh3cTuKC+w0t+EC3lmlEmSysJsWmNqoxAuY8
	b9HOfe/X2L/O7lX5PL0996gzi+X1cml0Nq1b0NG4pCs1PbbaRv6v0tj1xceb4zyqp8oGFl
	SycKCyzTOBPAwXPGkLu5XHDwQ==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 5d963a93 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 15:01:27 +0100 (CET)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 15:01:27 +0100
Message-Id: <DNG99HXT72DO.6E5NUVMZ9LG3@arkamax.eu>
Cc: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <gerencia@idkmanager.com>, <mlombard@arkamax.eu>, <stable@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
To: "Kenta Akagi" <kenta.akagi@linecorp.com>, "Christoph Hellwig"
 <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni"
 <kch@nvidia.com>, "Ibrahim Hashimov" <security@auditcode.ai>, "Keith Busch"
 <kbusch@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>

On Tue Dec 8, 2026 at 5:47 PM CET, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.
>
> The limit is unchanged at 4 MiB.
>
> Cc: stable@vger.kernel.org
> Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkm=
anager.com
> Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
> ---
> v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-1-kenta.akagi=
@linecorp.com/
> Changes from v2:
> - keep the "arbitrary limit" part
>
> v1: https://lore.kernel.org/linux-nvme/CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_Mf=
mxEFSXGvByjdMyrvQ@mail.gmail.com/
> Changes from v1:
> - Use SZ_4M based on review comments.
>   - This is mostly a resend of Alfonso's work, except the include placeme=
nt has
>     been adjusted so it can be backported cleanly to v6.12 and earlier.
> - Cc'ing stable for context on the subsequent commit.
> ---
>  drivers/nvme/target/tcp.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 8a2e0e056131..3a6ac459c583 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -5,6 +5,7 @@
>   */
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  #include <linux/module.h>
> +#include <linux/sizes.h>
>  #include <linux/init.h>
>  #include <linux/jiffies.h>
>  #include <linux/slab.h>
> @@ -24,7 +25,7 @@
>  #include "nvmet.h"
> =20
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> -#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
> +#define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
>  #define NVMET_TCP_BACKLOG 128
> =20
>  static int param_store_val(const char *str, int *val, int min, int max)

Reviewed-by: Maurizio Lombardi <mlombard@redhat.com>

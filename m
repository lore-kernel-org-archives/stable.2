Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.116.240.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915200;
	b=hksry0tJjM57kGWDS2/bNsTrVxPCSvmjI8mDTXlT0eg5qTQzWiWsheNomtIXkDcZ5602
	 X16HbhPTH5iSuXVkZItmZ1vi8c5NQQSvi6hwVTIdsfd0+fXBBXmqLlFHQS4rY37SQVi5t
	 RWRgqb3b4Zv9wyQZoPp5GC6kuJo5+pByhRqYM9dX9WV3O6KASdhVwHdjQXjA4gIiEFgIB
	 ummaCNlJTV2EJvGH5BT7S3sjzMiW3a0yv8+5wh3mn80Azlwx7BN9+ieGzeWVK8OR0l7oB
	 DHz1zxMAhHAr3Q7/d2KNHycEHQ45Og0G46JKi3e4odjZwL/3hhrRUycHs9hbqFB1OAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915200;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=SFNHMfKmQRh9FEZc2wEHW0q+s1GoyXxqf+BwKAUlFdE=;
	b=GgqPLLgXMj7wVFr6nnL/HCWzIFPCaTvzn2xkQ1zwfeoaNZZiVZwKbtBth7HUaTWJN376
	 Ik65nTCUw6P/28T03xfw81eVJeaa/7pfGnquOOaeF6HcUygBeq25m52tekOPiULT+/8xc
	 4IGTLd+hJE33SXRBN0as9/ERADnwUHryq3JzXLn5bCufYSQV9M8n2eBqUEipSbbQo+czU
	 w6Tn5xFEA1qz3HuBbXd9XBUJpLd5GpSLsjm6+8X0eaYzz0AToXFroJyJ/ezYnI8JligjI
	 wo+FdrMDMWABAwYNvHY2rJzC3s+7f2hD0UEkcZOSFyUHg38lyNZvohxeqrctWNOsZmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arkamax.eu;
	spf=pass smtp.mailfrom=arkamax.eu;
	dkim=pass header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=Numng0pf;
	arc=none smtp.remote-ip=128.116.240.228
Received: from arkamax.eu (128-116-240-228.dyn.eolo.it [128.116.240.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84516606A31A;
	Thu, 10 Dec 2026 15:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84516606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arkamax.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arkamax.eu header.i=@arkamax.eu header.a=rsa-sha256 header.s=mail1 header.b=Numng0pf
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; s=mail1; bh=/lCtYVD3hejYfR
	/SYUXn+CUx6VWAY20Ho+GjerDowxo=; h=in-reply-to:references:cc:to:from:
	subject:date; d=arkamax.eu; b=Numng0pf4LGFgRF3XiI38kST90MYQl2I2npUjr/s
	UjLCjqLH5rq90LKF4HhFwhVJyQQrnnfinbvIrXSV/vbvwX5pj9BptSYn1ETl/9rmQQM2oa
	NMANEH04qyZ2YB9rAkz1gTY8Rd+OetU3PPDXBzTxZA67Ijid+FitqoZZFqLEMVUbihMS+J
	y7o60HcnbEeAS39ehONjZwc4er3gjUFwT5DGTkd1c+io55uesgfbAcWeUeT0EpYyQN6taN
	nnPEjVZlJj8Xvvqpj5Q4deiNMALS7P+I12aM+aslLXdRgB9KZDdnUIaOkNXfz8VdcPY3KY
	hbZPmf+S1sEWqNS4iRqphA==
Received: from localhost (128-116-240-228.dyn.eolo.it [128.116.240.228])
	by arkamax.eu (OpenSMTPD) with ESMTPSA id 0d9b2165 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:06:30 +0100 (CET)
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
Date: Thu, 10 Dec 2026 16:06:29 +0100
Message-Id: <DNH59U3QT8G0.30ZN5ED8XLME8@arkamax.eu>
Subject: Re: [PATCH v3 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
From: "Maurizio Lombardi" <mlombard@arkamax.eu>
To: "Kenta Akagi" <kenta.akagi@linecorp.com>, "Christoph Hellwig"
 <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni"
 <kch@nvidia.com>, "Ibrahim Hashimov" <security@auditcode.ai>, "Keith Busch"
 <kbusch@kernel.org>
Cc: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <gerencia@idkmanager.com>, <mlombard@arkamax.eu>, <stable@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
 <20261208164713.9536-2-kenta.akagi@linecorp.com>
In-Reply-To: <20261208164713.9536-2-kenta.akagi@linecorp.com>

On Tue Dec 8, 2026 at 5:47 PM CET, Kenta Akagi wrote:
> Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
> command buffers") added a command-wide SGL length check before buffer
> allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
> currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
> PDU; it does not advertise a maximum command transfer size.
>
> However, nvmet-tcp does not provide get_mdts, so Identify Controller
> reports MDTS=3D0 (no maximum transfer size) by default. An initiator can
> therefore submit commands transferring more than 4 MiB, which the target
> rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.
>
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
> The existing allocation protection and per-PDU limits are unchanged.
>
> MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
> also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
> Match the advertised MDTS to this existing limit so initiators avoid
> submitting commands that the target rejects.
>
> MDTS enforcement remains a follow-up. Passthrough is unchanged:
> nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
> has been reproduced.
>
> Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating =
command buffers")
> Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
> Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager=
.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
> ---
> Changes from v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-=
2-kenta.akagi@linecorp.com/
> - Calculate NVMET_TCP_MAX_MDTS based on NVMET_TCP_MAXH2CDATA instead of h=
ardcoding it.
> - Add a comment explaining why MDTS is derived from NVMET_TCP_MAXH2CDATA.
>
> v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1L=
N=3D6fijovzT6E0H55w@mail.gmail.com/
> No changes from v1, except for the trailers.
> ---
>  drivers/nvme/target/tcp.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
>
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 3a6ac459c583..07e514180248 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -5,6 +5,7 @@
>   */
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  #include <linux/module.h>
> +#include <linux/log2.h>
>  #include <linux/sizes.h>
>  #include <linux/init.h>
>  #include <linux/jiffies.h>
> @@ -28,6 +29,15 @@
>  #define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
>  #define NVMET_TCP_BACKLOG 128
> =20
> +/*
> + * NVMe/TCP defines MAXH2CDATA as the maximum data length of an H2CData =
PDU.
> + * nvmet_tcp_map_data() also uses it to cap the whole command.
> + * For now, advertise this per-command limit in MDTS.
> + * This formula works as long as NVMET_TCP_MAXH2CDATA is a power of two
> + * above 4 KiB and CAP.MPSMIN stays 0.
> + */
> +#define NVMET_TCP_MAX_MDTS		(const_ilog2(NVMET_TCP_MAXH2CDATA) - 12)
> +
>  static int param_store_val(const char *str, int *val, int min, int max)
>  {
>  	int ret, new_val;
> @@ -2302,6 +2312,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvm=
et_ctrl *ctrl,
>  			(struct sockaddr *)&queue->sockaddr_peer);
>  }
> =20
> +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> +{
> +	return NVMET_TCP_MAX_MDTS;
> +}
> +
>  static const struct nvmet_fabrics_ops nvmet_tcp_ops =3D {
>  	.owner			=3D THIS_MODULE,
>  	.type			=3D NVMF_TRTYPE_TCP,
> @@ -2313,6 +2328,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops=
 =3D {
>  	.install_queue		=3D nvmet_tcp_install_queue,
>  	.disc_traddr		=3D nvmet_tcp_disc_port_addr,
>  	.host_traddr		=3D nvmet_tcp_host_port_addr,
> +	.get_mdts		=3D nvmet_tcp_get_mdts,
>  };
> =20
>  static int __init nvmet_tcp_init(void)

Reviewed-by: Maurizio Lombardi <mlombard@redhat.com>

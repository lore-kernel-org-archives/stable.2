Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039087;
	b=wNRuaP/8qgYkCV4byzjwNS7tD3qCb5jNgPeVJ+Grta5RaKit+krwEklh4eeWeLssCVGb
	 gzd2AXQOexB7PIdyVRQQy+k0qmnCbVGybbFuJ7PszVTry9GAHjv6DQwUf9OWCr1vT0p4+
	 zSLvFuhz5bWz9SJYrnbSJQq33xZZ/0q68bZeEp/7Plv+UfFKwOZQhmP1vraxWxVvbfiOw
	 KcTCJY3SD82N/SankmYyqiG1YBROrTNX/F2TSmbeH22HZioLKls/e5smvHlVl7MNFj1Nh
	 YShirFnHDMCAvLaZPEHY4Z+hQGfYHVK0gNNffUoNYJRbfPYdZz4xlJy6abruuEfpdEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039087;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=eolwls5oWYs8aqDM+61xuqfPhIW+Y79iqI/59AGp7HI=;
	b=iR7GQk/691MwnGSODY5gSIy15Iw6YCriopJbRAFIhx92lk8cNVqvZqygM5y3TA5e2fRn
	 9Y5SPUBdPc+2dPsGZX9Zak9hxIiSkONfuk4ultSlVxUphyk4RClDC8H3jDt9jzkVuzo7k
	 H7bSxmdtN/Tno2epwDyPS7FizbX5f1y3PIIJgw67XQfDMHSFj2cXMkldsBJ0YGeJxsrDd
	 XPUsTxiTamzNASPAlmlsu+mCRPao7/y/13N4eKp4YpJwODoVbTNpi9LdG9tKjYzexZm12
	 gW5Nbr2gkD9/aBOFK9YcmbBjqyLXwThcCQ8h2uUYHfznAAHbFuGGc/+qubps2D0CJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CyIWq7ec;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D28606A33A;
	Wed, 23 Dec 2026 15:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D28606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CyIWq7ec
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 485EC1A1BBC;
	Wed, 23 Dec 2026 15:18:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 141A36088F;
	Wed, 23 Dec 2026 15:18:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EEF73103C1210;
	Wed, 23 Dec 2026 16:18:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798039084; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eolwls5oWYs8aqDM+61xuqfPhIW+Y79iqI/59AGp7HI=;
	b=CyIWq7ec8PRhbajm0Qq+Qvft7cthfr4BaIwd1thO5bULJuEzGaF/y38EWAPvqKZB8OVaqB
	53PYHwR6NzyzDN4NEWCaIPjEiLkWbbCnLQfo8zpj2hhvhbgscxOxwn0DqLxK69zjdqRaYF
	3cFan8Cf0/Hk/CZJtWp0ldPWvAymS/Pc7lFCe4wngEFQ4hDpr+DH/xfuzjJjry8ajA/RJh
	+d8xjjEtIoNKu+jYiv2CLpHEStoob0+437XgqDw7LPuneEZ0fQ4pF2iA11icoNG/NELw8S
	Fe44Jcci1WBVpZFnD5fWBxPmSlos0i8b6LWW2O3Az6DvgbwP32X0KAnMiB4ySg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  stable@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
In-Reply-To: <20261223070729.105593-1-zihengw03@163.com> (Ziheng Wei's message
	of "Wed, 23 Dec 2026 15:07:29 +0800")
References: <20261223070729.105593-1-zihengw03@163.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 23 Dec 2026 16:17:59 +0100
Message-ID: <87ld5g58m0.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

> -		const struct nand_sdr_timings *sdr =3D
> -			nand_get_sdr_timings(nand_get_interface_config(chip));
> +		const struct nand_interface_config *conf =3D
> +			nand_get_interface_config(chip);
> +		bool nvddr =3D nand_interface_is_nvddr(conf);
>  		struct nand_op_instr instrs[] =3D {
>  			NAND_OP_CMD(TOSHIBA_NAND_CMD_ECC_STATUS_READ,
> -				    PSEC_TO_NSEC(sdr->tADL_min)),
> -			NAND_OP_8BIT_DATA_IN(chip->ecc.steps, ecc_status, 0),
> +				    NAND_COMMON_TIMING_NS(conf, tADL_min)),
> +			NAND_OP_8BIT_DATA_IN(0, status_buf, 0),
>  		};
>  		struct nand_operation op =3D NAND_OPERATION(chip->cur_cs, instrs);
> +		int i, ret;
> +
> +		if (!status_buf || chip->ecc.steps <=3D 0 ||
> +		    chip->ecc.steps > TOSHIBA_NAND_MAX_ECC_STEPS)
> +			return -EOPNOTSUPP;

None of these conditions can happen at this stage. They are
redundant. If it's not too early you can check them in the init, once,
but even there I don't believe it is relevant.

> +		/* ECC status bytes are received twice in NV-DDR mode */
> +		instrs[1].ctx.data.len =3D nvddr ? chip->ecc.steps * 2 :
> +						 chip->ecc.steps;
> +
> +		ret =3D nand_exec_op(chip, &op);
> +		if (ret)
> +			return ret;

Thanks,
Miqu=C3=A8l

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061435;
	b=oi5S0Z+dn/78c2bJkG+SdUQSnaBu7iEJYEHyrEYjlp3SlzeBbjoITUNTsauuigYBRPnA
	 KR83VMc1VRce+yo6odttGUwRNFe4obQnVfdXnDYZKi7qwlrp/EiGNTvg9mxeuE43NqhAs
	 kD/HuSFn+cycJ6f2wVGZl+z8VgY5f5Gl0qrTN//oS3ia8n8vMYQzimNwRiutdBUFZ8fmk
	 3PV4jYmu4e9jwu5YWOLLmUEvqGAW72yGYhv2Fm9vxlZON7TmdZx4ekoNd1I6J++Mt0RMy
	 DCILzYEEy4Q+PMvgUs8jlmWOTi7AZjgH+XMByEKP1XIyQSGMBJv5vmuWPoiO4Cr0huQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061435;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=u5ZSLKGl6ub0nXszZF9VUiW0f2PVRWiCd+QV64uD+5A=;
	b=jaGd3zxcdhlghKil/maWzRwfMAlkCPhEUXMEzsrM+rdB49yXGnr8c3mMLcWwlyJ69KGw
	 hlwlARKrBZTKfobWqD3LX87pvbG1kgiQ5zony0W91/C2DICToeX6QloFJHXYEGnnRAfSH
	 Wo8ObmIvPlubKtfJJn73qP2FaECG/OT9bo/GIFIKVqEnr41SpUhocDJoPM1zEIwcO5qjk
	 1eYSNQv81U9rH79FCEE26jA8OZofMTss1s6cGWRtQzlG91/tMkY3fe8XWNwecCIDr+q44
	 hyRxEJ6GqIPe6lqCLIA7zFEuGO1xoD3cPemw2jW/NI57iys/51kM3wrR7gmUryQHiOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex0I6kBQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D728606A31A;
	Sat, 12 Dec 2026 07:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex0I6kBQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEBCE1F00936;
	Sat, 12 Dec 2026 07:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061434;
	bh=u5ZSLKGl6ub0nXszZF9VUiW0f2PVRWiCd+QV64uD+5A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ex0I6kBQn3MxoRzXnrKvgFA1SefBk/E6Y4ArsMf7usSMEofEcl1i6pZrRPjo46bRX
	 KBRz/DUJJdLvdEbkYorvnMNa7vIEeoqieaMRBcCuwnAqPW5qzIBFv6NqHFMwjj4BZY
	 JiD4U63l8P9ulNPdhGvPY/U5ZONwvVAZfYVjtykqo4v49ivBVHsoVz03QobB90oc7m
	 yKS5oOcThCDj3eeYIPVvvpwy25LfkhilROgk1B8NKWGtjxOqHVg8x2pOJX/UUt+oW/
	 DmAYVrWMkqE0VMcIfTxoDhcf+y6VGKkbdZ6Cz1q3o1K1B5JWn9jysUwT9KFXWDwO7J
	 RpfSHm7+HbLOA==
Message-ID: <130ee037-73cd-4b40-9948-47bd65c5cdda@kernel.org>
Date: Sat, 12 Dec 2026 08:43:49 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] i2c: cpm: request the IRQ after mapping the registers
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Jochen Friedrich
 <jochen@scram.de>, Andi Shyti <andi.shyti@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261212034723.2882734-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261212034723.2882734-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 12/12/2026 à 04:47, Yuanfu Xie a écrit :
> [Vous ne recevez pas souvent de courriers de yuanfuxie@stu.pku.edu.cn. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> cpm_i2c_setup() calls request_irq() at drivers/i2c/busses/i2c-cpm.c:442
> before cpm->i2c_reg is assigned at :486, while the handler dereferences
> it: cpm_i2c_interrupt() loads cpm->i2c_reg at :125 and reads
> in_8(&i2c_reg->i2cer) at :128, an access to offset 0x10.
> 
> The line is not left masked by request_irq().  __setup_irq() runs
> irq_startup() at kernel/irq/manage.c:1773 unless IRQF_NO_AUTOEN is set,
> which on the CPM1 PIC ends in cpm_unmask_irq() setting the vector's
> mask bit back (arch/powerpc/platforms/8xx/cpm1-ic.c:26-32), and installs
> the action at :1796 before returning.  cpm comes from kzalloc_obj(), so
> cpm->i2c_reg is NULL throughout the window between :442 and :486.  An
> I2C interrupt that is pending or arrives inside that window reaches
> cpm_i2c_interrupt(), which has no NULL check on the pointer, and the
> read at NULL + 0x10 faults in interrupt context.
> 
> Request the interrupt at the end of cpm_i2c_setup(), after the parameter
> RAM setup, the register mapping and the writes that clear i2cmr and
> i2cer.  Everything request_irq() needs is already set up at that point:
> cpm->irq, cpm->adap and cpm->i2c_wait are ready earlier in the function.
> As the request is now the last step, the two failure paths above it have
> no interrupt to release and return directly, a failed request goes to
> out_muram so the mURAM/DPRAM buffer allocated before it is released, and
> the out_irq label is removed.
> 
> With the unmodified driver, the fault reads:
> 
>    BUG: kernel NULL pointer dereference, address: 0000000000000010
>    #PF: supervisor read access in kernel mode
>    Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>    CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>    RIP: 0010:cpm_i2c_interrupt+0x38/0x70 [i2c_cpm_driver]
>    RAX: 0000000000000010 RBX: ffff88800bce8000 RCX: ffffffffc001006d
>    CR2: 0000000000000010
>    Call Trace:
>     <IRQ>
>     __handle_irq_event_percpu+0x115/0x430
>     handle_irq_event+0x59/0xc0
>     handle_level_irq+0x120/0x250
>     </IRQ>
> 
> RAX holds the NULL pointer plus 0x10, the offset of i2cer in struct
> i2c_reg, and CR2 matches it.
> 
> Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Not sure it is worth giving line numbers in the commit message, I think 
giving the name of functions is good enough, line numbers reduce the 
readability of the message.

Nevertheless,

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
>   drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
>   1 file changed, 9 insertions(+), 14 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
> driver was built from an unmodified v7.3 source file; on x86_64 the
> PowerPC MMIO accessors were mapped to the generic raw helpers, and the
> device came from a synthetic "fsl,cpm1-i2c" node with a fake IRQ
> domain.  A kretprobe held request_irq() for 3 s and a test module
> injected the I2C interrupt in that window: the unmodified driver
> reported the oops above in 5 of 5 runs.  With this patch applied the
> same test gave no report in 3 of 3 runs and the probe completed.
> checkpatch --strict is clean, and the patch applies to master
> b3b75d4f18c4.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/i2c/busses/i2c-cpm.c b/drivers/i2c/busses/i2c-cpm.c
> index 2cb6a233d313..4ccc5dd79ef2 100644
> --- a/drivers/i2c/busses/i2c-cpm.c
> +++ b/drivers/i2c/busses/i2c-cpm.c
> @@ -438,18 +438,10 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
>          if (!cpm->irq)
>                  return -EINVAL;
> 
> -       /* Install interrupt handler. */
> -       ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
> -                         &cpm->adap);
> -       if (ret)
> -               return ret;
> -
>          /* I2C parameter RAM */
>          i2c_base = of_iomap(ofdev->dev.of_node, 1);
> -       if (i2c_base == NULL) {
> -               ret = -EINVAL;
> -               goto out_irq;
> -       }
> +       if (!i2c_base)
> +               return -EINVAL;
> 
>          if (of_device_is_compatible(ofdev->dev.of_node, "fsl,cpm1-i2c")) {
> 
> @@ -478,8 +470,7 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
> 
>          } else {
>                  iounmap(i2c_base);
> -               ret = -EINVAL;
> -               goto out_irq;
> +               return -EINVAL;
>          }
> 
>          /* I2C control/status registers */
> @@ -576,6 +567,12 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
>          out_8(&cpm->i2c_reg->i2cmr, 0);
>          out_8(&cpm->i2c_reg->i2cer, 0xff);
> 
> +       /* Install interrupt handler. */
> +       ret = request_irq(cpm->irq, cpm_i2c_interrupt, 0, "cpm_i2c",
> +                         &cpm->adap);

This could probably fit on a single line.

> +       if (ret)
> +               goto out_muram;
> +
>          return 0;
> 
>   out_muram:
> @@ -595,8 +592,6 @@ out_ram:
>                  iounmap(cpm->i2c_ram);
>          if (cpm->version == 2)
>                  cpm_muram_free(cpm->i2c_addr);
> -out_irq:
> -       free_irq(cpm->irq, &cpm->adap);
>          return ret;
>   }
> 
> --
> 2.43.0
> 
> 


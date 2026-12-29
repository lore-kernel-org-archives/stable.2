Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798563460;
	b=FjBstKBQ4lAUSXmKOgFi2ZCH1a53u1A2htG6R1oIBC5wTWcwLWrmpdfqHkkwsk72ndUn
	 RMwexY/cRupZQPyM0LqvejXW4k/xwXZqXbP42Yi1jOleVQYzNGz1xp+3f/W9titTFZRde
	 6XdV0ZTQhrpUFyFnxP+aSfAMoOJ+xnWel9MmdTbSGIzouF35jIEjzPwY0ti+3ZRyQ7l5n
	 jkEClfb+0JhJoAnlaRkGMzmsT6ui1by8xPgVM3ajzFoGJ+LtITaIBU7cC74i1jZuxjeRH
	 sTVx5P6umSCcsmP39lcCqSXZZYklZwvAmQaiUIQHsV/PGoflN4lJ/1kH3BTg3ghvzag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
	b=ZaYj0AzWkyOYlGhLkTKxijPyID7Iyu0ZjkWd9zXIhul3O90BYmoRNE/Fyy8sRvKNF36k
	 N3BoER3569wCTs232FZRrsUu1zG5PqygQGUpQM4oVnIC1LpJ476JXtiIyzMGA4GeRlDXH
	 wLBAOF1+bGAUCJVxpIq7q3nKBiTcbpe4RWQraGu5DjpgDmHB+LvSzDCQ2N3t44LqsqFj7
	 GoiiCTYra/gLjebVtPeScGlclQCJtjcZwdKdDcQKcV1EBrM8u3uRD+6kOqhslveTv7tTS
	 oQg6wFKiRkLaKEm/V6gCR1u36lypxoISSxWP4jjL7C1xGbsl9WONPVGFoF/7WH8fxAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks+rCq4Q;
	arc=fail smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E482606A68A
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E482606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ks+rCq4Q
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6825c5a39edso1807915d50.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:57:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798563459; cv=none;
        d=google.com; s=arc-20260327;
        b=XL47g16oRG97CwGnH4ismeHycf5h69KC+F8Mulzm9JH3pBliKxIY/9Aj+Xnhf7RSMM
         Ekzm7jH7l/OvqM72HZo/jgTkVozuBiYGlox+GYKW36J/D6eyrDZq+hmZyUQggtwXQcIW
         Jxh6ciQr1p+ON+H3yHLnRMaklsY3j65JlGOqFvplj3KdmcRSkSOaSCRHtdXM9cvd/YIS
         tPPJg+VfVXC3jBq2L7Al9RgPs7B8Mz6G/JvibvuB7p9zGgh0mFnD+9DMZ7pN9cNE9f3I
         oBSE8E8Azxde8eL+cir8qnbCg1Z+vU6MOfuz1Vl2SjfUZXWjp7TBL+tXGUAf798FSbfq
         oNIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        fh=GYRY4uK4WL/RFeFw9P3Blf+Y586/k1hoWxjaLoP/lI0=;
        b=kV3Kl1IZTiTw15KEw906mnO5e/4tpupu2o5yuaQjyDmyRrjGIRtR/Ly2JyC1IVuXYi
         Eay/Vju6sW8T8wq61rREK7Dp4AWoOQQrZWoscDPzhL8elY8wF04QURc4tUwzc/HYg3H1
         Z6A8n4mnPGKddlA7Yt/Te2j1wnPGrvS4BL7ulTP6KorOQrXMnqEIkWP2q0tYNnDPFgzF
         YKtVn8gjoko/Zh+OisAA+EIgtUeBoPV3HNvZlxVD+yvoqSXemOgwTof03yYUpwGijeI+
         p8sZfQlW8jf4euv/wnOHtkONzVBhJIO9dyfv4nbsb+hJDaQ1gvmWahBmTySCCLUYZOzN
         fiUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563459; x=1799168259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=ks+rCq4QEwoSDz3zjRnfoBBU3aGgc6L/nnTEQ1zXD2aarA4uL+9MTiHZd26ahqvLEi
         uY/OafZ0w+wzv5sZfwLU3OHouiQC8tyBKXlQrq6Q7s4sWvhHWJqVdfBI7VKOitU5V34A
         Y2gB8+7lNW2rPDalSgXUJ7IywOxieszjHjvIEf59+h+MsVALXUo3iXk5fNB3sYfuDiek
         CXwZUCu3qdm9rhIC1YLvG+CvQx28DvklqaJl7v17Cqhvj6TxXv8I3zG2fXUhbeUvcp+K
         OYMLv3KSTunwSLC961DSICMdDLDbZB9YcwPSSi4uCrQ6D417ySbJTdg1H3XdEl0JsYYg
         cmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563459; x=1799168259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zc/NbFAwQdSo8OCwMnT0d8nPGqErPNOQDHZnc0JDJTc=;
        b=Yg1DKqGFRXdBuqqxEN+AO6DP4Hj7R5Nkxl7675bg7h9J6y35cQKaSmlOSZ9+s5gzaE
         /aV3x7fB6V6Tkj2pGPt7Q/4f5PliOgD6eWxZqxVLZOO6T4R6ug1NUSPmO6w5QwxPWG2F
         X+cAQj7HVtwN/nhULzvM/a2ZYm7oMwClnxGzTX8RiKhFAcsJIh60wNIwikjH1xLR5FOK
         2tLLp5fKGydLFwTSRJb8TTSdlCCDMIziiwcu05AnBLWLjYPcXyTkOVlgj7bQ0bcMLt6A
         kAqxfeT+1Lc3tLI9cJBA7rjptgNqAGkm2WWr56Ma47r0hKg93QFlKnVOfL+6wt3qt29V
         kHSw==
X-Forwarded-Encrypted: i=1; AL+hErGS18zzEMOY71kfnPD0Hs8Bmx7UmDRGg9dcIEXCMEiYIyf850uaqgzPGAJTIGsVHIODUjppwRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTy++bO5vwXKH2QqhlSeqyL3k8p2hvkT2+Eiy+ASKzsWQCElsP
	+t1wfdZaWb1K7yVikiY4zavlYCBu8f9aXaI9TIHe/oyTMdPbY33uGW6zB0WjAIZTiaCz+u3kSty
	i+7NsXPhO8wmJTONkuu7gF9yLsqK+qxY=
X-Gm-Gg: AZFdTZd/ZNN0JvjgFH4yT0gRdG07hIt7rwjJP2JEhIH7bp3AWDEG+/sT084JWwn+I1o
	eZJQ9u9pdcIemKqN4hH6PTupQt1c0HIPXBf93VGrjbhaw8SZOhEJpAvoLzXA2Hq46tBMRPB6hqa
	YSsmmwlCJp52S0dJGJeIIKqbhkMtXqzosb+pIEOvfE7llIs29aYQlGFeWusGzTevK2eKOh8fOjN
	K2x0BqVPYm9V+7Z24ojbRnlR2kq6B2H6RR4Eb2b7jjWxSWWNP4IaXsl8Xh3h2P5xQiBCe/udPFK
	G0bvkHMwCUEBmfvVbM4hFFQkiw35iqFX9VKz+l5/PyKHGExM0QkRa9YluSbJel3v2EsKdvBJ6/w
	R/hQZb5Oh6sSAQe0a1eAgHqWhteClP2VrWEmNdBQqW5NbkP5JJhP+mraiShnzHtqJGbRe176PDw
	bmbze1OPjqJ7dbX/0=
X-Received: by 2002:a05:690e:190d:b0:67b:f935:8639 with SMTP id
 956f58d0204a3-6820eb71ab0mr8395052d50.63.1798563459063; Tue, 29 Dec 2026
 08:57:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228174911.1571684-3-bestswngs@gmail.com> <azPNKQGfRZ9D6_0T@kernel.org>
In-Reply-To: <azPNKQGfRZ9D6_0T@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 00:57:02 +0800
X-Gm-Features: Aa3M54q6MGc5TKl35AGj3gjNTAzUrLggjFZQ__JEvgw-hMB2pkXExoAtsN-Lpso
Message-ID: <CANgPUi0BDDOhREfR5MM-giPCOvpQMF826qsHoDAnuKyn4jYprA@mail.gmail.com>
Subject: Re: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:09=E2=80=AFPM Jarkko Sakkinen <jarkko@kernel.org=
> wrote:
>
> On Mon, Dec 28, 2026 at 09:49:13AM -0800, Weiming Shi wrote:
> > tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), an=
d
> > calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
> > VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
> > completion after ibmvtpm_reset_crq() re-registers the queue across
> > kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:
> >
> >   BUG: Kernel NULL pointer dereference on read at 0x00000000
> >   Oops: Kernel access of bad area, sig: 11 [#1]
> >   NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kerne=
l/sched/wait.c:153)
> >   Call Trace:
> >    ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/t=
pm/tpm_ibmvtpm.c:579)
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
>
> What should I make out of this comment and/or take it into account?
>
> You did not read the code?
>
> Br, Jarkko
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > Changes in v2:
> > - Trim the backtrace in the commit message down to ibmvtpm_interrupt()
> >   as suggested by Jarkko.
> >
> > v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.=
com
> >
> >  drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
> >  1 file changed, 2 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmv=
tpm.c
> > index 51c7e2add3d2..08efc48a5a5c 100644
> > --- a/drivers/char/tpm/tpm_ibmvtpm.c
> > +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> > @@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_de=
v,
> >       }
> >
> >       crq_q->num_entry =3D CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
> > +     crq_q->index =3D 0;
> >       init_waitqueue_head(&crq_q->wq);
> > +     init_waitqueue_head(&ibmvtpm->wq);
> >       ibmvtpm->crq_dma_handle =3D dma_map_single(dev, crq_q->crq_addr,
> >                                                CRQ_RES_BUF_SIZE,
> >                                                DMA_BIDIRECTIONAL);
> > @@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_d=
ev,
> >               goto init_irq_cleanup;
> >       }
> >
> > -     init_waitqueue_head(&ibmvtpm->wq);
> > -
> > -     crq_q->index =3D 0;
> > -
> >       dev_set_drvdata(&chip->dev, ibmvtpm);
> >
> >       spin_lock_init(&ibmvtpm->rtce_lock);
> >
> > base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> > --
> > 2.56.1
> >

Hi Jarkko,

I did read the code, and reproduced and tested the fix in QEMU.

Because Documentation/process/generated-content.rst asks to disclose
tool assistance, I added that note: an LLM helped spot the init-order
bug and draft the changelog.

Let me know if you prefer I reword or drop that line in v3.

Thanks,
Weiming

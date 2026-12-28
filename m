Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479858;
	b=026AeSXYGJPC6WFEJoOHTY6v8sy/vHvsXE8Ir9AJhRqLpDu+tUXjjZ4vUiBpvk5rxC5f
	 zp6MOzSR91pBsfjc5zKoAkhXzQdnNxBso80PXfH4U5RTDCEEZ6InP86lJ+wK0m2v1gn+/
	 qiTpQo6RiNke9SjkL32Wd9wKe7PQ/r7ibUFQV1kboiHNeqOcUFy0nzhbk2mmYQ1LMt7R9
	 emCvQW3MdOhFB9BMDEkZz2Qip4ZrNUWk2yiWvfsuY71NnXNBHfyzAw0Hm7RUlmqcw5/aX
	 cDluLoRd3I48MPFREhYACkddzeKTyj4t7VAg1I2HRFRp0v1VUojbB5Y74+iZUd34FPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
	b=beqL63kFZcEvjxWOOk6OywwzJs/QFvfQrbyP56udKhkg9z10kzewskfKOrxERQWglctV
	 CvAHBfQLxJayodBGLRC1cvnv5dq20So7tNn2AA/qSmMR5JF/h7KY3XZs07Za2M1QnXWUr
	 KAFY6zNuqRoQHqBuD+4hssiD8YOEWr+SpDB1g+n1Ps5kq2+vRW1Cprf0/AVFV4JiDHvwK
	 +dAQ2VOoTsekCoc9R02IjsdvaxJEB+ov+ovwopt0llBsF5idzLlDH36F/3YcfZespufNN
	 w87WE2o84B/O8aoYGQq137mNbg43k5v3nlj6jTa55DTOd+70hC5zDy76P4DtmnJqrBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gb/blMYc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261B9606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gb/blMYc
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b91030a189so45779427b3.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:44:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798479857; cv=none;
        d=google.com; s=arc-20260327;
        b=HD36eSEGOkarHUO7Y82uV8zxq3fSWNoKAF6XIHgd0Ofsgzv+9l4Fh7A2P/Er0JXPms
         vwbJZZIHYN9GExtAlMP3sxpk3nG0shZ96fqR6CE06np5CBqTRFKnF2GFwaXRaqo6jxn9
         1xbmFFYCAsaAiOrBTbWeuFewS5fGFMUiZYdLJNXhKl/buAuDPn2Y+G9zBC8nUF5aBcYS
         ZVTbF2YKb/7WFw3sWbYX5lq5K3XUGRw8ZouitIPY6hCRwn/lhkOmCUy7EFTbVE4CDEZJ
         N3dbh+Fw0eqJiPjVO6FZFqM3WJQH2LrtjYchcPJIrwwz6AyCW3MqLE99W++we2+F09lk
         PB9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        fh=1N0FJ3WzHuwTyprXobSJXivRwvRxxYXh/GQ1imCT6K4=;
        b=XTIT1q+FosT2D19twSP2xMu/jtDi6kkthjxmB/WhqrJXy8P1pFamaVAToZ4B+LqYj6
         uugOFZKg2DjlHGy5wdlai/7IDtVpbIgnlvyxvacCpEy8xVqIBb70MPZKMnoYjWp9rR5u
         tcHMinhJnGKiJPLDlbiiSnv3bPaJ7IuHSDswTIE6GUn/jndylQL7p/KWTpFFdpx/oSnt
         4X2DXorep7A7OECmbkgb35iCsPVs8PyoSFzt/yXconbMZrh3GctsjIPduDZ737BuuiD/
         Dj1C1dfPAcaIEjsGroVJggAC0iHOTpNmVFIGNQC90IUXISyGtJ/B1vFFTUJeFejq9NHc
         t3bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479857; x=1799084657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=gb/blMYc4RuYbMXl98okdEZR1TYjyyrh6N3WeHracZNpJDY4AKv66TlWTmOebEAANi
         0+zwi1kRdP8VwuLv9FCq8DB4T+LypNe21j7/yZEHj3XHOvokNFhbwTZP4QBZ7Fhx5G3t
         NEJp7Kb+fsARtLA8RTndp01sRpLsE2B4WxwWj3YgWYwEmv34bkyGyUiZnsPWM6rXZCzH
         7P1F5+Hs0Mpil89oRK1iDmTG/yi/W2tv9vJkE7Dq5fPjECcgvQuOiZGnaITtCUHKpUUu
         2rEBDlzJXwTOwTUn/L9XIIknfX7+dg6qXpgGyUQaBdQdh5rhKGxC/UNB09wkpwE/W+J5
         7azQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479857; x=1799084657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Df4W9l641cDaEqCQ/drabkrPhDWf9K/ES1W5B38b36w=;
        b=1BOKM8AdZkam3WA9WERcqHwXKBLU/zTPFaogG8f9ZKrj9oGmQFQPHW0RYPvGBhK9m8
         M2QyewS8wVEMf56Rtz8O7G54Azk8QrNYoqL85EDc0vqIozAO/q1C5EzqS1uk976Oy0MP
         xZvMb7u3+9HXBfI/IBQfSJGQEPYVRR7Jg71mxzo3Grf+jAhfgUzbK3M/Vmp5PS8mROmJ
         9P1hOV6s7Ta0oNakamOnoraeqZBe395v4QMrP10zpNATL7rWmMgyP6hXi5QN4FDxscSe
         rIJ+VnQA5qJuPEJp+UgdDNHVjk42+1A32C3FQ6TRVEfVvw/j7FQOnXyCOTy/n5++DUmS
         BSeg==
X-Forwarded-Encrypted: i=1; AL+hErFrkXAZiXOuvMuz7gC2V5gSznuzaCOpkDe6clw9eDkKkIaFee3uCj2GMTV2+YzreDseujkda5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRPq46h3oRoP5nswMoFYG46nCcBgsUseBmvMULAPxkSkrYhL8Q
	EJ1FkwvkhHSM7t5nQ9VghaUCyQVa2YovIDJbm01v7AgOnP4p+Lmw6dt2VwBagAevcTZP7VOwcdP
	7xeGit8nYqKGyC85MrP3fqlJF4eP1Zus=
X-Gm-Gg: AZFdTZckY9e1jfAeUJnvEqu2FEEnDR93F+G6zYJ24iwBy7G55FWZ3sTp5tME5f4Olaf
	O7ayfiN+pE4jqy1A8LCF0sCMXviL/RhzBpnvyDbgsjAbd3EctTE0PrGoVQDeq28aKv4J6vm+lBq
	9ZbGx1QgK+7iHeAG64jokIUrcaxAsmA4CveklLqzQ/eHAGSnmzKgUmwgFJpsT5KZXFIiAMqHVSQ
	PpUxMf+QjZOxs8toHRBozu+PIShEJyKR+DkeUPMp6f5epXSwfXAlz0Nd8nQzq8aB4b4sfUPibiH
	kVbqmFZt5sOXiT6kXw+hz+LK/pQqH17HdSxJhYnrpcxuiqLpsCx8y1aojdxyS6QudxyWf1QYZT1
	TuqrO7woRBx3iimU9iSmDkSZfjbHOQlmWHx9X2ewVhXZfyXELrZ7/Ey7gbZfjKmeXQdU0loSld2
	SjsxbwT0xVd6CBf5A=
X-Received: by 2002:a05:690c:c511:b0:8b9:3d8c:bc07 with SMTP id
 00721157ae682-8b93d8cbd1amr44397957b3.8.1798479856866; Mon, 28 Dec 2026
 09:44:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217184504.3315792-3-bestswngs@gmail.com> <ayrdK_V5BGsc-SIc@kernel.org>
In-Reply-To: <ayrdK_V5BGsc-SIc@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 29 Dec 2026 01:43:39 +0800
X-Gm-Features: Aa3M54oGiPwYhZ_QmcCYR7fcw-whFeIXKpDpJZ06zJu96K3d3d7d1zLHDaGVeG4
Message-ID: <CANgPUi3oqeszj2o6E49E6nxWPTtrU4222yX2Kfa=QFc92_dzBA@mail.gmail.com>
Subject: Re: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Peter Huewe <peterhuewe@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, linux-integrity@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:27=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Thu, Dec 17, 2026 at 10:45:06AM -0800, Weiming Shi wrote:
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
>
> I guess this would be enough, or?
>
> >    __handle_irq_event_percpu (kernel/irq/handle.c:209)
> >    handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
> >    handle_fasteoi_irq (kernel/irq/chip.c:768)
> >    generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c=
:687 kernel/irq/irqdesc.c:702)
> >    __do_irq (arch/powerpc/kernel/irq.c:259)
> >    do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 =
arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
> >    hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S=
:1652)
> >    ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/ps=
eries/hvCall.S:126)
> >    LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712=
)
> >    tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
> >    vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
> >    really_probe (drivers/base/dd.c:707)
> >    __driver_probe_device (drivers/base/dd.c:869)
> >    device_driver_attach (drivers/base/dd.c:1211)
> >    bind_store (drivers/base/bus.c:267)
> >    drv_attr_store (drivers/base/bus.c:125)
> >    sysfs_kf_write (fs/sysfs/file.c:145)
> >    kernfs_fop_write_iter (fs/kernfs/file.c:351)
> >    vfs_write (fs/read_write.c:575 fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    system_call_exception (arch/powerpc/kernel/syscall.c:42)
> >    system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
> >   Kernel panic - not syncing: Aiee, killing interrupt handler!
> >
> > Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> > registering the CRQ, which also avoids resetting crq_q->index after an
> > early interrupt advances it.
> >
> > This change was developed with assistance from an LLM.
> >
> > Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to suppor=
t IBM vTPM")
> > Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> > Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > Cc: stable@vger.kernel.org
> > ---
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
>
> Br, Jarkko"

Hi Jarkko,

It looks good and should be enough.
Sorry, too late. I'll send v2.

Best regards,
Weiming Shi

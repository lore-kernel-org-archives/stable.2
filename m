Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797566693;
	b=bT7XTRM/k3xbcomeuPsXtFZ4TLsAbqur9wlp/bzGk+kliAryOm+GdcXE/6yu29F4J2/w
	 nqMGGXTY1hW5/6W2UdggaG0VbalrpHUJPhYEUe4wtTC7MHDUJ27ucPi38TF3XRetKIxLx
	 dBOMklTecRQDSUXeqJP2iSkA2zIXCRU8SbihCO+Da1zRjH6IJQ4zGbLhpcgxnUCCy6taU
	 CKgatfkc9PPdvS4FPB6We3LJGhpJEDwMez7Ct5p5Aea2kWkmmShQ90pvC3R1Dc83VFLa+
	 Vn8L0ozeuO2xV+SKidIVVDgd2cmuzuwWZ70r0mvbLyz9ShGRFejXqNKoWaf15vJUNNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
	b=deqHEUVA9PeOSstv7ZmzZWgwvPkVzrWT8OPyA3+g9VVw2U5SBFAwHyCA/PLzNaXyPPVp
	 k6XnlIUnwCfwUY/wfHAQwXZZ5U9MbjW3RiNDz5FI+tQ4RCHGRKIcU2eDqPOhIUIbA7koS
	 PjoWPCD+7eK+ozycJrxJhRUTRuCp/fUX27ot7BmKANqbb12uEsxXeY8bHYBm6UcDVjQxm
	 lZLc0+k2hK1FSmlOxu6qL59DrzblHyithTGnc7ZG3Lu65d8aFxxMoy5nj+Qa4/1neHss9
	 Lrf55zfnhcoNZvfmkmG7ooSKD+iYytTrGPSOasavnA5gDlkjRVUmqKA2VGc+aAvTv5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DM1ISvpt;
	arc=fail smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DC2606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DC2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DM1ISvpt
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so947451f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:04:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566691; cv=none;
        d=google.com; s=arc-20260327;
        b=inYaiEY6XqPugrwNrdB8hDjr25ZIQexL2TNtOFuf+MLCHrb08RbuFJr4cWeAyFIIWt
         N/emOQ1j289ABeK0BRYWbzZ6ooQUP02ixfCX1bF4wL8zrfGsoP4BY0Bv9CFL4bliOCfh
         dbcCvK7cPC9njRPPBO+3cM37eZNLdLKkbKdMzmv+alf7Ytd2ZVPu7rGQ+LSpGRuBmDXp
         WoYvWUvZsWhdz5Ok6Z24tSlxv9MhP7JOi3naqjhZst832gK0ABpvq62sFQlGHVDk+ruQ
         Sp3QRaKLoDNMRvO3iaDvOxDc94C1MvXIZX0sOW5n55VIMeKDUbtW6Q7FE8IQ2Sh2Bv4a
         ekJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        fh=wyN9WT+eAmM3AWo7+AHSptFJWFYsMXAchq6L8v0hVHk=;
        b=sdnucKaquBU4vAfmamIkB5SF9Lmy0gmW1NrO/xpgUxAqMGguFUs1n1EGMAcoBt47ei
         os9yDaU4GWlR1o8mb+8c/VKtZ+IlM6wOu5E9W95NgJ+2cA6QUhFcn4Ho7U6R99v6CBTR
         8eTYI6NcL41j+4N7+vIAyoekcmzEqcRnztUkyrLDB1vGlD13fg+0OlaAOoKJZeiKt18G
         xvaXXMwmXA+TXozxi9CQKriJTZc2bqfITXrDabX+NOp74xXsiYKaq1QoozsmWLosJqQF
         Xs1/yUP0j4YJCxijkaRTi2JGyqL1qq0MsSXq1Ruuvu/UVZD84Aae30wxmyu4xoOEWOzQ
         Io+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797566691; x=1798171491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=DM1ISvptFGKajKeCyz+mIEth+MbX2IL+h3BV8NhRB5h3ZanorgM5CXqcwobi+qODTN
         jqb7t81kqnN6KFuhvK4NfgFOisWMzVPM+iHnd/YbkKW90dwUUZK4Z2iOBpqlC+pfYulz
         6yboxzX8SjA5dK9RxygRZ00IFEtcqM9N5Yy0JEaG8UfUpyDE5QzatpHiXNf/iK4fmOUk
         L64O058y7wflFaqUhr7UkjNYSZJ5sC+tWOfCI+41SjLmLV3UQPqf8T4QbthRtiMbtZfR
         en1nOnkHsE8Nrm9AdGWDMFahtf1QvFNHVML4F/VZXAFhv9xRG2O236ViBkL23MbOUb44
         2C0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566691; x=1798171491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=uayUmYtQD6c/noKraD8H84HrEpgW70YOjxbjiU3ZZ7uZjjSb1NCrUHGNCHKWnDrXo7
         I5J31BjRZCWrp5PgWYtWuLjDBoUuLUqMwNQy27xsS40FmYRwIEDu9Ab/O+Se9YyJur4S
         Vpuz/nID5oHMN0UvM62l1udjz43x+lDKzc4C3bwOk01Q2D4D+L9t0yBG2wOfyD+p8Esa
         Edj+V/f3u/8+HyPlRyaMsgQ3kBcFJHPn3DoQiU2HdsYgsSk+CDpjVETP3tXfAkoGGCo4
         OpAHqw4gf+FWlgnCQQF8K8C6Yvlw4mwXlJFsoHjtXbgX/9e70qUQHEe1JDvrWvgOyA+h
         VYJg==
X-Forwarded-Encrypted: i=1; AL+hErHOL1KJer3VVFnNhn4txzqDxRG7m/lqWwPVz5QaLZIbYYz+8xfPlHIiZLq9RHI70zQlmY66zu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiISJm2CQaQ3avk824591P8MOvWzzV5MfIfgAXnCd07ZnL0Ead
	OLHRLJdbn+Gn9tMSt5wPSb0E7mnwOiqmfwuBjEFKFNLT31vsjR81Cy7OtWmVGsFtZyMZvIRhE2x
	Fr5zBP4YE5cHJnht2EzyFm7l/RU0HA6L6r2639Hf7uQ==
X-Gm-Gg: AZFdTZdnOJYI0lzhj1vKkSpcpC2b2NlBMXG8Z81zi1GC38zrT7tPGd4zy6dj8f+rxKO
	goHxmQp5gPYTxddNDRwAIwu2e2Vgm2QvU7X/u79lFxyWNw+/S9bxX7ks9LttEpeoxD8Igd+AfLy
	/u20IBXGFyGlBaDb3vr5R2kpw1ESsgkd8aW7H+DiZ06P+oKecAir5A1egsuLHJzh56M3zMrO9mt
	W9p/9KLcyfB8PE+lEkTq3Ss2fuCGuxSjckjr6b9ysO965GnZVvrt3Nu2Euz3kcqbRT6ZHxQHypy
	tQDXpmn5V9CPDof64wXGBj/ippTCN0VYkGR8XUuGPlMFxSMyNyaCtJFEfapm9INdDZsOjXZtqd4
	1IrT8Bzczg3gHP+adjz3d5fXe098RV1HzHSSHd2PeW9+Bn23nzJROFxSyU6QlYM2vazccbzkSpH
	tHnX/H9wSs6+mapdKqFlBDw74p3zYMJmFABEPVmJ+9r9cDGgsgAChgw89Ab3P9ksF0NC2QKy/yA
	Oht
X-Received: by 2002:a05:600c:1394:b0:4bd:9564:39bd with SMTP id
 5b1f17b1804b1-4bd9e0dbd56mr68378385e9.29.1797566691092; Thu, 17 Dec 2026
 20:04:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com> <20261217183907.GA599975@ax162>
In-Reply-To: <20261217183907.GA599975@ax162>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 09:34:39 +0530
X-Gm-Features: Aa3M54oWLLGpDIr8d1zaKhtUIaPwA8LqLVHzjIk1BoqwqEDS8rjInjGTZqSjL9k
Message-ID: <CAAhSdy0aMdhv2E6acD-EN6R=nxmmdDLXdBLyhGXBbjVGvP2GSg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Nathan Chancellor <nathan@kernel.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Atish Patra <atish.patra@linux.dev>, 
	Andrew Jones <andrew.jones@linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:09=E2=80=AFAM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> Hi Anup,
>
> On Tue, Dec 08, 2026 at 08:34:05PM +0530, Anup Patel wrote:
> > On Mon, Dec 7, 2026 at 5:43=E2=80=AFPM Anup Patel <anup.patel@oss.qualc=
omm.com> wrote:
> > >
> > > From: Kyle Zeng <kylebot@openai.com>
> > >
> > > When unmapping a GPA range, flush TLBs for the processed GPA range *b=
efore*
> > > dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure =
other
> > > MMU operations will either see the present stage-2 PTEs, or can rely =
on any
> > > references to the old PTEs being fully zapped.
> ...
> > Queued this patch for Linux-7.5
> ...
> > > diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> > > index e92d564f9c77..1f86f80dac9b 100644
> > > --- a/arch/riscv/kvm/mmu.c
> > > +++ b/arch/riscv/kvm/mmu.c
> > > @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *=
kvm,
> > >         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
> > >         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
> > >         struct kvm_gstage gstage;
> > > -       bool flush;
> > >
> > >         kvm_riscv_gstage_init(&gstage, kvm);
> > > +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> > > +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
> > >
> > >         write_lock(&kvm->mmu_lock);
> > > -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, fa=
lse);
> > > +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
> > >         write_unlock(&kvm->mmu_lock);
> > > -       if (flush)
> > > -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> > > -                                           size >> PAGE_SHIFT);
> > >  }
> > >
> > >  static void mmu_split_memory_region(struct kvm *kvm, int slot)
>
> The version of this patch applied to your KVM tree that is now flowing
> into -next (664c6a508d930cafd9d3c7d7d63d693eed30a180) is missing the
> first deletion line of this hunk, resulting in the following build
> warning in next-20261217:
>
>   arch/riscv/kvm/mmu.c: In function 'kvm_arch_flush_shadow_memslot':
>   arch/riscv/kvm/mmu.c:210:14: warning: unused variable 'flush' [-Wunused=
-variable]
>     210 |         bool flush;
>         |              ^~~~~

Thanks for reporting. There was a last minute rebase of riscv_kvm_next
upon 7.4-rc6 to avoid a conflict. Unfortunately, I missed dropping the
"bool flush" line in rebase. I will inform Paolo about this.

Regards,
Anup

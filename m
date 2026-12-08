Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742260;
	b=L2sOdZLKed3A5vaoVzNp/fBrNnkHU4JVHIt2AoPeuxOw0d0EXZR3nIuNEjmtZ/m74f4y
	 IDezq/G9QRLqmr0FpIbNVu3O1c3J4Nzd4ZpayKBL5+IISpeK24nU5u3L6KwYhnLiTlJTW
	 IC/lCgQWMU+cXq2AV9QrQQE3//1JSVVAtbZ/Maz1vzOUY4crylk/vIFyPe6n4/Hhsn7uB
	 JMscZkPjdl2t66eajGNGlIbbP4J1R+4+eFlDG8QNQaZYL53glBx26iTGUBUc+5x4LbLaq
	 FyLxyfPari8Xu4Oq5F+I53ipKj80roLraNKDcPLRTt46jL/jVQh7mQvToW1DpT/mKRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
	b=k7z7aCNqjG55fjNxf17VSIljirMNr9Gp6wbfL7Cql3zl8pPiapMiPe/Az7iJ0mkTV0qM
	 V6IF75Y1qxdbb+t5LxK6cH9P48paCTgrDRR84sjVS459i2GRgWAHUGd0dHGeb6T6mLxEX
	 RuCe0Ch4AqUAg/U4rK+SrlLGeKsrw1FPFowjqXTchZB2qankI+133EOWq2bJUHR/oSheZ
	 DAhPX8zP6Eowx0Xpz1O4XtqUNPnUqgHbIlM84wGkOxAvvb8wvZ2Pf1bkLoEfz170u6CZf
	 mdSUYJAsHuzlYUINu6zyaHNtqSw9zO5UizLCV+M1NS+TQCuhm4sBWPrzfmy9Vp48OPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iqtEXm00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCAD606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCAD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iqtEXm00
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c527383d51eso158580966b.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 07:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742258; cv=none;
        d=google.com; s=arc-20260327;
        b=ZIpp5sSukZz8/qBDHdcGrnkyPaOnELGxokUALtK8EtbbjWJlTUFlSniKkZ/wmHCwfm
         3Qy+ETzva/BZHtwTm/BjL7CJPdkY6nbOW2nRlIY/Q7Lh74gifEmuz0KtoKeBZ6AMQrIw
         MFkNWHe9AgmsX0yyOKLRgUoNQEw1xGu+w3InuCPeVqZgyVh9NFbnQ99uc5CiN3IoyVtP
         TzzVHTcYVyPvAPnmcQmbX0s2s075xhb7/p/w/TJRqJttcxpyHte6vGt4YxY5Q4CgzODO
         /V1kD+rmT8pDQ4RUREJbRdmHlKWYbho/V+/L5lZb2ttqyRIzYIUwGTrBr2y4UL/dynwT
         Bg4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        fh=GOlzlWGqJ7DkIhblhbrOIMeSLRN7fMVyCfpskYGjZ+E=;
        b=p3Dl5dlfkdCDKKWJaqBx6UR91CoG56sT6PIknd8Y+HvjO22+Gg1UcKjS6r6xNi/mYJ
         QgeRV0CJ2gbiDI2FQ6COwI40Vq+wB+tq2iq4csOfmEXGOM02FQo/y6Mf6sNrMZDYsIf2
         +U3CXt2fF6r/defXirHR6ZTKk5Z/1Qmhk+T6OyLX/aajs9sDkHMDtyAQytKepaDhid0J
         dcJlkpAvDRIsvfsyqdD484DB6ZYMZQcNkJRWIInF8VRKrWIlgWcvuQsHjvX+lf8ReeKy
         I+EuQOYDCkMTcHe6iJzt0rQZMLAW26mXpepi4OhKfQ0DdFb2W/qXIvk7LuRkO/KE2PML
         k0lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796742258; x=1797347058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        b=iqtEXm00tdwDYnoWc10wAF/zlJkxlTUjJk9AriZnI3Kl1NWfq7KALmHZY0CdrAznml
         d+grnq1SnhFZal1Hh3hLeBsdPyVhM3NOpxn9BekIWCki5eh97LfE4wd2Qpz3hPaPct+q
         W6O5pRmb+lxOd0Y75rM5wvnYp2GGGfTC9dyKWtDU4spkcrdAHqZoLeCAzGMG5ItboCun
         KcIWfxaupe6fLetL2fVjKHyTcJnQe437OzornqiGf0sHJ9Zv1ASpjZyGRl+vrzcC5YGc
         LbNqpb+87fYtdf7SuC/e0QnhHys48gksa+jKzSPS4VcjhdJ6/kmwvh/a8wxz07bz6NWS
         YmSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742258; x=1797347058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAE7/c2H1+rvuIPLteABf/ocPr90LKLSUM38YI6z2ys=;
        b=Vbsnc0HIGeeoP5BWX9Gn4bJQs13jqWMt8p++2lAIJCR8g8xfZ4OFgLowh4iPEKJMeY
         a/XDoIIhD9fcaU9MZ0/Ev43TBhad5nRSQhc3mqPG+W2P0E/tbhLJ6MLb2pyV8J5Dn6tX
         CM/5SAx2DklCR+7uog+vhzyeJwiS69kXOqIzGrJlEIvqdpf0IWs2f1/G0Zts6WPwHlQk
         5wTVsiXAb9X4fSOTOdxk8ppxdSygTmjLrbdCkEagSsWHYkL3hU8sBY7ocmBUCdnu0YfE
         vBVFIc81U20KatsCsHRKHsxdlfvcMKyl0h6bV261WKGLRi7sUN6964QKgWwCMjkT31Nv
         orlg==
X-Forwarded-Encrypted: i=1; AL+hErHJ1WFk6ypr/wq9DOSNl0zO/JPcfdNRwg9ifVr8Ogs7218ZulJXnUpYS84Hdn8HsKLKh2ZMcGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3695isw1W/4+JsEQWeI/a+nwxmpBD1hwJcvr7LZv26e9dpeGy
	7i/VpfjATSNXq+BDPqetdaZpykkvQo/JT8SCpJrBobF9bGsNgkP/R2CPakWN5Mz7WMOVZr8vs69
	WrKOptPIrL2jwZcXJ1iP3GqdGJy/jS3wkr3fZQckI1w==
X-Gm-Gg: AZFdTZekafDff0OKFR/O6H7QPjiYAA15sL8V1jIzR1AHN7zinZzxtuDq4NfrGWHTnb2
	W4HoZUf5QyFKEdkqbmIR9KAdBmVa+YXqzRItuff+YQNp7etVKjOvHM61wyv9kUhdA6UNKeJsrOz
	AmLIntwx1qfPSUcQR8V+ghm4oxZVG1lYD8sq/JbfxqwO5HBL6MPLY05VlysGX2au1Dj0lz1Ih9U
	c/9PYqhkc/oQW5zSWvHmavwa0M+GY1XBdEXmuc2BrROylA18TfqBlD6egDEcSBNyj2h1KIM4Z25
	gQWqDqlja5JVwCpNODoIHqib9kOZiAM+BcrlCFtOhN3ycaInNOWogO9pClCpoo8QgeSRkuh59mU
	XQHaAj0hmneCb30snxWGb2mgxzZtCTLMB6lNPG10JuZoKNw9+/OpMU8eEAdfR/+W/54UXQemwJ1
	nQFrPnWgAeVJRGtRIHSt4s+m1Qtb9VhHj/nGbaY31IOesYisApFBbrb79s
X-Received: by 2002:a17:906:d54a:b0:c25:5159:6a25 with SMTP id
 a640c23a62f3a-c5576f7b4acmr221135266b.6.1796742257439; Tue, 08 Dec 2026
 07:04:17 -0800 (PST)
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
In-Reply-To: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 8 Dec 2026 20:34:05 +0530
X-Gm-Features: Aa3M54r6VVhaPVzMwezGojcnpnMX8qwgFnXynp_suBi35mo9dIWG-p1X5DQuW2c
Message-ID: <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:43=E2=80=AFPM Anup Patel <anup.patel@oss.qualcomm.=
com> wrote:
>
> From: Kyle Zeng <kylebot@openai.com>
>
> When unmapping a GPA range, flush TLBs for the processed GPA range *befor=
e*
> dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure othe=
r
> MMU operations will either see the present stage-2 PTEs, or can rely on a=
ny
> references to the old PTEs being fully zapped.
>
> E.g. if a MMU notifier invalidation event runs while the zapping task
> has dropped mmu_lock and yielded, then the MMU notifier task observe
> the missing PTE and return without issuing its own TLB flush, resulting
> in a use-after-free (if the to-be-invalidated page was freed or moved).
>
> Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
> Cc: stable@vger.kernel.org
> Reviewed-by: Clement Leger <clement.leger@linux.dev>
> Signed-off-by: Kyle Zeng <kylebot@openai.com>
> [sean: rewrite changelog and drop the comment]
> Signed-off-by: Sean Christopherson <seanjc@google.com>
> [anup: updated kvm_riscv_mmu_iounmap()]
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>

Queued this patch for Linux-7.5

Regards,
Anup

> ---
> Changes since v2:
>  - No change.
> Changes since v1:
>  - Address sashiko's comment about TLB re-flushes by further extending
>    kvm_riscv_gstage_unmap_range() and struct kvm_gstage to directly.
> ---
>  arch/riscv/include/asm/kvm_gstage.h |  4 ++++
>  arch/riscv/kvm/gstage.c             | 21 +++++++++++++++---
>  arch/riscv/kvm/mmu.c                | 34 ++++++++++++++---------------
>  3 files changed, 38 insertions(+), 21 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index bff1c3812188..9a20bd795159 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -16,6 +16,8 @@ struct kvm_gstage {
>         unsigned long vmid;
>         pgd_t *pgd;
>         unsigned long pgd_levels;
> +       void (*flush_tlbs_range)(struct kvm *kvm, gfn_t gfn, u64 nr_pages=
);
> +       void (*yield)(struct kvm *kvm);
>  };
>
>  struct kvm_gstage_mapping {
> @@ -118,6 +120,8 @@ static inline void kvm_riscv_gstage_init(struct kvm_g=
stage *gstage, struct kvm *
>         gstage->vmid =3D READ_ONCE(kvm->arch.vmid.vmid);
>         gstage->pgd =3D READ_ONCE(kvm->arch.pgd);
>         gstage->pgd_levels =3D kvm->arch.pgd_levels;
> +       gstage->flush_tlbs_range =3D NULL;
> +       gstage->yield =3D NULL;
>  }
>
>  #endif
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 241f4c19ca18..c9641cf5d62e 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -453,7 +453,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *=
gstage,
>         u32 ptep_level;
>         bool found_leaf;
>         unsigned long page_size;
> -       gpa_t addr =3D start, end =3D start + size;
> +       gpa_t fstart =3D start, addr =3D start, end =3D start + size;
>         bool flush =3D false;
>
>         while (addr < end) {
> @@ -480,8 +480,23 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage =
*gstage,
>                  * If the range is too large, release the kvm->mmu_lock
>                  * to prevent starvation and lockup detector warnings.
>                  */
> -               if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_bloc=
k && addr < end)
> -                       cond_resched_rwlock_write(&gstage->kvm->mmu_lock)=
;
> +               if (gstage->flush_tlbs_range && gstage->yield && may_bloc=
k &&
> +                   addr < end && (need_resched() || rwlock_needbreak(&gs=
tage->kvm->mmu_lock))) {
> +                       if (flush) {
> +                               gstage->flush_tlbs_range(gstage->kvm, fst=
art >> PAGE_SHIFT,
> +                                                        (addr - fstart) =
>> PAGE_SHIFT);
> +                               fstart =3D addr;
> +                               flush =3D false;
> +                       }
> +                       gstage->yield(gstage->kvm);
> +               }
> +       }
> +
> +       if (flush && gstage->flush_tlbs_range) {
> +               gstage->flush_tlbs_range(gstage->kvm, fstart >> PAGE_SHIF=
T,
> +                                        (addr - fstart) >> PAGE_SHIFT);
> +               fstart =3D addr;
> +               flush =3D false;
>         }
>
>         return flush;
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index e92d564f9c77..1f86f80dac9b 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -85,20 +85,22 @@ int kvm_riscv_mmu_ioremap(struct kvm *kvm, gpa_t gpa,=
 phys_addr_t hpa,
>         return ret;
>  }
>
> +static void riscv_mmu_resched_rwlock_write(struct kvm *kvm)
> +{
> +       cond_resched_rwlock_write(&kvm->mmu_lock);
> +}
> +
>  void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long siz=
e)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
>         write_unlock(&kvm->mmu_lock);
> -
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static bool need_topup_split_caches_or_resched(struct kvm *kvm, int coun=
t)
> @@ -205,16 +207,14 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>         gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
>         phys_addr_t size =3D slot->npages << PAGE_SHIFT;
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
>
>         write_lock(&kvm->mmu_lock);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false)=
;
> +       kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
>         write_unlock(&kvm->mmu_lock);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
> -                                           size >> PAGE_SHIFT);
>  }
>
>  static void mmu_split_memory_region(struct kvm *kvm, int slot)
> @@ -332,7 +332,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
>         struct kvm_gstage gstage;
> -       bool flush;
>
>         if (!kvm->arch.pgd)
>                 return false;
> @@ -340,12 +339,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kv=
m_gfn_range *range)
>         lockdep_assert_held_write(&kvm->mmu_lock);
>
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       flush =3D kvm_riscv_gstage_unmap_range(&gstage, range->start << P=
AGE_SHIFT,
> -                                            (range->end - range->start) =
<< PAGE_SHIFT,
> -                                            range->may_block);
> -       if (flush)
> -               kvm_flush_remote_tlbs_range(kvm, range->start,
> -                                           range->end - range->start);
> +       gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;
> +       gstage.yield =3D riscv_mmu_resched_rwlock_write;
> +       kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
> +                                    (range->end - range->start) << PAGE_=
SHIFT,
> +                                    range->may_block);
>         return false;
>  }
>
> --
> 2.43.0
>

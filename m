Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795962752;
	b=KqAmImK9wEjcepKKjmDLMhQG7wVpPNxwLaACPOkCu3hjcU5d18IpJhchyR40Nq8qRbY8
	 bV1qUE4xRUJyOZCu3qrO8FIDr+rDHUgyJuBi5uG6sdvdp5V5W6y/IerEPkQSipcUnafHB
	 3iLO2vn5KDbuxzNJhRTsk7ESsjakMY9sGa14y0GAO8FW1u9lRdd02kQyfJXamStliwtyP
	 B7v2YIWbHfJ8g2CioOCvIU9OuWhyAEZIGHFqPYWmEMw7N+LPS8RW/Q+AQfKHuJB4eckBf
	 6uV1JHkhJCvijGr88jRRcHC0+/ZQ0x2ZVkX3+bBHN3ZpIB7QaKGnWoGDERJVKrP04Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
	b=ESsljXCeZo57DyeNTZKKtjGbrzA6fKYIK4qyVmpgIkty9mengBf4jDw17QjJqegxLaS7
	 WdYJeCBQYMSbiELhEDv+Apc2faRKfbOdxFVWcshKLab+lxzK9rmyfBU1gjVaC4VHWcBzH
	 DHkidSaSn6u9EVed9bIy579BIiZ+2XtD1EQbMtC2OSE4W9RIDutTVd3+0cl05LHKW20W5
	 FZKJodMLVJjDmVN0OHWQl1jsImcbL5DRAruN5t0GO+M9Qqj4udoXudmte4HsqJ3jil1CD
	 4576mqwVNTCCk4ZfFDJa9dxmwa7BuDwsRbn4vnk83HVfrjqZZuXBdue0Dfmi8fyztvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LbxyPHL+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A549606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 14:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A549606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LbxyPHL+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so86486325e9.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 06:32:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795962750; cv=none;
        d=google.com; s=arc-20260327;
        b=FV/bv3WqYtq5sACCLFA0jhqtZ7TUPamlpYAez8tO1JFWjAxDM3ai4v8uCTY7A7a4tc
         lmtd0deIyCH4ijIcu2Ufyh3j+tMZrOYFkaNz3YCRl+7zqtOfCYr6zhJ/kEu/+pQjCzQu
         ou8E9kuCEk0WCH+jxqCYM6tFjWmbQmKKbJmW+PaiOSehGk/JbYKM+oojjtrHBsvsX27L
         Mp7qerxXTSp+xNoRvYBQlwViQk8VEWW5ueEOHsMW6KRiQ2SOkouxw7zHFnnNQ1zqOttW
         68ZvCCideqbU0svHY+re7nE5TnnUvJBPZXqCnDPBiigL3VoF3gq2/ZRrQs/jgiuk2hoK
         QepA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        fh=wu8a1qiITvB/dBlnTSkFntLFxLaCnzh/VFtVoT92m3A=;
        b=mikfcoAhZatfX+JrwfGQMK0pKgvr7GN0c1soaRmN6DsY8l5csClLo4wkSUu0guoc5N
         hYoWf4sHiQU4NeRCDMCuXrA8Au5tV9hTUdKQ75RtFVzgI0+eciEjqFwEBVL+EzhIPImH
         LdKZonJVJH+ZvnZ4u9DfAoTJRzVVGmdp5eQvN1obh4dGovDqoDdpsrJP2LJFkCNbEane
         iGLio0bajseLj5YEaake9fh32rHcAycBpHdiNe7lzFg1ZspOUk/Vskq5yMinnDCIZMxs
         aFy45QTlm2lAWbd5BBTReMB78uupJTFK4cShZOKG5xQqtVEBQU9eV0glXNWdi2uPYFv+
         jhJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795962750; x=1796567550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        b=LbxyPHL+V4l+lRyOPrKGLS6874kTr6PHt9cnum1XSG1FV8TWbmawMvfSmuOt9yRnDF
         nA78LiHBQi7e4XzSX6IOus+4a4MODqZJ1clLj1jvxHvUSnBLtFgWLAl5hhhWl6DxsLFe
         Hr3y7H0o6N/iUFnMX8LMuO6vOjH9KgjgIRLauIYALnLUP3d0viAgIiVvzlVUs750AkgN
         5uDiObO0kChidRFAL2dnFlUIZqCOIGBpP3spURK/c4Rar/KrH6A0wXDII5V48dkRag6g
         VhbgW4Et2Ps5l1ED4IniUgArlW4OZHBpPwH+FhQjUfgn6VlwOiuzpcwKRxkbMxofHcsS
         gjTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962750; x=1796567550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        b=p8C+kWgyiGral30/Ucu4GXAWfx/tRGP2/cNspev2/8bJrJjQo6RemGV8HoDCAMIzBV
         b4GlSXP029tsHpQbkZE01mdyroIMMnLKhlW5CrMYJwQgpK8QJrsRrHngTEtlLPnRDkG4
         XyDFTjsuMzncsUhF69vienqJA3Zt8qrVWkO02EaxXyqIUoccteR4kw1fVWCjnljIp7kR
         wh3fVnT5Uy98UJMe6jIrq9djpXlGbnwl/GGSKaiLn6kyFAKw9OIv9SY9vHr/xKrRnV1c
         06zWPkdl8/qNheSpCmb/bPmRrzcftDgyyyw/mbyQVjX8XhC6iMWR1o67ZS3k6CPl7v+r
         b3QA==
X-Forwarded-Encrypted: i=1; AL+hErH+DjNJzyj0FIguI7eyya4MAumHAUt0q1ZKWnE8v7Ao3n69kjamfUFWLcMnx3lRv1+1YLCQB0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iL6mEFFg0XqxfsH5a1DC59We+fe87US89+uF7anpzwo6BDYaT
	VnXCrQsmFENSOn5jyjeK9RZ8Y9eDZ3mv0qujNKNU2T+ZW1HEy0zTgOr70LhKxi/RkShj8Tx/uiI
	ky5fomEEgIGoKmN//UmlSBsWFf3kugoohOR4aspYu7w==
X-Gm-Gg: AZFdTZfrETATd1p/L+UgCdRxeysZXg+7jt+H4NI7KhAz3sEi5KTFLI+X396JRugMJar
	Q2+32fxd4bxPOmt9zJIaDq2MBb/qF9IN3JGSPyIbtT5c9Yg3Orqs8i09i3dRDn46K6ez/HD7g+j
	dBWTS74+ATLyFIHZeUzUsIPj3P/JPCwWSmr5nVS63WYBeubCfD37tEhfDZ8wLlAJ3zGXorsrcvm
	eoI0nWJzjm7K8pHC02PnBZNWnM+wBFRdF79uaKnsMl2eOjuMzRxR0L7FZsqz2u4fxP9h1oLd3EB
	YyKd2DljUcbBF2X96PmMxzHlkLESur51H6lU/6qLBKz6emfuErLrUfNXAjxS45LtapSHA0LjKwb
	+2beR4LxjGRD6ikBlYccbPZ8AFfQup4Cn1m9Ab9G7WgGEmxkXNSkzCs8tpmVmiNq6nM1vkZWYIV
	1ADRMq3xq1UodkEVkhznXUAW/R+yUa5QQA0G0GXkNK8+gFWR8d3zasxCYMW08NtSMLVaU1T1oXY
	DTedg==
X-Received: by 2002:a05:600c:8210:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bb88786c81mr606994015e9.0.1795962749832; Sun, 29 Nov 2026
 06:32:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124084823.1189514-1-jinyue.li@linux.alibaba.com>
In-Reply-To: <20261124084823.1189514-1-jinyue.li@linux.alibaba.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 20:02:18 +0530
X-Gm-Features: Aa3M54roeZAgFI2iriPDtJXYAg9h9bygsTn45lusMD6ym_5or-CMdGKy15iLFeo
Message-ID: <CAAhSdy24om_MoUnUWX_xed1ce3sP3HV0kRsTrvDW535-xCjHDg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Age the whole range in kvm_age_gfn() and kvm_test_age_gfn()
To: Li Jinyue <jinyue.li@linux.alibaba.com>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 2:18=E2=80=AFPM Li Jinyue <jinyue.li@linux.alibaba.=
com> wrote:
>
> kvm_age_gfn() and kvm_test_age_gfn() expect the MMU notifier range to
> cover exactly one G-stage leaf. They warn when the size is not
> PAGE_SIZE, PMD_SIZE or PUD_SIZE, and then only look at the leaf that
> maps range->start.
>
> The range is the host mapping being aged, clipped to the memslot, so
> there is no such guarantee. folio_referenced_one() ages all PTEs of a
> PTE-mapped large folio in one call, and a PMD-mapped THP backing a
> memslot smaller than PMD_SIZE is clipped to the memslot size. In both
> cases the range spans several G-stage leaves. syzkaller hit the second
> case on a 6.6-based kernel with THP-backed guest memory split into
> memslots of a few pages, followed by MADV_PAGEOUT. The line number
> below is from that kernel; the same code in mainline is at
> arch/riscv/kvm/mmu.c:362 and :382:
>
>   WARNING: CPU: 1 PID: 7943 at arch/riscv/kvm/mmu.c:586 kvm_age_gfn+0x14c=
/0x20a
>   ...
>    kvm_age_gfn+0x14c/0x20a
>    kvm_mmu_notifier_clear_flush_young+0x186/0x45c
>    __mmu_notifier_clear_flush_young+0xc0/0x17a
>    folio_referenced_one+0x4b8/0x81e
>    rmap_walk_anon+0x400/0x9d0
>    folio_referenced+0x216/0x3ae
>    shrink_folio_list+0x148a/0x31c4
>    reclaim_folio_list.constprop.0+0x11c/0x3a0
>    reclaim_pages+0x2c6/0x420
>    madvise_cold_or_pageout_pte_range+0xff6/0x16e0
>
> Besides the warning, guest accesses to any page in the range other than
> the first one are missed, so reclaim may treat recently used guest
> memory as old.
>
> Add kvm_riscv_gstage_test_clear_young(), which walks the range the same
> way kvm_riscv_gstage_wp_range() does and tests or clears the accessed
> bit of every leaf it finds, and use it in both handlers. arm64 had the
> same problem and fixed it in commit df6556adf27b ("KVM: arm64: Correctly
> handle page aging notifiers for unaligned memslot").
>
> Found by syzkaller.
>
> Fixes: 9955371cc014 ("RISC-V: KVM: Implement MMU notifiers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Jinyue <jinyue.li@linux.alibaba.com>

This is already coverd by the following series which queued for Linux-7.5:
"[PATCH v1 0/5] KVM: riscv: Age G-stage PTEs locklessly"

Regards,
Anup

> ---
>  arch/riscv/include/asm/kvm_gstage.h |  3 +++
>  arch/riscv/kvm/gstage.c             | 30 +++++++++++++++++++++++++++++
>  arch/riscv/kvm/mmu.c                | 26 ++++++-------------------
>  3 files changed, 39 insertions(+), 20 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index aaf080ba1b77..04e6133665c2 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -82,6 +82,9 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gs=
tage,
>
>  bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gstage, gpa_t start, g=
pa_t end);
>
> +bool kvm_riscv_gstage_test_clear_young(struct kvm_gstage *gstage, gpa_t =
start,
> +                                      gpa_t end, bool mkold);
> +
>  bool kvm_riscv_gstage_wp_pt_masked(struct kvm_gstage *gstage, gfn_t base=
_gfn,
>                                    unsigned long mask);
>
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index be70607a33ea..7cc66880acde 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -485,6 +485,36 @@ bool kvm_riscv_gstage_wp_range(struct kvm_gstage *gs=
tage, gpa_t start, gpa_t end
>         return flush;
>  }
>
> +bool kvm_riscv_gstage_test_clear_young(struct kvm_gstage *gstage, gpa_t =
start,
> +                                      gpa_t end, bool mkold)
> +{
> +       int ret;
> +       pte_t *ptep;
> +       u32 ptep_level;
> +       bool found_leaf;
> +       gpa_t addr =3D start;
> +       unsigned long page_size;
> +       bool young =3D false;
> +
> +       while (addr < end) {
> +               found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, addr, &p=
tep, &ptep_level);
> +               ret =3D gstage_level_to_page_size(gstage, ptep_level, &pa=
ge_size);
> +               if (ret)
> +                       break;
> +
> +               if (found_leaf) {
> +                       if (mkold)
> +                               young |=3D ptep_test_and_clear_young(NULL=
, 0, ptep);
> +                       else
> +                               young |=3D pte_young(ptep_get(ptep));
> +               }
> +
> +               addr =3D ALIGN(addr + 1, page_size);
> +       }
> +
> +       return young;
> +}
> +
>  static inline void clear_huge_mask(unsigned long *mask, unsigned long pa=
ge_size,
>                                    gfn_t base_gfn, gpa_t addr)
>  {
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6b77891d4582..26b85a0dcdb7 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -351,42 +351,28 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kv=
m_gfn_range *range)
>
>  bool kvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
> -       pte_t *ptep;
> -       u32 ptep_level =3D 0;
> -       u64 size =3D (range->end - range->start) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
>         if (!kvm->arch.pgd)
>                 return false;
>
> -       WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PU=
D_SIZE);
> -
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIF=
T,
> -                                      &ptep, &ptep_level))
> -               return false;
> -
> -       return ptep_test_and_clear_young(NULL, 0, ptep);
> +       return kvm_riscv_gstage_test_clear_young(&gstage,
> +                                                range->start << PAGE_SHI=
FT,
> +                                                range->end << PAGE_SHIFT=
, true);
>  }
>
>  bool kvm_test_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
>  {
> -       pte_t *ptep;
> -       u32 ptep_level =3D 0;
> -       u64 size =3D (range->end - range->start) << PAGE_SHIFT;
>         struct kvm_gstage gstage;
>
>         if (!kvm->arch.pgd)
>                 return false;
>
> -       WARN_ON(size !=3D PAGE_SIZE && size !=3D PMD_SIZE && size !=3D PU=
D_SIZE);
> -
>         kvm_riscv_gstage_init(&gstage, kvm);
> -       if (!kvm_riscv_gstage_get_leaf(&gstage, range->start << PAGE_SHIF=
T,
> -                                      &ptep, &ptep_level))
> -               return false;
> -
> -       return pte_young(ptep_get(ptep));
> +       return kvm_riscv_gstage_test_clear_young(&gstage,
> +                                                range->start << PAGE_SHI=
FT,
> +                                                range->end << PAGE_SHIFT=
, false);
>  }
>
>  static bool fault_supports_gstage_huge_mapping(struct kvm_memory_slot *m=
emslot,
> --
> 2.25.1
>

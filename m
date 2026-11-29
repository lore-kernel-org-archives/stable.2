Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965315;
	b=edX0WOM7ErYVAQOiQIV6RrTNlo2D//gs46Ry1CVdNRpinUARFWCQ6dVwmebcLurmGGET
	 80KlQCMcKbSlFqBinRE98ozvgqH8tUc+MbRAzOUWhYIQEaJf6ywibP2tXZWvCPKmHWuQg
	 WkBHKNmxn/oP+22CN5r6VCeqlWODjufeXCUWQWgEMKlqZ8v6vOE0qP+ueMs7snMwq8BUi
	 ZW8m/+vSdh+hV3cOy8uwljAvWb1jGVVPxSUIpIRXL5YcVb852WPKjTXc9jaLXE9MtSNln
	 doL+uZMmnNNEY772mir+NeLJr7yq2QpF3fYNRIdQ+2ZCQXZHS96onLthzKCwsHGmDbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
	b=KA5ZB7cKxkPWlhBWpDiaNsN2E6eRI+42ReoyGX1/Bl62zKb7McWSgrN3v8BoL1OxUW17
	 VxGHBE9Hktn3Got36w2NCzCXH22MkMeKhVzRPcFnJ4tEf4sjdDF/3JprvGsBEXnGtrW9X
	 1kxOHQGtIW6xyg4TR3NTkeGpByXvlnNNSMOFwVNio+SiU9lXft8sept0MeL58C+Gw4bqF
	 da7e313EQnkeToJR3BickoZc74J+pZvqO5ok+c+fHKsjvs1b7fsRl1+vM6CdxEnU4poT1
	 TJmxTcH41UEd0nkIDByl5AgwqnXe2HrWm5bmsc9wb7ZlTIbkjclShuCUz7Z8x6A2MBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hrEiOtTG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA48606A33C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 15:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA48606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hrEiOtTG
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so46707725e9.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 07:15:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795965311; cv=none;
        d=google.com; s=arc-20260327;
        b=heufc8aABg6ZpBtVrSi4Bo6Vj3nS3S2gtgVuskygwbviZPCqyrMVUTSdQG/gpBCzqr
         ImI1GEyUtHEkjByEfzX5bZBzyPS4KBS5/1LrvxGtAYyBadHczC6fsQM2TjHF7jCIs8SL
         TuZI1Xr71ZPgZ6eoY/l82Cv9FVPZwjEbxlIZsZv7cKxK57r8RyCOfAa/7RxQdz2QeboI
         5L3l8Wc+E362VFIXO4lgeHM1NYgQvIH0QCdAKiO3snU6hcN/0pXBYR/wzTH/pvtozEl4
         hDhFDGKGcHpVtPipjcvxWMHX/hY0FJF6FFH7wHnpbdsRWxUSTAzpdFsS0lk85PkYM7tL
         ux4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        fh=5BG+9eJV40XRgi7+OwOh7slKKIsMW6ztaAZrTkqlON8=;
        b=qeqSoEi2bzgoDAmOzhocaDH4Emm850YJ7Z8F3dMTZpMo+Wv9WSVx0xPBWXnYsH+avB
         gooHi6oGPVA9+K+1eiIcZOXqCUWosoqpzaX+5P4xNA2iO4kHFntjfGaJtzt7dUm+ywET
         ZHE51Q4ifbqJvkcs2U8yffpqW7dlyClkr81b92+jUZpopgfyzBlY4MV4t9UTEI2wsqu6
         L+hk17IHKa1m/ZBRf+/xTdvhBdi5iKYa6VKVC6hW4PCGF+AAnfq9hd220B1FBch7eRD8
         lZC8h6/EbCCVP5oI6VjgF312GeW67NuauNRDUoPxCadSfoVlU06+9bgWa5ZS1wYpNr3u
         gBrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795965311; x=1796570111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        b=hrEiOtTGSAVimKrFH4pMjvlHl1hSVwxKuviQsZZ9qfJMG7mdxtF2fQHRvTTB1svfXg
         vZ7WezfMqt7AxgpiP9oXOK8rOeHHbHkQWQEUhdtoYAiL2SXQEc2Spx642nqs0zK1qqGh
         VGbxJSI0hoXT6fD1gehXLhiTmuWbtFJpDZ7HHegRyoNzX0MAGFqQsuqvdyO+f/r7CJio
         P1nNg0p7LbyvSRuSHqDcsYY5f/GY5m75cqwKEqb3EQaNZ9Ye6zrdhYnDG9Rz6ZdKDoJz
         4MVqsLG1xaiuWN2zrtAXpgl4dSQ8qmgrp2N4kKIk4I7Z/e2C76Y0J7DM1KGkkesUgtiN
         6CaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965311; x=1796570111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oNFZ6t7HXaFJg25yOl0gLczqZ/9vocUAev4Raq00uEo=;
        b=kULhT6YAlmx90mXjE8h4MeFWK8Mshjlc9CJCPokpZlKRAGHpY0c6C16OHBfeULzT9b
         NmBFrNXW9bLRxausM7s3hgpqMOwYYmG5jAC4haagNzBmh7upiOpLn08k8OHLFGyeboj0
         3PLw8AyxVcdv3UZYwefYOthz+y0ZsnoppI4jvn5nPGhMkorNFblQkYC0VAuYIj18ZT6u
         MT9eeoCFKLhLwSdQDXHCkr0sFTozQI7/lyDjxEaBmCoyH75Lb1p6mBkjTLsgvSKHLX50
         8tI8z7VFGbWksrFDQ5ghyvZABz0NMv9e21gqsJxgZfFu6Qvk7UdOwo8zMvfhW7NZ7ep7
         Gf9Q==
X-Forwarded-Encrypted: i=1; AL+hErEfZqV9/t4cPzjCr3ibSl6HmAcFyQd45WI3avF9/bW1YF2otlPVL3szBB6tTLRlQ/FsE0T5nRc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rtqDI3EdRPE5iRbSSvQZbg796q4qFGNfJEGilR/24FpKQU1pU
	0FV99w5Id3Y9cwrEufwebodC2cxcFyfde9kkqRRl3dAHi9+aKuXgXpnLC5YLrpJn0b9fSQ+mhWj
	Ewuelc5qu8U4/g/aH3Jl4brH/IPZTcTPuU4v20ch4ww==
X-Gm-Gg: AZFdTZc/pQK9gJwzNfbggTQSrmUp7hRoW5C3cMfOYtYmLT/kTkFP8CoW5XHNXJk10m8
	4F9rAQY7p6dff48bQsRZXg98oOlgKnz5ZIpEgoHcnvgsBMMSGPp1Y5cuiHHC79t2iSqoAWtEGOk
	fjHFEZVTPBATUV8dO60mQrSxGA9NP7k9nYnBtW5mjf/g7MUGk8e3/nfChb0Ev/8y9kwNXRfwcyb
	mxwCM9JVYbVdxL+iujbO5R11xpVSaSDWmXNQcjqjACgIcPwh6f+6JyQdMrsJfw1Wq41xh+4TswZ
	IplEUDmLIUBnExA4MDre11r3558+Db7BgTjJ6Pw6FNNOqoBgAOhnLiU6KT/GHv68nKsbA96dTeN
	03mwHTtOFe+hABKyzeQjNGf7zZIH5kjygjjFa/3UPaOKjs5G2ZhAQqnBCSw/W+T7OP0/R7RAvFU
	W+B39s/nR/9Tdj95w3zpvVXo05Y2oB9Df+n7FZDJ/DRl7W1oiGqFWzaUIj
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id
 5b1f17b1804b1-4bb88807c0fmr617949735e9.6.1795965310649; Sun, 29 Nov 2026
 07:15:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106140247.155817-1-suunj1331@gmail.com>
In-Reply-To: <20261106140247.155817-1-suunj1331@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 20:44:58 +0530
X-Gm-Features: Aa3M54oONXHAyHWBZxOkM1nfU26IBlrONoFDk2NdC5lBUlckzJ93PzyTn2Oo_AA
Message-ID: <CAAhSdy2Jjmrvf36SB9PANdFXpkNNrg7k9zjrW9JieqVJjdRUNw@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: riscv: Only fast-path dirty-log write faults on
 host-writable leaves
To: SeungJu Cheon <suunj1331@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, jinyu.tang@linux.dev, 
	inochiama@gmail.com, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 6, 2026 at 7:33=E2=80=AFPM SeungJu Cheon <suunj1331@gmail.com> =
wrote:
>
> The dirty-log write fault fast path sets _PAGE_WRITE without checking
> whether the backing page is host-writable. A read fault can install
> a read-only mapping to the shared zero page. A subsequent guest write
> then takes the fast path and writes into the zero page instead of
> going through the slow path to break CoW.
>
> Use RSW bit 9 to record host writability before dirty logging forces
> the mapping read-only. Preserve this bit across write-protection and
> fall back to the slow path when it is clear.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-174168@kernel.org/
> Fixes: 7705be59eb2d ("KVM: riscv: Fast-path dirty logging write faults")
> Cc: stable@vger.kernel.org # 7.2+
> Reviewed-by: Jinyu Tang <jinyu.tang@linux.dev>
> Signed-off-by: SeungJu Cheon <suunj1331@gmail.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> v2:
>  - Pass host_writable to kvm_release_faultin_page() as well
>    (Inochi Amaoto, Sashiko)
> v1: https://lore.kernel.org/all/20261017030927.345454-1-suunj1331@gmail.c=
om/
>
> Testing (v2, QEMU -cpu rv64,h=3Dtrue, 4 vCPUs):
>
>   A selftest makes the guest read an untouched page, then write to it
>   with dirty logging enabled. Before the fix, the host zero page is
>   corrupted (0x5a5a5a5a5a5a5a5a !=3D 0). After the fix, CoW allocates a
>   private page and the zero page stays zero.
>
>   dirty_log_perf_test -v 2 -b 128M -i 3 completes for Sv39/Sv48/Sv57
>   with no warnings in dmesg.
>
> v1 was additionally tested on a HiFive Premier P550 (no noticeable
> regression in dirty_log_perf_test -v 3 -b 256M -i 3). The board is
> not available for v2.
>
> This patch applies on top of the Accessed-bit fix [1].
>
> [1] https://lore.kernel.org/all/20261016101458.221648-1-suunj1331@gmail.c=
om/
>
>  arch/riscv/include/asm/kvm_gstage.h |  5 ++++-
>  arch/riscv/kvm/gstage.c             |  5 ++++-
>  arch/riscv/kvm/mmu.c                | 17 ++++++++++++++---
>  3 files changed, 22 insertions(+), 5 deletions(-)
>
> diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm=
/kvm_gstage.h
> index aaf080ba1b7..0d19ad6d7df 100644
> --- a/arch/riscv/include/asm/kvm_gstage.h
> +++ b/arch/riscv/include/asm/kvm_gstage.h
> @@ -35,6 +35,9 @@ extern unsigned long kvm_riscv_gstage_max_pgd_levels;
>  #define kvm_riscv_gstage_pgd_xbits     2
>  #define kvm_riscv_gstage_pgd_size      (1UL << (HGATP_PAGE_SHIFT + kvm_r=
iscv_gstage_pgd_xbits))
>
> +/* RSW bit 9: the host mapping behind this leaf is writable. */
> +#define KVM_GSTAGE_PTE_HOST_WRITABLE   BIT(9)
> +
>  static inline unsigned long kvm_riscv_gstage_gpa_bits(unsigned long pgd_=
levels)
>  {
>         return (HGATP_PAGE_SHIFT +
> @@ -61,7 +64,7 @@ bool kvm_riscv_gstage_try_update_pte(struct kvm_gstage =
*gstage, u32 level,
>  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
>                               struct kvm_mmu_memory_cache *pcache,
>                               gpa_t gpa, phys_addr_t hpa, unsigned long p=
age_size,
> -                             bool page_rdonly, bool page_exec,
> +                             bool page_rdonly, bool page_exec, bool host=
_writable,
>                               struct kvm_gstage_mapping *out_map);
>
>  bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index be70607a33e..d9bfd0c6d5f 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -207,7 +207,7 @@ static void kvm_riscv_gstage_update_pte_prot(struct k=
vm_gstage *gstage, u32 leve
>  int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
>                               struct kvm_mmu_memory_cache *pcache,
>                               gpa_t gpa, phys_addr_t hpa, unsigned long p=
age_size,
> -                             bool page_rdonly, bool page_exec,
> +                             bool page_rdonly, bool page_exec, bool host=
_writable,
>                               struct kvm_gstage_mapping *out_map)
>  {
>         bool found_leaf;
> @@ -246,6 +246,9 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gsta=
ge,
>                         prot =3D PAGE_WRITE;
>         }
>
> +       if (host_writable)
> +               prot =3D __pgprot(pgprot_val(prot) | KVM_GSTAGE_PTE_HOST_=
WRITABLE);
> +
>         found_leaf =3D kvm_riscv_gstage_get_leaf(gstage, gpa, &ptep, &pte=
p_level);
>         if (found_leaf) {
>                 /*
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 5664383a1a3..b41534dd500 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -586,6 +586,12 @@ static bool kvm_riscv_mmu_dirty_log_write_fault_fast=
(struct kvm *kvm,
>                         break;
>                 }
>
> +               /* Let the slow path handle host-side write protection an=
d CoW. */
> +               if (!(pte_val(old_pte) & KVM_GSTAGE_PTE_HOST_WRITABLE)) {
> +                       ret =3D false;
> +                       break;
> +               }
> +
>                 if (!dirty_marked) {
>                         mark_page_dirty_in_slot(kvm, memslot, gfn);
>                         dirty_marked =3D true;
> @@ -630,6 +636,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         bool is_hugetlb;
>         bool unused =3D false;
>         bool writable;
> +       bool host_writable;
>         unsigned int vma_pageshift;
>         gfn_t gfn =3D gpa >> PAGE_SHIFT;
>         struct vm_area_struct *vma;
> @@ -714,6 +721,8 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>         if (is_error_noslot_pfn(hfn))
>                 return -EFAULT;
>
> +       host_writable =3D writable;
> +
>         /*
>          * If logging is active then we allow writable pages only
>          * for write faults.
> @@ -739,10 +748,12 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct=
 kvm_memory_slot *memslot,
>         if (writable) {
>                 mark_page_dirty_in_slot(kvm, memslot, gfn);
>                 ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, h=
fn << PAGE_SHIFT,
> -                                               vma_pagesize, false, true=
, out_map);
> +                                               vma_pagesize, false, true=
, host_writable,
> +                                               out_map);
>         } else {
>                 ret =3D kvm_riscv_gstage_map_page(&gstage, pcache, gpa, h=
fn << PAGE_SHIFT,
> -                                               vma_pagesize, true, true,=
 out_map);
> +                                               vma_pagesize, true, true,=
 host_writable,
> +                                               out_map);
>         }
>
>         if (ret)
> @@ -750,7 +761,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct k=
vm_memory_slot *memslot,
>
>  out_unlock:
>         kvm_release_faultin_page(kvm, page,
> -                                unused || (ret && ret !=3D -EEXIST), wri=
table);
> +                                unused || (ret && ret !=3D -EEXIST), hos=
t_writable);
>         write_unlock(&kvm->mmu_lock);
>         return ret;
>  }
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> prerequisite-patch-id: aea68332f05283074bb715e7dde093a2a316a51a
> --
> 2.52.0
>

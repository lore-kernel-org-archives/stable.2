Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262196;
	b=KAK2Atz2b8RVqaaYS1geVdqNAkXIMZhBGOL2eoIn6CGwVvaylBbdRsJGrcLD2cp4dI5y
	 aZXPJhyr1byqSkmmL4Ab+Fp9asDnozA0noV0wU0f2HFm2BmHCI0IJ0AZeAGwrElzO66AX
	 IRuII8LKt0B3wuLOLpWy1tFKylgNc7l2qdOL8xA6h6guQ+38vvi1jLF1n+QpuKhwQU8pF
	 5DuyDlRSJ2Xtkx7mF5pfCLn3hgw/oe4gwOIZq3maoMue/f/ZJhYja0bmL8IILkolywxa+
	 HcAnrzXVCiw7hIfEFNkoDmtee+uJxsaj4+sElPkp8Gc73cKCs2ymeXqYPzgeaOKit5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
	b=I+Ph4ee3LDpa8X0ZXyUO+Fvkdbo/oi9YSKtN85Q/Jtb2zEUjoAyZqicSi8/589jNHhk3
	 seh4e1rpS83m1sVKX5pQYQ4n+Cg2ovhQpi8KFsgmvyjqzwZ9oqWfDfgEycVPvn8g0e8H2
	 BHpnXq4QZfoO/hD0QTofaMHmm/XpVkL2jPCbrb0U8HiBX5H41WB2NaZ/EGOWSMncEskwE
	 aVLa60ORxwMKvL36p2JlfELIX7UXB6rklZ8vXuXGTsJuvVAeY6FvmxdZ8mh1Se62FgTL2
	 qeDExQgI4eJVH7j06/v9AYowAiqtaNMflE/imamyM35u80tnry++khtPJ10jycyPsbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxg+XqIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7FA606A684
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7FA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxg+XqIO
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4680a0a0552so134532fac.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262195; cv=none;
        d=google.com; s=arc-20260327;
        b=AUAKDYZTRmQbKjkJsbcAkAmZyHwsFObSqa74DVuojqCJ6/QEspmu2f2Gy6ujHZTnBt
         P8Bl3WF4pPD/mzxZ/Hs8kLoaKVp8oIwtu2FpOtBEE5yYAKe9gPAmuDqADmHZZlmUBVoG
         MMGQzdqfR9X+GPCjpKfOVkcgJ+GeTAZJkAgffvbYXDYvqEdbrYuLxq/kV9KSWNuy/2wM
         KAiabs18iOLkin8bECQxZKNr/JcxjxJYpeOre2SDX5NOHveOhLWhjUal9uupA897OaIp
         4Odp62wzSkg1PTfbOMoAw2HF3s5zopJwRFEUccUnR3y3Qpl9zYKTVNK5MQDmaj/y3WM7
         FLbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
        fh=B2EkO5GFYeoYlArfbPrDg57t7x1uZ0P5+Z1Wq15433I=;
        b=IJZhAV9RpIxSeOe5CF3vq6iROTFZcZBEpqYyWSz7SZt8PebAV9dJGa08xmhG9LsXGd
         SWn1v439oEmpydU8xeLgijm3aohZbGqWFyIGFESOjEhoIhjnEsv2Ypnr1X0ZraEzqpuR
         YpZad3qlPZ672sC5HISV3IvfbWiz2fuq0zHWbIY1FhAIJxmfwYDa0/E0OGyTFErltWFF
         5F839FwdeKZyCLS0DIsLvPOs0UYb08eb6WNwsQEQuax8V2WuVqJmoFKKrU2NyKWUrEoC
         wWACJK6gAItcRY7tEVIiLr2J4uH3gyIeKxTzYHbUees3BPIePaccX5SuG0zAg04yE8w3
         e6FA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262195; x=1797866995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
        b=kxg+XqIOzMpn0GiJ4CVil5JkiHApPqIhX4iKTn/DIK41xfVRdTr1j05NpnCjIFu6it
         hjtkKwLWE5PfSWeprPtuxoRUhxLTl/Rgc3Fh9ltXOm/ByKtCyLAvlKzLeBcijJLAvXTM
         Uo06FmaMjlSYs1T4jK7t1qzxMOmNM3roHUxPBy4BiOlyvpgKJDl/nKCoCUoioHM2wzDO
         VnLZ3Q4d90Abs5Q2OrbEoY1O4sWeY4A9B0ccAmzJ5oeppJknVQ+2Y/bxkeyckB4EBu8H
         pPRPGxfLo4Cq1Mbu8qGbOIfzhbNRfoBn0Bi5CrRKlXM0CBUZkM71jAuzxzsQCjNKmDaY
         WTdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262195; x=1797866995;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JuA/LdemjKB5oNco209sbhtGIrXKPO1QFRo656iTilA=;
        b=BDv07jPKAYgrAF6+hLRZkqsxsetEflyJYKZV0Gt6cmqeDU7LP92vAFCS86PuyRuAkU
         /bgjM3ikvscAw4ONtxW9tWgUbkuEUuNiorbJU78ZdGz6fa1Cx1HWZSY8IxhgOR4MKZXk
         gs8WE6l6t8Ba78sOmu2LPRl/Ptf0az78sKDtcPeOS8NPyE78JuSJBjO0+vb2WXQzS61w
         of8cIt+R6LS1LbMt5iBn/iH+7wkp1oAKHkNLqTiOq5SVPe2zd7Z8UKI3QErwGKOw/D/k
         1VnQ/l10diRYXoAQpUs27fwQ/UU9FNuO9dXZUtS7+MSmkmUHYRGqOM6KeuI6SSErrwG7
         3KzQ==
X-Forwarded-Encrypted: i=1; AL+hErGbLB9U5XptQ2JivhlKpDuLD1bjYhuGw5L4mb8IGAqMlQtg/zU8BH0zZqg+ubGwYu2Jtuct36Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9agTaFlKZ3FEC/PdFA6fLVgYYFzATc/IODjzNJsRPHZGNMM1ny
	oTvNAGEtXgW1BHKR/A69Cjvw7f3ZRT4GwSflzvLSbfKG5OmNhlXPT6S02xzT09iNB1GQ+sZsYhM
	NWMVYWM/lQr/EbGHYAfU5bWiQxKNheYM=
X-Gm-Gg: AZFdTZdENm8ChX0ZA6Ygr3gLxbVolO+GlvKSYtWZr8YM9n+n8n4EOg81Bxy2pICX1QC
	aL1wOytanAoiW03VcavyBjxE1DxoUAOysLv5cSlYuTGDjJIrLz4EXRl/2dpDQ47bQoIPibY3eq8
	ycIi1ZOabrigP3U+y+0xR8WSNK8GyDFw5AMgjeLe6DHUt+lz76XGG8rZAG5vUXHktNWFdRodhtu
	yEPk29pKymdoDENYptZEMDPjISIaav4ybTwClFug1ZrF5xXcrZMBKUZMIgmzJjgR7FhaiGIxMTu
	HgakPb5o8NSCJEInBt2U220aELm0Izyu5gyuSa5VDDMXjhE+82Y4iUgIXsdD1HrD2m7ft6/uXzs
	K2Cp5ee46WDVCYqftv5EMuo9FsGGDL3Fjw+OpGMNsucp4sDqHvywjYxqCunZ8RosMTRD0fc3xol
	HSMkJzdJXKToN6NzNGSdocZVWoEUeTKm9CbDxayjeDeMOqAzVjG9rbOUkf4aoT85x5MQpY7W1PB
	yUn7lv+
X-Received: by 2002:a05:6820:339a:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71c52a935a1mr11541652eaf.2.1797262194788; Mon, 14 Dec 2026
 07:29:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261024162109.307247-1-dev@deq.rocks>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 14 Dec 2026 10:29:43 -0500
X-Gm-Features: Aa3M54o9xIS2dxlG-EWF3LcQt2XmkbUO-hedgZP8jeGntLYms_Ci2foNFlW81sI
Message-ID: <CADnq5_OYBi0=9oFG2Z8Sgrw8Q6FDtvTmAYEbckKANNZdqgBGsA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16, 1
To: Andre Eikmeyer <dev@deq.rocks>
Cc: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
	Kenneth Feng <kenneth.feng@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Acked and applied.  Thanks.

Alex

On Sat, Oct 24, 2026 at 12:29=E2=80=AFPM Andre Eikmeyer <dev@deq.rocks> wro=
te:
>
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level. This happens at boot or
> at the latest under dGPU load and ends in a CPU CATERR that resets the
> machine.
>
> Apple's VBIOS trains the UMC p-state sets at 95, 496, 598 and 736 MHz
> (umc_info v3.3), but its pptable lists 95, 496, 736 and 750 MHz. Level 2
> then runs 736 MHz on a set trained at 598 MHz.
>
> Take the UCLK levels of these boards from umc_info.
>
> Tested on three MacBookPro16,1, two with the 5500M and one with the 5300M=
.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> ---
>  .../gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c   | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c b/drivers/gp=
u/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> index 2d0508861..63b773252 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
> @@ -470,6 +470,60 @@ static int navi10_store_powerplay_table(struct smu_c=
ontext *smu)
>         return 0;
>  }
>
> +static bool navi14_needs_trained_uclk(struct amdgpu_device *adev)
> +{
> +       struct pci_dev *pdev =3D adev->pdev;
> +
> +       return pdev->vendor =3D=3D PCI_VENDOR_ID_ATI &&
> +               pdev->device =3D=3D 0x7340 &&
> +               pdev->subsystem_vendor =3D=3D PCI_VENDOR_ID_APPLE &&
> +               (pdev->subsystem_device =3D=3D 0x020f ||
> +                pdev->subsystem_device =3D=3D 0x0210);
> +}
> +
> +/*
> + * The pptable of these boards lists other UCLK levels than the VBIOS tr=
ained
> + * the UMC p-state sets at, and the SMU hangs switching into such a leve=
l.
> + */
> +static void navi14_use_trained_uclk_levels(struct smu_context *smu)
> +{
> +       struct amdgpu_device *adev =3D smu->adev;
> +       PPTable_t *pptable =3D smu->smu_table.driver_pptable;
> +       struct atom_umc_info_v3_3 *umc_info;
> +       uint16_t trained[NUM_UCLK_DPM_LEVELS];
> +       uint16_t size;
> +       uint8_t frev, crev;
> +       int index, i;
> +
> +       if (!navi14_needs_trained_uclk(adev) ||
> +           pptable->DpmDescriptor[PPCLK_UCLK].NumDiscreteLevels !=3D NUM=
_UCLK_DPM_LEVELS)
> +               return;
> +
> +       index =3D get_index_into_master_table(atom_master_list_of_data_ta=
bles_v2_1,
> +                                           umc_info);
> +       if (amdgpu_atombios_get_data_table(adev, index, &size, &frev, &cr=
ev,
> +                                          (uint8_t **)&umc_info) ||
> +           frev !=3D 3 || crev !=3D 3 || size < sizeof(*umc_info))
> +               return;
> +
> +       for (i =3D 0; i < NUM_UCLK_DPM_LEVELS; i++) {
> +               trained[i] =3D le32_to_cpu(umc_info->pstate_uclk_10khz[MA=
X_UCLK_DPM_LEVEL - i]) / 100;
> +               if (!trained[i] || (i && trained[i] <=3D trained[i - 1]))
> +                       return;
> +       }
> +
> +       for (i =3D 0; i < NUM_UCLK_DPM_LEVELS; i++) {
> +               if (pptable->FreqTableUclk[i] =3D=3D trained[i])
> +                       continue;
> +               dev_info(adev->dev, "UCLK level %d: %u MHz -> %u MHz, as =
trained by the VBIOS\n",
> +                        i, pptable->FreqTableUclk[i], trained[i]);
> +               pptable->FreqTableUclk[i] =3D trained[i];
> +       }
> +
> +       pptable->DcModeMaxFreq[PPCLK_UCLK] =3D min(pptable->DcModeMaxFreq=
[PPCLK_UCLK],
> +                                                trained[MAX_UCLK_DPM_LEV=
EL]);
> +}
> +
>  static int navi10_setup_pptable(struct smu_context *smu)
>  {
>         int ret =3D 0;
> @@ -482,6 +536,8 @@ static int navi10_setup_pptable(struct smu_context *s=
mu)
>         if (ret)
>                 return ret;
>
> +       navi14_use_trained_uclk_levels(smu);
> +
>         ret =3D navi10_append_powerplay_table(smu);
>         if (ret)
>                 return ret;
>
> base-commit: 77f548b127c6de34ce271fa09ba270cb1ef9f2da
> --
> 2.56.0
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228776;
	b=lEfY1mToaNSTitb/nkpSGUFIDdM6o5LP7s4J48Avm/4rr7q4woN7o0wJto78RdmD0q9S
	 zSKYkB74hd/8owWW5dXY/nAhHEv2fyxDME7hyuzt52ql4DYVAZcb8UZ3scKduGJk/33Ta
	 8HB4jTAIuhVn5RDPybiSn+pifS35iqXKChnMz6q4zDKOuU7YKRJkOWhkNUQ4+iRuSmcjn
	 bKC23EFG1R4nS43l8RTGV+swDcUIA/urKmxMsaLmj4NLKBe95i7qeHB7DLMbtwk+5Qx42
	 OxwjFNaLgH+u0+pSHtbD5evxj4EY73/G5LyyNTxEljRUkrXKmCSzoAcn57iKL+Lg6Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
	b=YByPGA6irX/E20wp6V4aT93G+mZmvTdmrH1xqxeShCuFaPluAmXQI8Q3btmA8Dpa0gl+
	 R+erLFF7hWShPR6Hln8NibyIIIUxCv0LE/4Q5/GCtcVyWICcMvL7bk5AaO6MkIYZfi0f8
	 Gf0h7Em+cXuV/b03s87rkO2sUWDxnO5hjA+Icob/KmWG/p5KWRiCzN5keK1SbevPCnXOl
	 GZCAMqjL7t8+TR7jIGy54EblYt/sE0sIBU10FeCmKfpZ0pKYdMFITL2TuVHZOfjmruJnm
	 yDDqqM0cV1N19aH6HHxwsJ6CoIAioGUf2lNGgK6e2OJXbqC8ro6hY9kwwNmaOhx3Xuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sdu9rfI0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69269606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69269606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sdu9rfI0
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-54492d8a988so302011cf.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228774; cv=none;
        d=google.com; s=arc-20260327;
        b=ibz/7lmJIJAK1nxHx46n3L3Z9ideK7flrMpjYB4LhRxDDPUv0JQR6MLHKs1Rlzhkxm
         xaSD+vOBkBqTSfUlsgwEVjtWAJE0eiQRwXSEUmC8aZfWO7eQywu4qRnTBdl8lwrROnTt
         EoU3oxhBXG0kuqARYabLXat/EB7ctBMA0UV0RFQotleJlY9KDY3ZGfU4vw9SmNzdGA6P
         Re1+qX51k82K5a2fEBXNqEbUFkGuxZxpbxI3nyQe4KTrmR61ioC2yJnqjRvmPVgf4Jf3
         Nh0VEwFgOa8HEZ/hmAxhktfEIGrscs2QWNrxlKHBKY6l4AE03dzUa4bTe2V3N89Bm3dS
         4naA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        fh=AdtUnGHv2FHu2i2AIlNh7dgvB3GelURbKG9/UEVnHDo=;
        b=JcDz0zQaLDwj7J3MF6oeD7hpCRVwol2gwVHCiH11gms37HSPRkc8+qmleGyjVF8AHF
         KwhGU+jae8hynnGqM/dzWx0TF/Ds/hmD50YE802SMYSn75fQeRcMTH/HQ6TcCyCRiYgF
         iHR/i+L9CEeb7o5zJUZeGQXegaNfes3wQEHPUf7sAa1g+aOKPLrSmhOe0sOGjiGSloL4
         Qmh6p1SHYCk3N+pO/uz6DbUV7dvt6/3zcbCiwjqYbbLMIa9O7wMp9LjVLJR6kdgmxRCW
         ENTjyM2QUwhrxlGwMK7ZXN4KWvPxeHoHJPZnn6dL4AAQs5W6Uw9KU+xmNWAzLk1gp8Ym
         e9DA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228774; x=1796833574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        b=Sdu9rfI0qYaeqxT7J28dIyBNFOmyhka0+mZ39wvmee2xdwNK8W7xkp4bfOYWJBQht3
         HDt0E0jKqMbC2MTzFXTyPGQQoprceuIMeETSfUU/SrNEYZhj5gjAABs5srAvKmYSPDN4
         QT0szOfiF1No0xkip1KzK4IrCP//SxNnWatUSLQIrX0NUrw7kxzRlgcx8DCnvIyWxjm0
         Iw/RJIngEedok17OuS0HwCbqrDx/3S/1IybUFFTS6DUQw+TZ78semvBZkNCsKknt5/GE
         fRDlXrW7ndWomkPgq8R5HKf6ByMg1pxUjSaULQkbV2UR9geHsVSH/GA+Z1hbHgt3vC9x
         Ry4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228774; x=1796833574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kKW+YzScrJerHwcG1NpqslaYbQpCRzbLtk91Z29lq8E=;
        b=tMcArdP7a7Y46Cd85ERssr2ga3EUzhSy25gjHtpuW298TyzUKlfIC00nep61VnmXRm
         FYL/nhM3G66RwSA4OfwJ2JGDV5SPqe0u3Wwp6pXOGSrXFur/q/mZ5csaNI/FwxXLYb8k
         mSkdumCjzSt3mQEBUe0j/P7JDZqMWkvVzc6QOIYZuiIPSub3lmnWda9Hu/HRwA8sYDzB
         ljeeHR1P4vIGjpODXYF5n1YyNcdXKotlLoaki/dKMlMlJmGDhPNPKgW6R4uiZGn5D9KL
         onW/v8OmXC1QPg5qMskzLcy/22+YJR5MJWRymYL+6K2HUhl/E/7PIUxgyg9ARPpernOB
         yQpA==
X-Forwarded-Encrypted: i=1; AL+hErHuUvP3fNLMgIOcb/NHh+zAUKtc+ChRSjZWY4hOnJig93Nsbft0m4WMbiTQ+whFLwD/eWuvDyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H4PnSU/Ymy5aO/CTazjMOuongX794zemF3VSJ1IjYtNjo/3pZ
	5iCyoNw3VGHwJ3ihiKxHqY8v2TM4CD4C0sC39ACBlhtYW8aG+Qgk0WMka98YQ4tLxhRrnvWsowF
	HXaKoitvWClXi88tqx53uFlsLzJn0jT2yEqIhQqvy
X-Gm-Gg: AZFdTZfipH0LnptR6NqIoY9HJ6Aufgo/lqWk4DIq8z4v3UjdaUeIw0A7hGcLBV6cdlB
	RGvjwN3Y7aGp6/8amffMnHAwWRFb0WfY5k16Wxl2EBcIW6J6jPdP/xmuUs6Eij58NBiZ3MJktTS
	sF2wYZ1oLYwBtEoQeZU1Tza48ppPUCkKLGVIjLwroQo6L9NdjO/Tmt3oTuX4C5R7MbDYBQ8AVHC
	44lJZmPJoXv6Cs4DWThOQ+PiJCVXnZcJUfSWWCFMO5B476fdKMwZFaaGTgkVT0j3ZVrKXOAztut
	xirwkG/4UvDLf7gemvtJAB+KDdaC4rQWObtLQlGhhMltD3iuL3qfCgpV+/2zwrf1Scc5rdF8nsL
	bKGU4cE4ko/8CfKitQ6k0Qd7lVLCvSbNpF/C08ZTnuSjaYki/iqbLNvsJ3OzTQDM2fm4=
X-Received: by 2002:a05:622a:2590:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55e1aed86abmr17083051cf.8.1796228773692; Wed, 02 Dec 2026
 08:26:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261013194005.96615-1-zide.chen@intel.com>
In-Reply-To: <20261013194005.96615-1-zide.chen@intel.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 08:26:01 -0800
X-Gm-Features: Aa3M54pRUJOKKad4w267HcdmYigZyJeS8uNeHh0f6hLgmIZXlIUonu_OhkStaOw
Message-ID: <CAP-5=fX3vSBuB9K=hDcHUKQkVuJhzD=COY1sW_BaRAiQifASbQ@mail.gmail.com>
Subject: Re: [PATCH] perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
To: Zide Chen <zide.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Andi Kleen <ak@linux.intel.com>, 
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, stable@vger.kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Oct 13, 2026 at 12:50=E2=80=AFPM Zide Chen <zide.chen@intel.com> wr=
ote:
>
> Add support for the CMS (Common Mesh Stop) uncore PMON unit, shared by
> GNR, SRF, GRR, and CWF. One CMS box exists per CHA box, at a fixed MSR
> address: 0x3400 + 0x10 * unit_no + <reg offset>.
>
> CMS is not enumerated in the discovery table, so it is added as an
> extra MSR uncore type instead of going through the normal gnr_uncores[]
> array. Since the CMS unit numbering matches the CHA unit numbering,
> build the CMS box rb-tree by mirroring the discovered CHA (die, id)
> pairs, ensuring CMS boxes only appear where a corresponding CHA exists.
>
> Make generic_uncore_msr_ops global so the CMS type can reuse it.
> Opportunistically add the intel_ prefix to match the naming convention.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Zide Chen <zide.chen@intel.com>

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>  arch/x86/events/intel/uncore_discovery.c |  4 +-
>  arch/x86/events/intel/uncore_discovery.h |  1 +
>  arch/x86/events/intel/uncore_snbep.c     | 81 +++++++++++++++++++++++-
>  3 files changed, 82 insertions(+), 4 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/i=
ntel/uncore_discovery.c
> index 0a22edf4d509..170f299385a0 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -532,7 +532,7 @@ static void intel_generic_uncore_msr_disable_event(st=
ruct intel_uncore_box *box,
>         wrmsrq(hwc->config_base, 0);
>  }
>
> -static struct intel_uncore_ops generic_uncore_msr_ops =3D {
> +struct intel_uncore_ops intel_generic_uncore_msr_ops =3D {
>         .init_box               =3D intel_generic_uncore_msr_init_box,
>         .disable_box            =3D intel_generic_uncore_msr_disable_box,
>         .enable_box             =3D intel_generic_uncore_msr_enable_box,
> @@ -743,7 +743,7 @@ static bool uncore_update_uncore_type(enum uncore_acc=
ess_type type_id,
>
>         switch (type_id) {
>         case UNCORE_ACCESS_MSR:
> -               uncore->ops =3D &generic_uncore_msr_ops;
> +               uncore->ops =3D &intel_generic_uncore_msr_ops;
>                 break;
>         case UNCORE_ACCESS_PCI:
>                 uncore->ops =3D &generic_uncore_pci_ops;
> diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/i=
ntel/uncore_discovery.h
> index 142e1b56cfc2..cececf6ecdc5 100644
> --- a/arch/x86/events/intel/uncore_discovery.h
> +++ b/arch/x86/events/intel/uncore_discovery.h
> @@ -151,6 +151,7 @@ void intel_uncore_generic_uncore_mmio_init(void);
>  int intel_generic_uncore_msr_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_disable_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_enable_box(struct intel_uncore_box *box);
> +extern struct intel_uncore_ops intel_generic_uncore_msr_ops;
>
>  int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_mmio_disable_box(struct intel_uncore_box *box)=
;
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel=
/uncore_snbep.c
> index a97cd029db36..3abbc1bbf577 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6492,6 +6492,32 @@ int gnr_uncore_units_ignore[] =3D {
>         UNCORE_IGNORE_END
>  };
>
> +/*
> + * One CMS box exists per CHA box, at a fixed MSR address:
> + * 0x3400 + 0x10 * unit_no + <reg offset>.
> + */
> +#define GNR_CMS_MSR_PMON_BOX_CTL       0x3400
> +#define GNR_CMS_MSR_PMON_CTL0          0x02
> +#define GNR_CMS_MSR_PMON_CTR0          0x08
> +#define GNR_CMS_MSR_OFFSET             0x10
> +/* Type ID for CMS */
> +#define UNCORE_GNR_CMS                 50
> +
> +static struct intel_uncore_type gnr_uncore_cms =3D {
> +       /* Keep the PMU name aligned with the published CHACMS event list=
. */
> +       .name                   =3D "chacms",
> +       .type_id                =3D UNCORE_GNR_CMS,
> +       .event_mask             =3D SNBEP_PMON_RAW_EVENT_MASK,
> +       .num_counters           =3D 4,
> +       .perf_ctr_bits          =3D 48,
> +       .event_ctl              =3D GNR_CMS_MSR_PMON_CTL0,
> +       .perf_ctr               =3D GNR_CMS_MSR_PMON_CTR0,
> +       .ops                    =3D &intel_generic_uncore_msr_ops,
> +       .format_group           =3D &snbep_uncore_format_group,
> +       .attr_update            =3D uncore_alias_groups,
> +       .cleanup_extra_boxes    =3D spr_extra_boxes_cleanup,
> +};
> +
>  static struct intel_uncore_type gnr_uncore_ubox =3D {
>         .name                   =3D "ubox",
>         .attr_update            =3D uncore_alias_groups,
> @@ -6595,15 +6621,66 @@ static struct freerunning_counters gnr_iio_freeru=
nning[] =3D {
>         [SPR_IIO_MSR_BW_OUT]    =3D { 0x2e0e, 0x10, 0x80, 8, 48 },
>  };
>
> +/*
> + * Neither the free-running IIO counters nor CMS are covered by the
> + * discovery table, so both are added as "extra" MSR uncore types, in
> + * addition to the ones enumerated in gnr_uncores[].
> + */
> +#define UNCORE_GNR_MSR_EXTRA_UNCORES   2
> +
> +static struct intel_uncore_type *gnr_msr_uncores[UNCORE_GNR_MSR_EXTRA_UN=
CORES] =3D {
> +       &spr_uncore_iio_free_running,
> +       &gnr_uncore_cms,
> +};
> +
> +/* Build the CMS boxes rb-tree by mirroring CHA's discovered boxes. */
> +static void gnr_uncore_cms_init_boxes(struct intel_uncore_type **uncores=
)
> +{
> +       struct intel_uncore_discovery_unit *cha_unit, *cms_unit;
> +       struct intel_uncore_type *cha;
> +       struct rb_root *root;
> +       struct rb_node *node;
> +       u16 num_units =3D 0;
> +
> +       cha =3D uncore_find_type_by_id(uncores, UNCORE_SPR_CHA);
> +       if (!cha || !cha->boxes)
> +               return;
> +
> +       root =3D kzalloc_obj(*root);
> +       if (!root)
> +               return;
> +       *root =3D RB_ROOT;
> +
> +       for (node =3D rb_first(cha->boxes); node; node =3D rb_next(node))=
 {
> +               cha_unit =3D rb_entry(node, struct intel_uncore_discovery=
_unit, node);
> +
> +               cms_unit =3D kzalloc_obj(*cms_unit);
> +               if (!cms_unit)
> +                       break;
> +
> +               cms_unit->id   =3D cha_unit->id;
> +               cms_unit->die  =3D cha_unit->die;
> +               cms_unit->addr =3D GNR_CMS_MSR_PMON_BOX_CTL +
> +                                cha_unit->id * GNR_CMS_MSR_OFFSET;
> +
> +               uncore_find_add_unit(cms_unit, root, &num_units);
> +       }
> +
> +       gnr_uncore_cms.boxes =3D root;
> +       gnr_uncore_cms.num_boxes =3D num_units;
> +}
> +
>  void gnr_uncore_cpu_init(void)
>  {
>         uncore_msr_uncores =3D uncore_get_uncores(UNCORE_ACCESS_MSR,
> -                                               UNCORE_SPR_MSR_EXTRA_UNCO=
RES,
> -                                               spr_msr_uncores,
> +                                               UNCORE_GNR_MSR_EXTRA_UNCO=
RES,
> +                                               gnr_msr_uncores,
>                                                 UNCORE_GNR_NUM_UNCORE_TYP=
ES,
>                                                 gnr_uncores);
>         spr_uncore_iio_free_running.num_boxes =3D uncore_type_max_boxes(u=
ncore_msr_uncores, UNCORE_SPR_IIO);
>         spr_uncore_iio_free_running.freerunning =3D gnr_iio_freerunning;
> +
> +       gnr_uncore_cms_init_boxes(uncore_msr_uncores);
>  }
>
>  int gnr_uncore_pci_init(void)
> --
> 2.55.0
>

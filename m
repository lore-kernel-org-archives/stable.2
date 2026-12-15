Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342851;
	b=vT2FOqV5d0Pj6Y3CeYCY3T4SzLreQT2gehyJkMSgiB1EIFWfaKGnwSyS9RfXJRWTS1W6
	 ce6IxIvkW9ID51VWua3DmP6SscB3BoUf7zXFF84eL10ZVK89lQbWfcLnCKZmN3W2dHux/
	 08nroAnVrOyY0BcfePnSxTRUWIXO1u8jsChEUDJ+FPlf3BN8p4YwrUDTA10lfFnbG8Sno
	 EEjDk8tk8nJvzVWyWHNKf6VgUCQP+DfbIYhNYeHlcUnMVuhgawdNWKdOZwbCUEjGq0n5K
	 Lm/a7RRvFyb/E7ifs5LhW+9VrC7k8Pnt6S1SUE8stVJH5K4RByTQu2rlOwZ+bEC9YvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
	b=SkVVp6d32n+ipm/rGSAMvurSeT/z5OVzWbBzqyeeM9AVrkIRBhnJA16P44c4wvujMFsz
	 Sk4fJ6dTlcJKRIyIP4Brzk+yT3w5IyuHu4uV+qPzCBVOKbbTeyPFHj4xJe7ThynSp35Zn
	 ji2X+3abYAto1OxMq1hy0DQLzbvHWwjftq6nP9XZD1InODZtdp2FC9XHLwiYRhegX8HOs
	 bOAg1eBf0Knkx0W7WEVHd+vbp1DSKVD/3ptBj4IT3o3wxao0eigroXBh/9qxDvFEdbJCC
	 19NEE0io9+TqDppEmSd0a1kYcSoU2OVfrx9zkJlqqB+o2NhM1uRwvv6TSu1RpYis5aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8NdfoEA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E92606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8NdfoEA
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1119701eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342850; cv=none;
        d=google.com; s=arc-20260327;
        b=WrQCUKgFvy6TXjg01AMtB5/JKHH0hLR/K/bHG/fZakCBXVy3s1cw4+OT58iO0qWeyO
         /ZhNnZs2JOIDwevj/VTEzHmWZgDJ9I3H9cZUmnXeB6tgIjRjKo3q9a8TerFnXHcdAjoq
         c0s1loiY0zi8pcmP/3CcfYdXm+xAKK/tzqYaZWk1oi/6bYjqrlqy6k9SDMpQ1Lt3Vork
         iaqyyQlEuIhwH9q+KxmI3Uqa+zOvxloAkZazQ9GeLSWnGvl3GXnzjxh2oMK9xtUyPfXy
         egJkZyGdSN+Pxm54JTKbA5DMh3Vz4ngr40pY60KkxEHvF9fCoo9oZhPIxudcdDCG1c0L
         yGkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
        fh=o1Lzg1KBjOi6KZ/Rz4/UAceoS2czMFCBhswm8a6pkkY=;
        b=Tvb/OWFDHanD4V3/QMnHN79iyBw7KGgq4DA4LQg3XFazoER+bz56/dAy16xFkgtsP0
         N9SfQRWFhyx25aE55D9Du+hd2PivdnXUTiRymVqW4XS1abhqdZAYS7+PMM4MrqMfhIyC
         F63+7YrX8aQzswi7IoIhkcMBFIAotIh+Z7XYpCZkTEUaSIQgmtNWEt3JjXTJHXnt3fPr
         WcS0B8NkWwR0hNdCBWY3JbCyXmdFcA0/hCUBHAaclgF9VVLRwTLzemWVAqLaZC8Yrsr7
         ZRUvaRo1mU3O+jremtCe4nDMWDqLEwslhkBUEWJ+MR4DboRGRka+J7gcRuxv8ITwOZDl
         exNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342850; x=1797947650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
        b=Y8NdfoEAcQTave2WaAdTWVc4CNBLMUXFprOTrJPiK8o7s1E33EY/PqcaoWqdAlDoe4
         HFZJ2qxH7IWAf0VLUJeQ1HGu9BlHi2pLyN5qFtTtvXrAxPxe7MSREt/6CHe4/TM1NTao
         Ud180pAl3SQjJp7dLsAsCXziLDv70dKaXcTenLUJ+IoKW/ZyIx45lkr1eSok0jveY29k
         P9Hn+/KKNc6YF4dWEoIhTi4SJQXRJKdrKmU9wFpMTxCUBLLzx2k8qP0tiV0yaU4rgTF6
         pSKyEC5onURyByiPe8vdnGZCeWf0+hyPfUQN+Z7cIWKPBdEi6sWUWKHY60X2m/BISuIZ
         U7qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342850; x=1797947650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=njHGY5djWz6mJFRGOXguQFA8+0ganoB1ztZqqY9zmfA=;
        b=kcsmCRCOD757CjaRS9Lc6j59KimON2RCewll8Cw7xLpqA+WkTR431UBXSsVgSzcem9
         y1wtZkAnMxwZBZNkGqFzS2Qu6lX9pW4MBP+Yvpy2e9iLXOHMkflgy3Y6HD4BS20jUQs+
         yJNcaezsk7tM0nT/m9zxQYofkSHg3KyiitMmwufMo90ZtSzbAeP7pSHW1jz76zbqXv4W
         YCdHUSUjIv5C20gi2vSaBfn2BYsF7bS0TGsA1MpU7pgS/b4PYAx0bA7Nse+3JFEaEDiR
         8sQp7KSBk/BzEv7GbyvMwx03JZge58HWd+JM6QRGYBjPBrOmC7mf3duqSLSux5hRfcuV
         oVUg==
X-Forwarded-Encrypted: i=1; AL+hErEmjBzWp5g4/CvLf2i+wjxaSCaxaPGScwPIRKiuaWEH/7xt32wjAaFgzym5YPCZDmPgh7aEE5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVMEjfJaO6qXu6745AZyFeYcXIE7/amEcoB5RfxyZOBcunid+P
	5gmOGKIFBdDJRlyCMqAO2Rt5/fxwFQnIOFSBUz2OuLzjssFNSO/oRPxm+LBlxjJdXhOaPCG/xp5
	dWSCEg8d/xtox8QFtCwWfXc8hfnxt9Oo=
X-Gm-Gg: AZFdTZeinTv3n0TrFRwvcQxLd94ylnx8N0kay6BBQMF3/LqfoTnDkyyPOMeORsGJApB
	5F+74EL4oPyj/hTMiRtOLU0LmSDlHOJqd7Sh6Dz+KCgNK+iMgeaI70/q6kIqwSOuQeBzzZ2HQC0
	CRspAiGjVGmdnBut2tSwp+R8cQJo/5zFIc0YikSUwhGq5/hb0sFpG3r6GBHok32bwqPOqZvEgKs
	+TmA4j0XiTX7XNDOg8Wp8Ye9VFkOvSdJEwMhaaUxt12zlBQQLMh8oiPZAa9UgVpf4UK8MbPK3Av
	qFHmO40z2L+S3gv3o6NXVur/BZf5PiemisE9oDOUZVYa+VHmyJvnGeiO6WNnQeBd0fgteGPEOd+
	dviEF16yrgXO0TN2lElgQNDSZXTVRnUrDdAI1
X-Received: by 2002:a05:7300:7301:b0:389:ebb6:7d48 with SMTP id
 5a478bee46e88-38a40b6b25bmr3096154eec.22.1797342849932; Tue, 15 Dec 2026
 05:54:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
In-Reply-To: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
From: Pe3k <pe3cek@gmail.com>
Date: Tue, 15 Dec 2026 14:53:57 +0100
X-Gm-Features: Aa3M54o9hox8pKvi3vObnRre9idytS0Gku_QO_X-vAvYCIhG_EkUMn1zwyXcW1k
Message-ID: <CAGvcwsAKx9fizg7+n-nD3kK3EjBuZw-nSZTqX4=GXVjWF_RO2g@mail.gmail.com>
Subject: Re: [PATCH 1/1] iommu/vt-d: Share RMRRs among functions of a root-bus
 PCI device
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: iommu@lists.linux.dev, Kevin Tian <kevin.tian@intel.com>, 
	Robin Murphy <robin.murphy@arm.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolu,

Thanks for the patch.

I tested it on the HP MicroServer Gen8: v7.4-rc4 plus this patch,
intel_iommu=3Don, translated default domain (group 10 is DMA-FQ with
00:1f.0 and 00:1f.2). Each run is a fresh boot, 6 parallel copies of a
10 GiB file to ext4 on an AHCI disk, drop_caches, compare hashes, with
an iommu:map trace filtered to the RMRR (0xf1f7e000-0xf1f94fff).

To compare, I ran the same tree without the patch (same config, same
build), on the same day and disk.

  v7.4-rc4 + patch, 4 boots: all clean. 0 of 6 copies bad, no failed
      ATA commands, no DMAR errors, no WARN, and no mapping inside the
      RMRR in the trace.

  v7.4-rc4 without the patch, 3 boots: all failed.
      run 1: 94 failed commands ("Emask 0x40 (internal error)"),
             34 maps inside the RMRR (iova=3D0xf1f7e000 size=3D0 from
             iommu_dma_map_sg <=3D ata_qc_issue); libata retries saved
             the data
      run 2: 68 failed commands, 9 maps inside the RMRR; retries saved
             the data
      run 3: failed commands and 6 maps inside the RMRR, then the ext4
             journal aborted and the filesystem went read-only; after
             that every command to the disk failed, including INQUIRY,
             until reboot. SMART of the disk is clean, no errors in its
             log, and e2fsck afterwards found no damage.

All earlier runs on this machine in translated mode without a fix failed
as well: 6.12.118, 7.3.4 (4 runs, one ended in an NMI), 7.4-rc4,
v5.11 and c588072bba6b. 6 of them corrupted copied files. The clean runs
were 5.10, c588072bba6b's parent (2 runs), iommu=3Dpt, Jerry's one-line
iommu_dma_init_domain() change (2 runs) and now this patch.

Tested-by: Peter Nouza <pe3cek@gmail.com>

Thanks,
Peter

On Tue, Dec 15, 2026 at 6:49=E2=80=AFAM Lu Baolu <baolu.lu@linux.intel.com>=
 wrote:
>
> On an HP ProLiant MicroServer Gen8, slot 00:1f is a multi-function
> device on the root bus with only two functions, both conventional PCI
> functions without a PCIe or ACS capability:
>
>   pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI e=
ndpoint
>   pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI e=
ndpoint
>   pci 0000:00:1f.0: Adding to iommu group 10
>   pci 0000:00:1f.2: Adding to iommu group 10
>
> The ISA bridge (00:1f.0) and the AHCI controller (00:1f.2) are therefore
> not isolated from each other and share IOMMU group 10 and its default
> DMA domain. The firmware declares an RMRR (0xf1f7e000-0xf1f94fff) whose
> device scope lists only 00:1f.2.
>
> The default DMA domain is initialized by iommu_dma_init_domain() for
> the first device of the group, 00:1f.0, and only that device's reserved
> regions are carved out of the IOVA space. As a result, the RMRR range
> stays allocatable although it is identity mapped in the domain. AHCI
> then gets IOVAs inside the RMRR, which shows up as
>
>   DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not 1671=
19001)
>
> on older kernels, and as failed FPDMA commands with "Emask 0x40
> (internal error)" on newer ones, with silent data corruption under
> write load in both cases.
>
> intel_iommu_get_resv_regions() already reports RMRRs for every device
> downstream of a PCI bridge. Do the same for the functions of a
> multi-function device on the root bus that share an IOMMU group, and
> hence the default domain, so that whichever function initializes the
> domain reserves the RMRR. Compare the IOMMU groups rather than test
> ACS as pci_device_group() does, since ACS quirks may sleep and the RMRR
> scopes are walked under rcu_read_lock().
>
> This covers devices present at boot, where bus_iommu_probe() adds all
> group members before setting up the default domain. Handling
> late-joining devices dynamically attaching to an already initialized
> domain will be addressed separately in the core.
>
> Fixes: c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu=
 ops")
> Cc: stable@vger.kernel.org
> Reported-by: Peter Nouza <pe3cek@gmail.com>
> Closes: https://lore.kernel.org/r/CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxi=
qhvKrjD2nQeg@mail.gmail.com
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D221713
> Suggested-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
> ---
>  drivers/iommu/intel/iommu.c | 33 ++++++++++++++++++++++++++++++---
>  1 file changed, 30 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..058f2108688d 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -409,6 +409,29 @@ is_downstream_to_pci_bridge(struct device *dev, stru=
ct device *bridge)
>         return false;
>  }
>
> +static bool is_root_bus_func_sibling(struct device *dev, struct device *=
rmrr_dev)
> +{
> +       struct pci_dev *pdev, *rmrr_pdev;
> +
> +       if (!dev_is_pci(dev) || !dev_is_pci(rmrr_dev))
> +               return false;
> +
> +       pdev =3D to_pci_dev(dev);
> +       rmrr_pdev =3D to_pci_dev(rmrr_dev);
> +
> +       if (!pci_is_root_bus(pdev->bus) || pdev->bus !=3D rmrr_pdev->bus =
||
> +           PCI_SLOT(pdev->devfn) !=3D PCI_SLOT(rmrr_pdev->devfn))
> +               return false;
> +
> +       /*
> +        * Compare groups rather than test ACS, as ACS quirks may sleep u=
nder
> +        * rcu_read_lock(). At boot, all group members are probed before =
the
> +        * default domain is set up.
> +        */
> +       return dev->iommu_group &&
> +              dev->iommu_group =3D=3D READ_ONCE(rmrr_dev->iommu_group);
> +}
> +
>  static bool quirk_ioat_snb_local_iommu(struct pci_dev *pdev)
>  {
>         struct dmar_drhd_unit *drhd;
> @@ -3533,17 +3556,21 @@ static void intel_iommu_get_resv_regions(struct d=
evice *device,
>         for_each_rmrr_units(rmrr) {
>                 for_each_active_dev_scope(rmrr->devices, rmrr->devices_cn=
t,
>                                           i, i_dev) {
> +                       struct device *type_dev =3D device;
>                         struct iommu_resv_region *resv;
>                         enum iommu_resv_type type;
>                         size_t length;
>
>                         if (i_dev !=3D device &&
> -                           !is_downstream_to_pci_bridge(device, i_dev))
> -                               continue;
> +                           !is_downstream_to_pci_bridge(device, i_dev)) =
{
> +                               if (!is_root_bus_func_sibling(device, i_d=
ev))
> +                                       continue;
> +                               type_dev =3D i_dev;
> +                       }
>
>                         length =3D rmrr->end_address - rmrr->base_address=
 + 1;
>
> -                       type =3D device_rmrr_is_relaxable(device) ?
> +                       type =3D device_rmrr_is_relaxable(type_dev) ?
>                                 IOMMU_RESV_DIRECT_RELAXABLE : IOMMU_RESV_=
DIRECT;
>
>                         resv =3D iommu_alloc_resv_region(rmrr->base_addre=
ss,
> --
> 2.53.0
>


--

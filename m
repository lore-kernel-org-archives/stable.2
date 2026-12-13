Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187476;
	b=5UedsBW2pjKG2K1ZIxDt0BX8iWHlLGli5u5+Pwc0XRNgySOygXGOVqDZOp6BlYrMi4Dp
	 lGuIrb/dUBQsLS5rKrTTHpSr/k5nvyPEDIM0xaoARQVnpBzX2iokaSz2dFkFztqpQQtwH
	 pHdouB2/ZLUuGDLk84CSUH3tYahzZK7mTn2BHmH7MLk+82LpCBmQ+DMawbQz/+LB7+b9k
	 NgwySorcby8yspi6Bv7bsqSyWrbYnSr+SnrrV2TFxEjRqfvU4i9bGvBKLRkGi99tc2tps
	 pShi6CQOfrvR+4pPwUt9Y6CarCulkycTBF4ywAbAXUh/NxBRdeI/LnrjIQSZV8mbtbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
	b=rXWZNxz8r+q5qzyZpExloJZxL5fLH5Gqb4R1LoZ1JNFjpj6WpqsyK9JCktVEal1xPQju
	 Tu1nGYWcLSqddHqo/R+0QSyB81SGFnGsH1hygR1iJLxhKNrCXBIxw3Hh9wUwFS3jcC/f7
	 k+G3no1tcTRjJSeRk77w5qVDG+Sa73AK5CkypEGEy1BuhfmMejFqFeaPhSiJizVr9C5Ju
	 53hW3YE7XEgN9fiA8eB9aNs0MnD2d/Vl9LxArMNuzeaSHvKn1g6QgLkS/c+ibrMqX4glv
	 MJnSVw7gxgujJRk8N+0V3uqoo/aRsfrFKlB9u+kMQAKsPy9pc4uOPu9Pr1SJ/fLgBNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+w09Ku7;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A25606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A25606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+w09Ku7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so5655015e9.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187474; x=1797792274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
        b=m+w09Ku7HMySdgvUl8ATfvqIcd5DLLGzEswN11Rwa3H+3fS9lrat660mdXTHlUXo+Y
         CmtBiW3YOZnL3mT4btwT38Bt4Xv57ULfRCkrnT0EzOEpcj0Zau+/vuejatzgF36oDMdr
         jjskmJ7jeahIV3h9oBKUPCRM8741OsgJNj8j6SWLY3O0LkEXw2QSC9AP24RYPwRpngq5
         C7tLOJZuNp2c+O6wO4u3wPIrmBZQ1/B7o3Y4yPI7JXe1sj86DjThPDMtjPdCBpinGPAC
         UP2Uyeu3iH+87wN2v/1zKxnq9fGZUP5HTFXLDV2H3TbYl/zMCreR9bJ46jwj5q61AG+y
         qdVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187474; x=1797792274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fIPM1EuVq+yzvtD7P1DidcWFXDO2norsS2WtcaQJUo=;
        b=KUeSxy392211vfsx/VFSpuTPymRub65+70q653WcduuHTcC9P5S1+uY+SBrp+Bcj56
         +95A1gjR42c08s0RPtYArOY8nJ9ob5lN3+KzKP4RveDC0Uv4fP07jRdct0KVmIn05BLp
         GW6DynYM5GPpV22OQnEnHaWNYlcK2gcSKM6KYyZaqi9180a2YmCUaGYmo4eV4CCevUbA
         yi3CoWMxTMRjt2cGCa21qCGg5ouRfSanjjc5fkeMCh0jvy9ejpJFTazeHdCwI/lVesRO
         2uoLEKaOO8My6xAaXnnc8T0vShMNwFCzWTFtHPsHLaDInFFDbqf6/gVXnCqMCUvo6a51
         9vlg==
X-Gm-Message-State: APuU4Z8iS7R51TrWk4DVELEjQ5W82ElHRlrkqzbL30dLTlFFN+Nii1BI
	1M16UDr+PiXkwxes50lLDU2EgnzEQeomJXEmhoak6aLamM5Ro2sPDTYj
X-Gm-Gg: AZFdTZehyF0pmQjBxca9oEXNeWVrDJJ86tYzioknWhpCItEOxXeITZFza3dCt5zeO32
	FoT0R0Y8JVeHejOVi1Pf4o5yZ9kn4dzsdfVWL9OmvjCo1Say5VzyM/ETvHIhM3JBYqqPgOtB1PH
	r/Oulhd3R19tWHVT0PrALalpYHUeztMSlk3+lHRuS2UYA+O2Frqm3iFFAxhV8STCjvSmIdmei6x
	m9iwgHvKCm3CTVY96jP4U3xIV17DtiAiR5eZiOsL08Dl9YLJkZmNpmFhAWRpeAHxc+huMXD1djB
	RwE7RpvEa0N0yHnO6IagPk0cB59+kgwJxSnCNuMtMxROs54nBPtONahj+WNylIFv1PhIfEFCAv8
	9pGYKAsfq20C+iKLQr1iMnhNI8NTifF5IcZ9UQzSL5C6YRtQjpDIVUK2pC8WMy6idIJ1BbwwYhY
	P0/W9+xn2IZrikwHMTrK+hc85NdIB5F2ikcxlNgjVk9jBZpQX3wUt6Ac3NtzbxxJtUNyNCCYaZX
	jAPfXy6h+zPVrV7crG6u4ClNLOV9yueiQlMGymycqzkMzHn1Z+WVvPgx1nZItjdDsXdHKUcUnZt
	/ocESCzON9vUAu+TR5WsPpNyVG0F4Zzy88WZe812y2FUeX4u2drE2uQJcUQClCvBzhR3oWCx2sS
	gD0ft8WAbpyBfeQGCG4ih88+Szztn7SPOJKaYrAXeafhwsA7/RZymPWCJ1d5BsPmABxoLatFQ7o
	etJbyr6N6C1N0R
X-Received: by 2002:a05:600c:8b12:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc34d2cca6mr87236975e9.12.1797187474352;
        Sun, 13 Dec 2026 10:44:34 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7ee59b77sm50742905e9.11.2026.12.13.10.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:44:33 -0800 (PST)
From: Oguzhan Kaynak <kaynak.oguzhan0@gmail.com>
To: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
Cc: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Koichiro Den <den@valinux.co.jp>,
	Leon Romanovsky <leonro@nvidia.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: Re: [PATCH 5.10/5.15 0/3] Backport NTB DMA release fix
Date: Sun, 13 Dec 2026 21:44:02 +0300
Message-Id: <20261213184402.254384-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261105122035.2021-1-mdmitrichenko@astralinux.ru>
References: <20261105122035.2021-1-mdmitrichenko@astralinux.ru>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Nov 05, 2026 at 03:20:30PM +0300, Mikhail Dmitrichenko wrote:
> The fix is needed in 5.10.y and 5.15.y. Include two prerequisites so the
> upstream fix applies without changes.
[...]
> All three commits apply cleanly to v5.10.273 and v5.15.224.
> Build-tested only.

I ran the series on v5.10.276 and v5.15.227 (it applies cleanly there
too). The setup is two x86_64 KVM guests joined by an emulated NTB
device (an out-of-tree QEMU model and driver, ntb_hw_qntb), with KASAN,
DEBUG_VM, DMA_API_DEBUG and DMA_CMA enabled.

To reach the doubled-and-aligned allocation path, the kernels use
CONFIG_CMA_ALIGNMENT=4 (lowered from the default 8, so CMA only
guarantees 64 KiB alignment). The device's second window is 1 MiB with
a 1 MiB translation alignment, so when the 1 MiB buffer is not 1 MiB
aligned, ntb_set_mw() frees it, allocates 2 MiB and aligns inside it.
Each round loads ntb_transport + ntb_netdev on both guests, waits for
carrier and a ping, and unloads, which frees the buffers.

Without the series, both kernels fail on the first free (5.15.227
shown):

  DMA-API: ntb_hw_qntb 0000:00:04.0: device driver tries to free DMA memory it has not allocated [device address=0x000000007bd00000] [size=2097152 bytes]
  WARNING: CPU: 2 PID: 197 at kernel/dma/debug.c:976 check_unmap+0xe13/0x2420
  ...
  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:758!

with __free_pages() <- free_contig_range() <- cma_release() <-
dma_free_contiguous() <- ntb_free_mw(). 5.10.276 shows the same DMA-API
report and VM_BUG_ON_PAGE (mm.h:718). Every guest that unloaded hit it
(5 of 5, over 4 boots).

With the series, every round took the 2 MiB path and freed it with no
DMA-API warning and no page state report, and the CMA usage went back
to its starting value after every unload:

  5.15.227: 20 rounds over 5 boots
  5.10.276: 21 rounds over 15 boots

The emulated driver implements .get_dma_dev (returning &pdev->dev), so
I also ran it with that op removed, which is what the in-tree drivers
on these branches do (ntb_get_dma_dev() falls back to ntb->dev.parent):
13 rounds on 5.15.227 and 10 on 5.10.276, with the same result.

The boots end early because these branches still have pre-existing
ntb_transport teardown races that the series does not touch: mostly a
KASAN use-after-free when the link cleanup work runs after the module
removal freed the context (one of them lands in ntb_free_mw(), on the
unchanged mw->virt_addr check), once a TX completion reading the freed
window. The unpatched kernels crash at the first free before reaching
them.

Tested-by: Oguzhan Kaynak <kaynak.oguzhan0@gmail.com>

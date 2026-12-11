Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985202;
	b=pblPQofnb5mbocuQRKRpvUg+DtCfAZK3kG6HgxphxVrkX/SO6WFbFryAtIwb8YY8YRtO
	 pElxybbZhYznck+yJU4DAyRUyxj7EgSESeQzqZMkVYt+tX8cKw4X91VnVyrgu/rYEz7ln
	 Hazfxc4LpsrDOIkBDidIGwubO45jIBqQo/WLQE3Z2V28ncbSOwCpUZPoiDmwKNTJE/UZt
	 edN+z2XBhkftdiObru/h+VrKy7OgEp+n+GQsZrlgyABK1jlG8rOCVUypzXhChmxM90RI0
	 ovqP84B9kruq87CvSbWsDhRGK4GpwHAp9/vRGS6crSfmZ+OBiHSJsUfPKIzbwVUT9xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
	b=njnQuip12L4wFPTzHjkMWbgZJ1SgI1RCY2F7hWI1wKb0f6k5U/mW4DZH98jQRelFpWk5
	 jSlZiE4a0idcHDm1nI65bOWLY76D/4aZUSDtWCh1W/y7NyOLld93mWlbJVGs25IpN+dFa
	 ahnGw5w9ax8bRiImV4ifvfsqUOB33aaPCUoyPUE9JL3vqQHOX/9N4uEXp0jDHUmUv55OS
	 qgcyoodPuAWATMGyfu7KWj6+R18aB4oYGSqkh8mdTp4FX9t7+GX/KtV0S5mmIA+b58s7Z
	 Cfb9s7AAkdyxBWjDw3NIQKYZxQ5LgTKdBiPTtSvGqf2CKlj/SBMbXXU8yG0OfTMxQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUfxFBRm;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3875C606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3875C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUfxFBRm
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so342543e87.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985200; x=1797590000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
        b=FUfxFBRmIZDNi7w0yO6BHk3yEKN3/7bVGP8cBoIOSFGEklY+3Yx2sAwMzzCjS3+j7U
         P56KV8LHVMX51POckKZT3Pglyd3dsul6MUXUUPSwxPbisEWU2+9pZ/QY7+6mqf+7moIC
         RwkPYx2DHahIPbHLcY0VX+aaNgje5HdNwkLi4u3TZ3j2foaEwBQ2+LdLSkKjo4u6tfGy
         9ZLGGfbGy0angYmAJtrYoThqPECbxYp1HXW0Rk09PaTywxA/CSozJW77O0Lqpu6WKngi
         tyoAJ2C6VjcWRyk4oHli/gMPutWvQRnNVecdXWoizC7fA/xHjYaYgTKFKDlp9ovDhW8j
         GL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985200; x=1797590000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTxc4vcwEzxxZ2Zlm4Bu+kZTVczzA8ibe5BM343/6Fc=;
        b=yvJSkEJfUjtnpAlvUMOYnrDQXGnIPmSMNJr5ypujcju9WG8a87NHdr/RPmcFOE/ARO
         HR3fuzsDDTeHF84lokUjVCCL7iP1GcFRTtMuq54IqK5E9IZffop+iXlVgO1enG/iC164
         KFRpTY6d6nQJeupOXvQzOaZoe1jJcklGrrPXlhFaRnSwMoPFVoyQe0s2p4NLJhBJheOf
         UGQ9ZFs+Bxm4UD3S+bDbSvMzhSwObeBi2sa182opuZhEoDL/D/J451TwuO5cVwG7cPB2
         sTKexRvL6lkem2h3/0Q++AV6ctUrsG2SpQwYLia9GiAtzebrLTtYrQZLZn697yRTesXD
         vAkg==
X-Forwarded-Encrypted: i=1; AL+hErFXvj7VkIqXqKLwAheCjWfEnGhFjbAzAVBkKzFuEzYdBX2pZFxUU1MdoaK4ohOtTpE+x40O3pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE9TYkCUxiH54Qfcc2FOvU8qwuZHoRy1jTXinIdWl/1zOMGWV3
	CrUUXjaCFepLJQ64QyLl8RtLWQPQTsaTLlAQvsY9qEMjBiBEFLf1jkWv
X-Gm-Gg: AZFdTZe0vr/nDrwJJj77kQWBCiRf/dEquCXJu6KHSN7RtF+Azm072/hmDgZUc8XMayR
	zUQ6YlrBNgr1ifZPu1A9XJ2FVcFO30CkZEvnyPE0VOthM4jiOlBAVKjet6/+VTyKZxWaxAxHHOf
	57KLnXTLSqLHdDrbnQX7ldHeCKWA+p/gXF5hL5y2Ws2Vtx5x9wVNQ68IxRJ+vSxGrTV81Li3N2a
	wdJRgG5OC8KnsuuCDCFUNCFP8O7ScEo0/QEVmv72Z7XH2tuPDzgQVHA3qzA7D0H7P2Bo69lTpPE
	dq/ZJa4AW7xGa4jPi56TXMIsczuDdSMSnZTzSSnDtHxEu5Usfa5McIWhn5dtjaSsOO2SpJqBqDF
	vaiULm2nTz7MJQyvDzHtGPuRKL7SY84s+wmhVyS/Xl++7f7XsJ045QNiDyEjPKEIjDKk+r4Gti/
	uxix4hn22AB/z/EbFKDbGDNr9C+iXywpA9nZJdYMuX2By/bYHrwg4vK8kZLOPN1y5ujgo+euFKY
	l6ZIi1bjfy4P6/Y9leIOquEnFoAcfBM0o0ukDXTHlIWQW1HxOxckNpr/G1xuEDTWvEzyiszgbTT
	PuNenMW4YabrvV2Ts+P98bZT2vE=
X-Received: by 2002:ac2:5685:0:b0:5c3:9bc4:366f with SMTP id 2adb3069b0e04-5c5055c7393mr579540e87.57.1796985200297;
        Fri, 11 Dec 2026 02:33:20 -0800 (PST)
Received: from fedora ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504754b3csm465566e87.10.2026.12.11.02.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:33:19 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Al Cooper <alcooperx@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: sdhci-brcmstb: wait for forced card detect before power-on on BCM2712
Date: Fri, 11 Dec 2026 12:33:16 +0200
Message-ID: <20261211103317.215117-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
References: <b3c587c9-49d0-4974-a75a-e6216326e719@gmx.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Stefan,

thanks for the review.

On 08.12.26 20:02, Stefan Wahren wrote:
> Try to make it easier to read for reviewers by dropping unnecessary
> informations (e.g. timings, magic hex values, downstream stuff, AI note).

Will do in v2: the commit message keeps only the mechanism and the fix,
and the test results move below the --- line. I'd like to keep one
sentence about the AI assistance, though, because
Documentation/process/generated-content.rst asks for a tool that helped
find the problem to be noted in the changelog. If Ulf prefers it below
the --- line, I'll move it.

>> +		dev_warn(mmc_dev(host->mmc),
> Is this safe against a possible log flood?

No. It needs card detect to stay unsettled for 50 ms although presence
is forced, which never happened in 100 test boots, but on a polled slot
the core retries the power-up on every poll, so it could repeat. v2
uses dev_warn_once().

> This approach looks similar to SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE.
> Should we move the SDIO_CFG_CTRL_SDCD_N_TEST_LEV handling into a reset
> callback like sdhci_arasan_reset() ?

The wait is the same idea as that quirk; v2 mentions it in the commit
message.

For the override itself, I don't think moving it would fix this bug. On
Arasan the CDTEST bits are in the standard SDHCI_HOST_CONTROL register,
and sdhci_arasan_reset() sets them again after every reset. On BCM2712
the override is in the SDIO_CFG block, and a reset-all leaves it alone:
on the CM5, SDIO_CFG_CTRL reads the same value before and after both
reset-alls during probe. Card detect starts debouncing when cfginit
first enables the override, and the first power-on follows within a
millisecond or two, so the wait would still be needed if the override
were written from .reset. Because the wait sits in .set_power, it also
covers a reset that restarts debouncing, as the Arasan commit describes
for its controller.

Where a .reset hook would help is resume. On 2712, mainline's
sdhci_brcmstb_resume() neither runs cfginit again nor restores the
SDIO_CFG registers, so if they lose their state in suspend, the
override is gone; the Raspberry Pi kernel calls cfginit again on
resume. I'd rather handle that in a separate patch, with a .reset hook
or by calling cfginit from resume. Would that work for you?

I tried resume on the CM5 with the Raspberry Pi kernel. It offers no
sleep states unless the bootloader advertises suspend-to-RAM, which the
bootloader on my CM5 doesn't, so I removed that check locally. In ten
pm_test=devices cycles each with and without this patch, card detect
was already stable when the eMMC was powered up again, and with the
patch the wait returned at once. pm_test does not power the SoC down,
though, so this doesn't show whether SDIO_CFG keeps its state over a
real suspend, and without a mainline device tree for the CM5 I can't
test mainline.

Best regards,
Artem

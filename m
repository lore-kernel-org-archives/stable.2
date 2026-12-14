Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288229;
	b=HER6M2RPlBR7xZ9qi9cRiyf33EPmWiac1sa3AJop9MUtHeAxi/ljxR9AbIlwm5AfL/Gq
	 HNv4Fxi6NTsb/dRXjD1Id3psBg0n+urIu543QF3rKOIk4GgnoywzKFsxFliRS7xxi+CtQ
	 fGzatKYIxyujEUUjWW+ZgC81qg+tBE7v6IyeC3xmsMCKPr+tqOxHJExNOjotAV88tIMAO
	 0J+fVrIG3aVrX64uKHwni5YiELg+TmmGS/PnnR4kBTg1tuVeiLlEIptES0ykrn2OLneTH
	 huNzhpC03oR6HPbRjwufwce2i1OdSFkeJrCByVGBHwLO27KQP5FnqoTD1B5AKzhM6Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
	b=m45iuardxNhZF5uCrwCW68xfmKy8wjMPNYz0Q34cjn4CRveuVTbdZ6mHIspLcpHuyWfi
	 lr3YMi+4jUcdrSrPEWgoFi8ZiitSAM9hhp3A0RGSSqJjZPGE3LXE2fsH6Lmi27fHS/IV2
	 SgkwF8DZYv7VXRBCkKkvrPxPLA3W6PMgkJvyWX3c9EyiWPwkCc9RkpwLoUWl4MPdqBTKM
	 youEbi4O40XlZLuVjJHNztUSuBxmHXhPC5y3CM5hnK5Kv/tlk8CNfmQNfbuZZ3Ix1g4PH
	 C4+n/C3k/V29H+veDoGR9gwSg5gtrcfoISlCtKd2nM8SgxGZo+Rjn9qxsK+SFEv1s7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gu4q/FQQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E853F606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E853F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gu4q/FQQ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c91e29ebaso19093585a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:43:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288228; cv=none;
        d=google.com; s=arc-20260327;
        b=MZJ6xyPOCC1MfEMYt/hWeTcg7kO0SnwAvMsmgkJ6m4sIvADSnEla1BCZwMxTPtsdWz
         0izsrRb5jg/UXO1FV7esVHIi9Gq3nxWsn4RBJGaAHqOzMHg155qCHMNS0C5t5iGUY/ay
         wfDMSals40hrVgExzlrhT5gbfeEBuHEEHmnmOKdyKtWsfGo720LPxSLqW6RpvettbMVo
         hisWerh9O+G+XmGWagRonVg3i4BipFRYZTvrOSkMKEox4Cqrf7/8ZCYZa62NSQED8q5W
         1SWXJ7MiAW/kmtt7sTVlEyp0ZBLUOQqakxF2IL8vmgmQdcw6hNKVZJFqaR0jVdvF+hwV
         Brig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        fh=1pTHYCMLn6P0vKBEwP3038iHGm1SqODIqD5on8qV6TQ=;
        b=YZVL1XJAkjrJq7ey9c1pTCc0XxUf63mF9ccdKhxrFOcKjOZn1KFShG9WaV733H3D8e
         C0KuKpzCBWrQmwqxj3BHlC7getbuy3GjUXgLY2lLxllNN0NmPMdBCPyHLGlvKTofpooJ
         JpEOCxCMQwkkPKLwNh0EugID+QqAzsE88gqDZeM9dQ69CzYiBaGVfsYxVmW2b1REwod3
         c53AkXHjMI2u6iLWZM8KYcoX52ZQvF3GSlq0DC1o6H2W72cITVmozoPOLgBeFEOCkBjX
         +NHMNhOkD48aju8xollAD14BJzLi05vBoHHry1Hjg/L7EPC++uXniS1lbppzBJnuDKwA
         pkDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288228; x=1797893028; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        b=gu4q/FQQ+qryCmRdpu8r+1KADy/AHJwfpdKHw8TXW4G+JZkUffrMzsUOuaorEluYSb
         DEZ+Mr6Wh4FUR1c6IJGEbgpy78blZdKwPvjJoO+BtcmS9uiNvq6JrmpB9p7zvehd0Wd8
         s8o1IOAL8lBNemZjf2YycvTUjVBtRJssHaqqGpxM2vGyziKsCGrpy+sLQ73JYY+UKuH2
         Ub0htxSGJ98T8hjGTNsFoNqnM3QQ8KffNA4wXEBI94rEj8maAZvkX9ulvr98+V5yOmUY
         53SyLHd81SsYIBbSYN+9W4DobBmjl+qktEjfZb/x1lJ/L6jsxJnbFnVxrU3ZEmmTVSqK
         KRCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288228; x=1797893028;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        b=03UPBfZwCDlx47s+KJky0XLYJiYNjjiz+lEkEV6lzZFgcfsVUTxSmHWapxnB49G94Y
         wJKAx1UdyDWi8JF5O2hnN1wVt5Y//bPiOgm0iyM1aJq+CIC6oIQhGxx/XLANomVHbX0a
         d44m7uwE5DphhU5Nli/ReG60qEY25z4jjK3GmAHHSAkigE2ipUU4klI/0t/n8ngGhafc
         qmQPbQ0pcAH3sq87fhyFDQixAUmFiEVl7Tz+N9btejzDfp1Gp29NI128mo9LqMIKhunU
         NhD+MuNkeVZ4b/5g+kNHTYPEDG+5lPL6FKLJUIul+sVQlbwWZbIgIW6DBgzICOU2I0kv
         OdiA==
X-Forwarded-Encrypted: i=1; AL+hErEK5wk+oqh1jOKWNiYH3Aii2E/NIRDhRq1uJCgMqiNcH1IJB8s14wptz3OCwHYu2RASF+35X/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pcDvj0QUt9MCFRZWVQy7y3Zu1NJKiebbDtEa6e7WSuaCzZCDF
	yEXu04MC+LYTrHd4UmN61CQpAPOsVD7eTAqptph+OKAvO86yFVDoXNmK+bptDJ1CcRHAT1lG+VS
	HQgrAKr3CmnrDyfVkHeoezWAV6egQTwM=
X-Gm-Gg: AZFdTZee5UrWW65/4ZfiSryaQLOwc+YDi/Hs+1P0un0u7LxPZkev9oMJpGdfen6DoRo
	5gUE4erU9mGJdG6wEFDPSesOjineyM48z3lWrYbR7cZMaA/C5uPVK9Lqnm8RbKybYuIsWZ1EWIx
	iMj6oT9v2aEqXYY9MGlcuSaib1S01Jwn/r6SMJEIcCebOXF8hpQixvwj7TAB6hn8XSXKRyNsz6b
	J5/sfv+nPJoYKK7DaIg3nZkLlCEmwuO0wVqPG1ZlHjAZyiJFEEMLxzLhAy3kpWzHmJIBexhi0Yf
	jImfw4+TQP0PeDxT1txeudIMCWMRLYaKoC+4GuiGfPTZAKE4xX50tMqAd4erg2FMVoEI/PbSb5B
	+8AljCbM4Hdj9XBzW7FcF/j49xVZau8vA4mmYLV1OE5X944euRJO6ERjR1SJdrOr6mhO4J4AJsY
	PMx2j3wtTqjpbtliG3hQOLg2M=
X-Received: by 2002:a05:620a:f04:b0:94c:9c60:bf42 with SMTP id
 af79cd13be357-94c9c60d207mr576542985a.16.1797288227576; Mon, 14 Dec 2026
 14:43:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com> <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 15 Dec 2026 08:43:35 +1000
X-Gm-Features: Aa3M54p89lpWgTDSPnU0T8La53nb3-s6YzHodx2f4qvyWxU5Xxkb0CVEjOz1zl4
Message-ID: <CAPM=9tyPtsXnmhHW9VqEaZJVHpSc0OqhXO+qqMOXRWEJMu+jOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper
 and Blackwell
To: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>, 
	nouveau@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
> @@ -0,0 +1,45 @@
> +// SPDX-License-Identifier: MIT
> +#include "gf100.h"
> +
> +#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
> +#include <subdev/gsp.h>
> +#include <subdev/timer.h>
> +
> +static void
> +gh100_bar_flush(struct nvkm_bar *bar)
> +{
> +       struct nvkm_device *device = bar->subdev.device;
> +       unsigned long flags;
> +       u32 token;
> +
> +       spin_lock_irqsave(&bar->lock, flags);
> +       token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH) & 0x7fffffff;
> +       nvkm_msec(device, 2000,
> +               u32 done = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
> +
> +               if (!(done & BIT(31)) ||
> +                   ((token - (done & 0x7fffffff)) & 0x7fffffff) >
> +                   NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
> +                       break;
> +       );
> +       spin_unlock_irqrestore(&bar->lock, flags);
> +}

I think I'd like this split out like

https://gitlab.freedesktop.org/nouvelles/kernel/-/blob/nouveau-bar-ltc-changes/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c#L44

I also don't think we need the spin lock here, the hw design is suck
that each thread can get it's own token and wait for it independently.

Dave.

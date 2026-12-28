Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464186;
	b=GVtF6PFhStO00wbcqLEL/St9Mu2g6P2LhEHH5EnwuNdG4qXZEVrkaMu3jdIX9WONZUi0
	 gHIhSgNdCSNHx+RAyz7ujMCHKJCUUpr5EVdKXCABsKyDU4d2Ya2rHAIgwcVr52x1s9VjL
	 2rGhzAE/IgzPKTNDdHjYRQBfn7jCcZSmgr4qlHnXuI8gZgIscfTPde1WlLqmaz9gE3/WJ
	 TFw5ZvJyvxJwmcSCFj54xbkZAg5c/AWRIXMIUuguCozK0LiiCX3W2zpY75YxMUHVPdSI7
	 Wf9NXK4ixDj7Pgde0iYRcTQSSqtv9j5uujgdlyHDhrf8OT5IyMTL9DVbhjtdHhtWEOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
	b=C1sTWkYi1Lg3kGBWp1FkV0PIiFeCpLHNu+gA0U1bL3BC6WDrPRiTmMpeTWjvTs4JBgWR
	 SpBGvLDwpMgTq9GgctZtqmDerCOSFA8yKn7Oy+hrbeuVkKIDr9CE1+XGqmHdOKsZBwsLV
	 RlShW3+dzzMA+4atGFTOrcoA/yLTZXz8g4yTTDRwvikELOXBncKd9P9xMSgH9HRXJVr0t
	 W6zjVVpZeHo7ImHvI+qv1ebxBNvALQEK0cgo24nJ+/Zf8eeMMULDmpk+Q+x3n/JZW5l4R
	 grg60GwLqZ2wi4nhmCRX75dQIv6WffXR8Ulh78McuOdAFoxjgkiYRE3MgBpl9I1e2gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF5bwawF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0342606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0342606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VF5bwawF
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso6373287a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464184; cv=none;
        d=google.com; s=arc-20260327;
        b=QzcuYD3JLsuISnZALlBd1irxLJ+teqslFbmD+T2NqzReCGmx57T0xaSwVxAZ3WHhNO
         mhYjDH/Hapw0H8oI55qjqUtEm4BnpFsrDHpIyi5rm8ZBqIhz2Ld0GosVyldwh2wF3iSF
         mDIEEN8a+O+mc+BlFJVaD2ifiF4WGNAukMl5YAwYrSzUlwpLPILw7ukrthOtsi1dqwVt
         5myganPKBaUlJQBD4SjDPltZSK4TqS5pDKJbKE+SpP/KmEjiwgcCR+gajEWsu0zeoNm/
         +w7HAoTiCw5B5AZM+JxfFguBggNG/WAhYwlAgWSiV4rTKwd7else5C6m7Y/gBN9Ms31H
         jM/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        fh=KPbPD1YsnmcNWvhdLGbb47MphGpJIBagbR77EshMn4g=;
        b=UnVE59/d2Et4ga9o30Gd9Q4+/0p4kIfcy0W+YrFnXCnV0syKz4kKkVJD2PI1i3t+a+
         jeK/dONPa2mJ9tgzH0w3I/7iZazDGbxySiV+vNXFMFmPjuPh327qj/R3hx0U197DDoT0
         FXbPps+lHfR8vBDZhHfb++EHRwMAR2APMKZrzCQVECgOY616gF/PNz1Powd83qI7Koww
         VrG1tf2Yadd+eFhJ/x+RbeoHD1wu7GuTlRWMzqCo4DcdSDTteBP5duXorRgyILm/vcBf
         FDQPbHnW2uxW9jTP18yYacz3X6FqbtTaPq26+agnKyYkqAD/qa2mNhWp2pTx8CUQ2JBP
         Rglg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464184; x=1799068984; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        b=VF5bwawFlicl6UO/4eEBxyHoeX3qTmB5FjFDyNhCKZNKW4yqbTnevSO4dVBOdud1Hi
         yuGzgB76TDfaUVQge9LCoNwcOWM5TqdD1isr/Wqn40JVeYViBdfIxVCUXIj+lu9CIp12
         IKIymbU4TroIlQsWRnBlGIwx1UEpyYTqBSkeBfRGv5K8XExGMt7qGFPnOyLD/M5MkYUr
         dl2qJTvKhBrK6mN7AANTq2/9xEH/Gl/xSWB/fqy6U37qzFooNLLI5gPfOJleDCdfmYb1
         L/U1zSAwvR+CIyJBABUCcPB1R3VALrrpin4LZ3y0k0cjPn+9ruas1EDMRRBWk5OEXmvl
         J49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464184; x=1799068984;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PcwqaeHEmUbp24IW0SsiVdMLAE07X9zdq8SXZqRQdVw=;
        b=m0kRacJ0H6DD0YYlxH9qxgvDd/WblejtdY36HwMDvFKTv1BUiN3sXwODB6sXWEv2SY
         I4+WhNE6wFM883M6Zszv/ku18hTRdZHKrwfmipe9qxIe3qoRMHb9ICjtfkkhGNRRSpo8
         MzUJ6cC6wAsyIt8vQNSeVWPw0iq+2EKCGca1PkmbRhMFhw/kHv9bg6hnpYem4iHuq9QE
         JhDJfBgR7pajy9MM5gnmoAHGOc2P199MrL/SjjFBzFRgvc2ZR85YRxJ13SzSGVGShu5T
         +xTh8mToEcG/6CJYuiMtmpMvk1hikb/tQ9IDMjAaAPqHFPPjvFJLB+WVxSuaTa3IbM4T
         6qGw==
X-Gm-Message-State: AB4q+uFDCFb2LGSP9wq3RpFVRlRmxP2nBPvVOefxSTJTM25eGAVC5MvP
	v0jOstgCpktVtn4tZfGVqwatdjwCNPEbWyrfIHel5LpckEuWtIyH+gsmrf2AxX7VX8MBVpWOggq
	HV/khjmXEoKTWQbzF/b2HFC1vIsDvRp4=
X-Gm-Gg: AZFdTZeQZ4gAuUX5M7by/gIceMO+dLKM3LJwS4Tw1IpuaplcQWVyMdoI8LoppPdAOiG
	gWtvYgBT6fKfwCCTMhQWJhthdtizu8p6Td7cBL7AiBwLkUk1GUa4DaX0ST+kKwGss9ZxVplvWlQ
	fIfSocbj6bO8wEMAhMdhckZooV+VRmbmq+sjpmEC26jCZ4/gibE4hijmW+GDTWeTb4wKrmQK695
	zAEcUf0oaPAZIoxG8xyr44HkIAZGj+00puHxhf41oXCpbhIXspV5Vhl4TURXlTpcmFfjaAPIw67
	66rczSHJX0pBmrxW9NLgevR/CBodV5NlPvJ2fCHnOSe6W1bK7y1veGdn1JZyP7n4Ou5fQQWnhJy
	g2dtvft5zxasM8jd3Xd0hDcI9+8ultKrLXyM3oltN89Gr156ogijD6BcSDmVfw8aPk5+TqBVMUq
	WU5ATOccWRej35TA==
X-Received: by 2002:a05:6402:4347:b0:6da:7d63:98f0 with SMTP id
 4fb4d7f45d1cf-6da7d63a2a4mr3172751a12.17.1798464183773; Mon, 28 Dec 2026
 05:23:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Mon, 28 Dec 2026 14:22:50 +0100
X-Gm-Features: Aa3M54pLLyXSW8DFJ6X6pGuGSIGMEnbojVxsc4y3fGwt4H6xPtlveDbBXwQq51c
Message-ID: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: cnfourt@gmail.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com
Cc: stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Oct 25, 2026 at 10:01:18PM +0800, Gris Ge wrote:
> Reproduced the panic by injecting CSA-less "abort" beacon, works well
> after patched.

Hi,

Adding one more data point, this time on aarch64.

I hit the same NULL deref on 2026-12-27, on a headless NVIDIA DGX
Spark (GB10, MT7925 14c3:7925, mt7925e, WM fw 20251210093025). Kernel
is Ubuntu 24.04.4's 7.0.0-1025-nvidia, tainted G O because of the
out-of-tree nvidia modules. Ubuntu backported 7900da40e315 via LP:
#2129209, so this kernel has the bug.

Same shape as Andreas, no injected frames. A normal roam, then the AP
starts a channel switch, then the oops:

  08:03:46 wlP9s9: CTRL-EVENT-CONNECTED (new BSSID, 5200 MHz)
  08:03:47 wlP9s9: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5200 (80 MHz)
  08:03:48 oops

  Unable to handle kernel NULL pointer dereference at virtual address
0000000000000000
  Internal error: Oops: 0000000096000006 [#1] SMP
  CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1-Ubuntu
  Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/12/2026
  Workqueue: phy0 mt7925_csa_work [mt7925_common]
  pc : mt7925_csa_work+0x80/0x190 [mt7925_common]
  Code: f94c0b02 aa1603e1 f85f0260 52800004 (f9400042)

f94c0b02 is `ldr x2, [x24, #0x1810]` (dev->new_ctx, NULL, into x2).
The faulting f9400042 is `ldr x2, [x2]` (dev->new_ctx->def.chan). Same
bug as the x86_64 reports.

On this box Wi-Fi was only a failover. Wired Ethernet was the primary
link. The oops still left dev->mt76.mutex held, so rtnl_lock wedged
the whole host. 133 tasks stuck in D state, getaddrinfo() hung (raw
UDP DNS still answered), and new SSH sessions piled up until sshd hit
MaxStartups. Power cycle to get back in.

I filed it on Ubuntu too, linux-nvidia-7.0:
https://bugs.launchpad.net/bugs/2194385

I have not run the patch, so no Tested-by. Hopefully this helps the review!

Cheers!

Vincent

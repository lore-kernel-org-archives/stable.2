Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=3DcQjGiyr6R1Rhu45xsV/Bu+iPsY+GTpyteFtqZuHEzlaVOD3Hba0dPMTAKOsg8zt2J0
	 Re865pkmLd/NekwK1hdxffSihPiOFjBLAuslGSnVqkepFfAb5dJJTiWUoiTfeJBAlEWT5
	 EHXJ4bOP1QlofF/fxrrmUHVJgZZV0SIWpgmnU5p7p4HzBlQTv39VhstzB6aa3jMZeUsht
	 arwHhrAAtfJu9lXLDuHJ0zXhIHbFnfg4sSAFe5NyULZtGkBcufNYWUQJEaLnC5rNgh8Tf
	 EyYqAcPnp1T8jpTlNWQi10gVRuTHcCH25VELdu+ki+CO67WP04TDg3I2sAw5DmsUUeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
	b=zjoTATyy+3D+IpmuQJw4XVhRVG4jQI5m7RKADbHm0DEgKTA9Lk9cNcYDnPgjZAO3Dhnq
	 i7FIvxtuFHPWFDnvq/3SUqZQptj9oBrUNZ6ZOcldqqg5m9HvDweRNMcNMwL+GZQWruqBZ
	 A62DBk9o5JbnTs6DDOhhGjNaldch2QDl/8+ouFCO4xzBVLSILxhchbdtlMXJIa7tuKwY5
	 yo6LfMjJk6Njlfcf7ly8tzfcQwDySNdIn+OZGTVT9v5P/bEV3wkg31fCXGrX0PcMavGHV
	 CswIzAmc+ReZC2KMqolasHzxYLINtzrvvsKs/TC6SdyA/PfeAzV2Xh85zKKtLT/AiQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM2m7+dZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20770606A333
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20770606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM2m7+dZ
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0082525edso14174391fa.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=OVPDGRP8aPJGIeLopJgvFtIElMO9TOfXAVpfd5BWeRXQ84/tP6NX/OkiL+c6JC/72d
         D6GPIhDlVPSAL5uzwMMHoIrpvjmIxGJew9FrwXfUxPf0g1rcmeVslTUbANTe+WTNVJG0
         ozDJbROaKkOiwkx1j7v7nz3jK+qAPr9qv2H8LVTXSfWTRIuhjgTr6n7UgL0FU2rRa/75
         o1sVD2Gn9LsI2KRxjZ7n7m9SJZw+D3N4lMEjQsIXt2gLYn5JO60JZHZ9UfQtBpm4z9wy
         QZlOOfoNPOwgsBO8/Y+Wu2YHDXKLzSuMHzt1Nav8BRITSyWlg1KLbeCNwZ/aPFuH5aOX
         mhxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        fh=78OcUrI/rZq1DUJdgh6loxdCtEs0SujLoKq6duoNG2c=;
        b=W2gclSxtDSyD3Ub9tu2t0OocOUTofoft2jTdQKOtALrL4cwiNwMHdLXgzZmQ5fXxmk
         Bd3VkFzxlqhYT2jWkEKMjZeVoISBz9yQ4prMBojHZnIiytTSIY0SEqSndVrvHv1rovQT
         svbT4BaUi5hJZb38A3VgY/lJMK3/NzdW8ZusPP4jNSk9WIBmAMTt3sA6fGj0TkeCBCAN
         vLuZXSVAstf/uYsItIl7U484sJMndkxjL/gF3Mub/6BdNN6Q/uOB0Fiw4XWuCy68Ty2+
         Cr32pdtvZywt1g8DKY1JMnkHch7TOF50o4xv39oqxJBO9vvGSHCDha1LBsVd51WA0m44
         XD6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=nM2m7+dZO7O2/ZUmcRmX32yVCBuR/Nmu/AttnXpJGhQGWbwuDoTHKRVE71ufvFOO0D
         aQyA7S8NyNj2tuCfH6rOSlb0qZoz6A3/3cP4J3hjX7u8lzcpjKRnM3y4myrPkoPE4KHO
         WmlP4xRGWzjFAwlbCxxn7xsr/VhKAgw4iKATRsGZPDF+YRYx6l0nvqA5mH8kFKVJF9C7
         x/sXlxw5PSL+0mwg5RCCmu1ONpS95nSP3XAJ2jWW4gpgfkD7NhrZkVvyO2LY+k4hnbgH
         D2AQ7Rs9rpFrKFTh6Yvp3NgSlwKKPEap8dAkB/U+CXdj/puQhDWlH2LmZzCafV5EUxTC
         VfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=rRTyjEJPDCoFz0qMafU4cQPYEOsaOyZCYa34kkmCX2r9V3xC9vK9SD5pLjKkbF33jl
         1muQWUrIkgLIaSU4b0TgR0yqwwiQv1RY+ilkn1HHE8vpu5EL/b/wFxwrGYbDfSaJ3o80
         yIJVAv2BWe3Ps6UGs9sQkz2nwecYkRQ2yitmSzyCYJbm/aBDxkZ2DhZRMnilHEh3wvD7
         PKgUOQV+bT2LDMLEG/ASv7nZ620htQUPlGLqtOiVzr6h3cZW8x0gYXowGQVDI7x5119t
         EDknFZK0Cm2PI3i+Oi5aCYv7vgQ83TFFmYzLLQODThpF/qPbpSA3eyVjmVNnbNvdo42N
         uCww==
X-Forwarded-Encrypted: i=1; AL+hErEVvnlyXRgzk3Ory8vNqhx4LPXCAXX9rZPCMcSpKNkA6NZe1S+4NlXPtVnL1zcs2o3PpxTaLTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrpfRqUmHrhYUhfOZ5S/+HueDEiKZMb2/YdCmP+CoAWgtu05+/
	AgRR0FE2BuTorIdK5KLiwP70a7LvvCORNVizWKqAGAc+Kxyu5YqQh4chZf0YE03qXG4K5A1i07w
	KaZ3nrL96XyYZmNTJznf5q8M+wExRQuNJpabMScU=
X-Gm-Gg: AZFdTZeidYuNpzTddTcZfPC5z3FdXH7QD0mNruJSslhsiciEnHf9lU/P6ef8ZstXw5+
	+rW+mlhCUa8hQII5ZmS5Oz1QLc3sy0Og/mT4mzpY3K/DRpyMgU7X7OVl70FlRo0Kh1AcgZe2fu+
	28evA4sVBGC5aAVftgE2vMeBEObfkw4GhcwyON8+C1Y4xukPnWjsDIh41CDfJ2mkygxHxocthIN
	7K7pOtB/J2/6JWwGypFBjlM5xvuuMYIzVRtjYm33xOqT6AUE5dnHOrPf8pI/bfOc2kc+sIqh73+
	OHn6xSMTJJPDLqQN7NkmzbyVW1sJl92/5kguGtBam4YMAPwj5vM+u2p14vrijKJ0RQJp8fYvmmu
	36SmbfkU3IiJCehWDb/riL7RcKzn05e9HzOj2ioTXFqtre0u0Hb0KXYBvyyzhfizkjL3AzNOXLr
	FMD7UaAU4UEK2TrlCGTVjELOdJUM1zeT6TA8UtuxgDpeCfNKsZs9Y86ER4/AOhzS8G76Oyez6CQ
	PfEC4nIu7eGCfnIWEdeLw==
X-Received: by 2002:a05:6512:3d27:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c386188688mr1757075e87.32.1796555049083; Sun, 06 Dec 2026
 03:04:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:04:08 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:45 -0500
In-Reply-To: <179655462622.3307.9541314615601036808@kernel.org>
References: <20261206105215.479-1-luob87709@gmail.com> <179655462622.3307.9541314615601036808@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:04:08 -0600
X-Gm-Features: Aa3M54qv7kp-ccFgxEqgLCmWzNuo38hhQkEThhY56OSWnpCtonGYi48tE1qz5b0
Message-ID: <CALa7h7FbseMt91MpFfbreHfxiBuL96P_=-bExSWK6-JJObFZug@mail.gmail.com>
Subject: Re: [PATCH net v3 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/3 ("nfc: llcp: fix work and timer teardown order in
  local_cleanup()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: theoretical / not triggered into a standalone crash
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
    nfcsim load/unload cycles with active LLCP links and against
    tools/testing/selftests/nci/nci_dev (8/8 passed).

- Patch 2/3 ("nfc: nfcsim: stop link and works before unregistering
  digital device"):
  * Discovery: static analysis and live QEMU KVM testing.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    without delay injection while unloading nfcsim during active LLCP
    traffic:

      BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
      Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
      Workqueue: events nfcsim_recv_wq [nfcsim]

    Verified fixed across 200 nfcsim load/unload cycles (29s total,
    zero KASAN/LOCKDEP/ODEBUG warnings, zero teardown stalls) and 30
    rapid back-to-back insmod/rmmod cycles (1s).

- Patch 3/3 ("nfc: digital: stop works and drain commands before
  nfc_remove_device()"):
  * Discovery: static analysis and AI-assisted code review after
    observing nfc_llcp_recv() callbacks running during nfcsim unload.
  * Reproduction: the nfc_llcp_local use-after-free was not triggered
    into a standalone KASAN splat without delay injection; regression-
    tested across the same 200 nfcsim load/unload cycles and
    tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251518;
	b=y5VX1IFpPG87rDx3HSNE5YQ/f/cS4Ai+3AJxqdi+R0MoOYSbCvzGBSU2ZpoRSn+jDu7+
	 JEVjyIUgCWdbIAOzie8zZfTxQ8FVoxdaJr8FVSLz3X/AT50kyMpMd+pXLfOq7KyU+8ktf
	 C2gF6AvB1FNbTBX+m/UAH7tQ8GWYKFtse615deWp45jqIWrTfuzqMq4c2L7yhnAcD6bOF
	 b344YX0XgQRCG+NWqVxzedI/jIT237FrDGn4qjUYtNiBg5mArhMoGFcsXco0lsGb/LVyO
	 C/AWRGf8aSyMkCm9ZmJKqjp6CxcMxNXQTmqsm7iuqaBDT5Qvk/6e1rM3vurP3WrN3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
	b=KEBJsf+cxbHifQtng7eNM+5FymqqdxUfYzZkw4jffV1oSx50NgM3EpgEfrPo0rcKJLqj
	 pYyyqQIgstcIFQK++WTpESEcdeKMRCOp/KnvjCi1gKRjQAlDUaZhpWxtbXk9JF1M7TSb9
	 RXQwAcYeHqBFpFwNltcsSQBtvBJB06liN8BqTgKCfibtq2hjzimve0PhCkqoahqaxFMGW
	 1ciHkZK0wflCXBE1WYarli0mJGJpB8qWauLUR+kXW2PThSoeo0N+C8MFveozWS8KuuRKM
	 q8+o62uNsCo/52sbMCrWPPk/D/g/ZWtRLgMyOVsTybpS8poGHT14Xfc4flp8FHO1o+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkNwUaS5;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF4E606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF4E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkNwUaS5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso4977728eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251517; x=1797856317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=LkNwUaS5+trF8Zpq9OoGhZb4dq3PjAoUMo9opR1NW/2CaTs2W+rjthwY2sufCtYA/z
         1RAVoX0PFxXVpcRrmSPbsWUBwUbNM13sZyo4UMZNj+e5Hv3NVnwvC1OR6iubEw/NHId7
         mNsLZMHa4Gxg32TnQcdJ3ylAZAwYmBI5OYC1lIhOgRKr5wkMx54qMssvrvD3pNiFCJCu
         I3eX4vKVOBFYhQ3SHNha0YhwEHFzQhhnaC0qNME9MCFdQXRXpyHjpkW9pW4SeuMvqi1m
         RpoLiNHNzgPWZ9VQmhhLTdW3q2Fh1MIT6zmGlCg0wJYRFYe8sva8+tbKQEeQSgaRifbY
         yr1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251517; x=1797856317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
        b=IAGdBdhqqmCSmnMPWiFEgTpL6QaVuUznFYQj8j/iVjZl9iM1WQK7ZYRpW2eRvDDLDn
         rtrF4s0HIf41NQY8y6k0LbcuNorGwECZG4xsyxlWTDKKRAoqAh+NI3emBEdMtyJN+YsZ
         6MoOE4yV8Y0BxdtzBEf8Ft210Abl3XO1t3p54CC03vVZORRgcP9lbIkqy0eE8Zf1N3Wo
         CMnSqUIdhNa7I6EJZmPevqeztf+1aKGW+13uhWdv9AuXlErsbL9qWELtdczEx2GD+j8J
         qRv9kq004ZD68vhHtrl1Z24HlqScDlywOw5Tg2VCet4/XDesWgcS92GBHZyYZR9cME7M
         d77w==
X-Forwarded-Encrypted: i=1; AL+hErE4Vg7mLJqlMJ8JWnzTP1j7FlIV9WNJ9zpVBKK5KRlDgE7yKzhJx/SyCGSmkdHZgnB4NPh4UxQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k2UIyu9oKpjK/gvuHqbFSywoHzQFt+LQiZ2MmOtAOuHWFPeoT
	ZY2KZSY9Qa1eLM5xtTmnLx0T0xYHWknBk3z4uJgu4KD6jfWHgWX4FIBg
X-Gm-Gg: AZFdTZffgK9DeeZbOnvbYYMacjHaM36BAYkdOMoIhpe2Wx+k8gO2abr5Q829D4gcVtH
	itmEtWQ6s/haojwVYAh6SdaK/reXz92IsTn6ZGE0gLTFg8mW7Vxb2S5P0tNWnKdNWTiOWLv7Fnz
	kkb4Xm1z7XizmWzw22Q6Wc1KR+ZCNw1C21J6VnCiZLpyjMqG8e35o00668UDN7/wo4VaSxvjAv5
	fwpR7nA04rQAd5hCxj8bgSv9abo5biskoAE7e7XIp8E74I/zr4Vkau8FpB+VpSdn4d/U/+dESeC
	9p/nl4WTm4tXbAIuqnkF9Kv5p4rRdrEc1aA357n8n1Fj4dryNwbvSdHd8hL5WikaI8GlkPyZi4i
	cWIDj1c2qH3vVgqCEFWAOmymIxVAyyXmYb7MMxx4Ryyw56hmCPDwiKrNsqrHrtHynyvIgWC2Qxp
	y/XjqUSplvIy61WdjurIRGuALkdw5jxUeoO0jNXpSUPEocJBiENYm+ZOWTpDvqRIbpbA32Su4bM
	Br/5QzD53jYuHKJBIfQZ2IRcok3rMs8at3w0uTMOymOZfd2jRDZ2tdQXfPdZtXgT/gvhfRQmNCz
	ZuUKKeKZHr85l/jL/U7LlDO7b9P2qw0LTNx+BuTftLY0gCUZPdA3nbrO8FYeDVRkO652RyNNf3k
	FsHmdri1zquVP6fkHg9jA
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389fc97a7c4mr7794722eec.33.1797251517345;
        Mon, 14 Dec 2026 04:31:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/7] accel/rocket: Fix teardown with a job on the NPU
Date: Mon, 14 Dec 2026 12:31:21 +0000
Message-ID: <20261214123125.1896111-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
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

Hi Arun,

I ran v4 on an RK3588 laptop (YourLand CodeBook), v7.4-rc6 with all
seven patches, rocket as a module, NPU at 200 MHz, MobileNetV1 through
Teflon. Patch 7 needed one line by hand: 7.4-rc6 allocates rdev->cores
with devm_kzalloc_objs(), which I replaced with your drmm_kcalloc().
No KASAN. Each client alternates two pictures and checks every output,
so a job that never ran shows up.

SIGKILL during inference, counts from dmesg:

                 kills  job timeouts  IOMMU stall/paging  iommu.c:157
  v7.4-rc6        10        8             25 / 16              7
  with v4         40        0              0 / 0               0

Clean too: unbinding core 1 mid-inference with one client, and clients
opening while core 1 binds.

Unbinding core 1 while three clients have jobs queued is not safe yet:

- Wrong results with nothing in dmesg: one inference returned the other
  picture's output after 3.2 ms (a job that never ran; 11.7 ms is the
  floor at 200 MHz), another returned class 802 instead of 653.
- After that round's rebind, brcmfmac started reporting SDIO errors
  (-110). At the next unbind the SoC wedged:

    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    mmc0: cqhci: timeout for tag 0, qcnt 27
    mmc0: Reset 0x4 never completed.
    mmc0: cache flush error -110

  and the eMMC never came back.
- On an earlier boot (NPU rail at 700 mV, left there by another
  driver), the same case panicked:

    rk_iommu fdaca000.iommu: FORCE_RESET command timed out
    WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    Workqueue: rocket-reset-1 rocket_reset_work [rocket]
     iommu_detach_group+0x24/0x40
     rocket_reset.part.0+0xb0/0xf0 [rocket]
    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    SError Interrupt on CPU4, code 0x00000000be000011 -- SError
    pc : readl+0xc/0x20 [rocket]
    lr : rocket_core_init+0x1e0/0x360 [rocket]
     rocket_probe+0xf8/0x1e8 [rocket]
     bind_store+0x7c/0xd0
    Kernel panic - not syncing: Asynchronous SError Interrupt

Both times npu1 failed to idle as it powered off, and the rebind (or
another bus) paid for it; in the panic, the reset at unbind had first
failed to reset core 1's IOMMU.
I stopped there, as it takes the board's root disk with it; I didn't
run the same case without the series, or narrow it to 5 or 7.

Tested-by tags for 1 and 2 in replies to them.

Thanks,
Weihong

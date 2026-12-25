Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798168424;
	b=ywAv11+3YDyEBMrHyBty1Jb9SiEcTeXjqxFOgRXkm5vn1RiFlJjM7tqNKV+UusqV1Nk3
	 Km2w5vepIdsg5I/Ew74Hj5OC8QcmbazCmiBG69GXpjsdKjfd5lgIS4469WB/5E1HMNC0/
	 GSUx4yF8w4WVteIIR4CzSOUcbey8W+0jypLKpHkR3fTyEhlCjQFVMzj7zu8j10YtWC3Hq
	 KeMTCJgSsTUE8Yzq4exmuRybTuG3u5pYMGr5o6+BudfWB6751d45v36uH8YRot+bzU6qL
	 1R5byxz2N7pz2HUv/uX+G1umINBWg7En16r91QBzj4DyyziETDrvpeGULmKTgc0X2wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ZCbpcNBd+rXns67PsmSOHpIMZBuyV+7cCUl3jVZJ9BE=;
	b=vqggcxujmEkYoGnWYNx51ieyGREblTNp6b139R7RL/hDUZBkPSppXnq6d3Sx7MfJrL3C
	 NrFriw+arzbw/0aLSAmf2EzDaY0hkpIbM9/G9SkWGtzZMua0qphv6sH8Tq0lIj2Zo1QW8
	 RYHCH6hNGh/Vr7Ti77kwUAdZpw2eGrkCTE0qY0Cnp/o3gWM+WoHRP8iAiV5WxtSmVTY91
	 QawjizCCR2oEr2OsskU+wLgPgHEJYIEuYAZ/GA4MrClMyJHTc2oZt3Pk+S86OQP46448g
	 g9w9wsDBVZwfRZnFYyny6eaUOLWc2DH7WYpQPS0u7FAlaZlxU0C9KmWUBS3ATyO3CPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnIRyk6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39C6606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 03:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnIRyk6O
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b91030a189so28220767b3.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 19:13:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798168423; cv=none;
        d=google.com; s=arc-20260327;
        b=VpE63jVNDevQHIqJQj7AirLZLvXKppVXtyPEfMcLeVwIF5+4K/UFOdFk+Dy85cw35Q
         lLma01A1WMiNnGeS3DwXtmuoxtxBKBFmR+RQVDwde7QclzbnzE6tZhQxCl06lmvIFLis
         afHF3piPCAoBjWfop7j4wsvXetoc6RN2iWc/PbBU5FjD8oQoCwMqE2Hs1jXZHGoWhDdk
         u88XSDJWROGkEdYAuiemp+kqpX7bJWRI9mLf0eBEqKFiba0W8wFj/mBIkSH/+xEoms6q
         ItWox+jgRsNhrKDCcnPIc7SMNR3px8bZuxaP17DaJjtEPOkGPtzhWtGkeRZFU1oxyJcy
         +bkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZCbpcNBd+rXns67PsmSOHpIMZBuyV+7cCUl3jVZJ9BE=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=AMjGy4YNR1hBrCnvf+UCCfBJsE70bSdyECR4ThriOCA+kHWEhCE5mh+igeiamVow+O
         Toyocyob0ZwfVYs/xMIk0onPukh3f2awcjwtqH92bna15ni/NtB9KSa49egbyIHgQFdZ
         jfaU5rS/PQD4g9+bBdbs62gnBMa2buUSc8zq91UMI86aEPhD/C/HfhZeBsk12JmTSyVu
         lfCw67PUIQsG4ahkrUHdDbSSA35P9YY+FHUw/ZV0GrAyDKEqPEGnZ7PdRCeUWQ0poxBr
         kPQxicOw/boo6a5R2qlRygL30ZvEl8ZY/WzZKbum8DhfyCXlKrJ1wlJr2HH290x+VZiv
         rYyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798168423; x=1798773223; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZCbpcNBd+rXns67PsmSOHpIMZBuyV+7cCUl3jVZJ9BE=;
        b=NnIRyk6O4j3z/rLmHze+Cp0gOwoN0lhVjjzAD9uMBg7jMCFUHuEk8vTLhQQMjUJuCD
         d29WpOT4i+UntQXg4avIFAU9qg3D9X4Zwbh3lcpdksUtmU0IgxO74ZPIMomx0YKMyL5O
         VMvGUD59sB7byWa8hJJpN6GCijptMiXTRWgx6RrV89yVYvhGKndWKFBJ4SksJ4kv/nCa
         IVrSUs+m31UOqGAMone6qL2IWuJa4SGDczesVc39XlEATWgDUx6O3BhurlT+YKYBnDf/
         j2SJ5hoQlfI+7IAb9/e7r4ZWB+/HnfX7BkgeET/FBfbrjVRYzIXOi+6mfFdkoTyWwYf2
         ++Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798168423; x=1798773223;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCbpcNBd+rXns67PsmSOHpIMZBuyV+7cCUl3jVZJ9BE=;
        b=uerDICFP9TFylG/2h33pC68W5DqjKKQevgVl/7QsXOUzNCNlo9chvZOr/+XYwkovsE
         quUab//nLIwHaoxOYzKooYSAptq/pGiB03yWo1piz0Ppy+Z/i1Se3fRAEL74dfVN9UYT
         1xadT0xODANHnJhZKTszjyxU5FaZd1/14CET5gtfeFVrdY/+v2W5cbErr3VmQFA8gjnq
         +7z8g9ctOtXjTiD/9pV8LyYooaE2G1RuoSK7dgX6HZShEGk2HMOW1Er6pWSkI/f+SxN3
         ppmGDAd2wHjGp7ogQ2NE8IQ6uYORRPQmpjPiRU9/WE50eltuo51bldvg37B8ERvLUMK9
         0c2A==
X-Gm-Message-State: AB4q+uF+dSPNeh2Bix0lQ5uxdbwcGynjXk9YM5y6jltVlYHQqiLRNmo5
	Gw2RW1asd9Dr7bwVNPdhqKwUIvRdZtEOY6BfPVaVQUVKKW26OUn6P5vf6eGLAwt1V4XVJbsuzxH
	FSYF9thc78AqIgyrdHdaNiTWbm0OgZ19n1g==
X-Gm-Gg: AZFdTZfkTlCjGOfI5n4/Ri9akqXaam6B03TRmNcR6CGHAp0MH3UvbJ33bvMgNgg6SQr
	2KODSel8v1jmkSz6wRE7nVFASB1aqCD0ZCmrnZF0/tfxQWEGu/uBVctK1SF/6M1nvsCQzSHcDAT
	4djNANsMJRB9t64uGMglE/KWAQvUkeIkc1IiXjZe8eBlPeqSgwfA4vvb6vsOXLOu5hxob4UzB7q
	Jd5Jd4EQrivsQQFezMd9+UAeIJ1j6vjQy8n1Ws6Q7jPebe1CQY+uZytBC8wuZwPOPQozBzehlxj
	GkRSWIilGSru+sdJ6gtflqDDGoI6yjWEJ5nrOvHrXYfTGJL+jW+g2D55Y2t/UvInKm2UPlx3olq
	EbIJD6xtBKAsvXYzRDpejUX1WU3bwnCqEPjhwZxNTegXgjbDyZMYjf8eB
X-Received: by 2002:a05:690c:79e:b0:8b9:64d:782f with SMTP id
 00721157ae682-8b9192596f1mr33868117b3.25.1798168422948; Thu, 24 Dec 2026
 19:13:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Chuan He <riverhe1001@gmail.com>
Date: Fri, 25 Dec 2026 14:13:30 +1100
X-Gm-Features: Aa3M54rOjmXf9Mk2AyUP_HI8-J3uZqIQQWBr52p5LLK-RVdRTG8EgJl85E6ldrQ
Message-ID: <CAD7igARKCzgR_NKb9SuXy5hXTpHQ+EmorRbUXL7AgVF4UAt+Sw@mail.gmail.com>
Subject: Backport request: 04cc4aa3617b to 6.1 and 6.6, 3d8c6f26893d to 6.6
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please consider these two upstream fixes for the trees listed. In both
cases a recent stable release backported the commit that the fix
repairs, and the fix itself did not follow.

1. commit 04cc4aa3617b0ed67e859f91f09de5d896a46f3a
("drm/amdgpu: fix lifetime issue of amdgpu_vm_get_task_info_pasid()")
CVE-2026-68245. Please apply to 6.1 and 6.6.

6.1.191 and 6.6.160 backported b8f67b9ddf4f ("drm/amdgpu: change
vm->task_info handling") as aa22d6c58505 and 251840f22eff. This
brought amdgpu_vm_get_task_info_pasid() in the form that uses the vm
after the pasid xarray lock is dropped. The fix is already in
6.12.101, 6.18.42 and 7.1.6. In 6.1.196 and 6.6.166 the helper and
its callers (the gmc and sdma page fault handlers, the job timeout
handler, kfd_smi_events) are the same as upstream before the fix.

2. commit 3d8c6f26893d55fab218ad086719de1fc9bb86ba
("RDMA/mlx5: Fix implicit ODP hang on parent deregistration")
CVE-2025-21886. Please apply to 6.6.

It fixes d3d930411ce3 ("RDMA/mlx5: Fix implicit ODP use after
free"), which 6.6.160 backported as a306dfff6b76. The fix went to
6.1.191 together with d3d930411ce3, and earlier to 6.12.18 and
6.13.6, but not to 6.6. In 6.6.166 the early return in
destroy_unused_implicit_child_mr() still leaks the reference on the
parent MR, so deregistering the parent waits forever in
mlx5r_deref_wait_odp_mkey().

Both commits apply to v6.1.196 and v6.6.166 as listed above without
conflicts (for 3d8c6f26893d one blank line of context differs in 6.6).
With gcc 12.2 and an x86_64 allmodconfig (GCC plugins off, CONFIG_WERROR
on), the patched files and their driver directories build with no
warnings. I do not have AMD GPU or mlx5 hardware, so I could not test
them at runtime.

Thanks,
Chuan He

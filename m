Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571008;
	b=vUsLvcsOjzDB4tAzs4HW9Am9XYsFVHlLsbxTmacDoMi0FW/MDXDtwUs0BT2b0Q6dXErN
	 Q+Kg6EXhq4xnRoEsLFZnmIylKZejls0+W75W3kNQ6SCpa/csUHEGkLFOCVUCySlDrXMiP
	 y2SenuWBlreJQddZzXyZ7SCG4D6H0guHdiD6XDdjEPbLfsRotwtcZspU7IbNPH7bOaBcv
	 nAxezCLJFYn+eXo5myQ30t1EewPJfrVgbXvEpyyZkL31AvO8/7O0al0nKdlmQXLfM0x1i
	 86D6XgGBK87VkyDd1yMMOH4AAQMBJn9yv7R8tedXR2qxVMVZLlo53qlTL4jUbg52gcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Hsa5Oa+6AlipjOPdyuAkSuyxv0dO3LQL5dJjlleiWUw=;
	b=D9EMdNmLmGluP5vZnyd7n7WDjlQWfROanQOZ56gGS8JtmVMOnWaLFUIH5aWMtGxnYOGe
	 q8GksAnuuEf3h8KBcECJ85EautNUS1xDh2U9Dj4q5uATP2AwLeMiKqGP7/82L7FS9GW46
	 HVUSxiV3gEaEwG62j9aJsm+xadVGOrGrf+O8vJPsa1tDut7T14VYV4XjZDLFJW+vDStux
	 etDbkeRTrpY6BRD9hOypbUfpzRxo/3F+V8k+f12IzPlQL/CoglvDAV2Ud6fy9rjz4ESD1
	 KySxYsq+NUObOfKXIn43eoD3xDpMKx7Xr36KEDpP5PgB8Qj4wreatOEkzrP9w+XuP3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NNXt+8hN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0528B606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0528B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NNXt+8hN
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b903d98bf6so63450767b3.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:03:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571006; cv=none;
        d=google.com; s=arc-20260327;
        b=EI7YfzFT272vf+hYHCAnoucHlKMDfOf1RWPdx+uhJxyL54plith+lKZqYI6b8cA/rU
         BNZrkT4xsWzqfXlTNUCOwTPKhPwEJULPGVMqMl5oXVQCM7zzMDEdedhUiEE8RSWpwYLQ
         O3vyVP6OltccSsEhlZUzdlyxnzrmytSsJyuprjJgaLLh/qAlSugS7k+vGZhWBDwcJ+Gk
         W26+fxCezu07weffyxzKzySwYiU338TiCKDlZrCB0WgPLQWSWc9wNCQD1Ap5l+Lp2EH1
         c7tllio8kaqCOL+WeNx7GTyW2MOdCbDw23YxYRSvQr0aGDW6l3jKoAJAYdcdefSxVPNv
         g+Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Hsa5Oa+6AlipjOPdyuAkSuyxv0dO3LQL5dJjlleiWUw=;
        fh=nPIb8lC5uvWgGvi8espWsQlXusVvWuZQjdvdriVFhUU=;
        b=BoBmuqq5rNGdiU3oN0/gF+jhHsLgAV2Xln1P8fPzDYStplC5DWqIHaiQq3h9vF5zL+
         eTrHLKmm3Fkqbcg7TmSnu7gszNIfKyc2KnHvXa+Rpk1Q7bFTwVBuWYGNsJIPO7qycgYs
         1s/peTw+UuXjfdoBgPh0qv4rJDUSCTtPgHvP+8JK63he6t9rHmBmRnqRSu7DQZg+aXwx
         kMpJOm6hXeGOCHs80ztIiBCjwJCQmGbsNZTlyCKd0+t9dXDmBd+INe3I21Ca3/RCiaNG
         Gt1Akx1M/eFfyKa08g0DnkJcG5jRzfsEohKVEm4PPxOt4/OWf/Yv/fGOL6Cj7gMUb+QZ
         N9YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798571006; x=1799175806; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hsa5Oa+6AlipjOPdyuAkSuyxv0dO3LQL5dJjlleiWUw=;
        b=NNXt+8hNeBKt8BTnJNgterIRvJDPS9uzhJYkmEKAC4rlmQzx6LxClJ4V11Pw6/0rlA
         /tWZhq+hLAtnQUukm94Mw7OdgUCyrJw46BVpx+gHh9WRpYR9rcQTkutM1HGktLyhSKOE
         MUq1Uv16sXu3Bl7QALLHTyKgCaKVOVCXjDXq5lSWrTL9nfzMOUQ5J4cgXflwkPtmbBIN
         wep2IXPcdPo8V9nyc055d38iCCYM2D7CYKbrgLqQg+nJLVMMKWaRkvvHn88DonFSxCqZ
         m/lJ7my9PioWLUbhF6q1WY8DsiFnRb+sYMzDy5Khq+iMNjTQXuThkp/UyqOa/Dku8KJv
         wLAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571006; x=1799175806;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hsa5Oa+6AlipjOPdyuAkSuyxv0dO3LQL5dJjlleiWUw=;
        b=MlzeH+qJenwhQEakLV6725ZOjX5abUxAkokwhugvtz8e54IGLBZeeItq3gVFSAsplv
         RjUU/1kvlM3YHE1+ipIFbzvrt0X0AKIlKSrRUxRVJqNcvoqkF1+JaQNlVILhMq1wFVOm
         LymJmoexyG/HS3QeG071jdfT/1isK6nVh/cqr1MoAXd6hrX6pqY1V8iftC8UedH8+7l8
         v+yN5GJTLeVYOr4vY/56ygfpCDXc68QEIFrsNWxD6YJ9hVclbKPbf0gH4C/R+4ecBTBF
         hJfJH/ewZDSlKaicWoVPTic9UbmwmrlGOil3NhKGA4YzNt/5VsaLxKfQIpz+MIPXXPsd
         76+Q==
X-Gm-Message-State: AB4q+uFN6jslzOoAhzTzTPEo3qCE76FV648lK8hK5PZUlwrrAi2BlXqy
	Z9BcYVKfmDeem2Hp4Ml0hmXv00lFlar0iHcdf9yOgaLG7sJKcommlDesZdB9trwfmAQGmfL5Jdr
	+xKuLWwy+gEux/gO9lbN1iWNkcPcXGGnseksl2FYWwaJSmE01EU//9OBwGw==
X-Gm-Gg: AZFdTZccs1VHMCuCUvN0uSeugtRaKLDFnu39kQocg2ILEqRp1BPypaxjf1E43HX4Kgd
	dFtjomjKxb41Amr+ze/iRMU2uJ8/Jlr9gDhchAL0esyFYozm5eOiM6anrLUqs+6j0swn+qOW3XV
	OewX7RhcNnkvQgayuLpLtxLK2SKSV/AsY1oQ22z+uq5H0BQ4pFvtnti3gSbJxaXQ8M8gAt+JIC/
	zwDVtuDOA9Non/Kbw06acOU7TxVUrG/q10Rb1HIualBCgRVkHeB+apD6+Ku9/MkVIQjEakDOpp6
	ELvtYXiECRFztNaXIPsIzij4RQO+EV1vi0//Mlf3R5pwK7ey0cH7KV6bbBNPy7guuCP/2bKHyjC
	ojmm+q8zvTl5BSClu/GdXB2cM56vLzm5rL36ScEjrlMbddTgcquOWzXE62/iiR+Ht0W422j2Jt2
	gKv+NiPF96dFf7E4A=
X-Received: by 2002:a05:690c:798:b0:8b9:421:7937 with SMTP id
 00721157ae682-8b9192d4525mr55159667b3.91.1798571006084; Tue, 29 Dec 2026
 11:03:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Daniel Drake <ddrake@baylibre.com>
Date: Tue, 29 Dec 2026 15:02:48 -0400
X-Gm-Features: Aa3M54q-zRUR5QZQnpb30ZIR3T05NK2aNKEdVyKK3jXZ3bMHZvjbMJrCaAWpy_s
Message-ID: <CAPGwodp_ygJ3g1PEFs9BboWtZN6BdRmhkeheVX+De-uvfASNGw@mail.gmail.com>
Subject: stable kernel inclusion - drm/etnaviv: hold the core in reset while
 runtime suspended
To: stable@vger.kernel.org
Cc: =?UTF-8?B?SsOpcsO0bWUgQnJ1bmV0?= <jbrunet@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

Please apply this mainline commit to 7.3.y and 6.18.y:

  38dd616ae9bc2994e75329bd2401c298f8c51257
  ("drm/etnaviv: hold the core in reset while runtime suspended")

It was merged in v7.4. The stable tag in the commit has a typo
(stable@vger.kernel.or), so it may have been missed.

It fixes the NPU on the Amlogic A311D, which frequently fails when it
is resumed from runtime suspend, causing a complete system lockup.

I tested and confirmed the fix applied to 7.3.11 and 6.18.71 on VIM3.

Thanks,
Daniel

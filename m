Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568076;
	b=sSsFvy84FLiNctt8igLvI7vDCJIrMcwC2rmn2JfRlpG6qQIojE6M8Rt9wmzKE7b6Q8xC
	 3WLPtubV077Gd4fPU18OJx+ohpdNoYVQ2KfR0Ak1WMVBfg7624FneHjPB0u29hoAJ2otD
	 n8OJDVbm/B0EHPO2NHxlgUnmnBDBuldhgdCbkftcTepJhmKUgigpWrAL/sGh6Pq+RR/k8
	 ilDMNTmCCGU5vT5Kt4f9PR5U5Ox8sj5fYuAMJjwhMtxtJurgK7lHP9lUUhxzqCZXMGCUw
	 VNVX5nMuedjbste8x6D7QoV0Bw7DaGHXQwXS5S9YYt2g8qYYvjetrmpmAFtQHxqZ/eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=+rV36TMhTl5j2LevvgWu9bbWgGvFmGOzIwmaCmi76J4=;
	b=rVdjCg/Q7d9EFk0uXxTUSkUUougq2pl94jsbcMycYO4/9wbd3ye5uHF3NwsXLhwy2Yz5
	 4Bga6ooCLjjlwIlwp7/KLWatnID8qVG4W7YeoY2zRhv7WEFFsZMcwPIBlDWGB8AZREgT1
	 MlrZDtIxB4CU0c7S4QlRzbK7XjqU3CFgJuVihJt0B7b/oDoAigsBAs6Qbc58yB4dlpEif
	 c5bDpJzNNHTwOdr6ujAN3+QiVr2XdREMLhkMqxqSZnw+avD7ehZIq8uarMH3cCnkfmhx4
	 pTH0FJxgcUvbLl2whFln0z/J1AgqsAMcAAHr6/UtP6YZF/EbDbYW9g+A+5mQxl4cfuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulw0U0RE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC5E606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulw0U0RE
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9a3703e7e96so3106563241.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:14:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798568075; cv=none;
        d=google.com; s=arc-20260327;
        b=C7WiUCxXVu+6a4nbyIezOPuGb/q56EdxGWWHoy9OTSj4b7K5WokIDTQEhm4hAdorCr
         m/ICIISf7s6vJ6NU74RbyJhX/8mg1TBdDxGljmyZgndMxcPZ0ZYlvmtiXJGfEJsziT1f
         3fTBlanIKVd7EIIfMqhUdf4JkEWF2e8aUyDNklKVmGIb+Uw61xIl69l1z6T4ReKt6YBe
         oSpbsGPfrXYZRjxXmiDM6iVlKJEuG7SPrsbRlWMrA4pFxXxQkQmVIn7f3AzeI6dkxj3a
         4gZuYk+DCeLhizcUtOpIHIBF3MeZ5fuVPYHPylXXLQs+KuuUiI6PSHuNX00NiFygoj9A
         aSmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+rV36TMhTl5j2LevvgWu9bbWgGvFmGOzIwmaCmi76J4=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=Hxy1U28/IacGddgxEmgVmm5IxGGIKWUbJi1i+57GtrRV5i6Tj5UZ6B2J9tpXXv5Du8
         PsjIk70FojDcMr9QZb2WC73rXfW02+bDjh7t0ibvobk1H1oVHaQ5a4eepQHbNnKf5R2p
         dFpPfwVRXOUJnuJtIfoyk8SsTb9dC6LkNaLslwD5I8d+e1/V7HcPHMQqLF9BTxyp9LQt
         NBMLVzZlRfLt8+PkFkINk2hvMSeOonk86oM30ozIDutfmGJqJaucCtSJik8B99k3yx32
         UNh2cxPUdpW8OhsWYjCNAaeA+q1Ec058/VWTyw2SXp5a6/lTxnPRRIfvRDzKMX/DMzax
         /sjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798568075; x=1799172875; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+rV36TMhTl5j2LevvgWu9bbWgGvFmGOzIwmaCmi76J4=;
        b=ulw0U0RE9HxbiQAOeo8D1e7Ph7xfq44QOzCxFsIN6qIPv0u88iXL9oIzgn+V8XBjia
         digUwHHlgEbvo3DzksmWOwZBiRN0pf1CbY8B++IA2+8P7OvdZ9mV9egLrOSNk7rBX6Yh
         3eROMsFht+AXslJum0b5VUl3fZZVnuFKJHdpf/FZcWE672SQ+e3r35ftj+XjwWUWL/CP
         2usgbYMMxe8+FbkJOOCibjzSWCNh+m8j4b8d/Q3eK8bHW4cDA0r/4H7EI1emRzd8JlzR
         Lwuazh+QQrhoAJgq+UyolxRA3XK/Rj97d/HI8n80wXF2YS0LPfnEIE9zz18C4TyMNqzG
         uUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798568075; x=1799172875;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+rV36TMhTl5j2LevvgWu9bbWgGvFmGOzIwmaCmi76J4=;
        b=tb+Xk/TRGH3jvf61Zu5miR4nHm3132FWIIp3j2XbVTUKhue1Pp7WkY4CUikX4TvAgi
         kvNiUhRxJ7QOdG1zeAmkmFczZlMY9jlEptV8KcknDMIQgI1Yp2qr/QbsDBdMiv2K48OB
         hqutHmR5okSrdOeyN27NQOQfsOi/g/dU84iSLofivmwWUFroNtUNYpZgQ80R6Rwz4yuV
         9NfBsXbBYT/4U4K0jaQ6yRYJRgUr4D/5C7LNG8Yz5DMgSXDlQN+2u0p0FIRsCEZcbcE4
         OE6dTZ0BMPKJwx8IgEpMVwSdGcjrzAzZnShLzQV0QsIQ/KQIbRmWHZeVHw8Lu2gBr7Pj
         purQ==
X-Gm-Message-State: AB4q+uEcgb7VfI8ELqNaAKMOQi2CymfbzeBnPGrlPt+sBR+Ypi5VFsq7
	zDS/krFU6Y+C1T6Fo7oTSJpwWvz5Ds8HOQqCIhPvzV1z6X4Wx4vj/ngZ19tU5MIxUBJxu9hl2ZC
	jp3xCsQrtxod5Cc/SnBdmcZdNCPejghO+lzSt/Bs=
X-Gm-Gg: AZFdTZeCgP7eZL3W0p+1V/pYdaD7cVob3bbOdoTxFMnYlR295OV0l/WOcEOJqHrT0cH
	uuULT2oxgrAN+FhztpzGtlMiQlVEgRY5tcFNWqRhxB1ET1FG9alJ7S20Y+Cu3/RfMDBhztT2TTJ
	uGR6TRQaYBqNGKLF7SQCYiad6RJh/ScN+bwzY1qL8P0EGwHhhoDO+YsjGF5XeHoz5Eh1L5Te3CN
	mWq6Xcj2MDp4Ko0/8DZgp+e4A4S5kWUJBQeeP5lxV00ujft/tVOI+BMQEQH/xoh9Brju5HwmZ4K
	xCYPfXgfpoRJhmwNGKIO+tXBNJS8042IvdtGyoaGOpGazDL+Lm5VrFqKgv11H+qjgoGJZn8OyYb
	VggLddmoIix3rFQgG6EhHIAxoL2Ks3J525VkW87E/L32vdkWV54f0dPJvzTLkv3nJv6kDxPSLkg
	moJg0=
X-Received: by 2002:a05:6102:80a3:b0:7db:13da:e31f with SMTP id
 ada2fe7eead31-7ddc00aaa7bmr7536918137.28.1798568075046; Tue, 29 Dec 2026
 10:14:35 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Justin Patman <justin.patman@gmail.com>
Date: Tue, 29 Dec 2026 12:14:24 -0600
X-Gm-Features: Aa3M54rV35njwOfC-WGpX98uiJ_xS6rB7x3PK2vs5dndVvxFh4v2YPOTT3Qi_5g
Message-ID: <CAD0gbJx-+ZBGNzzLrQ30ejNWi3VMYq+aHj3qhjnv9a=cVh9+YQ@mail.gmail.com>
Subject: =?UTF-8?B?QmFja3BvcnQgc3RhdHVzIGlucXVpcnkg4oCUIENWRS0yMDI2LTE0NjM2NiDigJQgTGludQ==?=
	=?UTF-8?B?eCA2LjEyLnk=?=
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Linux Stable Kernel Maintainers,

Could you please provide guidance on the current backport status of
the following publicly disclosed kernel vulnerability?

CVE-2026-146366

Patch: mm/rmap: avoid reusing batched TLB flush generations

Upstream commit: 40e0fcedf9c39c3a4a0100323c101506b4206394

We are evaluating enterprise Linux environments based on the 6.12
kernel series and would appreciate clarification on whether an
equivalent correction is available, under review, or planned for Linux
6.12.y.

If a backport discussion or patch series already exists, a reference
to it would be greatly appreciated.

Thank you for your time and contributions to Linux security.

Thanks,

Justin

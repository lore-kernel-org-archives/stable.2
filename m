Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897018;
	b=CQ8PM1DkMo5ZsSnVqMn+0tQeUHKuiNltE96WM6Dn6AmWdskZtDbb4oLrmEyejb2+NJXW
	 NkT924mgt3xaoWqc0LaasmWvWBfY8KnWdODCqzjpF/A+5WmiO6tZdjIaNs9UdIErbZuNf
	 i+JKz3XyQ2aKllj6fo+l93noJsdxxsZEqqdz3kyo1EJkCvkRgj/qmoSo60AbsWSX/ijvk
	 CGuOQBDygYnz38OZa46rHmU7o0AGbLvcOttl42xQpsHzKgQ0R229ED8K76/iuDSqtk6Op
	 4x1MHZZfnYLeIj2j1PpFcVWONjnp+YAw7EW5CqktkKH6a5rvCRN1VVZ6o9PQAAjORJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
	b=Jrfqs59SFKxZbH1c+/km74LLqZ+K/JbU401jplKbfufYGVxFPRyneiJNCCEPQhIxU54I
	 5d5jDK+2wflepCvtQkQW6r9JA8UH6ArWa4yW3yYkley1Jco6gLYdSlk+7oIbbXcasOLig
	 LUKtHjvtqURT9ccL4wwKkLGj0JGkfpRqM0N/afDsUOM1Hi8ajqob5/+6SesiUNeEJTXAq
	 wDpdIQ27gWd6au+RdkQRR2rOPliKf1TJ+00sk6ZQwIsCRXjy/idS9VqoGQH4kpKB5db6C
	 Jyz5ZEYrlnSP7qx/JmnZhvzKg6Q5nRoa6kwTXkeDJtbZWe6kVmSpYUa9LZMtdIfMMfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2Lgw5R+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71E4606A690
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71E4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2Lgw5R+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf36e63so739039eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:03:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897003; cv=none;
        d=google.com; s=arc-20260327;
        b=gKdsxOiAA1NSI08p+hX+HecURT2Ri6vPQsfLier1gZSC/0VB3SxFVz6nP/9IXcq/52
         bL/HmIlbCiZQQ1ky9MocgoZx3D9vNsGbs1AaXpI6C1+4XBtvyYfkGSiSEYhgUof4Wa+Y
         gsuTEkg53jYsHQiHJEz8Q9WF5edAdIMpWI19f8Uv3RcaoW9x96R6e9n3+AcFVfw/y/Ck
         EG7gzQLmxEDv1pyygLfUdCN5Z3NP5/8WeXAf4pTHogfXZuTv/I+3adjrV59AAH7Isgmt
         ZYduZIyc5BLXP4qn5F2a1jLVESkvmzMN4Xw8a7A9jrMGMoll1L/4V8aqEuDYzB/9Jsmz
         uQiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
        fh=OP64neToMFvSAif6mbeWSb5eRn8KmzsQcJh/h7mOzLQ=;
        b=YydDzuWIAsoZ6Y6VuOT71/6e+XWOA4run4L3Hu8g2jZSycvZsSrSRZftmd0VeEVTE9
         r7txy3M80H1GTZRm/y9D5w0Uo1Heap8qid1TLfvPqa+wJTcblEFQDKV/+8INoDuSNJfa
         NzOx5M6oIoOzEfwLZ3wHHEEkt0umiJPm5IAGubbziO3OCMhKQglomQZ36qCP75qNfR/h
         g5lTy7UWRKdEf5/3KvxvyQUOGOpJJDC6kNWikiddIaZvWFQWzfHPPUe+SCJr5DG+M0bA
         JMtXzy7zFwiOZboEblny0vB15MbldUHjnohZ92accliKmr0jyJk9GoCqkaKVgSOcE+r+
         pj/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897003; x=1797501803; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
        b=q2Lgw5R+oJliBaenQHG4OwzZv782LjzMixRJQaoOaEB8voeZL4wLmcPWmZdRQDDMoq
         3iMlNC9uhjRVDSJlA903o2+DCFLWKTKu18w+BUJjD1faMLUZHQlGmyqhL/3emInUwi6n
         ozIo2vNQN6BnmOvjMdO4bJTUf0JSZl0XMdQDHk7UXwB64UzzyW2wDrIfk2ir6Go3j+/f
         s6tGytnStt0YOjWGI/xX6bd923rDVwOLPpwUrRxz7mgdpno+JINKx9+FizLvAZ3c8FXv
         W538lqZWEtb3ogC4j3IRVOHNlSRwVWs2IbTX5ohSx+DBlcZpiVD9gU+B7wVwhAwQU7q/
         l1Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897003; x=1797501803;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XpNrzc7f5gquI5to6tMJnZIpPwEvaFOmQfbTMCNHFPc=;
        b=OAcCmy/1Ev1GO+AjbU1bc2kmrnnHxJmFXBEb1cHTQXy3dMktbqCoYSur65i9bTEfoD
         zasGYTr6UrNgXV6I55OdWPoP6kby1w+ltIP4bm7MwOxj6YS0Lgs7tF7dcWrBIwUBDX+f
         bbeI6dVB9I68gho6vCSe9HmCw2f5WLfvy9BgupmRimICoVxfoDDe5bxksNS13AhevqsJ
         70jY22OwaBjENiyQzdYc8aJeA8hqESy3Q38//VRxZ01TwpjZV0UisYFZkibPFDvf9+1o
         jiI0PTsnThNDiyklKXr39lGbmAW+zFyT7bKvZGPIWhcZVMuPheu+tl3RNIqzsWQpMY21
         eoBg==
X-Forwarded-Encrypted: i=1; AL+hErEFwmZyMZzyEfzouNLI2EOP22zkQ63jOyDtffTTJcgtc4SiEDqM5HX9gLkR9qvnfKIucHz9HkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM7esIVRa1rHBgUi0wM+Lih5BfJTPx/P1RBjZQmmGv3GRTHaQY
	D9lA0qeK9j/RgOzzhITKh1GcuBuj3OaeIpXSQ+P7fqJYbVndjGy1LxdjzgTQurJOR1+zHFf+vhM
	z+0PM1wr4tP+576PpYLdDBsnzxBvGmVg=
X-Gm-Gg: AZFdTZeCM5Kzae4wb5cfQCk5ItYqcFMFn8uQVGVE3ixPWvKj7aFa+59bM97StV9n8bV
	yzBR6sXj71WW0CVRlXq7WNNTaLK0O4tFqKV0yfkve+qAPddI8bCRxQan3vAu1xUh9dzdi1eJVDS
	3v2PJ4p6zEuZcT8DLhfiorF7/u7RV3zDp54TNnPYjhGrE6tH/XsIZs3zd+z6Kizc/z3mOiU3iWG
	jVZ8WqwG2KrlPlSPHQ2TbQ9RmJQOfk5CQgM0bvnn9bPfC0BK5uamJkPLb8YCrotKOulspJty4s1
	QpuOgrd1+gjB0cqvBM/rdhqrC4x6IxkR6++owYZRyKV+HtegWNnOeH3RNnsA8N6oucrV4kJfpHn
	2VUCA1PGlJ7zPpN4ySLxKgMLPRMM8LX539+pp6xq4qJNTq4lnyTp87+MBaTyVgwo7jz+QbQ==
X-Received: by 2002:a05:7300:b0a9:b0:389:abd8:9f87 with SMTP id
 5a478bee46e88-389bc3c65e2mr4807667eec.29.1796897002797; Thu, 10 Dec 2026
 02:03:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
In-Reply-To: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 11:03:11 +0100
X-Gm-Features: Aa3M54rwcIxZI78zv-bvc6bWh2EHDKmJjg_Tbs60OTbUDpCtNlhkJ65CF0GgyRI
Message-ID: <CAH9NwWdkEozfRH+eVHBFozebL0U6FcKN_vp72XQCQsEvv_UNSQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/etnaviv: Report GPU clock changes to userspace
To: Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	Christian Gmeiner <christian.gmeiner@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org, stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi

>
> Userspace that converts GPU cycle counts to time, like Mesa, needs the
> core clock rate a job ran at. The thermal cooling device can change
> this rate at any time, and userspace has no way to learn about it.
>
> This series adds a CLOCK_HISTORY ioctl that returns the last clock
> rate changes of a GPU with their timestamps. Userspace compares them
> with the fence timestamp of a job and knows the rate the job ran at.
> A trace event reports the same changes.
>
> For this a job must run at a single rate. Today the cooling device
> changes the clock while a job is running, which can also hang the GPU.
> On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
> glmark2 runs and got 25 hang recoveries in 24 runs. With this series I
> got none in 34 runs. So the first patches fix the cooling device:
>
> - Patch 1 fixes the GPU state after a failed init and after unbind.
>   Patch 4 uses this state to decide if the clock can be changed.
> - Patches 2-4 change the order of the cooling device registration,
>   skip requests that keep the clock and close a race with runtime
>   suspend.
> - Patch 5 makes a clock change wait for the queued jobs.
> - Patch 6 adds the trace event.
> - Patch 7 keeps the last 256 changes in a ring buffer and adds the
>   ioctl to read them.
>
> Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
> GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
> FSCALE path).
>
> Link to the Mesa MR implementing the userspace side:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538
>
> Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> ---
> Christian Gmeiner (7):
>       drm/etnaviv: Don't set up a GPU on resume that is not initialized
>       drm/etnaviv: Register the cooling device last and unregister it first
>       drm/etnaviv: Skip cooling requests that keep the clock
>       drm/etnaviv: Don't change the clock of a suspended GPU
>       drm/etnaviv: Change the GPU clock between jobs
>       drm/etnaviv: Add a GPU clock change trace event
>       drm/etnaviv: Add an ioctl to read back GPU clock changes
>
>  drivers/gpu/drm/etnaviv/Makefile               |   5 +-
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  20 ++-
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 240 ++++++++++++++++++++++---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |  12 ++
>  drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  62 +++++++
>  drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 +
>  include/uapi/drm/etnaviv_drm.h                 |  62 ++++++-
>  7 files changed, 378 insertions(+), 32 deletions(-)
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Gentle ping - I would love to land this work in the next kernel version (7.5).

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy

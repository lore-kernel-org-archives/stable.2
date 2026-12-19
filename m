Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716362;
	b=tZl5PSP3aItEBu8IgFAeGtASzjr37J0C9mC313jRlsycFCT49ujNwlXhZutHWsoi6stA
	 Np5FrHWuX72SzdxjEisDD31l33FQbvuK3UpXcHpZsfzAsIJjw4KQdz/X9ipbmT9TppUUj
	 xFZ1ovQeIIYkQwh56OkrNFCjgRSf4KD8/h+wPcoBifk60F0DWk2Pct6CGCBffYtmS2Hhf
	 LgoeFZdDDvSQQZcYTDOBqej6FdHmenQ5Ch55WmyicbPztu4M9SIt+1X4yfxB6Yj7PoVMA
	 ytzHc91vm7o4+ciEchwo2JEUFfCvDXlbTAQuHX4qpgpsOAHVtWgK47ZOhvXMwp/UWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
	b=3o23vBIUa8aCJvSaORpXDxbvlkGa9LkEbgTHsAd0dVLkRM7TYxFXPIzuWTnVzffGM02J
	 uOQe+1mX5Lv+e1jMnscD0UsdUD4m0YS9vhzSJ0pu5w+ZwmgwPO6S4niEfUGYH5u0Z4XWI
	 BWWJ3bRO/odXQCMAeWNyvzTAhnFnNETAeTwcD27bxGveoxi8r1l7LDrgLE07XFnp0kSH7
	 BnrJHyPStxsJXKQ42X/B4uv6eMwAkVh9GEg7ZWf+KXuPYjSaT4YdBjNI8U5WZQXhlKqrv
	 uSJNiwgApoa6psplDeaWDG/R+seOp0zNo3lrWKQIt3/bkeJpdPX5xTQUUSFVOvdsO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nh+Dhnsc;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A87606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A87606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nh+Dhnsc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so17081025e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797716360; x=1798321160; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
        b=nh+Dhnschj4hJ18gLuns3ZurSEsJV/tYhQucsqGTwDIvHzohPt8swmgGOMBg6X6J7q
         qZ07ZlsBOu0N46Od1jtUvbmIqIJxm+VUqAd7o5keJNX8txd1uFpJ4syKYl9iLPcEKYKR
         edXWWx69D8jSVWfVjr7LHHRM2p8jtrcYAi5uK/Tm0zUxNQThV0+mcqiWsRhocWwYbosO
         Dzm5b8pESgE4KjeD3VzZidcp9AViz/N8EzTPODsjLGwggVjuoT6E2u3mr+DT3fV8NgB5
         5XC4g9j9CcR8CGAQLNVsLDn6LSo32uN8bRDggXcExXhb/cXnySW/KdUbEBMqa6QnwLNi
         l8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716360; x=1798321160;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ke60B+Z5PQ9xJByI3lLUY1nAbLDVeLRL20I+y3KPsCA=;
        b=mmmMVxdbz0huZqtD/zqwf7JqhOBTxS1p5LO9vy2FaiPoriC502d90+Df0FBgQI7Ct5
         FuWwO3cDtLx4komNUnt/xnj/3h20Ablf6XgsMLoFjYryRvwTjLD+433he4kT7LXigzVp
         Tyoz/VjOmCW9Ntfgd8V80MOKFMmEOf2njf3n/JrPiLG04YrhsnbSsSAqRI59CGTb/Nnd
         DDUvT8KeU8BkkwoX2C2EhJR63wdjk3dles0rw1h3+b+72D8pwsjCY17yGE32hlAIP32L
         L/ksbZp1PSRFKVW1tXOdj8iLvrziXnDIUHYcwBvKOSpp4yI0ypA2jfyAQndkQK5gCzsC
         GKdA==
X-Forwarded-Encrypted: i=1; AL+hErG40rTrV4aorIvyl0oEneJrG/sTxkvviAsUhK2WA2xfwH0FlKHp2IOjZezdLmIqEGuKJAOTXpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC8hYaiOux3cXd6vmwv3FM4o7z8wESq5LKCmxAEZHQ0xU/b3Hg
	jC7yMhYC3gCj/lWwojrXG/OGnc7uAOkVhJs5/9ckSKrhMHNRZx8f1XNl
X-Gm-Gg: AZFdTZeCnj6+WrBWhqOYPSLcHFCXdPaY4hEzW6fSvkfKzD95bdbLKAm6AzmSUwbqsVK
	lR8+U27yMIkjXW9/PB+lINAB0yCh/w4N83okGAq9qmAZBmn52wwrh6BENsLi9pe1AyzODCVHrcx
	h3gznqiQcS31FDtMAY+NFKbXjrU9tS42x0x/RKSaZ1wyCON18EuiXF5ykd1LN1NY1cCd/G24wsu
	oUabckIbpe2B2l+Sp1UvQGdp2R8vHC1WxCp/TU4GspZ5QvYGqvrlfLuriFe/N9bf7o/YdUWbVdY
	6dVf+r0kOZXTLjzJNTLQ8s8+nVVII239wKD8w/o2MuI3HfEbS4CaXknvp21nRxedhlfw2fLwkD6
	1cx6Z3MrNCM/7ZgY7KwbUtaaaq38fsz8V0c7DFXVBNFBa92BtzsgklIdSv1WQ4CxJQ1FmAkIJ12
	8uW3bG1ehFL5RuDSeqOprUeu8YSDpl52jVw7q5ByP5f9fEbupLYzKdeUE01xCZtngZESp7J39Jj
	Ob9I5su/zSiIz3sf+p6QTY7gVpV1gIGrA07NnBfK2n7f9BJKNUmq6YbDuMMUIUppbQ3ToPp40LX
	CaTTV1vzMOauk5qihh2XdtCFlmsK1y4a41ek7UBeyVrPLRggyhrh6xqh3AmGipySixmzBw0v5Us
	PK/PfqOEByqkl3KZRoQ4h/HhdyOQTyu6WMbYCP1mlk0huQGtI4L/HETBa2ZQz84UsccxbpTrO
X-Received: by 2002:a05:600c:34cc:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bdb24eeea0mr43854965e9.1.1797716360312;
        Sat, 19 Dec 2026 13:39:20 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:39:19 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Subject: [PATCH v2 0/7] drm/etnaviv: Report GPU clock changes to userspace
Date: Sat, 19 Dec 2026 22:39:11 +0100
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TV0BUw8+R+GQ223sImCtqXRE
 P7diiaePL7JzLwZAnvhAIdiBs9JgoxDBtoUYHo9dIxiMwOV1CilGuQ46CQJu9uEzvMdo9eGsSa
 uSJ13bk8W8vjm2cljPT61H87lKf/HX9hLiKN/rvKk3unXQ+U/T1JYYlXVzjSsjbXuKJ2+iN6a8
 QrtsiwvMqid6NIAAAA=
X-Change-ID: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

Userspace that converts GPU cycle counts to time, like Mesa, needs the
core clock rate a job ran at. The thermal cooling device can change
this rate at any time, and userspace has no way to learn about it.

This series adds a JOB_HISTORY ioctl that returns the last jobs of a
file that are done, each with its fence and the core clock rate it ran
at. A trace event reports the clock changes.

For this a job must run at a single rate. Today the cooling device
changes the clock while a job is running, which can also hang the GPU.
On a GC7000 rev 6009 I toggled the cooling state every 200 ms during
glmark2 runs and got 25 hang recoveries in 24 runs. So the first
patches fix the cooling device:

- Patch 1 fixes the GPU state after a failed init and after unbind.
  Patch 4 uses this state to decide if the clock can be changed.
- Patches 2-4 change the order of the cooling device registration,
  skip requests that keep the clock and close a race with runtime
  suspend.
- Patch 5 changes the clock of a running GPU in a sync point between
  jobs.
- Patch 6 adds the trace event.
- Patch 7 keeps the last 256 jobs of a file and pipe in a ring buffer
  and adds the ioctl to read them.

Tested on GC7000 rev 6214 (i.MX8MQ), and with backports to 6.6 on
GC7000 rev 6009 (i.MX8QM) and to 6.12 on GC2000 rev 5108 (i.MX6Q,
FSCALE path).

Link to the Mesa MR implementing the userspace side:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46538

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
Changes in v2:
- Patch 1: treat the GPU as in an unknown state after a failed init,
  compare the states with > (Lucas)
- Patches 2, 3: add the R-b of Lucas
- Patch 4: take gpu->lock for the whole init, for the hardware suspend
  in the runtime suspend and for the unbind after the runtime suspend
  (Lucas)
- Patch 5: change the clock in a sync point instead of holding back
  submits (Lucas)
- Patch 5: the perfmon sync points drop their own submit reference
- Patch 6: drop ETNA_CLOCK_BUSY, move the flags out of the uAPI header
- Patch 7: replace the clock history with a per-file job history
  (Lucas)
- Link to v1: https://lore.kernel.org/r/20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com

---
Christian Gmeiner (7):
      drm/etnaviv: Don't set up a GPU on resume that is not initialized
      drm/etnaviv: Register the cooling device last and unregister it first
      drm/etnaviv: Skip cooling requests that keep the clock
      drm/etnaviv: Don't change the clock of a suspended GPU
      drm/etnaviv: Change the GPU clock between jobs
      drm/etnaviv: Add a GPU clock change trace event
      drm/etnaviv: Add an ioctl to read back the clock rate of jobs

 drivers/gpu/drm/etnaviv/Makefile               |   6 +-
 drivers/gpu/drm/etnaviv/etnaviv_drv.c          |  21 ++-
 drivers/gpu/drm/etnaviv/etnaviv_drv.h          |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_gem.h          |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c   |   4 +
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 183 ++++++++++++++++++++-----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |   5 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c  | 152 ++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h  |  24 ++++
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        |  67 +++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |   9 ++
 include/uapi/drm/etnaviv_drm.h                 |  48 ++++++-
 12 files changed, 486 insertions(+), 36 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261116-etnaviv-gpu-freq-trace-52e421b3f72d

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>


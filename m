Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000414;
	b=x5yBNGp9PTFRUW748rbcP4NV02BkxOljAxW/G7K4nn3IZnrQWnPc7e+my0VCbRZ4BYt6
	 MbiStiukv9UCLAUVmFALZBkGzKsFZnxOqFRhNSMV6SL8DMgbCE/weywj+TbOibbV5NccS
	 61N+SZz9kJW82vRYbU5Si2SWNqfWiolEB9NDv0QVig2upKA/8UxU6rksQGXVzuluUM7FO
	 wu9Ns3dcWcmZ8MVzvHi67A8BRjpJZsb+7qxIHzlhKbY5bWVRhv4YyUApaIsqbskIBowQG
	 88xW+8u7nVt1W8Pr4VTOqe4Xhy1foehUZX9fvJ0qgWeit2ndukip82yxBkcZW7+ESwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
	b=aqH+xDYHB81vyi+qOwJgZKj2twsnxXZ+yp9OFHFDbEu1yQ9WmGCGcLArMHxka2yW6FHA
	 84WgQXX2hMxdO194j3MOA19gnXGKwdKQM3YKX20e80u0xtsilXnXvmbtZiI1K2r+B9bkg
	 z1aqhRPMyM53e1pIysPLT5S+9abGpDY4xWOtV/GCX7TrS48miVOXlXFOBE4MbCiZw6OqM
	 VfTSKMEJYZ/8C0qw3cB9buY6fL4Ljhq8QEzpKjzY4DLtNb1S004GlDHH4YgKJErWzzDy4
	 r47iGcoK9e06EXBbNb14h4frHyZa4+Jl6zen1WWZQaG3Gltx6q2dUgd3kqAeEEFz09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BQ1OuPTg;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D0D606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BQ1OuPTg
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so8978015e9.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000412; x=1797605212; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=BQ1OuPTgIzYPaDfAUC2AhcxcMxU9h3F+/BNl3RVrUs5eYkyLJkMHrxe3zOjCHV0OSQ
         2vGMjzG4GK1fPc8otR3ZR9v2ValmLUz2/jyg0cn5wYJIXVr9Lz7db5d1OtqrX7DZAdnN
         181XbOjqbD8xzmHdv7gQcfWapVKilUtwHEGb3ooxL1m47/51NYEaufgpedYb9qNVwQOt
         HnOX4j8yZYqYvfvdDzRK/gX0b/+bJzl8IJbwpRLRPkqZn6HDpoUBbkYbGg1VvUeIMhO5
         RCrUg7Us4MayqlpkzrVNfdCF2SaJCp+m7uJF45jgg+TOqOP0OYsEmyJNOxDIUK++1LJs
         fz0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000412; x=1797605212;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=bgI1GL2qLXHDQxsZTdU3UVkztkMwd5tOJAZJEGyccvsKKd/feoK2HPVf2FbsIQqgdv
         MjwxoOlqSOw4KF9qHaTDFokZIHenreWG07CYaAWI3bS2jOR4L0dF0g2drcVrgxpNbIsx
         D24kzUzfjRRxo0qUsnWPYqV0LAmYE7O+TOL3F1lUz9I0f9iORpLZcmZgD9wEV9JneMKC
         nG8hoB9lAoV23rBmoWocP2cZ/1RzpQZ9jPlEQzGgRytse3b0XGG68bYcpuoyo2wF8T8F
         5StsHufLYWhiIPDH+Lq21H4/Ifk0Srei25lYQWO/RbH5TYPVc8vPO2KC1R57w8yHuB/y
         mjHg==
X-Forwarded-Encrypted: i=1; AL+hErHTKb+4fLjkugATnKT6maTCd+gDPJasx8qIjXo+ke6PadCJAvsmwLIMiAuDVGvL+qSGIhtJa78=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H496yaQdUQS6+OoV8AiI04ZzQMkuhQd3YcY7NvZ37bGuMOsAI
	q4WvVsxAJsXdWcI40t7wPcvilbLhL0ROhSLG6p1wgoBNwUC4F8zfdR5JOVmPvfZ7FHxxXdc7EjB
	siBjKg2c=
X-Gm-Gg: AZFdTZfInR6bypCSH/+KWVMIG87/iwzCcDf4sc0alXgpEiIl/mO0bVhW3J8mXOFh79X
	SRtR1JYTuNyKd8rF/ZLelLln67bRW5BBMagxayzTciMixaHxHwg1U0sDIk84Njqh5q/vAs+1nur
	p2XsAnurEyPWUgeWoXnHDF7MQWCOgc0pEOpfPpW6AmihRx8KSDQdJZORxjqKayGdPYbUddcjkqy
	NHZqAbL4B2ObO84gc77jdGtRmYiSQQ4QCJ/xteDtcu2x2JlZvJ9ez2RsilJhcn4s3nJxVTfT3Fw
	2Z5R1nviI+gqUekG3g6hnqNpzJKHz3V4GEYfEG9Hs4GttN7bX33LS95os+cogdQWGEX+yweHY3p
	TDvpKenSXI8O2vvAP8FbZT8O5E+7vJhzSEqShwccv9EO3lqVyYxcqGWmgYxs9qqz52Ai+bq3M51
	+1LQfmewdjTw8VZochDt+IT+JRBO6peXNYg+soyBupkS4z+ocxqbUdpzLQourHXEMbJvZSymv32
	W50v/oLWYD/BxWlyCPK9IbAe54ui0dBjzbmGp7qQyBU4CGCoppHCxHDJDKIgs//uBahSIoGiV44
	MC4e1n0CpY0d8IRtTGOlMvgP2lpJ3jb596+u6kDibxT/9/ignvBgstpPAO/MyE6XhK5BHRpnjZM
	jW9DT2UZ+ZyZ1
X-Received: by 2002:a05:600c:1da2:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc277f0b4dmr62287815e9.0.1797000412307;
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:51 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/5] DRBD fixes for 7.5
Date: Fri, 11 Dec 2026 15:46:50 +0100
Message-Id: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBtoJC27SrTInGo2FgoRhHdPW
 r7F/y9kTsIZRvVC4luynLGCGgXrscSdUUI16FZb0tSi7zAkH7BHg4QDGeqCtc6tHmpzJd7k+X/
 TXMoHkYsJn18AAAA=
X-Change-ID: 20261210-b4-drbd-7-5-1-81514d6699cb
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
X-Mailer: b4 0.14.3

Hi Jens,

here are some old DRBD fixes from the list that were never reviewed
and/or applied, collected into a single series.
They fix the in-tree (8.4) driver and are based on for-7.5/block.

These will conflict with the DRBD 9 series currently in for-next.
In each case the resolution is to take the for-next version.
The next revision of the DRBD 9 series will be based on a tree
that contains these patches, so the conflicts will go away then.

---
Bin Luo (1):
      drbd: shut down remaining device timers on teardown

Linmao Li (1):
      drbd: reject out-of-range sizes when draining data

Weiming Shi (1):
      drbd: keep discarded packet size unsigned

Wentao Liang (1):
      drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure

Yehyeong Lee (1):
      drbd: reject an out-of-range offset when decoding a compressed bitmap

 drivers/block/drbd/drbd_main.c     |  2 ++
 drivers/block/drbd/drbd_nl.c       | 10 ++++++++++
 drivers/block/drbd/drbd_receiver.c | 25 ++++++++++++++++++-------
 3 files changed, 30 insertions(+), 7 deletions(-)
---
base-commit: 107866d58005cc114a17d67e10131c1ca3461479
change-id: 20261210-b4-drbd-7-5-1-81514d6699cb

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>


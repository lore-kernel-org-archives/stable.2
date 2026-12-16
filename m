Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379410;
	b=CVrOMJqfbC0X28527bJJl+Hq30SDkRpNTMQfhUrxu1MziD/G5lJitzMWhpInb5rj83ng
	 ZcxYNQs2S8lvyuOi9bozyRVZMDisW/DoyXvQf5xTyYDDKXZspqv5C2o5BfqdfKBOEESs0
	 d6TAeNbCU+H5O82/v8CLaSmMSFXxiJ85NO+I0sXiQRmxlEolEorFRiVEPsUmrNyHDGtHM
	 /uz12gaWwTOjZIxqIB7pGGbCWUhOfveu/6yMdHBzRdHLC0ND84+glEvM4hXRQOT5Erwy4
	 cEB9Obreb3lZN8+fjJO1F2iUbtPRKCmqhx7C83kzD4qDR+YcZkbzjCN1Nf8T1ui5qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
	b=pCyVvu2WGZvu581+ANKNOIkTIzujVIgDwvzt5umYTpAtU2uXgwnFJM0vR7N0FMUZSgSi
	 wpw2ojaVfgzBiyeOdxfxX/wNhjoDp7vxaSaRPtmhc27BfXzNMeufRV8UNCyPttfB/LfNE
	 Qua/FqUdxdsr3w+Jr0feeMt7d1iBbjotKxOCXggWiILfhRFKcwudfSDTZoZCjhx/lqkcb
	 5aFI/gv5+w6Nmrm0V8tai5sty1erY9Q5PmhrHRWGY6+usjCWTBJoLJhVXAm2+WCJzdOde
	 q6D90nq8ctF345Edan+SqVLLpw78v8TJNezqtVlHxT9a3Rb3omWfsTpUsVOtDYpv9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foi3p2ON;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00813606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00813606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foi3p2ON
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71c60b5443fso785362eaf.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379409; x=1797984209; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
        b=foi3p2ONa0/Jl1zLc+qSAwB7c/pZc/VLnZuNDK0Zf3ECEcG37ch+IyGdV3X/JrVX2I
         CB0/mNhbJanyAk57x3hDIp915wqaE6AA3/rpOg4Ro5V6eUZfTWbb0BnMmkniijFEqEM4
         pxJUMWuWPqI/5TrznaWrU1BYrLTBc58VNiEzNOaqBe61qLYsB+WWX6xmCrg4NWY39lKt
         qRX6P+Wa6RZl4KRhaJ5PY4s4baL2tH0QfnwaiIxWynnmDHz4BG6wk3h9sUmYf7Je6vRv
         4yn7eLS62Dl3sT4IzVTLc1ZUNh0uxOVwTj5e4bvdcry53Zg1llawm4wrm6kBKJSk7UTI
         GqPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379409; x=1797984209;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
        b=CClz8S/DINnp92Hgbygei24YJhDT6mXKaaMa3OYINc3l8yVMPZrPlUXjjqZCgrqkx6
         IdXk0iKOFUxlhvQV9IemtDh/elxYtXLQ8efJPnh6v+mJ5ULRAEAiDmTDAq/l1vXRco7R
         h4lBsoJK1pF+sAH1B5jiDyZyB/+arLMXKwbjPuiPlSQjfQO3RS7SH8K92vGCuC5joTsn
         fo3G5WAlSFA29dPlQC5KL4fwOO6ekXBfMH1q4dl0WevL5vC0kGfimM82NB0txngd/IBH
         EioPQKwyOa2Xq3iJ/3Gm6VEGLqN26BLK2/n8vUK0LPpwUrArgdFCnWY5OsOt0LAL8bQm
         xAlg==
X-Forwarded-Encrypted: i=1; AL+hErFJh/Das96l0GH+/wAuUoiiD8J0lUf35SsPRkhD2U102OIO8Fj8KCeC2KJC/5cNYKg6051KwyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEc32dZG6lwuPiH9Um897bN2PVwo6bu3fOdHRpmWSXqqDqqrbj
	uLOlHqvgnhWXGDb8p+kESMjr1XL+w4MeOK3CQt8qyDI5D35IoK9xujsm
X-Gm-Gg: AZFdTZcyEgL9gEWygBrZvedmUKvRCVjfGwPEi1b2nNsmTUpwlefhv5byN9W9HYO1o0K
	VUdm/SsnnVjkQ6dIYsKiCduR0tX8TUZDesk82Jml4domMJKfyq2C7URdBe6Ls2H/9RjfRjezKxK
	5QoPQN+ixlHgTgMpsR1UsCpamT35j122hUxg/BN2u3PyV/lvOdotBPv16qAOnWX+Rn8oy7AzABb
	hwO6DI4UAxgOhYn/z5IfuI5XhJUc+rd8Y1VlUdUYH0CyBr92n/RKtTSD2c7wBQnl4fqdC6Shgz/
	34VIwDYCJEyCWPPVtAULaqIkdqn5wSeB3/iP8D5NtWxaaN2SBQtUWMeC0cG3nEKDWRNuW+13GOQ
	8pN4KUp3AA5rSXIEtO5apOKcI7rtgEiwuobY/WTEXMBrV81J609oh6VJd+W377QbK5hGyBo5PBZ
	nYg9f17SKiOACoi2kaTRw8/SAfxcObBJGH8iPN/lfDY86cgBouAEiNPoAJ9CkWW8NVQ8R8hJy3F
	5eet0QUqQsew3DYGrqZATVil76r1/TkRdBvOi0hIne+UehLCMdD+VVg9xSe02qxu/yM6z9y2D07
	h551cZBatfon3t2punzSELKr5/tViB5/CWNSaRq4hUaAFHyJ/MFzTzZNtoIsIl4g46fqh8/jDS+
	VghbAbktLZKDks9TKErFFwZpOLmIBSjSHTnkTGpNu97n2r3tZ/bN7CvB/V0Ryih0nP4D/Drys2G
	cboOu4L2+dzB7o8SHy7BVrSahMlxgI+IzM1IiMWOlfL/rz3fZ5SZIE8XfOSuRt01sf6VqCCID03
	kE=
X-Received: by 2002:a05:6820:4d02:b0:71b:7d6f:d3ff with SMTP id 006d021491bc7-71fd9400daemr369365eaf.0.1797379408662;
        Tue, 15 Dec 2026 16:03:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 00/16] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Date: Tue, 15 Dec 2026 17:02:59 -0700
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQ226EIBAG4FcxXBeRg3i46ns0vUAcXLqKW0Czz
 Wbfveg26elmNzEhA+M3/FxQAG8hoDa7IA+rDXZ2qSifMqQPyg2AbZ9qxAomacEYDks32ZgWJy3
 uJ4VHayDaCbCDc8QrxSXXnJa1EbWgKDknD8ae9xkvr7c6IW+g4wZ/dXh4X9LweGtDnQqA9TylU
 W2mVF0ZrWjTMc561VCuwRgpG133VAmqGOgKVLVR+4/RA7TZIcZTaAkZbMyP4B2M+ewHclo6EvR
 ERuuWM7kdbD1kPc7LSFIkcIN1kKe9bMuEtksfbIiz/9jfaaX7HR94kvQVuKBFXRpZC92Y52FSd
 sxTwl1f2U+R3yOyJOoGikprITpT/xX5wyJPIhiqdFd0UMl/ovgWKS3vEcWWWnDdi0oqUf5Kfb1
 ePwEDZSlUfQIAAA==
X-Change-ID: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>, Sashiko <sashiko-bot@kernel.org>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

This series fixes lost and misrouted DMA completions on Allwinner SoCs
and races when pausing, stopping or reusing a DMA channel. For example,
the H3 can miss completions on channels 8-11, and the A733 can report
every completion on channel 0.

Patches 1-4 include Chengfeng Ye's IRQ-safe locking fix as reposted by
Nguyen Minh Tien [1], correct the hardware pause bit [2], adapt Hongling
Zeng's interrupt routing fix [0] to the configurable bank size and handle
a partially populated final bank.

Patches 5-10 serialize physical channel assignment with interrupts,
termination and shutdown. They retire completed descriptors and stale
interrupts before channel reuse and keep paused channels off the pending
queue.

Patches 11-13 add the shared virt-dma synchronization callback from [3],
use it to drain callbacks before releasing channel resources, and keep
cyclic mode with the descriptor that owns it.

Patches 14-16 limit how long the allocator holds the controller lock,
report paused transfers with the correct initial residue for finite
transfers and keep status queries local to the channel.

[0] https://lore.kernel.org/r/20260706064123.66035-1-zenghongling@kylinos.cn
[1] https://lore.kernel.org/r/20260926171049.841335-1-tien.nguyenminh@embeddedlinux.blog
[2] https://lore.kernel.org/r/20261021-submit-sun6i-dma-pause-bit-v1-v1-1-38d286b69dab@gmail.com
[3] https://lore.kernel.org/r/20261027-submit-mtk-uart-dma-synchronize-v1-v3-1-aad7a6b3c62e@gmail.com

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Rebase on dmaengine/next at aa87fca19b23 and include all three
  prerequisites so the series applies directly to that tree.
- Include just the virt-dma helper from [3] before its sun6i user.
- Serialize shutdown with channel starts and allocator scheduling.
- Limit allocator locking to one physical channel at a time and avoid
  scheduling the allocator for cyclic period interrupts.
- Report DMA_PAUSED together with the initial residue fix so that 8250
  cannot mistake an unfetched RX buffer for a full one. Account for
  submitted work before issue and use the channel lock for status
  queries.
- Collect review tags on the included prerequisites and the pause tracking
  patch, and put the submitter sign-off after the review tags.
- Link to v4: https://patch.msgid.link/20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com

Changes in v4:
- Explain that reading the pause register flushes the MMIO request
  before returning to the client, following Frank's review.
- Collect Frank's Reviewed-by tags on the interrupt-bank, lock-ordering,
  ownership, completion, interrupt-retirement, synchronization and
  cyclic-mode patches.
- Rebase onto current DMAengine next, retaining the upstream residue
  snapshot and NULL-descriptor fixes.
- Use the standalone shared virt-dma helper from MediaTek synchronization
  v3 as a prerequisite.
- Link to v3: https://patch.msgid.link/20261023-submit-sun6i-dma-lifetime-next-v1-v3-0-ef1acb0be768@gmail.com

Changes in v3:
- Split the ownership patch into four commits covering lock ordering,
  physical-channel locking, completed-descriptor retirement and interrupt
  cleanup, following Frank Li's review.
- Document why virt-dma still takes vc.lock independently of sdev->lock.
- Check pending interrupt status first in the per-bank loop condition.
- Link to v2: https://lore.kernel.org/r/20261023-submit-sun6i-dma-lifetime-next-v1-v2-0-c9e07cc44bf8@gmail.com

Changes in v2:
- Clear the active descriptor pointer before handing finite completion to
  virt-dma, replacing the completed-descriptor pointer.
- Release completed physical channels while their virtual channels remain
  paused, and clear the hardware pause request before reassignment.
- Keep the ownership changes in patch 3 and the pause policy in patch 4.
- Link to v1: https://lore.kernel.org/r/20261022-submit-sun6i-dma-lifetime-next-v1-v1-0-01085f684c9f@gmail.com

---
Chengfeng Ye (1):
      dmaengine: sun6i: Fix potential deadlock on &sdev->lock

Hongling Zeng (1):
      dmaengine: sun6i: fix physical channel index in interrupt handler

James Hilliard (14):
      dmaengine: sun6i: use the channel pause enable bit
      dmaengine: sun6i: handle the last partial interrupt bank
      dmaengine: sun6i: take the device lock before the virtual channel lock
      dmaengine: sun6i: serialize physical channel ownership
      dmaengine: sun6i: detach completed descriptors before invoking callbacks
      dmaengine: sun6i: serialize allocator shutdown with channel startup
      dmaengine: sun6i: retire interrupt state before reusing physical channels
      dmaengine: sun6i: track paused virtual channels
      dmaengine: virt-dma: share the DMAengine synchronization callback
      dmaengine: sun6i: synchronize callbacks before releasing channel resources
      dmaengine: sun6i: keep cyclic state with the prepared descriptor
      dmaengine: sun6i: bound allocator locking to one physical channel
      dmaengine: sun6i: report paused transfers and fix initial residue
      dmaengine: sun6i: keep transfer status queries local to the channel

 drivers/dma/sun6i-dma.c | 317 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  15 +++
 2 files changed, 201 insertions(+), 131 deletions(-)
---
base-commit: aa87fca19b232da913ceff669c8d1a41a2ec7ea7
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
change-id: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


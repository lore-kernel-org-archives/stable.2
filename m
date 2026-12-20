Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730015;
	b=jjzoKJwBCqwq1Oc5gf2OzZhbYrHuyghvFDleCaIWDnyZnzUDcct11B39Vvf9cGMKIhtY
	 JRihAieLO+BElVgoEsR9xKNSTB6KFr7SqertFWh5g+PoKYKIFSoYX+fZUt6Rl0YsHLAmH
	 cO4tVYo5dw9hmrNRGMWc8vZAtImnSKRcA/SITB5zXHByyQyFwLW0VS4Y3iuh7BR/gcujQ
	 KxEUOyT/SXfoZJg+X+x3RtmJeFwKCV5U8tiYQXkFzEbqOf6iPCWtSNDVG2dHOkXGYPJ80
	 wwgzSPcQ1A/UQQwFjdoBUpUipdAJV9aYhx5U+Mh1R5W1lyQEARzroi8G7asxspnTs0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
	b=izTieCsOUgLteDJ7wzobdjuJQ3DIel3/WIMKUY2x/rdruZj/pxISIEwL7+omvmdNvhJL
	 SyfCwUT/k22jb/0OByPDiI8FaFugkpjIekI1JMeYXyLd3RHi2RMhkNm9oeUj9lLQ3iveb
	 3tcMIOzfIe5rkB2yi2Z3Dql8KG32a0yTZYry7MerkarHcHsMVIeetWfakUnZiWGocU2Zw
	 mUzREXxY3BSB1JIAyMztOsL6G3G5lLa2I9wggXPDh81FDgB8u3bQI20u+ZTn3tsTYxrUz
	 /1qOb/orRhlaovx8eEf13F+6pRGw9N9V9bU8Zfmu960m/zErqDjWnZZnHapsXd15s4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyfjTCmY;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02035606A333
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02035606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyfjTCmY
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71c60b5442fso2185536eaf.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730014; x=1798334814; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
        b=EyfjTCmYEYG3j1AYw5GrkgwFADBO7KiXM+w+deNMbA8ytdl6ukL85eHMAjBIYkXk2a
         BThWvxP22TzBLdiFhNJGXHdp2vpqBBJnX9jlquH6bBWSnI3+AGw6VimxLhsJ/t0eiE3B
         8XmNfca57Vloff/yRbeLG3ZcnDIkLNVKWGM55U7LIhEuUKJE9J32hdXQDrKIMz1kl5Fa
         wTZdwJo0zeXuLrECTd0QdBjr429LPeZV3sGoYXWoC8CGSugThSzhtE8qJOCnusVqISPc
         X8ssnQCe8TKQ4pN6zE8ZheQm4FT6DYsimx7dwjysDPaV1UvHlRttLTmlMcVlOInsZIXL
         jBLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730014; x=1798334814;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
        b=OaUnlGfGVrH/th3RgxIXyrl1X/PEXpi9uINJ8a+Ie0Tgcz4fRVsZPjjm+3BF9CZeKG
         Jiwifc61FH/XIPdaFXmEUGPbtERTrrAZDIbzXhrub1cw1w6rrfssMJMLvn2T/kMHPfLz
         HvmCdDsD3ikdy6lWII0HbkDVvYGKZr2+fOi6DpFQJ7Q3B4Rg6CoFJhCgDa6opDzTFeOu
         pJtaGBf48Vg+ZYYrJDgPP6S+noD9dOzjiu7aZ9gmTY2g1XWOEdc5slB1JuWgorqHJowH
         0D9fCbQ7scdYR+1JjdF0QqSALKbpKvEHAXaEBWaynJK9GRkQuAbADTVbnKJNN9SO8Y87
         jsyw==
X-Forwarded-Encrypted: i=1; AL+hErEHpPrMrqN1Qv6/UrxX8n7L1zzINsZwUUEX47Y5ZxXRTRJNUc/gcE18vvX1jdqC+oOq/RFV6uE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJ0+PYdxwsyqUzcynhQRqns6hEsMKF/To/PH3JvK98zpfRw+L
	PehryHX/gcJwqA7UtZlAUG3qJyD7LsgMysr97GJwxutvkE4ic4jalQK4
X-Gm-Gg: AZFdTZeY5ZBAERAmXy0HZNRhNav/Ub1284MNl0ubpJtEHcTPJm6mkNu6w2BdEvKqIpR
	JxYlMJEjazuWbPxv0Kv4rRiIhJ64jynEmLAoByz66uh5G5srca6U6nhGGqzSKs9KRK86WOlvgKy
	7OXfKjX6wfDkcwMpuDbrN6XiZSRcg+o7CenQhV/qWgdoJvdnVQpbOXAZIPKciZ2beJzgMTgSQvl
	I4iAzfmdu8XpEg2Fnd+tm0fvsyAeSejDnV3mK3g51mfNl57lahdZow05K5lhP85J78VYTDBome6
	PseqD/ic1mjKdXUq8hIiYuSIXvSiWm93xqQBvoE58+1MM3vot2r0xoaEAP3G9dPFfEj/nQJAPQq
	KsRDS9RwrEN9S74/FqKngY8WC5GjLMNiwyb7eYjq/6IsJzkSdwcBRNv+fYNftdPs7elzhq2cC/0
	ILKbVhWXdvAfKOZ0GRAUEqf3g5w1eTiQKNzyHdL83lGjAqK6IdcAgLPj7ftNz90N906UxYPGCZE
	dVUwcwdYLmEDosiW9tbq9hPSvivblOmhOqaQ7WLUWkfWykyUos3CTDRMfQE/vHs0neWNwWFjEoq
	3298vP44VdkjFD8+hE90VsjznCh1s0/Vhqa0AtL0SEW8aoKD88SHHe/X5A/QRTBhD6itCwHoYe+
	OHKOYhC4IN+0qnpckHVacLBPH0sda/aD0i4k2gp6QHJOtuBL39qccQufO9bu3SigLguWxFIQ7v8
	FqOj48ayNNAjWFzaPf3s1pZ2oe3A+KMRkZWk8hkZRb3/g++VrYnGNpsfzd7EOyZeOXCxCaor7pr
	7HW/lpAzTn1LHIiVxmQxE4fHQ==
X-Received: by 2002:a05:6820:209:b0:71a:ead6:faf3 with SMTP id 006d021491bc7-72ebd12d474mr2107671eaf.10.1797730013864;
        Sat, 19 Dec 2026 17:26:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 00/16] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Date: Sat, 19 Dec 2026 18:26:09 -0700
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRyW6DMBAA0F9BPtfBG2Y59T+qHrAZEzdgUjAoV
 ZR/70AqJUoviYRkDQxvFp/JBKOHiVTJmYyw+MkPAQP9lhC7r0ML1DcYE8GE5kwIOs2m9xGPoD1
 t+pp23kH0PdAAp0gXTjNpJc8KpwrFCTrHEZw/bTU+Pq8xIl9g4wr/ZYzwPWPxeE0jpp6A2qHHU
 lXiWGmMZYYZVzZNYY3kKnOi0Y1yeY19SeakALZS249xBKiSfYzHqUrT1sfdAcYA3W4Y2/Q4m3S
 yfdr5MJ/S64c1J10Ow9ylOBKE1gfY4btknYmsTe/9FIfxZ9vTwrceX1gJPowyzorM6ULZ0r23f
 e27HU646Yu4F+UzokDRlsBya5UyrngU5cuiRBEcry0uGnL9T1Q3kfPsGVGtUytpG5XrGq/sUcx
 uonhOzFDMudFlJktW5+ZevFwuv6E8tcPPAgAA
X-Change-ID: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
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

Patches 1-3 include Chengfeng Ye's IRQ-safe locking fix as reposted by
Nguyen Minh Tien [1], adapt Hongling Zeng's interrupt routing fix [0]
to the configurable bank size and handle a partially populated final
bank.

Patches 4-9 serialize physical channel assignment with interrupts,
termination and shutdown. They retire completed descriptors and stale
interrupts before channel reuse, then keep paused channels off the
pending queue. Patch 10 corrects the hardware pause bit [2] after those
ownership and pause-state changes.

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
Changes in v6:
- Use the same interrupt bank count for dispatch, register dumps and
  shutdown, including controllers with a partially populated bank.
- Skip channels that need no allocator work without dropping the device
  lock. Still release it between channels that need service.
- Apply the pause-bit correction after ownership and paused-channel
  tracking so the intermediate patches remain safe.
- Rebase on the current dmaengine/next tip.
- Collect Frank Li's Reviewed-by tags on patches 7, 14 and 15.
- Link to v5: https://patch.msgid.link/20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com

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
      dmaengine: sun6i: handle the last partial interrupt bank
      dmaengine: sun6i: take the device lock before the virtual channel lock
      dmaengine: sun6i: serialize physical channel ownership
      dmaengine: sun6i: detach completed descriptors before invoking callbacks
      dmaengine: sun6i: serialize allocator shutdown with channel startup
      dmaengine: sun6i: retire interrupt state before reusing physical channels
      dmaengine: sun6i: track paused virtual channels
      dmaengine: sun6i: use the channel pause enable bit
      dmaengine: virt-dma: share the DMAengine synchronization callback
      dmaengine: sun6i: synchronize callbacks before releasing channel resources
      dmaengine: sun6i: keep cyclic state with the prepared descriptor
      dmaengine: sun6i: bound allocator locking to one physical channel
      dmaengine: sun6i: report paused transfers and fix initial residue
      dmaengine: sun6i: keep transfer status queries local to the channel

 drivers/dma/sun6i-dma.c | 335 +++++++++++++++++++++++++++++-------------------
 drivers/dma/virt-dma.h  |  15 +++
 2 files changed, 219 insertions(+), 131 deletions(-)
---
base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
change-id: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


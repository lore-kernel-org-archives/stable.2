Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630694;
	b=ZxiR80sPkFCZrOC291yVdFm69Cq0Qk+Q1lnLyrj+NmlOS9Vb5Nleb53JAkaq5W8GOnHi
	 9LAwlpF6ZiYXtbkv7OhZHhxZyQW3KwEPy9+qSGBF1mxMtPioA4MzT3ZnJBAEQHEo+HJWG
	 0Z5LH0j8YYWXOnkeq8F1PCgverJJDdbpYzh3VuzoR8hA+CMu3Lg7AV+zXlEOlKaV2SubI
	 m2HOZ7mD74+aOxF9wASffIQmkbPQGNZn5Z8eqbsBM3yVpyvlGEoEfLzXsj7hxaxmlylu0
	 pr+qfDZhvrUJbGo1VKGKgp9J4HA4I7bkiT/iWIpIUIvHz9FicJoNjwOqOqmFe6Bl+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
	b=NKHzXphdUV3NGxlw7lvM+o5y+oRoImTmL5Wf11970DFRI2Ou6rCUkyj9omsO/x4u+2Qt
	 VdcDQVBDqaMuoEiQbg0APqzwcMlTCAjaWyu1AT7tsKciNCakCDa5u2mbUF9Bq/o9ZYD9v
	 uXVEjUvxxQahuj2M6sJBELSCN5y5oUmbDxVPCFrucxapWxjeg4wdt9E4GJs6eoKM3hy3E
	 oRiAEHJt4BJS2EJ0ZxOFkC+Fivstd9o4+mi4JeA10G7+UuRmRTn0IuIc9S8X08r+1WojF
	 JbCwy7a37W587r+rR6JHEiM6rOSv+YjUwHcEhcO9tM1WxuLa8TkBkXFYFU+3PB8saGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=przFugwx;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC6F606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC6F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=przFugwx
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3024201a12.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630692; x=1798235492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
        b=przFugwxcN0FqjNx6khcHjHtXW4Kx/sQxEgzy5Of+hP5BAzlfMMz56DZaXR23RMKmZ
         TZUctb0U2SyxtQXw8t5f01ImC5hvyqbvSi+DqE204qDTqZklE/mUIi9xbnI3P/k1C100
         9v8+b/KmWQZiCd8j+FwAln3StfSZkQrTV4wpDDXLsmq5BDyEAaDOVFIyccRNjcWrEMAV
         xuyTwjQvu8vpx65X0SwQ3bb7MoIcHdI3brajz+ZFmebGValstGr2ll0VRdVhg51Q/MUF
         DwQfWuuXrFpgNyaQ+lIHr6hGUgC2UwI7QP/V6C0Oka0gSjjl2827go54TiRzZm7pLRzR
         Af1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630692; x=1798235492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
        b=2sgTKxq7lUkRKBTHs/YMzCW4XzR9wPLlTUnyuroVkQfILHfxm00xKpBF5VBc854GnI
         j4FKXnMquqHR+dJmC1JBRESmhp3Z+uVH2v0CbpiZHfy7p0Ryx90XYTi2O1iyyohNovDx
         6HCkOzfeTAYuFc1/Fuv8kIM4yc0ZAsPzT3CcwoIjmm4UGp+ADdWAygvb5ExBNbgix01i
         cCiKrlU4XhPqK1EucypIZnLOUvtHYE7xSc54si5eINhoLM0YuaiYbZZw+uugFqa/N24v
         wgkcvF98dknIIx3E2txr7I0b4Ehxz6R/upWMW76Vs5tZS8P1vtNqR0Gwk449fQcN8yIO
         T93w==
X-Forwarded-Encrypted: i=1; AL+hErGXhtjhv5E5FIiKnw2jIFvTvmcJwEiVW0poVJnUPSIkfaWpyPblZm6DXrYUeq+XUJBj2+uzpWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgsy5nN77PRhvUO8Ru2UAEQXXXUMq1fhHqp7LhVDXLjuEqA/cn
	aMHTpFrD3d+aMMzno7oOIIBZ58lLxRE5UKthVzlvzsn5W1EBcEliXHhz
X-Gm-Gg: AZFdTZfic+5NsBUqRYSfmrJ6HEG8hty0vqDew8EW+2E9riqUv0TkIjYBWOzRntgTOxs
	+s43xmABLQ6K3Rjk+hkifgLvdLtj+qV7S/TLTolLSfchDbTkADTy+x0CQIJq54doKVz991gBbVH
	Gqm9b9pPjyBahGNZtu8VF8Cxkh3qGrRA5t8G2hYHccCM3fuYzvf+96Ik2elHs5m9cKGFMfIq/X2
	rLYXqtU3SrM1iBfXu4HRd28iFgDQW7E6ZFWm8R9bRtICqqgzAzHxtsGCIRMCdV1EwUkKg7gjAZv
	W9M1R5rC91bmu5xV7x3B9FLN8Cd/Nqn2yC9K93eajgIzaGwsEP84wQs8H1NR14b4KECcOa8GZFO
	GnXzfq/AaYRm/40cyTOBKYC0rAsx5mHGoJSwuEK6HtnzSJ4BuyHaKW5Saf06oaAvV7KKptdMp5v
	u0LjtN0/uP9gZWPGp9qDvXTkgK3n9qEZLB5AA7103GZvapW+IhDO/H+Ne3zKsVGURGlWO0HtzyD
	Yf3N2vWcvdJoOHaf9wUkMtD1oHkawokoXeRPXRtPDqJo8KArqlEXv4nnh70Sbat/40ZjkQw+asb
	X91kF9DWK7G6YPDwZQnGAeKO/1jxlKQ8fuHo41YsyafZmbDuKt25ugWvvpN9oG4dKUFuknyIgf2
	aRyt0n28rEkk8S65Gb3FWFMrYk5Oq3tOWi0pQ13XCruDrKkbxOkdMFjeSLbn3RpRwSjPvADvYtt
	1Spo879lpHas4tLnb9V3EgZ2fGvNvQH3Gueg==
X-Received: by 2002:a05:6402:915:b0:6c8:2588:5e72 with SMTP id 4fb4d7f45d1cf-6cb35f32801mr4363620a12.29.1797630691965;
        Fri, 18 Dec 2026 13:51:31 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:30 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Cc: Ben Skeggs <bskeggs@nvidia.com>,
	Dave Airlie <airlied@redhat.com>,
	David Airlie <airlied@gmail.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thierry Reding <thierry.reding@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Timur Tabi <ttabi@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	Jan van der Lugt <janlugt@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] drm/nouveau: sync channel semaphore before CPU reads on Tegra
Date: Fri, 18 Dec 2026 22:50:24 +0100
Message-ID: <20261218215027.21486-2-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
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

Since commit 862450a85b85 ("drm/nouveau/gf100-: track chan progress with
non-WFI semaphore release"), nouveau tracks channel progress through a
per-channel semaphore buffer in system memory: the GPU releases a
semaphore at the end of each push buffer segment, and the CPU reads the
GPFIFO and push buffer GET pointers back from that buffer.

On Tegra the GPU is not coherent with the CPU caches, so the CPU can keep
reading a stale copy of the semaphore. Once the ring fills up, nouveau
never sees space being freed: waiting for space fails with
"nv50cal_space: -110", the job times out and the channel is killed.

Sync the semaphore buffer for the CPU before reading the GET pointers.
This is only done on SoC devices; discrete GPUs don't need it. Mapping
the buffer uncached also fixes the hang, but added around 100 ms to
every submit in testing.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK, by queueing 20000
small compute submits back to back. Without this patch the channel
hangs as described above; with it, the run completes in about 4 seconds.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: 862450a85b85 ("drm/nouveau/gf100-: track chan progress with non-WFI semaphore release")
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/chan.h b/drivers/gpu/drm/nouveau/include/nvif/chan.h
index c329a29068d5..71c694f29db3 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/chan.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/chan.h
@@ -42,6 +42,11 @@ struct nvif_chan {
 		u64 addr;
 	} sema;
 
+	/* Optional: make GPU writes to the semaphore visible to the CPU
+	 * (non-coherent SoC GPUs such as Tegra).
+	 */
+	void (*sema_sync)(struct nvif_chan *chan);
+
 	struct nvif_push push;
 
 	struct nvif_user *usermode;
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..bfb9497e466e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -357,6 +357,14 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	return 0;
 }
 
+static void
+nouveau_channel_sema_sync(struct nvif_chan *nchan)
+{
+	struct nouveau_channel *chan = container_of(nchan, typeof(*chan), chan);
+
+	nouveau_bo_sync_for_cpu(chan->sema.bo);
+}
+
 static int
 nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 {
@@ -466,6 +474,9 @@ nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 			return ret;
 	}
 
+	if (chan->sema.bo && drm->client.device.info.platform == NV_DEVICE_INFO_V0_SOC)
+		chan->chan.sema_sync = nouveau_channel_sema_sync;
+
 	chan->dma.put = 0;
 	chan->dma.cur = chan->dma.put;
 	chan->dma.free = chan->dma.max - chan->dma.cur;
diff --git a/drivers/gpu/drm/nouveau/nvif/chan906f.c b/drivers/gpu/drm/nouveau/nvif/chan906f.c
index c9cfb85179b0..634b040c8fc1 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan906f.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan906f.c
@@ -53,12 +53,16 @@ nvif_chan906f_gpfifo_post(struct nvif_chan *chan, u32 gpptr, u32 pbptr)
 u32
 nvif_chan906f_gpfifo_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) >> NVIF_CHAN906F_GPPTR_SHIFT;
 }
 
 u32
 nvif_chan906f_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) & NVIF_CHAN906F_PBPTR_MASK;
 }
 
-- 
2.50.1 (Apple Git-155)


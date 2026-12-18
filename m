Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630699;
	b=nyV5MZqLGCsTDmfPPnGNx25MzqqYj0WKnYZy1C2Js1kIii8zhtTClAJrzglab4Gyh9CM
	 CONbQWI2xm8RbbvtXtOOhn7tkKqfu1fxGFdsM5tL02YCdxCGl2GQPbPkFUWqqYyDP61Zf
	 ujISQmcmohCpRNLhFOWMElJGzd75+x/kWROhu6RKsRzyI7+DeAvWqzT/S0pKGxJKmONhI
	 G1tN0bFcyRYDEMELtHZL2lwLPtOH2bQtIuToPst2uO8YDrSxBhlhrFsH/tgjz6cHSOTmo
	 1NH/B8fE0L9QPJ69h8cluC6ibfP6UunEnEys091TvmYlxlcdQpZc9ONfBCrP7KLI1vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
	b=1VNNqxs/X4cC60fvUZcV80S/vy9l92QsOUtUjfLAwwNWuXbAjSPCYINknegHiyjAjQmC
	 0vKYVzGCec6wmRNWvASPnHve6CbEOybDu2He02OCVB0QmUiU5pkXVVVBkLAbGkGbKq+YD
	 ih+QShwRmGFrV01G8dNArzbwck0GkWA9QX6B4eGIjE6o217KuxIdZhk6NQYNUgzDNBIe0
	 SMTUm+XrdBPHGeCvoCkoljc7YyTdr0z97ILE6ng7Is57sEwNDndZB0NY1CrketFvgUyH7
	 v7r04uLf5lmoKknbwq51Cs0I7zS8W/6ioeLCKX6N6TJTYVK6DJgvZDKXFdX06UK97WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0zuwiG3;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA0E606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA0E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0zuwiG3
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso1281837a12.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630697; x=1798235497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
        b=Z0zuwiG3RYBUbVLrD+d+aG1hQggj5FpSGXKv4APk1kKs9yz12ag4nc+cnReNI7q7H4
         BeMIZJnkMgBA6Ql3slYr4NoSkgg3wvL0/X/QGQWCfutdqmqRxVYLFTKQpmSGnxbah/5g
         IA7hmpwLcztGiZXpbX+CeY1CobELwycLEBFax1mGjz7OVwrMerexDPQ3qrWlR5GXGk44
         LyPYMQvdOxZ2kB6Tv1HBMTGKaW/KOYGw+PYx8uYjPoZ8/KKbnbGiQ5ShYzAkUy8JKpvp
         O3tJvOWCzn1esOM+8XEhpQz0Vyf5VwmuUM9J2b197cg8hsUtfe+pTt2ByQLfjmkqJQOD
         YstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630697; x=1798235497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
        b=VylYM+5GCy0n/4Iia/xN4VOM1ehP3ewc6RR/vTlRvH2upxdAXMJg0oJtvyJkg9dfN9
         H+0Vl67XIvNjcd3DJMuanai7EJQzQnFqaIYUQmMGAnt9NghXN+j8xb1X+vTau3NS7iPS
         09w1DRWyUPrTPEPMFFCjk2K3DRv9g+7Pc2lbQ9yWX4cVzb3JCWIm39Ll9yVisSUEDdzB
         lzs3+U7hzEdNwKiM2NjuLclhCO8iHO+XYd+puXCvqoAGKvO//cqv8k2Od0NCpBNp/BOW
         L5QBQ9Z1Mqk7zUIzQkY7+AaUgPR8X1e1OPYsPgwPNE0FG+LlpDDU9o3IVAt3GJhKel//
         0mSg==
X-Forwarded-Encrypted: i=1; AL+hErGWD8u3hwtJ45yxCVUAYLDP5VtIrLUPchfsoJem8AwPUlll5FZS1QIaP6MSPsq1/qv5ni7zCPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXDc9BPp5OX3YnD3HgJRGpDj6e3910XKxPBNhqOl26QHmktXSl
	u0Gf6uIZDbPAJIRRACyaL51O2cBw0uWDm5NYnm8djXqTd+jN9M6donPP
X-Gm-Gg: AZFdTZdQ0O7XIXnAn+5BudMLBVdN3R7l09Y612y1DOIcGjtrsBN8iPHQ4utGDCOwC7X
	UxMdOskp4i6SnQHde3bzxmcJl2Q3pBNi3eNX4P4BmxwMoXAw/WUz57deoU36hy7ybC2W/GyfUrY
	ob/zJQDIrrqyOF+D/4PmmFKhba64pLe4cGJ5L8uc7BnZItHkozYCS5N9mq3bwt/LxYcw16LbhbN
	1cU5Iu1oW3A3lOOv3d/gouyE9ZXBGaxg03yT0KO4Ks2BL2L9Y1rpkYNy7Ifj3VVjd9IlbcvvyiT
	D0GoAPyBElEkaOueGs2wrLRHkqhkbmysYP2GZtnvChoHc4Lhnfyg358E9jPqWvrMLnqbcQ/fRNm
	9komNS2POEciGMp13MfzFRfQaWiCmXQharCyOKX7+4iIcZoO5HRO6KUNAq/HE/UW/0d1VNc2sOO
	/2gNuxyM9fCA6+NfkwWwzg7X9tNOvXJT4BEuwCde4vBce055Q+eMe+IIzUgV4aPYdR98LlSV0ks
	m7jY6IOxM0EtET7N1zJG2pFQSjX4YmQm//RdRXIfLkwI4MIiS0vepruNOqRzQ8/p6PjjOoameTz
	A+HJ9R+G6IX8PvXKHERzviLBOLSx+fn5SalMkoljPaQ32C+xAPaxwk3XSWZS787yV1cbIL/UhAk
	dectpUINfaRg8gtdsvFbBSB+JsCv8WymZ7eer/BqDBmPrgHi71G0Zf5D+MBwQFVrSQkv0TXEkvK
	kBumL3D7JCkn0PoGt3k7Nbp3ESAWw+YICfHA==
X-Received: by 2002:a05:6402:548c:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6cdb43a8ef7mr763634a12.3.1797630697480;
        Fri, 18 Dec 2026 13:51:37 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:36 -0800 (PST)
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
Subject: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its first backing
Date: Fri, 18 Dec 2026 22:50:26 +0100
Message-ID: <20261218215027.21486-4-janlugt@gmail.com>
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

Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
reservation object, which also holds the fences of all GPU work
submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
unconditionally, so moving such a buffer waits for all outstanding GPU
work in the VM, even when nothing on the GPU can be using the buffer:
when it has no backing memory yet, or when it moves from SYSTEM to TT.

ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
long-running job is in flight, creating a new buffer therefore fails,
and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
in NVK).

Skip the wait when the buffer has no previous placement, or when it
moves out of SYSTEM placement into TT or has no pages allocated yet. In
those cases the GPU cannot have pending accesses to the buffer's memory.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
benchmark whose compute jobs run for more than 15 seconds failed with
VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..a5bfeac0870b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
+	if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
+			 (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out_ntfy;
+	}
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
-- 
2.50.1 (Apple Git-155)


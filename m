Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498137;
	b=ZMKbIWUwqPWsmKFfCC3DZmuyJUtF1x4qibYMeYgqDd2BRWu+tD8S3HV0X5rg1IITQ4K3
	 b/DxQUEnZo1XMQ+igGTX/fyXYfVLnuAqfezvFTOqcMUpNxS5ZYBDz1mUdwuoINE51ZjWU
	 XsnFqcaHHmqoxLNrBM+/UhiBB210zObfsDfX78OF6kojOpxv5K2gql0V++MyxmdnjUrSE
	 vE6L1F9dV07yL0FeAt4n5N9QCBfSTH1K9uiY52utGPRMrzl89wEdMfEh4z0vQuRPm7z97
	 fpzLMobOnvHLJWd2x/tqn/6Cna1lu6RHRowzIsMMtjErKmaJzKT1+rBP2cfMSqUpR9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498137;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
	b=0m72xmznrVczGwxwJ7PS3wb6jla0vy9T5+erKhssRGiwq5Pv5pvlbKObeN6beu7o9SG4
	 JlS+mR/8SLMd3HUwVSDikXSA4W3KWe3FqqrteVFtBxKYn8PTwvMJezuJhpG2yQYwfn7rq
	 Z8+5N87mT7imBWPrmmDVp07KhGsy6HZZbPZvCepCa5+VSeWoUPhzVSz2HEp1WGLu57tWb
	 a8asRGQYSV1UKl9yzp66UKvZXf9BFUgbadkvA5BXmM1R4plwhekVh5Rp0hpal7NxxqNOW
	 daQq61vAlMnM8sbR7bQ8ZRKtDOUvdgwr890+RXGvUuc3c6Zmt23MwuT6lmgXnJp+eCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TYU6fu9D;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269DA606A6B1
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269DA606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TYU6fu9D
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2863510b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498134; x=1799102934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
        b=pJYNVj/WLoICmReUrtMYTitT1qm7cF3K2GfnJGCsVSiL1cZUYAUJyF9ih7gXno+4l8
         cT0MHoh6d3FkugNYHBt6oVHKlWRXjU7ej2owVU0ZJy0rHUEtzFew/dVixKv7y2qgeyMd
         NGRSsCatPWVXY8hHRtEOTQwxizKS7irJJSqfjKmRlTCLKcA6q1aXDOtxA2UvUTYU7pBl
         rX+FWhhSayiNQv3BqO2Uhm6p18h5K+EWUV9YyRH9swuXgsKYxraVoXreAYKAL7Pat7oR
         1zj1wbZ9PgvhL4u8ODRlkouzD3H8lFy611nEjghJ63pgU4VTFp6ZuCYKkDJ+iPjapp2A
         rZVw==
X-Forwarded-Encrypted: i=1; AL+hErE+rLeUEf/+0knKP4yNeK/PDVxXsCh5jzGFCw3K9oWFIT87W8YzwK35cOwEsJ1YjcV1huodBg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyxmFcJlRyYNZZ7fM6CREQ+S7sS0UGrUvpJEmGARpwn84ZM+yk
	+K3w85HZvIRBVodLWMXt0khwN6ZQPqFXKXOmtnoF23MQw2hiw4Dobc9id+bft78f0U1tsqeLI+M
	OPDoVAEeTX5mWRgsiszp7vPfcZQ+j2iVZgWUPRR0DFwNLa1DhVV28Zo7tWi/EuCfxn/M5BjXndx
	LQWD7zUiu2FfhQJkc9h+R/EbqokaJkesOsW6Pe1T/WES+Byyztcx1HoRHBo2fE5T0t5sou4/SL/
	SPTsjsJ
X-Gm-Gg: AZFdTZcbPwEC77bwpoU3PQscIAWqStG7Fg9BUFJzbE7C/psdXx9+/7IzPb1fd5I2+C4
	tYj09otcfUSt54aGpX2HhnqN+0c77of/3w0fZ8YMg0eJitIkhPNz4oGCzmPvaJB/gZicAD5Zh5G
	YzeYfHXuBFQRPDw2e0t/LHuTle2ylIzc1DhezjX13/3dbnmas107NjD+OAdy/YSrUMHvxix5gAE
	pSZDdbo/gjdhfsI8lfVdw6TbBBEuGB8ZhZU6oVWWr7RU2cq4C0l78u7mLicy9aRp9WMJXKsCkQR
	43qijc7TwaWUIABi6souLAlNhr+YwtdAfvtFrf4Rb3nagHKcoHurzY09zuDJIvXCphQ6R3Gqnor
	OZ2UFEgW63zD3LVC3pJBB05VcsXIz3j/8RLI7ByLTSqNxhAcuPZVesFVsdiDSxbqgbMsIZTYLEA
	Z9vyX5D/HdUfkCZbxkeGa0XeGEyaEIVbNjKdPBTgRG
X-Received: by 2002:a05:6a00:4512:b0:8e1:ee85:22ed with SMTP id d2e1a72fcca58-8f274d896camr16867677b3a.36.1798498134373;
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f2462e6b03sm816179b3a.17.2026.12.28.14.48.52
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9264d0bea7bso95979586d6.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498131; x=1799102931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SH1DdH1425CEGbWz9PYukj2mgNJmPu93sRZNMjJEOIc=;
        b=TYU6fu9DU2zMEwTZ2oA2nJYNUe9vBR+9c7DFtjQSJV6Tuc23SmLZ5zLg7Yxx/NGukM
         DA51e95AmK4OtFIrmii4SVnPU/ItxCaIbIApKOFpGwuFJHcmERNNFjylFj7kIIPSs46y
         fxZqkzUEtx8GoYkNwfiJCFpB/iYXnzp7hvD5Q=
X-Forwarded-Encrypted: i=1; AL+hErEnay2ib2TV7a2dcmrwZuSFYWx9wWooVW54u0ZG/ij266atglvkL0gQ8IFuNhg2WrxI1/IepT4=@vger.kernel.org
X-Received: by 2002:ad4:5ae2:0:b0:926:4d4f:d754 with SMTP id 6a1803df08f44-9264d4fd930mr350954176d6.58.1798498131523;
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
X-Received: by 2002:ad4:5ae2:0:b0:926:4d4f:d754 with SMTP id 6a1803df08f44-9264d4fd930mr350953986d6.58.1798498131056;
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:48:49 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Zack Rusin <zack.rusin@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/vmwgfx: Fix a NULL dereference when disabling legacy display units
Date: Mon, 28 Dec 2026 17:48:45 -0500
Message-ID: <20261228224846.1197321-2-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The atomic helpers install all the new plane states before they update
the planes, so when a commit disables several legacy display units, the
ones updated after the first are still on the active list but no longer
have a framebuffer, which vmw_ldu_commit_list() dereferences:

  Oops: general protection fault, kernel NULL pointer dereference 0x48
  Workqueue: events drm_mode_rmfb_work_fn
  RIP: 0010:vmw_ldu_commit_list.isra.0+0xf9/0x3d0 [vmwgfx]
  Call Trace:
   drm_atomic_helper_commit_planes+0x28e/0x310
   ...
   atomic_remove_fb+0x321/0x380
   drm_framebuffer_remove+0x6c/0x240
   drm_mode_rmfb_work_fn+0x77/0x90

That happens when a client whose framebuffer is shown on several units
exits, on unload and suspend, and when user space turns off several
outputs at once.

Skip the units without a framebuffer. Their own plane update takes them
off the list later in the same commit.

Fixes: e9cebe837be7 ("drm/vmwgfx: Fix LDU X blank screen until mode change issue")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
index a7828b8ed68e..814f1ddf1ad6 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
@@ -92,25 +92,35 @@ static int vmw_ldu_commit_list(struct vmw_private *dev_priv)
 		int w = 0, h = 0;
 		list_for_each_entry(entry, &lds->active, active) {
 			crtc = &entry->base.crtc;
+			/*
+			 * A commit that disables several units takes them off
+			 * the list one at a time, after all of them already
+			 * have their new plane state, which has no framebuffer.
+			 */
+			if (!crtc->primary->state->fb)
+				continue;
+			fb = crtc->primary->state->fb;
 			w = max(w, crtc->x + crtc->mode.hdisplay);
 			h = max(h, crtc->y + crtc->mode.vdisplay);
 		}
 
-		if (crtc == NULL)
+		if (!fb)
 			return 0;
-		fb = crtc->primary->state->fb;
 
 		return vmw_kms_write_svga(dev_priv, w, h, fb->pitches[0],
 					  fb->format->cpp[0] * 8,
 					  fb->format->depth);
 	}
 
-	if (!list_empty(&lds->active)) {
-		entry = list_entry(lds->active.next, typeof(*entry), active);
+	/* Skip the units that are being disabled, as above. */
+	list_for_each_entry(entry, &lds->active, active) {
 		fb = entry->base.crtc.primary->state->fb;
-
-		vmw_kms_write_svga(dev_priv, fb->width, fb->height, fb->pitches[0],
-				   fb->format->cpp[0] * 8, fb->format->depth);
+		if (fb) {
+			vmw_kms_write_svga(dev_priv, fb->width, fb->height,
+					   fb->pitches[0], fb->format->cpp[0] * 8,
+					   fb->format->depth);
+			break;
+		}
 	}
 
 	/* Make sure we always show something. */
-- 
2.53.0


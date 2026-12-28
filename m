Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498079;
	b=iKLrxfzujnqFclY/q0XbK1h9pbufi2kslVbN2bBkhxC0FBY8uvwWwZWUcqhiP+K1P23g
	 3k+vv/cAR+WczSBORqZ1uP2OUbzUkN3CWNlO3i1k6CLZjGuzS9CCV9588bp8o05ks6mPv
	 2TvLHQ+nR7xQPCMxXPRcAS+OZJY/ahCyxHws5evLh6haBpYM8jeYGLLeM6nnai5uvGWAV
	 i23ZbdlyovV5898bIe8IOc9N7HCTbAIzOTlaIln9ZJhg2Htvi2z2oHCmspSr6J01JwY+E
	 zJzOtJI7mdWd4JBBT/SOzpKT+Ar2ApFSwq6Y/kUul2VHTU1a+OCATLh+2nwBpiDkdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498079;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
	b=grIRceRf72R12zu97tMpIDcNp/F3u3LRtAZtQtPmpmEodAclO5RdYQqNP7XQQsYKskf5
	 rYnzdM2Dtciv/NKsDQarDg7pUvZcFl955oG3Be/9c70aka42b98F+f/nFrWBZW3kZZpuB
	 w8wu7FRG5AC8DmpHMWNOCyIWTs/XHHAgRwjgPsNCNfBSoRFD2VTeuK6qwadI2kQvRCHkG
	 AIx8A1GAhg5p6LQQ+ZcobhlWC1kEd3WLxFdiwkNEs1n2ZeB+qUlFUCSRtmt9KLKjFGlWI
	 0VGgT9fJ6XlGVBq97XfIGRAZRMKJc+lFol6SwRpPq0xgDABUgn3dV97KW4rDxB/z70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KAUMr9d1;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EC4606A68C
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EC4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KAUMr9d1
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8f24950ad78so2324801b3a.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:47:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498077; x=1799102877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
        b=ZUIFwoFeG/sBIwWsrHaY2+XEOlmxHOpS5L6+ePxcy2mD7lovy6XcD/bhBQ0R9kglh8
         1Kdy93HRZuoQ4jRNxYhhf/7Sm8IMR+gwvXshcGVrONZA5U7o+asH2+bejOG8qCuMym5U
         TfcVCGoUCoXGSO5bsh4hIqMyq8hQJGN/gBdjqVvKv/GHPTEnMwUkFzP/w2OfrighPAyN
         9G/XWn10F8T6d3sUctYBtd24ZeLeTmL27TmMiYHKosoFbZa0gPP99qGRFGZ0bXB7HdHV
         nlSUN6gOXsmh7+JroGXMW2Hm3w+pNHYgraYyjMBtZQgy5z+9xoNX7nLCgEDmsGmBkYmC
         7Kvg==
X-Forwarded-Encrypted: i=1; AL+hErF6j8l15q9BfiopR/GIw1VrkjwsA2fmrGam7xFkNdLGumy4viP2x/oxlLWVUPrLETyqL9uSS04=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8VR5UzncYONPo4ixOpe+50gwPTlFba582z2Zv2X6i7xpxd0+g
	8mO5J87jU9zGtB+hTVBuoNjsLUiaovtWRvDpmtuTxNND/ugrd5c8Fk0yVWkZ0jW64vM/x/PsaPx
	osT6mYdplKnHp4vxgSO6L+V1DoUs70vr8VWwCiHTO3Kt1zgNyjArPTSgXJvXT5WDKijkP7CzXGi
	GP/tFN97vNRqv2u8MT40UbIxjtue5OGeelHZCNlKeNfzbvO4PGe5lY2quGciuwKLGwXX+ON4YhZ
	9Y45v+p
X-Gm-Gg: AZFdTZcEnzDro9fv5fumL1zSJfQy0ZIH5gen0xAGKYwpRkrG+3NHMnOOCsOP1Tgq+Dr
	c5RG0WiBSqNh0XOF0uTOsXk7pYqBjUVTqVXWw1EpOiXazQdnT+UITYYvrPIUh49Z2X43rw05iGY
	dlHue6s52GSBkC4C6wfo53pMj2Wbp8oYP4GO8jyrdSJ+9tnOqNa+dbiZdwpcgL/AXlPAd+lTusJ
	ZxJM6rKUx42RiI938ddh1JUBzELof4URbafxod06o6EE3ZUOZyXyiPP2Z8RM4TSfmdxGlDVz9Rt
	af7VRc/1wFStOoQ+zdvf9DQXtluOII6l/spY5wnAYYKzPeMwNmsI5xw1ZFok0x+pnRWaBZ8XLet
	Za3jc+n0/v3QG0ZnP+L6Ys2RXTIhW2xOeVkEGFtQDRQ79qWoWZnMcqfkOxMZagXaH11t+1pDnrG
	whVGIhYzahXYROcgDqYotmNkRGW/mHJ1BPOLwXK53P
X-Received: by 2002:a17:90b:4d8e:b0:3bc:33f:6489 with SMTP id 98e67ed59e1d1-3bc033f68demr12210319a91.5.1798498077431;
        Mon, 28 Dec 2026 14:47:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm20509329a91.1.2026.12.28.14.47.56
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:47:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56080ba06fbso42454821cf.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498076; x=1799102876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kTGhsPQqmukmVgqzgZjlLxBtil3QPF5AX/CmVq1C0GQ=;
        b=KAUMr9d1PnbBPkeOOwqSFBOzYMyZxV3R+bEN+9+VSDYdyNzgdzlSOXKp/BIxw0Ua3h
         XnmVM35hfmrkcktkhs3Ajb0IBxoNw8bq4Qz0UWr1Y6kJUoDAQ0EP8gtxeVTN2QSBGz/W
         R3t82YYnbUB2Xa5JzN9Od8t7/qBCL8u9FQqKI=
X-Forwarded-Encrypted: i=1; AL+hErHqYtf0x5apT0DUxYRZfROUspEK0vHgtpGC+OeYopL8AbvXhzfD2uHSUL9Icw4NGiPQ4jcxNPk=@vger.kernel.org
X-Received: by 2002:ac8:6785:0:b0:560:56cf:4922 with SMTP id d75a77b69052e-5608f45da5dmr277021441cf.24.1798498076315;
        Mon, 28 Dec 2026 14:47:56 -0800 (PST)
X-Received: by 2002:ac8:6785:0:b0:560:56cf:4922 with SMTP id d75a77b69052e-5608f45da5dmr277021261cf.24.1798498075904;
        Mon, 28 Dec 2026 14:47:55 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:55 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Martin Minkus <martin.minkus@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Martin Minkus <martin.minkus@sonic.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] drm/vmwgfx: Reset the device on probe if it is still configured
Date: Mon, 28 Dec 2026 17:47:45 -0500
Message-ID: <20261228224747.1196706-2-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224747.1196706-1-zack.rusin@broadcom.com>
References: <20261228224747.1196706-1-zack.rusin@broadcom.com>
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

kexec doesn't reset the SVGA device, so the next kernel's vmwgfx finds
it still using the previous kernel's object tables, in memory that the
new kernel now owns. Setting up new object tables can make the device
write cached resources back through the old ones, and unhiding the
display while the old screen target table is still defined makes it
reset that table, which overwrites a page of the new kernel's memory.

If the device is still configured at probe, write 0 to
SVGA_REG_CONFIG_DONE first, which makes it drop its object tables and
guest-backed objects.

Fixes: 3530bdc35e99 ("drm/vmwgfx: Add MOB management")
Reported-by: Martin Minkus <martin.minkus@sonic.com>
Closes: https://lore.kernel.org/r/20261222222511.3490860-1-martin.minkus@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
index 0f101aedb49a..78fa6a59a24d 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
@@ -995,6 +995,15 @@ static int vmw_driver_load(struct vmw_private *dev_priv, u32 pci_id)
 		goto out_err0;
 	}
 
+	/*
+	 * After a kexec the device can still use the previous kernel's object
+	 * tables, which are in memory that now belongs to this kernel. Clear
+	 * CONFIG_DONE before changing display visibility so the device drops
+	 * them.
+	 */
+	if (vmw_read(dev_priv, SVGA_REG_CONFIG_DONE))
+		vmw_write(dev_priv, SVGA_REG_CONFIG_DONE, 0);
+
 	dev_priv->tdev = ttm_object_device_init(&vmw_prime_dmabuf_ops);
 
 	if (unlikely(dev_priv->tdev == NULL)) {
-- 
2.53.0


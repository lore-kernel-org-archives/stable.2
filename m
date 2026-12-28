Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498083;
	b=fpshbynQqmfYpQUraVMA26VZVbPaO9UlCVZpI2EC5h9YsURR3h/Ewgpu3gMENamc9ws5
	 T1cvC7kiN+OBDuouDOlb/R9t7HhUs1f1xOE+CXPNvXEEMn7sJnoi2FWZlAqKdgGFREntC
	 EWE95b8/bIXHI61kZbSiYFjvFsATjmhdCYsEoNan1DKs+KDrWlq5LfOQNOzP2AzXrhULX
	 5KzjEYje8Pb09TsiAzITr0OhPhRF1XJL/0RzMw5HA4M/Hib3VVZC0ExRlpy6OtBeCr2J4
	 NPk36jiPlAWb9WKYcZ1wy50l0V6dxnDBHAMvgLkKOePyAMYpLXpERkyh7wA0/us+3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498083;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
	b=39Mf8E4ORL0LPOtCHvgMJXEWbU+53z2aq2mGWq8gNiu521qSRIUM5YEdWoVjx27OHCYb
	 OHVkxj+kKRaH1qGhF3PNvUkOyrbc8O5KHpArLNTx+nmhP6ulbAAdkFpa1RLiULTi0UJpi
	 voVqiYcCqv/nkI9dopoV4Knyf7fUNqIsw2XwKWl5vTUegBt760+0opno4Acttyfx+nKap
	 jcWjJwsrLkCwswWHQ4sXdE4qBEu2tYgCZewtyzUdBigu/TlKaQZ9/Hm1oFEr+9HTdhkpc
	 H5aaJUCOYbEQq0FxrMraueNAOkmSsrGFc0MSNVT9CKUCHvxxZgOeDBGGfVzST18LlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TUNCLQiy;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2D7606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2D7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TUNCLQiy
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so2757969b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:48:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498082; x=1799102882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
        b=zoGU98pkmAxqkv4dgA7gV1lnlcosQkHdg9hyaCV47LWpSaS2iz1JCQtVrc9GXpBbQn
         vqAK7ZSK2IRBPBIaMqMv0hxMnB/KS3ILsVS4FlY8t0UaAirPS7tUcD8Mtv8lN4BuVgGZ
         UKM+YpZGvg8aCEoVn38P4cV6bznf/rsiisB143squFIPxabjv9X8+XRRWNEH6E2Y0LOb
         pkPUi6wsM+OVAY+rWbqccx4SgQI2lp7TDs1aYnnc3uGMQq09HR2N8OfvQl2GQh1iBsZG
         kG95WgEqr4qS9HwUMN5xbEah9JTvvH1MQ3Vm5pLwSj5xde90xTYpdLGpFyC/juU9cSbo
         KXNw==
X-Forwarded-Encrypted: i=1; AL+hErGbRIEAjbRSnn1Sh3qf7bZ/UZG3i4qNYdR9yg840QvBiM4nfv8/ZADRHvokf+4RQZSaU/7tPG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7z/64SR5TzccKDO6LpiNCx8ovWK/bXCv/lVWJGmSOIEybYbgF
	vpq0lCc2s5yyjVtqkDBUh85E1NfmqF8OXxhz5rIrrba6fEpJk9zFykUSvFtjwY22uYbrzi19pHQ
	yTpdwyYBHmnayoCmcUote5uQ8xTIkC5vMS4M604/IIOdhJ5sLSlMElCZQj5j9vTgx/S51aKs5my
	RTLHpYdnp+waW9QpyCbl79govWPStTs6+jqFj1KDdIHxw8BiOGUhVHWzKGb+ohx3e9thCRdrXm1
	2EJIirE
X-Gm-Gg: AZFdTZdhB7uAUMPhT3ep/YcibI8mqwuIT83UWPmo4KIdmDA7FXc2OHCqqaQR9mdvcRU
	WKo9pUvk6VB9DNdK7Tmv4KRIh3YM+ujB3M2nJl7NvYUSWblCaykMZkhTDhM89l3wVS6r/mAAbrW
	DCarWSa/fTG59PiaD4/UuX5de0JdgWFgIW+ZVwVKlmVN53LH0z4fPCthtfZ4Lu7eSEDifTIzZo8
	VdkC80RyrNvBS4VIwIUbjILP6NLkosWAKO1cZTL/4tQDq5m+UKmFjtRjMGDs0hgHFPlK5rwFIe2
	dj0vEYH0p+vIAOa8L3ojgGOP8JA4lIV3naT2mU+bWt/dz8fkTOaaKQjJR5epnX87XWmqAcdYFkT
	7XutLSl+meicbv1b28BOR/yu3GlbGe2VnmFexZRhl/m4cmL/fSEATK81H7lSXi2OVB4ZKYyeKmW
	ACStVJsulQ07hQdoMdgzfR+xHieCqFRquW5s/9lVnd
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr15835880a91.47.1798498082465;
        Mon, 28 Dec 2026 14:48:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c7bc52b1sm20163766a91.4.2026.12.28.14.48.02
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5607df72d09so111451971cf.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498081; x=1799102881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBvxTzbguebNjnC02g2/kJ0zQysXWpDFkTL1fjYuxsY=;
        b=TUNCLQiyy13NaaOCcOojsfNDuxAv5zY9fjzi/V44zFgiJsMos7QpCluEaX+IE3vlq5
         KAze0N726hBX0UcBDHc815j/v6j0M1cNHBEOVX+Bm2jv65RIKSVj/Khg8InQMv/jXFme
         TMhSuNhRre/zx+7HFoDfek7rAEQVUIF5NsQwA=
X-Forwarded-Encrypted: i=1; AL+hErFCz2ptqMo0VtH5hpv0vzsCJbwa3itI1xWIPFHB1trIO4E3mpoOc6WqyvVRI722bykyiw5oTC8=@vger.kernel.org
X-Received: by 2002:a05:622a:ea0d:10b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-5608f42f28bmr272105811cf.3.1798498081132;
        Mon, 28 Dec 2026 14:48:01 -0800 (PST)
X-Received: by 2002:a05:622a:ea0d:10b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-5608f42f28bmr272105621cf.3.1798498080770;
        Mon, 28 Dec 2026 14:48:00 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5623f78a111sm23376981cf.14.2026.12.28.14.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:57 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Martin Minkus <martin.minkus@gmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] drm/vmwgfx: Fix the FIFO space check once the FIFO has wrapped
Date: Mon, 28 Dec 2026 17:47:46 -0500
Message-ID: <20261228224747.1196706-3-zack.rusin@broadcom.com>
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

Once NEXT_CMD has wrapped around and is behind STOP, the free space in
the FIFO is STOP - NEXT_CMD, but vmw_fifo_is_full() still counts
MAX - NEXT_CMD plus STOP - MIN. FIFO reservations then keep retrying
with fifo_mutex held instead of sleeping in vmw_fifo_wait(), forever if
the device stops processing commands.

Fixes: fb1d9738ca05 ("drm/vmwgfx: Add DRM driver for VMware Virtual GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c b/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
index d932e38d7942..209401678784 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_cmd.c
@@ -191,6 +191,10 @@ static bool vmw_fifo_is_full(struct vmw_private *dev_priv, uint32_t bytes)
 	uint32_t min = vmw_fifo_mem_read(dev_priv, SVGA_FIFO_MIN);
 	uint32_t stop = vmw_fifo_mem_read(dev_priv, SVGA_FIFO_STOP);
 
+	/* Once NEXT_CMD has wrapped, the free space ends at STOP. */
+	if (next_cmd < stop)
+		return stop - next_cmd <= bytes;
+
 	return ((max - next_cmd) + (stop - min) <= bytes);
 }
 
-- 
2.53.0


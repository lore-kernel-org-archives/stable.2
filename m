Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363202;
	b=ZKJDhldB0NFIgH3L2yYBnlzSq1RCv4P7UzkqFfDdib1jeLGt7efolcCt/UTcFNIahDsf
	 CzdXErBZ7ckQ3Wq2y1YUSG6NRUxdAadzzBmu7nTLUBWu4B3aM1vfvVV+vo7nP2u9t6CgC
	 +K9DvkTyi4VVopw0UA9mpcdQzVrMBQdXnCwPryVsXBZsImz8Bpgzl/O7Lvxdx6d6yuRh+
	 eTxsj2EDL1LgdputNc1WbITYPZ0oMY6nf08D1JjkqfnWFqXNeYBAIyj3a0E1nc+21pGhj
	 mkwtJwPfRo3DFSrLRq+SgTp8qyxYLdJ4QRmGeNMXFDqzqGVCJXAm1+yHWj1EKvBiTBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
	b=KIpVXj8eG7siNk3mrjdyWV8l/ApMcI09GuiQGwT5HwVZsHG1T/Zx4pChpACfVKP5CV3x
	 MHp3bLQ1bS1UYtx2T1S6Zv8Ef8BukBOHtOvY4SttftxQdDpiMysg7cBPKRUmcaA3EMCT+
	 H100VWDB+7VWgzm5xMRmGP62ojXYmiVOLV11VSw5pN4goV0GYihZRsq2cCr1a+gjrvqMf
	 TJpBXlA97E6MHCbS1oUlUE1X7YmlqKUDncgyjga9SXiYyIIwjRWUmVEXW77N8HxU460od
	 FXPllRQvEqSxmbeaVlvWwfYwMyia9QS1MxMuFWUFfTVNPA7St+qLzI1KHhqS5qXLUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8Z3we+E;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDCA606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8Z3we+E
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd81927addso10814185e9.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363200; x=1797968000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
        b=D8Z3we+Es1pKkOwS5IMc/+L5sBlQIlDEdWhEqbzxr7RSS1mtnggPaByJUKqGrL/m2l
         BiTuawgMDzIGWMoXYOgVv4NtK3pPrBQarRzmEcyOYpxUPtnOdRyDzgsN1ZzaA8pTAVAV
         QTQOTVMvDnxgvLUWt+ThjllowvAtE176YNbWYZtUKHA87QHl8YyNfCt289gPmEixNFnO
         lPQ12yxItxFl0C76uYtAj+w7ETZg/oe68BJhcYGVTYTAXnhtGWiKryXyDjm+QBhEM+b4
         yjEg432rfRle8ytsPnrHr6ZrYvN1Vsj8GNHjT8EZG0PQto2IF5VFKuwYE+7+Et+av5pc
         htiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363200; x=1797968000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7btF7Sf8tL104kRENo1QsupqMbXf2Cy6ofYU7AjBpmY=;
        b=pECR0HWx93nHVYHQkff299C+rajSnB/kwmVgPR1K5fOEC+lFF6FtnQ1ud6/gFzof6e
         u9hqcvzFOa2+m2td5yMjoVpyjd2vVQ7KFsqM133SreE6UOW5/pzfrn587oTJHAFNMro3
         dv56fF0R7mc63hIj0d+MFDdwmEBwDaoFLvTHYZljJx/r4ozM/coDqF97wh7Ioi8e7ffy
         NyCfEluTtzDIRmAadWSKN9+ZGBfjp56iWFltU1M8QotGaBMyV0aWGYKg8891rWTvqYG1
         4+gig6Wz/26cwd/vkLL7IJJfHykhs/UyuAu83iEQfiIMbNZG2jwmy1Pw4tQjWxFSl8YH
         pr7Q==
X-Forwarded-Encrypted: i=1; AL+hErEwr1PisS5OyaGn0tqfv7bplNyrVi4XoX3xZzY8YwYB2+3cIb/yrMknNRAvbuZDxYnmw5wRwas=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsNUpTIedTLsYZVm4xDticZJ8IT/NV2lPNI1/y78WdFHfkdzY7
	CvfUQXdAdFLXjuNxXFjxhIuSYWdcan+VgiqDReZF1AHfTQcB657GJbbe
X-Gm-Gg: AZFdTZc8ZFzPCqrIUpB9w5YVbnZyWwzrGCRb+6ibylpcBfZS5UwkM8iFCp5TorsyyyM
	0iUo859n+jcffYDr/za7LIP1pITEl9Ps1vZbSna+FLJGUEN1vJx5pZT+pcZRBlmBtiBMPnl3T6s
	cNH1CpwlobbQ0gAQztON8a8wcViJ+61KXGw+/xkZiH8KiMDtduSZ+ZFuxMOdOPntFriIwaK6a3o
	FS+rZQ9R8YNXNx9b7YcLdcoESB1SHhHkdQKx8CXJLMlU3x3wpV6G7DVsVocoUj+hRJXfKXIFYCh
	ZkD39jdCJ1U7iRTB4cgkgsiR4gRcniXn3VJ8vGGX0IbbSAWxE1XFtL+nBAjVVzi8+ngbdhg+AM/
	uMRcXuJjoJHxCYWWtdK5yMF94ehyo20giJZ4hCuAEoB8u3JOYfu5oM4OmvjYeFEXJMs6wmdrCM5
	xodf61Z0o5vspLWEYbaU6S4KYJQ9GopQXk8Oev+kYeSEx374eJkjkbqJ8wQHwTxyEdh2TH83ptP
	qmspUMgeWagBJK/hW73EsMLFoapxed8zUbR27BkxacCoF5VlIi4TLIm+B3Jobh/Y86mkSORCibl
	cd8FuxP7MHlHqjMeV3RKClLTo93kMO3IZFZ9FsVjfmogYABYzF+S3HZuSzYtqoTGvQ==
X-Received: by 2002:a05:600c:4f0b:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bd92cb3458mr5934465e9.1.1797363200186;
        Tue, 15 Dec 2026 11:33:20 -0800 (PST)
Received: from alienfox ([87.201.31.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:33:20 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
Date: Tue, 15 Dec 2026 23:32:27 +0400
Message-ID: <20261215193227.60877-4-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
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

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 4aa347da9b88..a2ade31f055d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -44,6 +44,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 
-- 
2.56.1


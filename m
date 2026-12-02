Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220097;
	b=0hufRJpi/CZSWopapNecx0yBmwi1HKTB8L8Xn4AN1CpyVuiONuPXiV84I/7PlRJ6pYzF
	 gbjd7A/ApKJcA67P3bHM8rk1JSBBXYUU/xS4hzJGUmUPKQ8fHfi4uPDPYXLBauDNqMi31
	 dDHPpiqiL2iBgQotFo9swM8oVhJYKNwT9MIr7fFRTjoinw8NxZA0/diMKtr93Kuk1/zeS
	 oxlgd6Njmmucwv+5JaLqH5984TTYPnbVWqgRYLetkq0j4S8Ysd/J+xYB1hmWThU+kskpi
	 d3apbZaDMIYkeX6PG9+MBfTXXRSbODJ47AKb7lc5UJavjROHv01msG7BriQNbVTq7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
	b=Qs5ZGE0bUYrEVR4jYiF81lKGwqbwWAFYscMJFahX0PhhfA5DWorEufsVUasOFYa0lajO
	 Q0LOkRsIscXgQPiyLHzhShxNJ6DC07HnHKvPEJqzmKxTnKnJkgFb6tPNBWRw1J1yH54oZ
	 U0/ZTmaV083GQUObyoyW5JHwrxe+0vZ67v3tmZSRBcVSyngYAXEC1h07v4rMPK6VRTUFY
	 i6nAmTsKbTu8QaBzTbBoTVS11opayLR9BErfN5wPj6+EkS16EPKUAafQRWpJCkW0rbZZY
	 dSzXts8q/ZbCoBCOV7F9t+KAgePWNf4VXSWxudhMEzie3PqyFFwMWqhu9iuJICgrqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WO/K9i99";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C15606A331
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C15606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO/K9i99
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so101823835e9.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220095; x=1796824895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
        b=WO/K9i99EQjsSd9ybeqtAcERh53K5+ni1ILz+X6RzrsZJTqB9sGC2Ulw6oPhD1FMj8
         AToN8/iFiFSyAf/XVazr4MFy/I0wbetNT4e9tUJoY15arMW2g2Z1Wxw/I/RWGC3O6uDX
         SalBDmP4i7rUPEziokU6ixqNRE4OTwVzsbUGJJVLBdqxEsUCJVlkmVqwwRP1Ew9ZEgDg
         Z60Q4r3D6cpY3UdDilqMRMEsTKO72MncKT50AWM4oglYmiwyHfJQ0yS+/g92qoCjrX70
         NQmsSGn4fNYRxKmDrxBVtKPHXjuClMBxTN4SLrWvsnosCWsoYx2lwICWrH0Nav1PVSBo
         rQlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220095; x=1796824895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGjiPae/ZwjFQx7AqbHfI7gFxT022uLECyAuvFF/5zs=;
        b=AZ2A2IM8UbiMmkGCr+/zBcLSpODsmYNc+z+IF6+HaPpGH8PugdUCUK8IEkxREIzxSj
         J0ItWLxXaObV4V8HiKJbpNC1bLFF3xulu0pPv14NFaVDzd3nf2o7W384zr0wnjKfWnpB
         Dfgirp1bVLOAFuYdjmjLXnL+VKimT+rDOsydRWF4bNDsV3jAgEhuB7tc+XsiO8MliP/I
         v2EAbm5psHtxokY0OoMM0l4B4qSX2T4yTgHZKWEYX7xVJpqc8ey5tGaDnf5kIEimiNO8
         8j0nwdfFQS4HH630eaxihTLZLZqaBBnx1oV1vseHDwDD/J6E3uOWjA+/dMzl5rLRxGBj
         e2hQ==
X-Forwarded-Encrypted: i=1; AL+hErEfPIZ3Gzu6PXfnkgi5Y5Quhg69Tcq7qm+Megtuv5V/hQoLszKjDdqGKluFFajv6VxYrmp52zI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wVwbvshwhrG2Fyj08/bHm2rRrRE3kK8hUqCxidi08wmEyxAA5
	Fw0f7OeHlRldD0zEbuhy79mjVYVhe4eJM5A/KjOyXzJ4lMRtnEP4N1MT
X-Gm-Gg: AZFdTZegk9EQOLSKoZPyJ6HW8kK1S4s3Oh/SrPuyWkf7hHTmSgCvupSubpikRwzFUfK
	aVMEUpWtSCPpYl9N2ZQ0LR85IpBan34x+x9K+CjClUehcU4YxRYP62CHdmNhMRZ0fvMi4wtfTz3
	Nsj4P9ONGzYKWvFC6nFu0yW016ytIwE3da9zHZkvRJ8ICxPBRuB2aO+T4p9yADkyJtxG34mSMp5
	RdO9hM49XXZ6WRGB+ogWtFSUQ48ZNNg50RlOe5VmXg2ID5++mjup+/2nWJ0YUI5LIOytFOuIvK5
	6HvoIcYtWSj1eA1b/eDiWFF6FiKTLyswBpE4uuOjYWhsgxJ4dkAEBMdNImqBa9UDpnmcTxIxcRP
	1TKDORwYm32Kw4w6s/X72Sd5Yd0FrKvWP78f8anMCMTWnXSOgRDDwKaOALi/9HLO0vf2BFlajnn
	4ax0yT0E61p/DZq57BHkFlEB2TEMhIESSFxujCCYbSrcXCHGOxHUjPpgOqyD4KhOz7U65n4SG2T
	G4z/vv3dwrQPFzxgIvyifNMdA0JF0n4yHdUbGwdoznMOMBIeBtv6kEXIanaPkTHRZYVTrV+F9bn
	0AzMgZ5yCkmQkTlylF3X/L5A8DwCiW1gRwny04SgaEyHIguOu8nQfDwtebB6I2NX
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr830360875e9.13.1796220094547;
        Wed, 02 Dec 2026 06:01:34 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:34 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ALSA: pcm: Clear mmap tail padding to avoid info leak
Date: Wed,  2 Dec 2026 14:01:17 +0000
Message-ID: <20261202140117.1164633-4-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

snd_pcm_mmap_data() validates the request against
PAGE_ALIGN(runtime->dma_bytes), so when the logical buffer is smaller
than a page (e.g. 512 bytes via OSS SETFRAGMENT) userspace may map the
whole page. The tail padding is backed by the same page and may hold
data from prior use of the buffer. hw_params zeroes
PAGE_ALIGN(dma_bytes) for MMAP-capable streams, but a stream mapped
through the OSS path can be exposed without that memset having run.

Zero the padding in the mmap path, immediately before the mapping is
established, so bytes beyond the logical buffer are always zero.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index f8d9d145b..605e596db 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -4136,6 +4136,12 @@ int snd_pcm_mmap_data(struct snd_pcm_substream *substream, struct file *file,
 		return -EINVAL;
 	if (offset > dma_bytes - size)
 		return -EINVAL;
+	/* Zero the page tail beyond the logical buffer so the mapping
+	 * cannot expose stale contents (DMA buffers are page-granular).
+	 */
+	if (runtime->dma_area && runtime->dma_bytes < dma_bytes)
+		memset(runtime->dma_area + runtime->dma_bytes, 0,
+		       dma_bytes - runtime->dma_bytes);
 
 	area->vm_ops = &snd_pcm_vm_ops_data;
 	area->vm_private_data = substream;
-- 
2.43.0


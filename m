Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254992;
	b=5sYYfPIFlo/crN7Cpi6sHruWv85LGNiy35ZTy7dqhhx02dFDeueXFjaWdGIV2i23BMYS
	 tZpg+DjwRrQoUe0rdvI5tb7vrgHhEOBgvu75Ml6jr+57yHTPW2DOaFcu/rOhtGkclJxN3
	 ekTuEzy691hsfxLvrrybbiNx2mHOFwPE8XHDO5TeYut2tKmeIr3ZrcwsoczywmeCt1pmu
	 VOIK8eoc7lg66HeO2XBxo6KHZuxWmmf415SX7A0f5c4O7/WxCTg83X6YZESuBiiEdGQxU
	 1T469zQeOdk7Fmdy6sMV14A/UdStn5zoPxGm4hHkvh4bcPNBjoL5xQcHy+dg5Vt9s+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3n+K7XPHvw/FzL84K64uvuGK72l6IcdvQYDn4FDL9Ak=;
	b=dLr7Pm02u9ca8OWBOq+eHcsUUdyu1SRDJpK6DaOt5SPWsvPCTeFX+xwkk/7YnOwmK66X
	 F5D6sGAdYE5kR8HZ4xZIsXZm5AIxVVOM7A/UcFc9RUcwOamrswjagXFruEuVdyNa98bEX
	 SxEKBzlDZOwFmGZ8D+c1RhLTFuomjRZpXXFtSDfnlyzh5wFdoVkv/ls1qjRhwux3M0Kfb
	 XBLAciH/LNGUTK4shBg31mYoA6MxG6ykN2RIGpw9/2CIRTSjqYxXFxflbwhNBhcvI3MHm
	 7Ltriq+/7NeyD6pLHcugAvaW5AuQdiBCXjFAVY7cAaHVUBE6zM19OhbO4pfAIMu5Big==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sD0PM38E;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0514B606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0514B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sD0PM38E
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-864d8135184so2275186a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254991; x=1798859791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n+K7XPHvw/FzL84K64uvuGK72l6IcdvQYDn4FDL9Ak=;
        b=sD0PM38E2MA4ZsLaqgXe20JtOEKmSEDbLmIAq14uSUAkfvKHDb5d86prNwHGG5Vz19
         ig3eCKfXYhjkhXXQ+I3wEcPstQqoGAV44SiYks5UVAi0VkGUoFP1bSMHjKtMn52CdiIe
         b5HzvJbs9jxw1kh8SGB0O9Ze5u9L9bkX4r3p+FCLbqOaC9nF1W0cefWEsVRlf0FnLpjf
         tKYFFwR92IKQn8eQADIhIU1kbtbLQY9VNutcbs+wRSMVTiJAQ0yf3SigLqtuoo1LwnEy
         fENF5gA8odCpnd2d1camwJt2pAECd1pKKPe/ggfQUHU2UdzWY5+YQB/O8V3pWamm9kkB
         hlkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254991; x=1798859791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3n+K7XPHvw/FzL84K64uvuGK72l6IcdvQYDn4FDL9Ak=;
        b=XrNKaqF/wbSuFiBJgZ/VqoCwoDfUdxXEKuWoLiRCOCoKI2qnnDmxI/u9WHcpHflEfC
         EJvPGvZhDarh52O9ItJNXGXaHq+AsnTR1Nuu9nsBlfL22Qn2RZdwMNIPOdrOImk5yKk7
         aaP4cs9hN5YBL9enp48gr09LDm58NCoxmWNxGBBi9cGSukv8Oxyl94d1CfoBJehlkUu5
         6yQOOexhF8oLIwlQZ4B4yOaKbZWn6/Ry/Y073ClHbyPxQk9ldfMAFncRZuV/rKekv7gm
         e9IMgkNyNHRgkomFnKBck6GKPI4+mqmb/Cikbgi1i+Gw2UVnyGxK2JeKGrdRYcMSXdQS
         8ToQ==
X-Gm-Message-State: AB4q+uFCHk0Dyp9VzotsnD6nwugfniVPSWEHInthwwEgsKZVYcCkLNQH
	mXotUo6hLbqGWSSz5EoamFD76y3SAC/Z0YLLqFSTFhq1GMM6MrwtWQHIEeD/dbNEVoU4voVNttx
	eNuldBC8=
X-Gm-Gg: AZFdTZcuMHtQ5pqoAsHceHCWtz7lzW4UIDOy6Y4izGA3y9FqkYNC/gVDdCYzye/ss9L
	z0t+4UY5VCvkwKK+14R7iwkJ6da25JGm2wWBZSdkefR9tJWGOZrWUbqBAoA0kVKjCEv8AKSfMEy
	4jKKGSEAeaQ2Bpy+fnvJTdgSQF18NLfVx/0xTaknubF6goYo0NYkTwPkMwJakhbERQ7s/T9f4fO
	Sr2LiaqCDENjHWSNaCSKUcSavQX07Q1msXK0cWMfYG8DVj/ltzElNDTZ0HtgLu0NnnynHYTapHi
	NxBZYvWQSz2GwOJNdwPgLg2nVOia94CojzDfr7b2Gkg5SOCIU/n99iaoGpJ/XvBF1o3IHh3pL56
	7vb6waZQOOZj6v92zgGemgPLsd1IVq5qJTM/rY4vut0ILGSXq/4YhsxQxHwVnetdeTPkVHw724d
	/dztj6nHC9ViExdWtcuAzKYsDxwmtPO2Ltq7viT3BHy4knaIbuN9F1kYq4CD+EwtVTdDhFTm4ZO
	/EGuaXVpsUROkmp5xGvKYllAL+fS/Li/wFJlEI2ABCwJ6Hd77uO+1lZ++AX9mUkvsoTxw3FTUcD
	RvDL4hxohEY5S2yVkHSyc7e6Fq1iErKcFvQuD26TQRwUZTWBZ/nZSQF4JoNganGxvdxobTzZoAC
	uLW1tFftIipUapkVaL3ahk/i15nHRZUu9RswYD3yXS+0PFYbmNG2M+ThkIg==
X-Received: by 2002:a05:6830:440a:b0:866:9034:3ac1 with SMTP id 46e09a7af769-86690343c41mr10127898a34.24.1798254991118;
        Fri, 25 Dec 2026 19:16:31 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 11/13] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:16:07 +0000
Message-ID: <20261226031609.3146085-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Colton Pawielski <colton.pawielski@gmail.com>

Commit cf36347b28964970ab03c4441678da55af26ef65 upstream.

io_uring_get_unmapped_area() gives the architecture a NULL file and
MAP_SHARED so that, on CPUs with aliasing data caches, the user
mapping of the rings gets the same cache colour as the kernel's
mapping of the same pages. The colour comes from pgoff, but pgoff is
only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
it is 0, so architectures that colour shared mappings by pgoff (sh,
mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
mapping at colour 0, whatever the colour of the kernel address. This
affects every region mapped through this path: the SQ/CQ rings, the
SQ entries, provided buffer rings and zcrx regions.

On an SH7751R (32 KiB 2-way D-cache, 16 KiB per way, 4 KiB pages),
whenever the colours differ, the kernel and the application use
different cache lines for the same memory: io_uring_enter() does not
see the SQ tail the application wrote and submits nothing, and the
application does not see the CQEs.

Pass the kernel address as pgoff on every architecture, as the comment
above it already describes. Nothing changes on parisc, which already
got this pgoff. Architectures that do not colour shared anonymous
mappings ignore pgoff when there is no file.

Tested on an SH7751R (I-O DATA LANDISK). Before, NOPs on rings of 4
and 64 entries did not complete in most runs, while rings of 256
entries and more happened to work, presumably because their memory
comes from higher-order allocations, which are 16 KiB aligned and so
have colour 0. With this patch, rings of 4 to 4096 entries complete
batches of NOPs and an IORING_OP_READ with the expected user_data and
results.

Fixes: 32832a407a71 ("io_uring: Fix io_uring mmap() by using architecture-provided get_unmapped_area()")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
Link: https://patch.msgid.link/20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/memmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 6d151e46f3d6..ecbc2d66cc9a 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -306,10 +306,9 @@ unsigned long io_uring_get_unmapped_area(struct file *filp, unsigned long addr,
 	 */
 	filp = NULL;
 	flags |= MAP_SHARED;
-	pgoff = 0;	/* has been translated to ptr above */
+	pgoff = (uintptr_t)ptr >> PAGE_SHIFT;
 #ifdef SHM_COLOUR
 	addr = (uintptr_t) ptr;
-	pgoff = addr >> PAGE_SHIFT;
 #else
 	addr = 0UL;
 #endif
-- 
2.55.0


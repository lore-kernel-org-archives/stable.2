Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254900;
	b=iYq2NpeJ7+Pie2JTpPdwlv9t5E7jdfcqsTjk4P1bCgrTAn95lpWE0oZlfbyM1Bw7xkHg
	 LP4lGa61DOc1eb/Aol7dMAzTlkg3mP/IH/uhQnOV7qN6egCCfcZlD/hNWFul4YB1ER9dY
	 KokdZG56t5ziQgoewB7eHxre+O/PHfI9QNWFPDxsDSb7SeBL6K9XFIsOPRKQ8J5uROpjq
	 m18e8+ZTFK+qAcwh284T671GVXMICfO9noyyPFNUsgTsmD/A4Hgyz2DKV46mlUt5LjLpC
	 XZm5q7RdprG206GJmYKsOVYIR/cPYi92qzP1A+2PFdzV5he0Id31WZmi9QtSVRpFWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
	b=DJgCUiu2QfrWIFe1G0HmOPLxhj+HWwazjRdHdhggS7oicl2hOQ7iZckUl6lskmvcGGgE
	 Kl+DHqPO2Wx0e18dtx85UatZy1jpdrAQVk03nigYD4YknOqrkXgg+r46VhMyfRm7xu2qQ
	 P5hhTnu00f/oFhD7ABDacZ4vdJYku7zuobyl44jSr60QxbM4Qz5eHCSz68TbsOka+dYrB
	 6F6mwXILm8ZhcFFx0JWpugewzT3VetaDL0eWSO+ODj18jlAjy6J0gHfLOEZLWX44bIKnZ
	 pZZA5MuLF0akZInAShlGnCurVygcFO7zXbFIL9rq9Z2dSQ0PSbIZHA1rInqorB+QryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OyiGpdGm;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B12606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OyiGpdGm
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-721abbc688fso1194756eaf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254899; x=1798859699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=OyiGpdGm3gsV+0cfV6RRiYG3Yspg2pHoEIWJ3Kiqk0E/W8yUaW3Qel4TnLhmh23OZn
         DEX8xml3P57A3hyTfeS3OzamverWxRBpTpbXyJokU5LMhykVorVxn/IqAlt4MYxOStoL
         bxoh2ATGDOA7/DuRs8MMFX6w3vfAITVMCaUCYeDbSMrjym+MBBzBcfnVVydzpCDXHXOW
         ziaW0rIvWDIcg1LU8X5lrPC9l5RapEcPp8nUZjfi6Gb2w154qPuXqukfqVLc/wy5yxFa
         PAMNOZE9JEa3y/fs0QWBJ/XZVlt1fh6xKpCSLM4efcX2SHveSdN1WifbKO945Tb+ZxSj
         MAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254899; x=1798859699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=Vk5yHcbY+wy7BSw0RVWDa0574zKxJFfTrFlJUQSvQzFwHnivNMADMw80azGelv3WAz
         RfomPQAG5jYRtzrLKXcx2MrzaKMBvlB+jb6CLRRrSKnaeUOh2fo2Mi8ydDn44+lPJv5G
         hkRgQgcUdEXZgmhE5tR3ty7G7AiDW6R3KyD7xzi/edUUdHGg716ZxA9XhqMdF1FA5AKg
         WkILy2HHrupgD0YzHW+x8K8gAFEk2S2kSWPalSPOlA5EQWoh1+lzjq7TSjKGapEuIQLm
         DnhEtKgLII1UVBBq6gmmSkAf4RpeoCdI3BLFMpqojBGINjd/i3vaEjubLwpWN8VhoJi0
         ONuQ==
X-Gm-Message-State: AB4q+uHnwTWblOJRTNQ5nehuywtS9G2dwVbyXoYYS2+eEOt5WVs9kIX8
	Us2Ys0+QpDVkh8u6SSqkfEvr4QJoPVMbSoxEWAsEZoOvtXcmkiipPE8GaOEZRm4qcuX6cUYl66C
	E34DCQCQ=
X-Gm-Gg: AZFdTZf5XBbybjJceQjey9VTxqAxNfqOb+9JN6rQbN6JvtHqz9ffei9sKOeCsisVOYe
	KbDo0s4pb/QpMLB/TlsGj7pqxI7NfX8YrlCT4S+YtcmBSOfnVac/+Sn0T9Wy2P6vb1+pNhrKyAK
	eyCS8YIS0IbuXMXTEzIwOhnzFs0merUkf9CruEELSkB9rGk8GdQAxudvDm6sX31/TOzLEtdutl9
	cb//bf/R5GCqqiCTiOitjs6K6SijcdsNN/8wWX1LaARYBPzM5K+e4sEDnCGJ14TdGwNlEhItvOE
	hsp4iWzH0xBWntgXNA+NRBoDsBzvtzzdEmcjOpNCZvm/k1uxmmZdMpO96eXRF/DBH8wn546qAT9
	0lhUKOkdaNIFe9F3qS33HygIpyIxI7+mfC8BaZ4D5eF0jfUhymVwHh2/YcH600RdLgQ0SNq3AVM
	/LgTh3It5KoSaOGnVoCBUsHVvuAE8Ah4dVJVwlc/8VNiYI14KiU6e+GdNF+a8VBNlz++31fRv/v
	9JRR0+y0BlfoCMwDu4oHpgsrdoI3fjA/Ezmfj5q0bk7IfJZnQq4vlvum/aL3zyWdNj3HcA1NwQs
	FRB4dwGzvaooFn00q0lIeSvPlC12qZq32F1bCcjAQlzZKoLo+A7RTkVxM5R56yYdnC0h1nwyth2
	qlF8sbdp5XPHaMy432OkQCcvzhASLqNWgHo9HLp2sNv8uyKaiOnFfUpRrQJ0=
X-Received: by 2002:a05:6820:1a05:b0:71a:de33:922c with SMTP id 006d021491bc7-73ac61a937fmr9508816eaf.45.1798254899514;
        Fri, 25 Dec 2026 19:14:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 12/21] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:14:24 +0000
Message-ID: <20261226031434.3144574-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
index 8d88fc7221af..630eb60acf1f 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -385,10 +385,9 @@ unsigned long io_uring_get_unmapped_area(struct file *filp, unsigned long addr,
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


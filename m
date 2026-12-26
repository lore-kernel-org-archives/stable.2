Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256581;
	b=HOMjITNV3U2xZHJVbAxB5wfpOvkl6J6uQz16lgeb1HSHvaACW74nMkOtFwni6zzWp6vp
	 w9kJio8OBy4qdtb0uCMw/D1plpK9pt8IXrS1+mkly2XG/b6BHlzx5wzqmN36Zm87suHqe
	 oYqQMHF4gkHYL8nPiVfgR6llFfXLFa0mXZktI0t6Cod9Aarijouv2kQxKwwtaQus1BxsS
	 u4hRQ3vavBa3lm5epgRVbDc78TB5wtUdSwVCEs2U6krRPw6HL2Kva7OId+ABo8PC+w8KK
	 JVZeTCMOebw/mB3p/gI/R+Q54LbUCKisnuiCp75XRaoE3k9SpsiqKbOQQQ/1+wLwKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
	b=Js01leIXjjbAurrxNmagdfJJ1NyWzwAJYbAXyPG+bHYBqiPfa0sahk4ms5PEIIF38S8B
	 r+DnydMzu1baA6GqvsBmvwTGr8F40zgWJh0WqxKwYfHE3tNbxcSRlDAm9lIVWa74NDDxN
	 VfVW8j5mrA1CeoxD+AMCZWfu6iyFtUB8v8elJB9XNkEN2ZpAPTmmQE+6nspZZjc2fzPSf
	 bBlDrKif91A5Serghwb4KUDFZnvKoO7TSv1Vo34rjOJESArGIAiht1VfUA/CS99yPdAmf
	 vY8jsC3tDsfiXc8xHKmnZ+EZoy73he6vxDawHLyO+d7PMzc8bMjsNXYnLdGA5+ukKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yVIN+uT7;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A69606A326
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A69606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yVIN+uT7
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866af72be6cso566968a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256580; x=1798861380; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=yVIN+uT768RKgiSTfuJ8Ye+pSBplNJfr1tWp+17WodMyZag4k9bPj/Pd0zoz9tQXMH
         /i/UP/PZLGnYNydj5x/bViGIuKh4FReFI2AnocISb+BDXzKHw7gBTQZOTni8h1uv5Ek5
         rcFiVQtAd+gq1sp0wRhzA8VzjDTKTLhDF03Enr0Sjh5vEdtdmC4V5eZPZfV3262DX6Gv
         +6rjwvwCFr/2szxBVWDdObFQ4/gENO3eTzbs5DZK4O/fYVB7HcIir/9c1debzeDWNgdn
         rJdXYTrE8zETa2yUJrTgxuynY0+szlfeK2kdkRUZqefZ4/4pTabZdxY8oaYEr7BUzNq0
         vTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256580; x=1798861380;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8rVzG3IjcAy6hsnDfEi4505DqBJ5gm9F/JKS5NyGFQ=;
        b=u8YzhEqqDjSchT1pSQbMQtCd/BsANqtUUf5d2xFQR3+k4dy1mbT0jRp70TbUOIddl6
         xd8Ye4ov9rdVWMUzCXi7I5UZC8Po65kiRXqXKllU/UcTkcVOY+KiV3hZKlGLCXTWhJ3F
         2ewwiPoec2iNsyMcC0sd1PhOJyDI5Kgw6/Yzzpl1qCk93sRvYDRAq3x8BCKL26E2ar8e
         t/QKbIKbiYcIi3M/s1Q8PXSUnAjJXa0srxkmV/aQ+IFbXUptQXdVeo02j1hlHehDoYCK
         CIXHLFOlP2hkHENLb5sTifF2yXd1XuYgSAPUeEA/wtCIGOcNZDQqVmRXDYsGq9HIGucM
         cvwA==
X-Gm-Message-State: AB4q+uFEyGOm4t0NrHbl/CzLFDSdbJ4i53M3LXIqJ4hCOBfJ3KaGaPS1
	VsFdVCmkC8su4AOH+It3lqX9J7WDcHnvTEP2WsCOIAqrrP1lvhCdKgWb7Yh7Up6NczbsUDKWV7/
	duW4n7O0=
X-Gm-Gg: AZFdTZcYFWdA8WuR0KsX7RVaXOtMioOj8R6XkWIS2p/FhyaCshWM+XolRDExLHV5ysV
	3bbAX+qizJIe0EWen9TE1P2wPYj2dSK0Igv+Sb6XnQrtsEYX3KlmAFdr+OU9KF/DVWrrnk3mlTG
	EMTYFrVIvfq68UPNF9A+OJ4Oke9ZzchPhmL6LTdeakCUMa9VH9KEp/kivuo1+HH5jrbrBZ8D/Rs
	bVu1gFUvhstI8+tAq34peVsvnIpdnwlqCNyN+tOVaJpQAS6cE9bSG/BeGFVe3oAiiRcVad/NJI1
	yidVoFZxw7UKp8M1PK/DiZr65yYbgZv8CQklF5MJFRs00Wj/HcxasVigXPDSBRn0ivj1RGX3uQT
	GfYclemmKy8MHrL3c8WOfflzF8K4FT0ByLwwVDVa+SyST0ufqjMmjPQBS8V38jNHzPWSMKEd+ew
	gFnD10iQQR5FcOOdDaQDA9+ZqXg0Yid+MQDyLtYK5oT6VHV3A3GIqjiKd2FLMMZj+MBcubKoxbY
	Znro+uZNcM4YK2dsr/KQ+Q1h6ij/jDXUMSdsBHTeQQvn37Wiri8wqLMQgbtNyLxjolzEz8fAW4N
	QvsiBP1MzsPK9J/muES2RelOTlaM6vXFaYc0HkV2Wj4FURvm0mPgnmmH5ZgNhIQaBzgQewA3mCY
	LgtOOCJtSm7z2XJGM57AeidFXAV09KR+I+HAW7kqMSl6fMDhVsX0/efNuPQ==
X-Received: by 2002:a05:6830:448e:b0:866:6f13:a5b9 with SMTP id 46e09a7af769-86684040329mr10379584a34.19.1798256579885;
        Fri, 25 Dec 2026 19:42:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 13/24] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:42:20 +0000
Message-ID: <20261226034232.3326424-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255023;
	b=hapyD65m+DEfMR4Ew8uWZhzVAYt1sbgRyFlvfCfZvwFH1bAJuE+BYr8GBVuWyLwBIMPU
	 qgXjGUKx91JG3Zy8alwvMN/hxEOOnd7A+JfxouguvKxloft99G5FKtLm+tr1v0sUdVLni
	 o2heMqOSdEK6HO+OjodkLUH09iDeRMoWcJz6A723xUl9TLMR1sFJuUsJ3wZ5OVSnz+/yx
	 ttKhtLQ6gsUnziDISCcD6idtLiL27YcB9+nIz8QSsCrI3qT08RGQSOeOJGhTIrIXIfzV9
	 ftLGyb8CrTmhxIfbG4OtDOCyM0rNo0hKjCzQ6VXBk4UV09amdoXqgZ1Hnp2T3QvREUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IYZR/L6FHXfgiRSvbjcpXluvaQCiQ8DrsCNUlwNvfMQ=;
	b=G9BsAw8KVPw1USLR6xASWE5Vi678MzXLD8PaWeeOG1mAQLaPGyFe0W62qCn9sYVT41ao
	 yA0wQc70cy9R5KxrQJ6+MrN608aKTtbf3/KEV2oP7fJDd7JQlNlmcMl/2wiLI8diel6Uf
	 cCSMPP+uZ+ixflsLskZJscviBc0wu747SIkkJQtK/XfXnRVJXTpmpOGAcRqQbUgB4EWeD
	 p8JUsEGfuVN1c8qGTOj0oAXh7rCOVDVjX8Nwj9fGQviKcExfLIo2EzOIwI+2QVu2LsU9t
	 I+yHlVB2F0dfLyIrx+edmxYF1Fu63ZnAf0A4Bekfwl77pMqRlbzuxZ79vsviJEWz6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kXdqkC0Q;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C767606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C767606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kXdqkC0Q
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4ed6d69bdfaso2358143b6e.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255021; x=1798859821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYZR/L6FHXfgiRSvbjcpXluvaQCiQ8DrsCNUlwNvfMQ=;
        b=kXdqkC0QzwCoHZKJBQx0GFFcdpD8/tXC8bKVhatoriMH8c/tk3w5SZiPhyu4eXOZWH
         uvVDYl1jdQHxJoO3axkaZzbraM0k7JbCT0UP3GRKU53AkCZSp14iwSRc+Tac5v3vJPMW
         BlvYz2opfUbL9K8lOCxURycuRlyOLMlGZTHOmpVCay2CL3jr0XAZuekSShitn5360xcX
         kA6PdCU4fQ/91F7ZU7hAuqrnwJBNY4XrBRa/T+HTrtsGMAUG4XLQtxB3qQ5yD0i/Iegh
         vAhWVrfQaSZuL11Y1OIV6FXHdMdIA1JxI8I4Y+KqV+PAeKwhejUIsU+0PmiLkf9UdhLn
         YBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255021; x=1798859821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYZR/L6FHXfgiRSvbjcpXluvaQCiQ8DrsCNUlwNvfMQ=;
        b=AEZfIOJTECdDr39XDPjKSkl/8/PDTAYYV6MnArWC69MdO9kFIbf0ddDqxGIUb/cxbF
         ZF+syxWKzbWPPNNq9OXN2gEgLNMaES0Fh6Fm7zrxuAFblr7C0EXTCGMqtjVJBYS3OPHO
         8NjNOeN+jXYVkhH5z3BhO5HFegU8vz5i6QnIAZfmQUPrueeSUNC3+9C1+RlkjIYFpDiw
         akelhpu4MgxLsDQfkKguqe4JC9qDcEJ4T330qvoZdD9HrxyzoVEP7j8NWeTTU/5fBsPX
         qhz3jkYNnU5IKAAZizKrVi2xM+Ae/2KOtTOhELSh9H8z/6GHbYGszfvoA+/4PPbizX9v
         ZCpw==
X-Gm-Message-State: AB4q+uHTuKKbapKvx2Uu6qX+qfUY4c5W6xFuy8oZ8gO2sfZl46k4ZLVw
	/wyv541XZHKv9dX3uPjTRfBZKAteVcMLm1Ng6ENHTmuapvhgbfNGD0/i4YT8hke2bufhfrnsTJx
	BMfm6t3o=
X-Gm-Gg: AZFdTZefujolrTRoSTAI2DO762lIwqLQEPixnPl2wz4pzyHzi9T91Pvc/tscvkKDjXO
	0QfRDTX03gH95aOzqU2Vb/3k9WW1FED+2ULu/9WkpQ0uO1iTW/D0ONuyXx8W9pD11oB+6mhX2Xs
	q2h22Y0Oh13QhJickrARw3IUAV7nbIKjBlfNRzPtUGeGNne86U09d9wnj2NF0wqLMzMCkQYwj+c
	wO60DYhub/p3JV7MS8BOp5a8hU3OJ9L1PR1K0hcx7Q7bnT3Wo2lcuzf8wRdIuquZiCjkqqmJ5T8
	EycFpHYWE4SaQuABIJipViQwYD7r8pa7jYyUg8H2T/pnVF7W3DjwLhFfK11ZCyGfz4D0qMRqAyT
	E3hTaus1/mS+JZZLChSijU1FQ5VWPAy7+uocYw7tqB2oeTEZX9dBI4l7mkSV0oUsfZ9mI7W2dw1
	ndEtYyFYkooIkuS7J6ITNCQeb1XlWUdigB/wCDklvKUnkTcV/V32KFA1h5PKcimmb+RYvPlvFba
	SSbINfGU5EIWOOTyTkqjqpFHQ8aYjlwjWV+d4AjeNQ70+GpNFuQ7wV9k7nPrvvr5qKCzIkUtKIV
	nvDwsD4rye1JQrgS8M3OIM+LZ8B0n5axwPZZR6Rp2ehpmfCtAElTEwXCp0ePkuDK5zcDbhv5V4A
	U0DG99E0JpORxv6aD5xtYcZM2W9UwiRUCxiYXoEk9AvKvGlk8+CYq1BNjtw==
X-Received: by 2002:a05:6808:6616:b0:4b3:8d45:aa2b with SMTP id 5614622812f47-589a2728f73mr12472482b6e.16.1798255021643;
        Fri, 25 Dec 2026 19:17:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:17:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 2/3] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:16:49 +0000
Message-ID: <20261226031650.3147419-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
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
[axboe: 6.1 has no io_uring/memmap.c, the code is in
io_uring_mmu_get_unmapped_area() in io_uring.c]
---
 io_uring/io_uring.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3464997b90a8..dd701b3ba6a8 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3346,10 +3346,9 @@ static unsigned long io_uring_mmu_get_unmapped_area(struct file *filp,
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


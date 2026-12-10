Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910647;
	b=pbwqIAjX8XM+yU1TESmwwWBk+gtWFVrYi8nxKPAFPRHkn/g+zxTo79FgOwO14YIuB9+H
	 acIp/0VEa8TILPVxoCDPwaLMIKA/FsYjMTPAq7g47xm8lAefK3qgilXBCxkrUxA0R9sG4
	 CnTu5b55F/ugd68xTeW1bNHAVJD+1lkXA0s3+L21ZRNkh/gsUX5QcvBIVz8riVzse5xEA
	 N29lKkD3wWWZmyr/OipvBRIID93PojbxhTyEOs1sKpIbNfKpgdGANaD5mp9IKmLmn7NL9
	 xv/cUq3pmFWzR8vo9Atq1MC7ikEC09SZTt7kHuCsnBgWMvshoRPJMXwldkQ0OD3Xm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXDOSGWzNfcQNIQfdNuJG6S87fD56uLvn6kmXf8uiVA=;
	b=fzxVoeC8cIQbneaozoclCBnvHRTIe7O6aBc2obXcTrGEhDYkW5x6N85qzjB/JZ121PDr
	 U04ohAZx8klQP9bm2GuRtmYjBa33IsxZ84Vp/SLgBHAO9JivKv0c1tE1/ISZxrJk61/Zq
	 Hip/nTQ3MFxClaC4qXSqjl0rzd9Z+dZYDooIglhauFDn/IT+2YmBEQNs6dNcJlUC59A/Y
	 IRYZlZoYHJttlNCcLnONzQjU8QuAC7hAGJ73n2MVBykqI2f470AboghTSNDWhnvdeLj2v
	 oh+xlbrl1aUjvdiCFcAW+J8GuVmpF6Dh/aSjzE1hcl0Az3PSa1IQt5k+UX+6yOWijAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CBflsBb5;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E6F606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CBflsBb5
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-483d290f398so957943fac.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910646; x=1797515446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXDOSGWzNfcQNIQfdNuJG6S87fD56uLvn6kmXf8uiVA=;
        b=CBflsBb5LWbnVVXVWv/OcQsgMvuKS5bTD7V7d3knFwwPGutoJ8w1mMZgQyBxeLNOm5
         0hm8s0bPwbU+4J+geyQPf24GrE3jRqG8eFLX6E5s7F7+yMuD3Xh3FxO9JDKjdNnYjqVU
         JGfK80vXDC2HKzmCP4TmkhGhH/o48c41MbfDfTxRK7jTd0F/bpfZjDJ2e5SqJkLDH/f5
         F91NQqpiLuC5LuMMa6CPM5NavZ+g9gH2CI/Wsy5wpCKzLM77tV5kwSRMxLufVGyomv78
         +S1E30y9whcSnryldph+tc8Vuy0i/nCex5nLiB1JGPBWCJdHEaBjfDOTZFfSo2UqBOm+
         AdSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910646; x=1797515446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXDOSGWzNfcQNIQfdNuJG6S87fD56uLvn6kmXf8uiVA=;
        b=cx9IP/JUaHyZr3z4vE8/bzsAlSUP5oM81+i+mop8Y5sWMDtpVFJphm3K4/CO6rlMT2
         ysnqtl70sHdzL+a53Fd/b1TfrX8Uy3y8pOjzoklGiOSYznJ3KCWCDAoL0qgB5JTsRA5D
         L+JKLVOZAty5sfytG55yx1TfTduxTeiAovEtYk/CrDMion2m4PVust2QPTHfp2EVvp9c
         kTv7W2pjyOeftcDVMO9jiAPOrJ28G+gwMQvFF+Hon7mXNSojv10MTcOJBpt/QitmtY+7
         XaIX/PSB3c1d8Z3KxsH0F01Y3PiPKlGAryFLsYRhDhT/ktIof4OeId0ndqhbAIbXXEo9
         Q+vw==
X-Gm-Message-State: AB4q+uGAD4rb9cgAlJefSDNsCDl9UIpnTeuw1w2UF//VulcHMv4tMh34
	Uy2/db5HCUenATNuSrANN3rgRIk5PTmoYFnmcTXfskdZ8kyPksG+1l8+rWuVkuTVGwrskI0JLLy
	o2yk62dM=
X-Gm-Gg: AZFdTZfs+QTPhoVryR46p7DStuY3JrMb7MANQfMzsJM17xcOphA2fFoua43sF5wPEMC
	ytgZcs1ni+DPRNJ43FNxYl+KlOuOtrvM7IJg417BdOKiKM1bQzHfQHTlTTvo0eiiOFIZuouUpto
	PS9MkcEeyABDUy30T2CmPJrijHm6eV29fvRaqkVbHLkFk6FpDoZLTDaxLk5WgsX1WasYn1Exvj7
	J4lwn4rBMOiVHiA36EO1EAvXekpuyI3z8/Y4odM99JuQ6ZWQosEJ5NeM1L6bUh1GtT04yd1EgJq
	/J7/VWtRTsxIuOHE1xuyBIhLqDEHXWXTbQOiYNZh/PYB/KfEPHiME4Mf/zI7dby/HRsOzZQdlGW
	/p+61k+s9rf8Ae39WX+bKJfZ6NPVTV/fwozj7Bfd5vhbvQZBd32aswnW/0b8wqvluhibr0NHSdQ
	2To5ARN5Z6FdDmI21brRJ01SZNFDw+Y3gqPVAdMp+7IAX6uCVhReJpzZLKnDvfcgPpLlP+4f2e4
	NfHyWbdP+3WZoBIDDF2KnZ8uw4oemhtAVF8FQ2pSaXTBlSO4unhHQFquc5W0a6R8UUOW8iHRbGn
	1v1uBWfqo+cevjk0qmQmKBXoTx0/GdVbKGj6/n6Dicqb/ZPfe9vUt+g5kbzESErRTYHqUy49Zo2
	za4ZkLLEeypjt0uDpLriWy+xlHbnIj5rUoysx
X-Received: by 2002:a05:6870:21c7:b0:483:cb42:3979 with SMTP id 586e51a60fabf-4f512dcd5a7mr4908857fac.17.1796910645843;
        Thu, 10 Dec 2026 05:50:45 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4241446fac.11.2026.12.10.05.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 1/2] io_uring/memmap: return bool from io_mem_alloc_compound()
Date: Thu, 10 Dec 2026 13:50:41 +0000
Message-ID: <20261210135042.1301374-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210135042.1301374-1-axboe@kernel.dk>
References: <20261210135042.1301374-1-axboe@kernel.dk>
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

From: Caleb Sander Mateos <csander@purestorage.com>

Commit 4b25b75c30d90a2ad45eb6c79d4c71fdbb06bb4e upstream.

io_mem_alloc_compound() returns either ERR_PTR(-ENOMEM) or a virtual
address for the allocated memory, but its caller just checks whether the
result is an error. Return a bool success value instead.

Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/memmap.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 3855452f48e2..013a5eef72d7 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -15,26 +15,26 @@
 #include "rsrc.h"
 #include "zcrx.h"
 
-static void *io_mem_alloc_compound(struct page **pages, int nr_pages,
-				   size_t size, gfp_t gfp)
+static bool io_mem_alloc_compound(struct page **pages, int nr_pages,
+				  size_t size, gfp_t gfp)
 {
 	struct page *page;
 	int i, order;
 
 	order = get_order(size);
 	if (order > MAX_PAGE_ORDER)
-		return ERR_PTR(-ENOMEM);
+		return false;
 	else if (order)
 		gfp |= __GFP_COMP;
 
 	page = alloc_pages(gfp, order);
 	if (!page)
-		return ERR_PTR(-ENOMEM);
+		return false;
 
 	for (i = 0; i < nr_pages; i++)
 		pages[i] = page + i;
 
-	return page_address(page);
+	return true;
 }
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages)
@@ -157,14 +157,12 @@ static int io_region_allocate_pages(struct io_mapped_region *mr,
 	size_t size = (size_t) mr->nr_pages << PAGE_SHIFT;
 	unsigned long nr_allocated;
 	struct page **pages;
-	void *p;
 
 	pages = kvmalloc_array(mr->nr_pages, sizeof(*pages), gfp);
 	if (!pages)
 		return -ENOMEM;
 
-	p = io_mem_alloc_compound(pages, mr->nr_pages, size, gfp);
-	if (!IS_ERR(p)) {
+	if (io_mem_alloc_compound(pages, mr->nr_pages, size, gfp)) {
 		mr->flags |= IO_REGION_F_SINGLE_REF;
 		goto done;
 	}
-- 
2.55.0


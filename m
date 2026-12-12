Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113769;
	b=txRi3oqCjN1O+A+iQi23ZPU526VzEhxpBLFZdxYYNX/8E4Ax/Dro12Pw+XCzhvYcabSW
	 wLxqeh0rD0hD9R57zZGmVS9x5/q8ddOVRsL6ANMq3SJYtv4cZcFa6Optz5gBgu+ZPEjGX
	 iGWH0Iqvf80jeqGBF77pPvvCSglrvLZUjJHUKAcTblerOPbhKMLpTekQRMDmmq3FX75dk
	 J9Fo6ExhIsy/2Su4nTkCPNQWcpMJ7rzdDCowbiev21CzlvZ4Rl+KjqdkiNOkbJaugrASS
	 8qj3CiGIkM6aV7KP1HXdPCwPi4BkZ9Lxv0AqnDzf04KGaDHn3hQISOZiTk/o8XMUr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
	b=QfII/GngDFGy0owhIhGn9IvVCKsQ7Qujr8q6CFzEMEdFvMk3PVpxrXYs9DQhVBmkjOz0
	 jyKr+AbE5CZgJsGOYzoe5IB0aNjgoQSDBcQUJWKY6tE0ELSLh0Iuk9lpwt2KwxAPvHV8y
	 LvN8JiJu1JhF/SSGHKkuulVFuV5x7yOt/Frq6/kmh6U37sHLyZCaRCpg9Qf4K4oMLeCmK
	 OZXqxOXyZBLkbvdNv2izw4Ok9D0FooLI4NO1lFpqoYPYMQc+SvE1XNnehzao+5suXHUIY
	 pXCbpBqzcMUrPfN0cUtKR2b0PyxU2ZaNf45z3d6nnQUtR/pWGI7iPR95fQ+w9bjU98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bkl5/KeW";
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04A9606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bkl5/KeW
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so993158c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797113768; x=1797718568; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
        b=bkl5/KeWzxkgmKXUFH7YFIlDnGJ409aTvE3RMCuGlafCZ2ukwzxrBemrSgJitgKAFW
         XjD8f3p2+j9q9VLBs8z3iNdxD+csDFlvRZnMCSX8lbuHgZ22MFaxhEEURpC6Lfd3U4QL
         XOCldLcuoJ93e2V6MIb2+RwNcxt+atBG1WcLYmhRmZijXXuQNJGe4WYPZJ99CCTquQ1R
         f+QugajXIroKq2+mkVIJ0nOL6G87ziOhbgQF/p+YSdWMwYD6wqFf4/uKkn7VjQ3l7bsr
         p1WtntS/scTz0J6hzOdgyyuhNAgcc6BxjlJtoEpmbzg5LzxYwQZaRftsHy797snEaFPr
         2Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113768; x=1797718568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gWvwbfwyRbSBLoUq5dtVCExWO0la3RqHAvuTgFWsII=;
        b=a8mWiLEskZ0G9On1t1+33MUTH+ASj/YLIk8UwYT6Ssny5km4inPQ9l7ukGidipu6Lm
         NWinOFyNUZiKV/h/YxiUcphAwdSa4WszCjilDdLYdqsUbzLPFJBR278F5Gpor4v95taA
         0ntzobM70wEtna4WelqG5G1Tg3kjUw0Z0s2gawULUS6isDcDxd5G2xXSv81zKcRxE2f+
         k3G/B5xg+/hsxMPmG+FOXscs+/Io2GOHmGmGftHxE2joyOylcqvkm3X6fokFBZED4lzB
         9vzTSzLhDnr4UemWneoxqNnH90opo6BLJw/mw111HyBELGmTWS51WXPjD/nKXJCI7gIu
         WCtw==
X-Forwarded-Encrypted: i=1; AL+hErH2U7BpQakJ71nvzUSLqMS664gW4C9UMmclT+H5dKIZEUhp0BhFQ59D/qHM9lGNmWrqW9DY3ho=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r73uxfFx14mLCHMq+xniBt8hgSR0iDJF+ZWD6N2Fm96Vun7yN
	FxxvzcZqZNlvVECWtnWf95FJQYvkuF2hUUX47tBeg1UhZvDWxnYCyjZJaTxDtjyHk9xSTq5gUIA
	X4zEN+o+qDiD01UDUknYnQw==
X-Received: from dldyr3-n2.prod.google.com ([2002:a05:701b:4503:20b0:1b2:43f5:b296])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b15c:20b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b62532db4dmr1263953c88.15.1797113767625;
 Sat, 12 Dec 2026 14:16:07 -0800 (PST)
Date: Sat, 12 Dec 2026 14:16:04 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212221604.2988466-1-nilayvaish@google.com>
Subject: [PATCH] arm64: mte: dump the tags of all pages of a hugetlb folio
From: Nilay Vaish <nilayvaish@google.com>
To: catalin.marinas@arm.com, will@kernel.org
Cc: mark.rutland@arm.com, david@kernel.org, yang@os.amperecomputing.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Nilay Vaish <nilayvaish@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hugetlb keeps its MTE state in the folio flags only:
folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
leaves the tail pages alone. mte_dump_tag_range() nevertheless calls
page_mte_tagged() on every page it dumps, which tests the per-page flag.
That is false for every tail page of a hugetlb folio, so a core dump
has the tags of the head page only and the tags of the rest of the
folio are missing. page_mte_tagged() also warns when it is called on a
hugetlb page.

Decide on folio_test_hugetlb_mte_tagged() for hugetlb folios, and use
page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on) by dumping core from a process that has
a tagged 2 MiB hugetlb page mapped: before the change the warning fires
and the core file has the tags of 1 of the 512 pages; after it the core
file has the tags of all 512 and there is no warning.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Reported-by: Catalin Marinas <catalin.marinas@arm.com>
Closes: https://lore.kernel.org/r/axw2cp8WM4Pohou_@arm.com
Cc: stable@vger.kernel.org
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kernel/elfcore.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/elfcore.c b/arch/arm64/kernel/elfcore.c
index b735f4c2fe5e..bfae42d63b50 100644
--- a/arch/arm64/kernel/elfcore.c
+++ b/arch/arm64/kernel/elfcore.c
@@ -31,6 +31,8 @@ static int mte_dump_tag_range(struct coredump_params *cprm,
 
 	for (addr = start; addr < start + len; addr += PAGE_SIZE) {
 		struct page *page = get_dump_page(addr, &locked);
+		struct folio *folio;
+		bool tagged;
 
 		/*
 		 * get_dump_page() returns NULL when encountering an empty
@@ -46,8 +48,15 @@ static int mte_dump_tag_range(struct coredump_params *cprm,
 		/*
 		 * Pages mapped in user space as !pte_access_permitted() (e.g.
 		 * PROT_EXEC only) may not have the PG_mte_tagged flag set.
+		 * hugetlb keeps the flag on the folio, not on each page.
 		 */
-		if (!page_mte_tagged(page)) {
+		folio = page_folio(page);
+		if (folio_test_hugetlb(folio))
+			tagged = folio_test_hugetlb_mte_tagged(folio);
+		else
+			tagged = page_mte_tagged(page);
+
+		if (!tagged) {
 			put_page(page);
 			dump_skip(cprm, MTE_PAGE_TAG_STORAGE);
 			continue;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


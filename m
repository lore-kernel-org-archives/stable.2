Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948535;
	b=i2ctvvpKp9lN8d1hjrnaFEjZWbSHp7XhHVwMPY5jyk9Mw0CiqgCbcq/chtG7HaSQuTLo
	 3RsYmrkE99LacMSU80GIu1bbHvMwssFFQ/pGwtoEi/i44YeOgKpjle7rZDyKXJvnFC5nJ
	 YUgwsaeQd/wmHWmkl9hdhtFOnnBDNHdxRzshqdioA/LayG/YYES5e64Hl3Fssj6mKTFkL
	 SAlOWsImkIlXg4avckOQ7jkjtmqjhbF8V5pz1OT4wgc5Vy3k4/iY4L1EwWJ+2HqeR3Iss
	 oaKXmTieKgWVkvGYQMKqlO/UHzPiaST+B8Zb9ajgPFP93z46KdMwZYgAL/d3+8KsIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
	b=dnIXlRfBzemBO985n2gB4RKLszTti39QLswjLpaHflc36GbM08Ix/vuTOmcUB4rLF8hd
	 cMwmWb4x8Nzhp3/z0RZVWEEu0rzicRgW9LSZRGj4w6HuhGESwORyHdfMpCX5VOmgMMImc
	 Xor32dofYXtvP+zqIoFc1b+qITZN+fu8ZQnawh4D0z0MbXnjq0lfbg9BIQj/z/YcQETo1
	 dgqHXpgoIedavuv9pHNYFzUnHp8939S9Jbnz5/tqxUpKfXw5PsKwW8VOt+mmGMP9VqiMI
	 qcCPw9j+NdGGXrGSJHRoJytVTqd8lDw3F1mK3IdO7bMi8RzaayzYmTSYcsXtodzrqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csXp9fMH;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590BE606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590BE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csXp9fMH
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8644ca62919so668547a34.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796948533; x=1797553333; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
        b=csXp9fMHSrbPMIts4m8BslUKZD4KTgWy4IHZwzAtE4JH3alP1yjTzuE1H2HJi2wKS7
         1jRhfQh7CTka1pPoFJZYX2bBr5ijtHup4GOXUG2xbMupxTnuBlwI11mk5iFw0Pxlm55q
         g36RKu29qGlbBUgyzjgjJEQ4oATZhEbq+RhOPrCzizzRNvV2nwsp1Ue4LS7CjXSS3d2D
         ipO7sXFPKffyn3ayXUzQlvCf4X9iEXnzLhXjDkriR9Y1qC9DwqKvQhK8mOK33Kdf+cLr
         arEknXjMI1K+xaDBzUXi2Uq+0bgW7GaSsoEPUeGO50Od/TgI+lD9/NlERNOI276XpHZ7
         BlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948533; x=1797553333;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
        b=oHaxeT6rscikmVpc0+J0lThxB+MUGwz0xUCqO5R98hudTHFkt+jJK6F3JV83iCNuc4
         L0uJ//teOdta97DNxF+2dacfYCGRiawfn7zqcm6ktvHvVSAfhwzoMzBSQKCnMkSrv+Ly
         bU1xrLc/IK9FOBB67LGyCRtWO1PYLq8H5S7BN40onu3C835Zq5BaEgc+N30rSESbiXvn
         027ZegaJAUQzRIwBS0Ey7T/vucFAYVG9HbsxUzfTxYOp3xKySQ5OjH4GkyDblzhE1OrU
         4wttEllCZKKYT09ifAYiCq99zMDaPrTST9KDYLWb5gmR6gdAtOYeUhXtl7y5bO1WeTFW
         veRQ==
X-Forwarded-Encrypted: i=1; AL+hErE7TDJTvQ5K2jaRMw3x22Yd6Xd/y8+21nUgIaHC65FS++iuuBDuhqFjfb9fzcM4Tu9SFMyF9k4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rHXccpm12JLPBRg0paTkA9GK5Hu2g2bYSt4Z2WO0Ag8LzsODN
	v9UXU062kNXHY+k+VBvV6kfk4/x5gz1Ea+jMtYjdz2tQ7H4fESu5hCe9sfbx5+cFBZ6rfk6QeYK
	MRX78up9RNoS9QVviYqlJwA==
X-Received: from oocq9.prod.google.com ([2002:a05:6820:80c9:b0:71b:1b35:a5a8])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:824:b0:71a:fbc6:6a9b with SMTP id 006d021491bc7-71c4cf81339mr631050eaf.64.1796948532976;
 Thu, 10 Dec 2026 16:22:12 -0800 (PST)
Date: Thu, 10 Dec 2026 16:21:50 -0800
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
Message-ID: <20261211002150.826553-1-nilayvaish@google.com>
Subject: [PATCH] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
From: Nilay Vaish <nilayvaish@google.com>
To: catalin.marinas@arm.com, will@kernel.org
Cc: mark.rutland@arm.com, david@kernel.org, yang@os.amperecomputing.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Nilay Vaish <nilayvaish@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hugetlb keeps its MTE state in the folio flags only:
folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
every page of a tagged hugetlb folio fall through to page_mte_tagged(),
which tests the per-page flag. That is false for every tail page, so
only the tags of the head page are saved and the tags of the rest of the
folio are lost across hibernation. page_mte_tagged() also warns when it
is called on a hugetlb page.

Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
use page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on) by hibernating to disk and resuming with
a tagged 2 MiB hugetlb page mapped: before the change the warning fires
and 511 of the 512 pages come back without their tags; after it all 512
keep their tags and there is no warning.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kernel/hibernate.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
index 8c39863d2d63..763ea1497ec1 100644
--- a/arch/arm64/kernel/hibernate.c
+++ b/arch/arm64/kernel/hibernate.c
@@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
 				continue;
 			folio = page_folio(page);
 
-			if (folio_test_hugetlb(folio) &&
-			    !folio_test_hugetlb_mte_tagged(folio))
-				continue;
-
-			if (!page_mte_tagged(page))
+			if (folio_test_hugetlb(folio)) {
+				if (!folio_test_hugetlb_mte_tagged(folio))
+					continue;
+			} else if (!page_mte_tagged(page)) {
 				continue;
+			}
 
 			ret = save_tags(page, pfn);
 			if (ret) {

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


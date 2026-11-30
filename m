Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010701;
	b=kzKQzSX7MJpMjDaHEsw/2nQsQNi7NEITfXovH7RYI3t9lcGEyTk1NjNK2TQEzYkCwDtX
	 COP36ksKYe1BAw8JpU2IJoaAVNZJs9WdTHx8MO4lDtPJh6MyLMqtPj3jg3Dkku02Gf/D8
	 H9gSI6mOVxPyS+lL1HQ8uufD93bc3xDJuUGRO3mQoAUz1+6axUExBXfA0MFEhETIA2OG+
	 bX5hlRAsvWsxMUB1TgJ3XcQUxfBPkAYrIv0sRoEnLSX3jNAYXzbJHE2ZpFQlcaE5TQYtc
	 vSdiE4LnPSPSEErIQOVu++5G3wmrwXk/co6OZkC8Lztz4/6EzytzmTWFyxiJwUEf4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UaWVJx9kji66tRmbwmLIvZxHgbX83uOpE0cjbnsQUcw=;
	b=MaLr0zOpEpbtUt6Zt0jA97Boobt35ekdv5IaIn7zk+xI6YcPqCZo9ovigVdINhJ9UJp0
	 iMFHB1XjmeoI/nxlj3YisQPIQNeRcugMjBJ9s+VBaiqP+7cM7YXqtfTILhtbsmkPhQU1v
	 oNIsQ0nkyivZuApH4jsSJzzuQvdrKRyaBPXNYWgiwgrExk4QwwbWHWbWJjW477dl+qanT
	 ddS0Js/lZKdjZ7oPim6W/gU0b6gVnLDvUzYiKm84qkfPzm4SMs6qBRyOT08D1FZ/pSvrA
	 0Kry8j55dzyLFpCCayYYmv5KqTIQkuaqUmhmNii3aG+96SBXK1sPC/mL/rknphcDGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eBpqoxSl;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FF1606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FF1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eBpqoxSl
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4668848b3a.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796010699; x=1796615499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UaWVJx9kji66tRmbwmLIvZxHgbX83uOpE0cjbnsQUcw=;
        b=eBpqoxSliPXb6g83QeILSGo4l54UFbZlW6TYSFu8W/6/edzslJUEfF2vEwJqwOpxsl
         TFEfYDgz3/KveOlCYpAIoJqnNL8ElM8Z9gochXoi89tvoDvqXkoiqRnZ5Ws8qdHgIJFO
         gkxj34gpZG/GHGx0N2YTTkfJd/OK7HnuAmoZFXn6o1k4fV6O8CAHuCH6PL2HCUPiTog/
         fs5NgcpwJ3yDwnBnw1PW4Fez/nusTW7Y6nB2lZxDgtZmjUDpjZp4fF3NfHuyd/l6yV3i
         u3m4evHvNwgc90IY/vJqln3hAJWNfEMivTB4CJTMKJRiUGmgm8VKbl7QfUsYZW36OGEJ
         H/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010699; x=1796615499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaWVJx9kji66tRmbwmLIvZxHgbX83uOpE0cjbnsQUcw=;
        b=2bLc5L8hiNBv4wKwn5ducyLKITSPYlMvswgO9RjsnaQeoLoz/17von0OyLhwugkuVS
         ibczFlf79hH/rBnit7uVA6uShZTc2h77dtYFfiAR2XOo8+IL+8FXMwalm95OhYTHDXJx
         8uKZl8aTrwTY2KJVrjsUWp6jCemMDzpdmvHuJ73GQ51clwzAJSH+Vvj+ESmOst62BH7I
         09+HVyCZv97lKHpMaAjTsxLgeSafGrcFC21EbvY8OMNzq9sAiIK2e15Lvuw3wGRvStsQ
         FjlDodMTBOZp7Q2DcxoEUiPejFzC6C4FcIr/Wrknku9aRucN9B+WGStxSz7Uh2ws8FAx
         pt2A==
X-Gm-Message-State: APuU4Z8oyIin3X3QNitdfTrD3jEtS8MwBR5kgQ4LmdTSmpF+fYuDbWRL
	lf14GbQfwH8ugqb40XmJxa/O0g+wZLnNfK41eDQqQvUlrS9hTgjRJd8ltq2NLg2pn97ALVUemxW
	QPD/CIZw=
X-Gm-Gg: AZFdTZcQZaMuew32CwrTijRJFmBlQyPJgqUxfCwIMRYo8kOfSjJM+Bb1cH/iUtmkk8h
	3lqGeVshycVVFPIyvkfqRy5Q6nK/L/oKr8d1t0ESP61RVMrQUbllm3KBJxsX19c+jcAv7mlZJj6
	43RDbT7DVqwAet4s5/HtJBIjGVj/Lkxb2Wcc3U1lDFc5Rf49zvbLCKjk67s70fj5y9zZUt4ObGN
	tQx7Pexw9Qr/iSmcMf/x6ADMCGNYL7jtGZNVbsUSvM/T2yswsDdiXviRNtPifDZ4DglmUcHGbjP
	Cl8JCcHhIyK9MuURmsKq36VIPvtI1yM61kp7XRfTTDuwtjWxZd1mfav954b2up8grPxqfPTAE/O
	1GyjKwCKVTBq/uxy+6kJyS7ZqH73eHZOdJ0mNH7+N/x2FDosQRAKMy5tLt//Knkz0rYeHmI3Dat
	cjfxogIEg7qEzJWA1hmGbKXBsz9DrALpLdEN57jc60YNGrGildiVg3kVDHtpOjKrl90JFFTMcP2
	qx5zP3WvZrScxnW82STFSe2GLMmgkgNNhF4LOVnu5TBKnTc52+NA8/CnBg/jU07W/FpJXTqlnsr
	WoxQRa4jnaiFlbmC5YFvkkXnbopck1i51uHqwUkVcyyjyzs3gQ==
X-Received: by 2002:a05:6a21:a97:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-4014cf529f1mr34164048637.62.1796010699057;
        Sun, 29 Nov 2026 19:51:39 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm14253910a12.27.2026.11.29.19.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:51:38 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Muchun Song <muchun.song@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	"Oscar Salvador (SUSE)" <osalvador@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 6.12.y 6.18.y] mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback
Date: Mon, 30 Nov 2026 11:51:30 +0800
Message-ID: <20261130035130.2441486-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <2026-11-28-1-daily-reply-0008@kernel.org>
References: <2026-11-28-1-daily-reply-0008@kernel.org>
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

[ Upstream commit c7bde43f6daf70e05a64fbca7efdf6fa93e057dc ]

vmemmap_restore_pte() rebuilds restored vmemmap pages from a tail-page
template derived from compound_head().  This is wrong when the current PTE
already maps a page whose contents are not tail-page metadata.

In the rollback path of vmemmap_remap_free(), the first restored PTE is
backed by vmemmap_head and contains head-page metadata.  Reconstructing
that page from a tail-page template overwrites the head-page state and
corrupts the restored vmemmap page.

Fix this by copying the full page from the page currently mapped by the
PTE.  Also pass vmemmap_tail to the rollback walk so only PTEs backed by
the shared tail page are restored, while the head PTE remains mapped to
vmemmap_head.  Add VM_WARN_ON_ONCE() checks for unexpected cases.

[ backport to 6.12.y and 6.18.y: Neither tree has vmemmap_get_tail()
  from commit 622026e87c40 ("mm/hugetlb: remove fake head pages"), so
  vmemmap_tail and vmemmap_head are the same page in both.  Copying the
  page currently mapped by each PTE would plant a fake head page at the
  start of every restored tail page, and comparing against vmemmap_tail
  would never skip the head PTE.  Instead pass vmemmap_head to the
  rollback walk so vmemmap_restore_pte() skips its first PTE, and keep
  the existing tail-page template for the rest.  The VM_WARN_ON_ONCE()
  checks are dropped because boot-time gigantic pages run HVO before
  their tail struct pages past the first vmemmap page are initialized,
  so PageTail() is not set on them yet. ]

Link: https://lore.kernel.org/20260525025213.2229628-1-songmuchun@bytedance.com
Fixes: c0b495b91a47 ("mm/hugetlb: refactor code around vmemmap_walk")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Acked-by: Kiryl Shutsemau <kas@kernel.org>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
Applies on top of the reverts of 4b7920465ee8 in 6.12.y and d73f79d1a2c2
in 6.18.y.

 mm/hugetlb_vmemmap.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 1394c13c1516..cc813ace1cf2 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -235,6 +235,14 @@ static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	struct page *page;
 	struct page *from, *to;
 
+	/*
+	 * On rollback, the first PTE maps the head page to @vmemmap_head, a
+	 * copy of the original head page.  Keep that mapping and restore only
+	 * the tail PTEs.
+	 */
+	if (walk->vmemmap_head && !walk->nr_walked)
+		return;
+
 	page = list_first_entry(walk->vmemmap_pages, struct page, lru);
 	list_del(&page->lru);
 
@@ -324,6 +332,7 @@ static int vmemmap_remap_free(unsigned long start, unsigned long end,
 	 */
 	walk = (struct vmemmap_remap_walk) {
 		.remap_pte	= vmemmap_restore_pte,
+		.vmemmap_head	= vmemmap_head,
 		.vmemmap_pages	= vmemmap_pages,
 		.flags		= 0,
 	};

base-commit: 1c4b910d87fa5fa5ec787909eda8601d72b367e5
-- 
2.54.0


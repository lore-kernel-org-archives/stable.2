Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418363;
	b=l7FJeOgPGn6UpiK12cU2gQ4F5Dl0EUi4WXM/LfGXsY5DKPd7z0V2QPAhSEVa7S4SrHtF
	 l/ej54iI3WvXCpGFI2Lu9dzept/fsRXBMu8pZNUBkUeetaPVuAaDFrK09I8h7bkUPbaI9
	 P7KRuNfNrsWCIemVqf+KEWPnMzEQF77siMW17PejiBxU2sAWP0ju31Fq7TJ7Dvsm8C0fS
	 geXZuuOJHudUt3iajHzF0M2wXIV22ax9RDatrX1eecm3WCewjRZ6wjFNpl12LSGwP8JH7
	 VbTsBVTpYLcX5fRWpVmJYE29cjUiwYWk7gq4/PXoKyrKGLfjQrkyiFD8ycKUwFK4LAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSMdA2fGrnK3u9kY8RK6F/EYoffB6fAfmBfa0CtToNI=;
	b=xPrFQz/NqOOhfmEMcAFsF92qSwuTnDB7CDoKYc4imPzEPKRyJHvbQH0VTX6BONt7fK90
	 j6raQcJMuF2nlmdQn6eJgZ5soPTij7h4/KfoOtSJmtUjaFw8/4rekmVUQkIJJ/WM0atul
	 LMgdVz3owvRFm1FnO/SjqJ7A4Pus95kJZVjXuHrqaE+7WY23nQVOGQzgR0ZWeUZdMbXrT
	 rsXJhBgPg7jHTuvT66HdSr/BNZYNLDiZ0hRU3/QCd1iuNVyag47oDLmnBWVHij5f3e1rB
	 zR4qJMvbK3ywxx6dFN+tGBIxg4CwTCz8l2zfyflyqCQcRzhxexVxSaGO5Kk7WeY1DLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=B6ei2E3h;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DB3606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DB3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=B6ei2E3h
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c71feeeaso1813861eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 13:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796418362; x=1797023162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XSMdA2fGrnK3u9kY8RK6F/EYoffB6fAfmBfa0CtToNI=;
        b=B6ei2E3hCWsk0Vju5d35mSq5eItQ7ucM8NKxunUTGTBwLxsk04J+UzQMbOGUPG4sJZ
         Z61W7xeqie3iVCDxzE7wRmdo1Zf57dkpqUbmsr8gTbqyGyaWcftmEnuEewWoL7ONZ6Fs
         78xsAtpLIDIBp1JZQIfX+zHmkTeGYTKEma3ccXyh4g3RmMfDUzwOsM/w5t1RuhIY9Jl7
         dwODz2SHjdsFKpafptANsumF4lNXm5U8wvJNBlkmpGz/8zLS7p6gOoCjnUS9DBSsGRjc
         Au7bj3gXn+lfrxpCwgPJshMkDpTX4KlxEpH9tdluatiZ31OuvX6TeS6WaQ2wVsgVHpPe
         1HcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418362; x=1797023162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XSMdA2fGrnK3u9kY8RK6F/EYoffB6fAfmBfa0CtToNI=;
        b=1QelAjZTeKICERaURJSH8a030VbbWrhP9bEtYjNF5d7bajsMKRY2mxN/5+pFsygEh0
         eMXFEw2Hmupa1NEN2uKzGf8miyCOEp2K6FLtcExg1BDk4NmdcbkhmRNzbieH00FiUDWu
         qi6oAUoeRG2CH17MthO6xONgimAYRs/PvL7SE2TRrG0GfQWm5atchWr+M9saxWDW+RaQ
         cdUZKy/JvXOaW3g3IX1MaZlSV94mEmaFU7+8MvTEA6lDM9cT5wd6KeP3A525dIR5ODPG
         nh+5spKmnp297dQCrH4Vt6IkMtZgmp68AeXMc7SIwqdbqmmp3hx9zO2xW8YHXP0gFmsT
         64Gw==
X-Gm-Message-State: AB4q+uEvlXBdXitRuGoxfrl70HBUdLxILirshBJo6rrlwqRm4FYIL4zF
	W/u2wvYaf4YezwM3k3rpigyE4zh8kApgewsPzJ6lDhJmruCnfyPFXuxPS45toiiziekkKW1fLpR
	t23u3BfQ=
X-Gm-Gg: AZFdTZdKWo3FUYCrCAIg2XUofjeQXacslu8ADCjOMOjMY5IolCbPrdW5RJnMFu9Lk7G
	53+09NfYezCNyxD4cFN7zthioPMAlD6bpSXIgAcihH1O0B93muLiPPGvVmXH5jIham048bgsfdX
	tPKuwbGgC0c+KZRYEosccMMxxjVeN29cuiL8sgnVIIiSlP0F1V1tf6YVm3rh2MmD1DP2g/dNuAD
	ugSeU5Z9LJTrucQYV3rVnxaUyu94VOOPrWBIdvp17sFsF5Ewt56+ioc70jx/O9C4AB3y6thgAl7
	J3cLxLToqiglV8ZsnFab0IYdgZn6eSuvTwylKMs593R8hQ43gjwtqw/yreDgOhKOihQfc5XaacZ
	nkRVLz/95OEhQj7QDZfKOMhJ+MWiSRSEH9li39IKIfEJKVN/vVV+tFWg6d4i5GJRTUyi3kr/crW
	ku8WzE+O4hpOiDo6E6zcKKsAucJTgqACsw4LdqHjHLsR6GyTUkaoF7hWvQ9WpYGvq6E5218s5Nr
	F7dxcXcJwTZIXWsdKYZqrYw5R+owPNDYyll2K1dfKnx+/YkoEQaHMtL2PP8Gfu9skGgRcrgWsNP
	6oo7eIE47yxOi5VUEIb1RxPHUmGUHhQPPsHMlYcDkkX8mc4XQrl5O1TatdrXxEq4vldPv7fEYB4
	/zvr4zDiTdaWerCuzp2R2UIGqyu2f03UeSIO7MSEXgH14SUyz
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr3060714eec.18.1796418361683;
        Fri, 04 Dec 2026 13:06:01 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:5df4:147d:1396:804f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm14878027eec.7.2026.12.04.13.06.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 13:06:01 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: akpm@linux-foundation.org,
	brendan.jackman@linux.dev,
	david@kernel.org,
	hannes@cmpxchg.org,
	harshit.m.mogalapalli@oracle.com,
	linux-mm@kvack.org,
	ljs@kernel.org,
	mhocko@suse.com,
	sashal@kernel.org,
	surenb@google.com,
	vbabka@kernel.org,
	ye.liu@linux.dev,
	ziy@nvidia.com
Subject: [PATCH 6.18.y] mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()
Date: Fri,  4 Dec 2026 16:05:56 -0500
Message-ID: <20261204210556.47905-1-artem@trailofbits.com>
In-Reply-To: <20260906181100.reply7-sasha@kernel.org>
References: <20260906181100.reply7-sasha@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

From: Ye Liu <ye.liu@linux.dev>
Date: Tue, 14 Jul 2026 09:51:08 +0800

[ Upstream commit 90f095b816e25c6a9e4446d299bac5007fdcb3df ]

print_page_owner_memcg() reads page->memcg_data via READ_ONCE() at the
start to guard against tail pages and NULL data.  However, it later
re-reads page->memcg_data locklessly in two places:

1: page_memcg_check(page)

2: PageMemcgKmem(page) (via folio_memcg_kmem(), which includes
   VM_BUG_ON assertions for tail pages and MEMCG_DATA_OBJEXTS)

If the page is concurrently freed and reallocated as a THP tail page or
slab page between these calls, the VM_BUG_ON assertions can trigger on
CONFIG_DEBUG_VM=y builds, crashing the kernel.

Fix both TOCTOU issues by using the memcg_data snapshot throughout.

Link: https://lore.kernel.org/20260714015117.78351-10-ye.liu@linux.dev
Fixes: fcf8935832b8 ("mm/page_owner: print memcg information")
Signed-off-by: Ye Liu <ye.liu@linux.dev>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Brendan Jackman <jackmanb@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: David Hildenbrand (Arm) <david@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ Backport to 6.18.y: Commit f1cf8d2f36dc ("mm: memcontrol: eliminate
the problem of dying memory cgroup for LRU folios") changed ordinary
folio charges to use obj_cgroup pointers upstream. On 6.18.y, only
MEMCG_DATA_KMEM denotes an obj_cgroup. Use the same snapshot for the
charge and its label. For ordinary charges, use the direct mem_cgroup
pointer. Keep the existing CSS_ONLINE test. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Hi,

Please apply this 6.18.y backport for CVE-2026-93216. The September
review dropped the earlier version because it treated ordinary memcg
pointers as obj_cgroup pointers. This version keeps the two encodings
distinct.

The fix is in mainline from 7.3 and in 7.2.y from 7.2.4. The 6.6.160
backport handles both charge types. Linux 6.12.114 took the
unconditional obj_cgroup decoder, which still needs correcting in
6.12.y. The fix is also missing from 6.1.y.

Compile-tested on 6.18.66 (page_owner.o).

I used an LLM to help prepare this backport and reviewed the result.

Thanks,
Artem Dinaburg

 mm/page_owner.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4862fc52c5ec8df41d3bcbddf3bb32f05b9434c6..e4bdaaaa9ae21bb9d8a7483c6dc231a21d37f94d 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -504,6 +504,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 {
 #ifdef CONFIG_MEMCG
 	unsigned long memcg_data;
+	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	bool online;
 	char name[80];
@@ -513,11 +514,18 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	if (!memcg_data || PageTail(page))
 		goto out_unlock;
 
-	if (memcg_data & MEMCG_DATA_OBJEXTS)
+	if (memcg_data & MEMCG_DATA_OBJEXTS) {
 		ret += scnprintf(kbuf + ret, count - ret,
 				"Slab cache page\n");
+		goto out_unlock;
+	}
 
-	memcg = page_memcg_check(page);
+	if (memcg_data & MEMCG_DATA_KMEM) {
+		objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+		memcg = objcg ? obj_cgroup_memcg(objcg) : NULL;
+	} else {
+		memcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	}
 	if (!memcg)
 		goto out_unlock;
 
@@ -525,7 +533,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	cgroup_name(memcg->css.cgroup, name, sizeof(name));
 	ret += scnprintf(kbuf + ret, count - ret,
 			"Charged %sto %smemcg %s\n",
-			PageMemcgKmem(page) ? "(via objcg) " : "",
+			(memcg_data & MEMCG_DATA_KMEM) ? "(via objcg) " : "",
 			online ? "" : "offline ",
 			name);
 out_unlock:

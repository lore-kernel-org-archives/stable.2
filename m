Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958050;
	b=bRZXIPrMrXtw3eJ6J3CpRCuEY9pMs1tmKKUiYhm95UGMpPJVKR8BMb8OhtLaQBD6Z9K6
	 iCRfI6IF0NtiQbjCdliQnl09INKba+GlIZv2DO9OmUCBSh4poCly6CRQcAuA/p6bybaq4
	 QPJvcWfQmccMH/9PLATL/ueowtVapwN0n3HZTeAgmfmsbbX9n7plFUFeR3w74LPnOS5ei
	 v5ttBMcCtEi8YtOIWwR2+KKyyRj21fqluTSvW4QHuTA0UbTlI5rpkHLqkobWsDE3fRpau
	 gNCM0e0AubB6G7CUllbNndELI0ggbzBQTxlS2ti8ubhCec1YS2uqC7fucE2g525pnOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
	b=OBOyVflPdD2nX00L7EVKf8wHJqwct7jrswjAOfL8FOHHvlE6OCNqXP+MyieRaKqH0NI5
	 OsDw7JD8spQntRVjQJ/Tmvk0GHCYrBhVj0kNBIRT6XCgy5It7qHRIGaoFX76eSDuV3Gl2
	 wJ9fLTugRt5pD1t2l4vb5ClyVhNCzddLwI3N8mUWJLb9c/hNMw9pOCxHu+KonbfmK2pvb
	 w13WZXjl/eU7BuGUQi5OO+lP/fqhvEtGrA2TtNcO7yYlCGCapzIfduPikv0rnFgzLszSa
	 dtO6EHCgtrpo85HieFId8ef5Kl3wYSc6vyw38R29WOCJblNj/7w9cFOIt6lYpLwwfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g0occ7HA;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4FC606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4FC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g0occ7HA
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso199474eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958050; x=1797562850; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
        b=g0occ7HAFt5gZVqM2sTjaFHEQKSqZJ7RZygxihk5GfJNq31miOf3wb+CxZhekFGAfS
         loqjuCP3YzMhrZPw3dnWhpvh2PqHjNrtmrmFlNcpam3nwnH0K/QPHIzur9uCGgFrlQ3u
         ucqUMEIXnJnkn9SWO4FufNLLpRSMO2e+mwxM0lpT7BjAW9ZWzAN3lea1ppTprRKdwGl+
         56jXadAI9/zRYl9H9guMHXbztYVmfDDJ6m9aq2q+4zmXZK44Y31HZil9Jg9YQO67IfTb
         10LrM/YytdGvOb/jS62q80HDo0YkInh7sdcQOlX+Zm++9qwkn7K/wcAC4NtvJnxnfM1/
         y/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958050; x=1797562850;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Q86yBRaxenJMSjm3ISPBSSxbPftUDPOhOp4slQlluk=;
        b=A30wnwUV7LksjtrX6h0OKkHWqOaqjPKBHo/bWv1DJvPH3+Q2YoPRste0BuIZA0SJFu
         a0NAv7WhzjX9PITqXpWs0J0NDaXBiXL2p5opjDby7BaZCa+2zJdA/6Jxk8MVr6zTM6v0
         njh0d0H+kT8MadF6gCi9LzsTAs1yW+toJrEPFEbq4byVYKiyittP9bFlsPS2zBQKfBgK
         m+gCXVhO8MMqi4Rvw3jzbHTuVSfOmtHk/vNxW83qFfNeunqSR0WdL4AILtIoLOJWqERl
         WnmepdkDx8xJM7DTlcedFk1GNNSmZTOOPOSQng6doZSu8zkHN882GIvGcrey9pB0vt3S
         TfeQ==
X-Forwarded-Encrypted: i=1; AL+hErGvEaO3GN57hweKTWNn9EilTIZQRYgqR9vnZ55R8I4wmqxJQ83o6U22lBPMxMlyabIqyxVF/Dk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PuvtRpEazsVaURv3W4yNNGzr3cy044nrTc8LYj9kdTrWlZGQ8
	VAy0c/imGoMRRto6PYeJm7wdsnhF8MvIf0MWSDC+b0Z/drhT2Jc+HCBHFVTAa7haHoNdcQKxRPt
	2r9YsnA==
X-Received: from dlcio25.prod.google.com ([2002:a05:7023:c019:b0:1b5:58b9:e078])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9e1:10b0:14a:a6dc:9cbf
 with SMTP id a92af1059eb24-1b618e549f1mr228521c88.4.1796958049265; Thu, 10
 Dec 2026 19:00:49 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:40 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-3-surenb@google.com>
Subject: [PATCH v3 2/3] alloc_tag: do not leak module tag areas when removing
 them fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

release_module_tags() removes the area of a module, and the padding in
front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
merge the range with its neighbours and rebalance the tree, which needs
new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
If the allocation fails, the area stays in the tree and still points to
the module that is going away. The maple state is left in the error state,
so mas_prev_range() returns NULL and the padding is not removed either.
If the allocation fails when the padding is removed, the padding is
leaked.

Use mas_erase() to remove the entries. It retries the allocation with the
tree lock dropped and cannot fail. Dropping the lock is fine because all
the changes to mod_area_mt are serialized by codetag_lock. Marking the
area with unloaded_mod replaces the entry in place using mas_store()
which does not allocate and therefore can't fail.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index b4e55bbf57f6..7c12053445fe 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
 		used = false;
 	}
 release_area:
-	mas_store(&mas, used ? &unloaded_mod : NULL);
+	/*
+	 * Replacing the entry in place does not need new maple tree nodes and
+	 * cannot fail. Removing it might, and mas_store() allocates them with
+	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
+	 * stale module pointer in it. Use mas_erase(), which does not fail.
+	 */
+	if (used)
+		mas_store(&mas, &unloaded_mod);
+	else
+		mas_erase(&mas);
+
 	val = mas_prev_range(&mas, 0);
 	if (val == &prepend_mod)
-		mas_store(&mas, NULL);
+		mas_erase(&mas);
 out:
 	mas_unlock(&mas);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


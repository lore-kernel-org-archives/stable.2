Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781755;
	b=ZzMe/bR+piFV5bXbCSAGmB70dLaDBOFrEnD3g8UvnMcuHgnhzUoC7o247Dnwu+CO81W6
	 bKBwxjcbqj5mtuIrLdR0bXpxOjfKVxaCqj9VPSBMrDVdYpuxc2jsv5tArhJEaJv7U9DE7
	 8HNuFnXPP9Sel2XeeUvWfS/M7WMlgap1krV0RBmyk+Rd4IanzBYZ4UaOQFp54M5L44dO9
	 8Nao5A0oQsyJjj/YtAI91LddS8GOoZv97M+RbGJcGP1RxgrPHL4/RE6i3l4QP4rrC8YNw
	 928oAhYDkz6DtsIa1+h//VTIbLLKTrZxIEnzlMlscv+V4toOTsPRoZsGBr3n21Koh3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
	b=yvRroMHQxJCQ4eX45k2VWqdEqqjTf2Xm/R+X4mKpbHe1yO/8alQFyNnvHccexSeLk4Il
	 ZFEwJec+wvRYeSYZYrSo0FKeNBQATzE9+wmWBLmBvLwnDCK/bgTn+7WAH74SIS12ltiDz
	 MztKh1uHjHhjPbFGgaz4P0qs3cdXB7Gn6ikFUq+LTkY6Ij1/uXiaxkBMCJq51XTxJ7B+2
	 P7DHjLgtzKA//fZt3uy4D2SvMGLFGTBGsi50n0Y6ce0En2roCWnDtEvShClsBdVNRPtF5
	 qz1WBcrMsN6t5gtcOAqydcKvokJZ8oEKN/EhV6XJYIFuixA3uQXQE2gl4XYVKRr2ekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O1acydCg;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9386606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9386606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O1acydCg
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so841186eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781754; x=1797386554; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
        b=O1acydCgU0zXke5Vy1rLy8R3mHK8/ZTmxQ+PMR6xbf5Iev8eUvXoXOtlcugkxFrjzU
         jji69qebVIm79eZ09HXCJepdmozNjAu/TXNzs5yHBZyqFbOHCQ478kif0cDHfiZPpA2C
         y+Ke8mm4Zd7zq7FyQOdTzRkLXO4/jHm2OuXfJcatGswlMxEKD5pYiQfbrDznVgi+0F3H
         MNKJxNF0lK/voKfBReU6DuRGwkmFUXRXHXDfxFGab9/KrtqXJpm63W1kAqC/Vnt/JB5I
         yxlt2PQUW7u+qf2uOazf35OAHNHN3di04mf+AHmMPzB6tRldcQGp5TycyXjdBC/muwec
         mp7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781754; x=1797386554;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5rvgZnQe+ATlP8c834KgEJxr/cY7+tknu7tvc9saMk=;
        b=lo5kkvxiyI7/uVhWpQJNMg7+ImzlQS6Cn4ZMqW7/8+hdpZl6/XamTCd/knQlSBncdQ
         ij8U3ZOFtiJqMHqkxOrSIM+Bh/z+VdDZHPTf0Oj0JdW3AD7m1sHumxPOcItz6Iny8stf
         ZUwj+DGWxvxJ2LSFwrTtiqWNA5JzlSi1B4R0f8SIZrLQLeGGL1UoGD+J8YaWisQ7bZvb
         10V7DUfpoOPmaQiADbQZQFDurIyAHpJioScjwpveQZzXivEMr++FznOndBTDIGe5dgKS
         JH1Wd39o7rXAPy6ryuprRNX3qjBxCH+1HGLIheOyHmGMfw1zmo/u+7AGerTrBzB4MmCe
         kivA==
X-Forwarded-Encrypted: i=1; AL+hErFMWHdQ9FGVlIezi0yOl7Qszw1YXOnze1Y/c1223IExmr5gKBqxDcsFhh78oJavUb3ZBeu6m/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwkQIuRndUtHG2qKcK008zpzxniL6sZ4SkpBJgVxfPQW9a0+eR
	x7edoYGstCMTlzFJyIuXJWuHfMj3ImJNjXYueNzk+ifuAvU03+XsnX7EAzKP6Gu/XiY60sz1/9i
	/kv8wxA==
X-Received: from dybse15.prod.google.com ([2002:a05:7301:490f:b0:386:9d73:d06d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:a04:b0:36c:a44c:1763
 with SMTP id 5a478bee46e88-389bc39c0a3mr1176956eec.32.1796781753477; Tue, 08
 Dec 2026 18:02:33 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:18 -0800
In-Reply-To: <20261209020219.509452-1-surenb@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-3-surenb@google.com>
Subject: [PATCH v2 2/3] alloc_tag: do not leak module tag areas when removing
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


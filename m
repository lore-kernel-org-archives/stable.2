Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355270;
	b=LgY7B3+5+2HulfTYl9Wv3TbJE0QqZC7Y73ovCBiddmfOXm0jOdiYWHR4b8tEEppcW5tZ
	 cjM8lBOgAmMFugn/nX6MJ9MOEah/NsUNrkOKjR2HS/+4PL0jOYCNvtnGaP76/DORDTCyg
	 JIdrkWpCPDnt60mDpJj3xBNYrdu2iQ32vjbEMLP4Shc0vgZHn7fdF9z8377+8nkYkHLkb
	 K9i0dGGv88/rAw9zjri01AUvmVxwQrBwtaSEMyh05o6bFuwsL25WKE82HsRlogmGq2QWV
	 wXNU//35d836lmGxYC7X4S4MhNqZ1wHW+E+nbS3lYKn4OBMIiKfHNBX0+cIoTSfLMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CzoPouSxKlvKLisOEob7dqBvH7ZIrl7NKtElLgBpAcM=;
	b=rRcA0aDXA+u89PYbiM4bpyZX9rSZBGpNiRpCdxAMF8mK43WoBydBFcKCsblnJdnDiF50
	 9OKyGaO4F9R9YUu50+Xx5TEUJGNGateL9w+vCguzXdLN97FqhnC8f0sj1YbBVUIrOZrEs
	 OJIMncLYnxrDiMlFGULaqkhr8rCbxqgKO2ScWUVfmqYj9CKJFhX53Al1OdT3O7U0PsHHM
	 kquzBnxfRFqs4rmttUu4OdTHGYFf22c1epTodIFN/ggyG/pr8nX/mTXmhCdCwIaM/Q6dh
	 8lOOGKehO9ZS8D/a53Cx41PzFRRrCUK/4vBzd2CzZnS0jbuF3uAj6MaGlg9+EsIl9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b91GIj/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1F8606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b91GIj/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5218A1F000CE;
	Fri,  4 Dec 2026 03:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355270;
	bh=CzoPouSxKlvKLisOEob7dqBvH7ZIrl7NKtElLgBpAcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b91GIj/7tSQBB3zGJn/114Yzo+HYkFj2yWCsusW/j5QpsX6xFACg3InBHtEo9UDxQ
	 AY6E7NjA+4v/kqn/ZiVx//rX29CWfqa3Gaqo6I/z7KREBEE/cQ6oNMEz7DMpD9Mb08
	 eS8UI+BWwvFc3JOcLA8GgvXJ3lnBF96YokfR5S10mIeRfHAddQBotrslQpD6M3rsp9
	 kk/DHHNf5fNE633XQaOr/t7dO8IKL5YUqJvEHLp/l2PpQEZEE7HfwPc9NEoFHvx3RK
	 L+pj6ly71aXJRRabA7Eua0hapJajII7+yywP7d95eEEKxSNI43P2x2U4vSd9st0dwA
	 aIK2/ZzzyApDA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] testing/radix-tree/maple: Hack around kfree_rcu not existing
Date: Thu,  3 Dec 2026 22:34:27 -0500
Message-ID: <20261204033359.2424881-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120221-brisket-jaunt-0540@gregkh>
References: <2026120221-brisket-jaunt-0540@gregkh>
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

From: "Liam R. Howlett" <Liam.Howlett@oracle.com>

[ Upstream commit 551a6e757a95c23cd808533ef96e083d2a858ba0 ]

liburcu doesn't have kfree_rcu (or anything similar). Despite that, we
can hack around it in a trivial fashion, by adding a wrapper.

The wrapper only works for maple_nodes because we cannot get the
kmem_cache pointer any other way in the test code.

Link: https://lore.kernel.org/all/20250812162124.59417-1-pfalcato@suse.de/
Suggested-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: Liam R. Howlett <Liam.Howlett@oracle.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Vlastimil Babka <vbabka@suse.cz>
Stable-dep-of: f51d35b81fb5 ("maple_tree: update internal warning and bug_on code")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/shared/maple-shared.h | 11 +++++++++++
 tools/testing/shared/maple-shim.c   |  6 ++++++
 2 files changed, 17 insertions(+)

diff --git a/tools/testing/shared/maple-shared.h b/tools/testing/shared/maple-shared.h
index dc4d30f3860b9..2a1e9a8594a28 100644
--- a/tools/testing/shared/maple-shared.h
+++ b/tools/testing/shared/maple-shared.h
@@ -10,4 +10,15 @@
 #include <time.h>
 #include "linux/init.h"
 
+void maple_rcu_cb(struct rcu_head *head);
+#define rcu_cb		maple_rcu_cb
+
+#define kfree_rcu(_struct, _memb)		\
+do {                                            \
+    typeof(_struct) _p_struct = (_struct);      \
+                                                \
+    call_rcu(&((_p_struct)->_memb), rcu_cb);    \
+} while(0);
+
+
 #endif /* __MAPLE_SHARED_H__ */
diff --git a/tools/testing/shared/maple-shim.c b/tools/testing/shared/maple-shim.c
index 640df76f483e0..586194e50414c 100644
--- a/tools/testing/shared/maple-shim.c
+++ b/tools/testing/shared/maple-shim.c
@@ -5,3 +5,9 @@
 #include "maple-shared.h"
 
 #include "../../../lib/maple_tree.c"
+
+void maple_rcu_cb(struct rcu_head *head) {
+	struct maple_node *node = container_of(head, struct maple_node, rcu);
+
+	kmem_cache_free(maple_node_cache, node);
+}
-- 
2.53.0


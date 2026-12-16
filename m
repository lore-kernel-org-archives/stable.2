Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457037;
	b=UwNLUQDXvpJWR3qQXwbYK0elojNCNdj5jGBvWU13fSIbAjLu7KQrRbML43yXdONnL7x3
	 hC1mBLACrrm2fS81aHrkW4Npb8I6uy9EnUc62L2PzUhUr+fK7YC50g4MeAsGX4kHWIqCQ
	 S5fWJVRqTpeOIijDps5w4hBcUbbo6fJ9B+nMc5DRJCuIfEEckILruMqXCKfXIUnHXenhc
	 KDazfreAt8J5c9dcgJtxaAs0G32zLkKliTHEKqvZuwJkmNDwo+CEiCV4mvrg1dUYy8nqv
	 az8zlKV4mimPotKJ7BbZ1HfRcIlCQOWfhf9UC4VT47NG7NazDG36TFVTlKJplokl5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9k/LWMYzXuRGXd0Gnr6rt32Q/L7k3oaAs1E8p/fqyR4=;
	b=WtAZRw8XIK2RkeE/u/WOCqFPNBG6abvGPOc39B0VEs504hEXVpyc9caCu3Dw+QCReiSq
	 BggfxkiUG2Bki+Glp8DDuPDCPJfkwd6Cj6PdRcBh+1nvgUOjw2kv944bpTD4GScOPo5rz
	 q0TIEid0JXSD1rtoV4RqYH1zBI4LfaBW7HtWfJxGVhuAaACSDZ5jTJIemqH9fcRZ0HO2y
	 GuK/aEWwmcY3auGE9L+/CYUfHuSKl5o7s1vEWohnTiLRHoZcMQqTWLKLt8HcEbBYyhTLD
	 DyrUHZJypLMIgt3vynBFWa9EtMeavQ4wAsrZp61aQnDhDZnWAB98fpj9hAVmMaB6N5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzsEOVKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5746606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzsEOVKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0E8A1F01568;
	Wed, 16 Dec 2026 21:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457037;
	bh=9k/LWMYzXuRGXd0Gnr6rt32Q/L7k3oaAs1E8p/fqyR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VzsEOVKBmTGgB3e7Zbu2rp8OJcBm2j4uBRUjocShCUmXM8XGYKiq4kkF4t50lb1TL
	 JKrWt3SLfVs6N9T1/cIWGh9xKn2zAK7rvcQ+tLlPxa8lKPUWzyAA7RuNXskLDUQNDC
	 U3YBKEjHlp/64Y/GyPnqdn/MmdCnSGxE7S5RiolKbJUpBLKV6jp9pUsZGfPR/T7DZY
	 k2Nz9RtW8nasLM8UJuua1KPL9XKpq+AHAbUAqCk/TYlzHzAxQLH6DCApLpDq8cQ0Nw
	 8mC9hSeUw4nqdwYlyZAF3ixis9DH9RjJX0kWgyNOgygaCcoSdlWJhZpPHLA65ueEuA
	 eHsoNPMhNMwvQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Christop Hellwig <hch@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/4] vmalloc: add for_each_vmap_node() helper
Date: Wed, 16 Dec 2026 16:37:12 -0500
Message-ID: <20261216213702.2036102-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121540-underage-pelican-9509@gregkh>
References: <2026121540-underage-pelican-9509@gregkh>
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

From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>

[ Upstream commit 4318255091eab6722bea3816bdee09ac7db68035 ]

To simplify iteration over vmap-nodes, add the for_each_vmap_node() macro
that iterates over all nodes in a system.  It tends to simplify the code.

Link: https://lkml.kernel.org/r/20250408151549.77937-1-urezki@gmail.com
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Cc: Christop Hellwig <hch@infradead.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: dbbff8e499fc ("mm/vmalloc: use dedicated unbound workqueues for vmap drain")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmalloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index b11552177f2d7..2881a0e7ecd61 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -956,6 +956,11 @@ static struct vmap_node *vmap_nodes = &single;
 static __read_mostly unsigned int nr_vmap_nodes = 1;
 static __read_mostly unsigned int vmap_zone_size = 1;
 
+/* A simple iterator over all vmap-nodes. */
+#define for_each_vmap_node(vn)	\
+	for ((vn) = &vmap_nodes[0];	\
+		(vn) < &vmap_nodes[nr_vmap_nodes]; (vn)++)
+
 static inline unsigned int
 addr_to_node_id(unsigned long addr)
 {
-- 
2.53.0


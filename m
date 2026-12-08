Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761040;
	b=NNTCZWHdfM7SJm4pfApGoOXbjQRdU1LPIUPvuC/RyrOlq1M3xLVcSvxamSGokWvuwIjk
	 YZrMhpYUQcs1rkwzQEb+pkLq5DxqfPxAeYSuX87UqZzG5alfxl3USN8XOle8vZP0woU4j
	 aQFvIlICsNKKs6bqx/rH5NQIIoc4Oi7mFbiZcWdZ/LbMQBLTPlOBYSQ6Nw5GnGtWG1Jau
	 N+WgX0kFgMUTyy9trILUf5c3pp049A3Z7adtnYA3D7JknCgsLyJlBht3/vffof6HoNi3w
	 L8EUXhrY8wJdCn/Y+VNwODktrodxZYHFK3ffH779Qt2dp/WwnheYZBA9hYQodMWlJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SUu683hNyjDtwNj0AXQaCJqKPvymiu4gcj683Sw3nmo=;
	b=QchCj2Qtazx9jHTuRmHmX5sn/8M/4xqC5MQWE2LHPND3VmA/6yf4T5VppzE2wdsyucAz
	 B6B1Chd4c6gOp8QoE+AaXGHxRtpJnem7TBbKHr3uLuoDsHe3xHr0tOcw1g7GIYvLi7vOB
	 r5t3YAsYS4rYI+RlqruE9KN1gVOkdhjPAsws9FzeE8DjMt3xUXOyEM21Q4kbRO3KhNGOA
	 ilWTWKH7azuSkKnFcbv7vt0+jIWgrRZTsT0qDRDTd3ISCGvdn7tHO6U2lDryzi+Q8+ZMQ
	 47Hxl4L2wmNlhomgzV/d4hnwgjnQvmwGhQALa8e/atX8cXmn7Mgf2JSrK0FBiZrWxCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvAMN8Nu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F072606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvAMN8Nu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B361F0092B;
	Tue,  8 Dec 2026 20:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761040;
	bh=SUu683hNyjDtwNj0AXQaCJqKPvymiu4gcj683Sw3nmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GvAMN8NuTnVWCwZFMw51hVyJUVNSQw5OfHWPPOJMhAVh4F+7xqaDjvQMTVX5zJvnJ
	 OCqDRtaeF//UsyRC71jhP37sgJHln586C/eibk2g8rdLdQpUaPZAtJ7AIay7V6wpHP
	 CGKAMLLm3gXxVy0AaENPYc9zesVpbXt0XQlWARzFcAf+2AowbqyYrxrMBFguzkzF1o
	 DzY7rbCJK/A20e85TF+nmX8bEGB4tmgJoORYFOWt1Nu4/psN3yNbl6N+jMczkzGImS
	 87TJENv57MD3AYPy8EDVGY+nev2yuixlGY5l7Am/PaP1lJcRq9PVJYXHC9hcGOyfHz
	 BEmL9GZCCTQ7w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] net: Make skb_ext_put_sp() idempotent
Date: Tue,  8 Dec 2026 15:17:16 -0500
Message-ID: <20261208201150.3612431-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120856-specked-catalog-cf33@gregkh>
References: <2026120856-specked-catalog-cf33@gregkh>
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

From: Jakub Sitnicki <jakub@cloudflare.com>

[ Upstream commit d7470cba6dfaac917710ef77192a94d57cb69f00 ]

The sec_path extension can be released either when it is deleted from an
skb or when the last skb holding the extension block is freed. Make
skb_ext_put_sp() safe to call from both paths by returning when
sec_path->len is zero and clearing it after dropping the XFRM state
references.

This will let __skb_ext_put() release the sec_path without checking whether
the extension is present first, which is needed if we want to reuse skb_ext
chunks area after skb scrubbing.

Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
Link: https://patch.msgid.link/20260831-skb-ext-prep-work-v1-1-ecc2a8542fd9@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8cc351b665fd3..0613bbd1e8152 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7275,8 +7275,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
 {
 	unsigned int i;
 
+	if (!sp->len)
+		return;
+
 	for (i = 0; i < sp->len; i++)
 		xfrm_state_put(sp->xvec[i]);
+	sp->len = 0;
 }
 #endif
 
@@ -7299,10 +7303,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 #ifdef CONFIG_XFRM
 	} else if (id == SKB_EXT_SEC_PATH &&
 		   refcount_read(&ext->refcnt) == 1) {
-		struct sec_path *sp = skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH);
 
-		skb_ext_put_sp(sp);
-		sp->len = 0;
+		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
 #endif
 	}
 }
-- 
2.53.0


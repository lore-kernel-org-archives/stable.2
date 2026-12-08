Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760022;
	b=gKyNrEz8maXHuuAF5hlPp+/w1IYa4zeh9hiog9gjF6J5edn7Bi8Su453n3Jot3GUnnEw
	 wG1gIPcFWQMGYQDzyGZa7a/cbl+sob1ISjkP6VYFPy5IWeAYSsho0j/Su2AeX/pi+ZyU2
	 5hK3UBFhuQIWLmv/wEFLP6YPVlkdw95HDnypbrFxrcp2bvHky1wYe0iJHxOf+XhYFEryO
	 IdNO+RZOdLJPyn9gS12pLdFXvic6ctiI9YuHuUORJZJ2V7ndQw7pyIhqzajD0/41WH1m1
	 PpJ1gtCVu0NxE8l4KSSLygN3cxlkNpmgjMY20EGUS4SgPP16+l0bcygDGoA49lPh+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=azg/Vafeva66SAaAY6ByQrG84LRb+Gro4he5FxJB+68=;
	b=bNctY/qJ3j4mvNcJgCztapgTD11nWVu+cOhT+7luo93SDEZbR8hJ0Hd1hgatJvKIOoz6
	 Y19jcrbok24ehViKuI2lCV1xJbErPqchaq1eBWzpcBCNEeujQt3aAnl/PetnXr88kl1y6
	 L+bmrlmSpW+UdKc/oJoYRMsBY8iO+9mMyRofIg98xwGuagqP0V9vQIhNn8NdKUMHmwXIi
	 TExveju3nlI96YvQS9s5JdWb3m/ZtuseE7JUOXVCbED7Hj2WaFpIEzSkaHk7qvxbOUgMz
	 27HdiGkbRadv6lAJld5EvBJm6WbDPrbH4b60c/PMLXdpjjugI6i4gamOdvS44c0/pDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se5+5OYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD26606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se5+5OYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36401F00A07;
	Tue,  8 Dec 2026 20:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760022;
	bh=azg/Vafeva66SAaAY6ByQrG84LRb+Gro4he5FxJB+68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Se5+5OYUh1J1sbgxTzf6LDi7FlCvERj5zCqp+TgtERTnG9opdiwKqr2MfGneq2u6V
	 b2MqL1iL6XleAL9Xd6/4aXNVtm7G5a2jsNo9qg2tH4ry7DMtNi+vcG9/3Wyk2d+pY2
	 ljteO7wpDA7U8hmECnc0hrLwKYQUQqYuO//TsRuhyYBopvAFB3ohaV6JsHr+jjGZOx
	 aIRcQ3AZwDQT7c36pxNG7Wh9TIaRMGRq1tpzBi6luMGA2tbCqONSPvDLV9wiivsxfM
	 YFYCrTUyO/ONiNRfsYj9o6aOJxli4xelidNcXrEAKUvVviYPkJ3EaJ3pe6fqzsIBLW
	 SXH5WEIvIBDCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Florian Westphal <fw@strlen.de>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/3] net: Make skb_ext_put_mctp() idempotent
Date: Tue,  8 Dec 2026 15:00:18 -0500
Message-ID: <20261208195403.3595605-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208195403.3595605-1-sashal@kernel.org>
References: <2026120855-dingbat-docile-7e80@gregkh>
 <20261208195403.3595605-1-sashal@kernel.org>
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

[ Upstream commit dbe45b209edf9b43ec56a1e6858c055c1eb332c3 ]

The MCTP flow extension can be released either when it is deleted from an
skb or when the last skb holding the extension block is freed. Handle the
release in __skb_ext_del(), which is currently missing, and make
skb_ext_put_mctp() safe to call from both paths.

This will let __skb_ext_put() release the MCTP key without checking whether
the extension is present first, which is needed if we want to reuse skb_ext
chunks area after skb scrubbing.

Suggested-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Jakub Sitnicki <jakub@cloudflare.com>
Acked-by: Jeremy Kerr <jk@codeconstruct.com.au>
Link: https://patch.msgid.link/20260831-skb-ext-prep-work-v1-2-ecc2a8542fd9@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 0f48b1d42710 ("net: fix xfrm_state refcount underflow and leak in skb_ext COW")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skbuff.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index c7856a1692175..c6fa7d0a6b887 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7379,8 +7379,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
 #ifdef CONFIG_MCTP_FLOWS
 static void skb_ext_put_mctp(struct mctp_flow *flow)
 {
-	if (flow->key)
-		mctp_key_unref(flow->key);
+	if (!flow->key)
+		return;
+
+	mctp_key_unref(flow->key);
+	flow->key = NULL;
 }
 #endif
 
@@ -7392,13 +7395,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
 	if (skb->active_extensions == 0) {
 		skb->extensions = NULL;
 		__skb_ext_put(ext);
-#ifdef CONFIG_XFRM
-	} else if (id == SKB_EXT_SEC_PATH &&
-		   refcount_read(&ext->refcnt) == 1) {
+		return;
+	}
+
+	if (refcount_read(&ext->refcnt) > 1)
+		return;
 
+#ifdef CONFIG_XFRM
+	if (id == SKB_EXT_SEC_PATH)
 		skb_ext_put_sp(skb_ext_get_ptr(ext, SKB_EXT_SEC_PATH));
 #endif
-	}
+#ifdef CONFIG_MCTP_FLOWS
+	if (id == SKB_EXT_MCTP)
+		skb_ext_put_mctp(skb_ext_get_ptr(ext, SKB_EXT_MCTP));
+#endif
 }
 EXPORT_SYMBOL(__skb_ext_del);
 
-- 
2.53.0


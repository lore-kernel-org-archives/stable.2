Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761041;
	b=xs019zq5sJxCpVKLVWrJbbPj0LqCUN7F47z3bfQwRl9VJY6GVPZtsM99X91Ynh2Ll7rE
	 1fb96LbamyHstDYyx3CQEk0CpFlzV1dnZRHZg65QtB5A3omhne+Pnj0HCgxMW5G8fKFZP
	 oySK+LURd0JwhXufPel60semHSLelvmNjsAwA0NSsMXytYKyfv3KQjQ0lNjiiNM26h952
	 ihPmNljMqXNOUR29WoOLfl4cNwpOx57tvbEfyrE+8Xn+6xu47RShdcbp0EgxJw6RHLjBW
	 OUX+gY9NUMnVS5XB5cTAj1rK0IAGUWB9eJwooWjvRLWCh0qVHZW10ttIOD2qOxN8s7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oo6VjMkZ+D1TB6w5ARCloQqExpzmLDv3RKXfDdxH+7Q=;
	b=Hv3gynccuhJKAQzJwnBFYhggxfxq2XqVoZBnIpbpxP7/gAtooeYYBWdJNDBRT4zV0Bpk
	 ogMwRurK582uqRFXErUY57xXncpxDu9ODkqCcbvaw9vLjVt3r+Xtzn3tgSFf1ayLPZj3w
	 7iiztzgBz6lIoM42LsUQ6GZIyafDSk397v9F1YD7ijj32/BAnDhzq8GnPXhgjH8udwHTG
	 yPKw+iQgyt239B90VoF8v0i6DLv2Sl59OtGcfaeJ6c4W1jrCjMVFQSxD3YvfdMs5pCd/4
	 9rX6IxnwgqRrg0+kTimZXoqAQj3rUEWd+GhH7NQHOnIbFFU2iLpMn+8TpE1lbekd5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWu1TfJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F3D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWu1TfJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAC31F0092B;
	Tue,  8 Dec 2026 20:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761041;
	bh=oo6VjMkZ+D1TB6w5ARCloQqExpzmLDv3RKXfDdxH+7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jWu1TfJKwtlg8bPwAJ75d4crkgjAz44aZSXQmQJHQxla0sPiM+W7BwA7vi0eXMZ5Z
	 Ofsq8LlMEtma+B5dSAqvS7t5ZQ2gJCEoxvH8K8v4oGn9v13F+bCZ8zxlckyqgB4rm5
	 4GryAatinSZT9nkBZOna3NY6K4NP4t0uSb4p/mxEl7AB8Cuc/JfahebRyTwCOD/1Ba
	 P52P+Ipv/BcESYenZGXRIlMZm7Jgdc5yW8GtVKhbr7et3fe/f1YFVGvKpn6vx1G+MS
	 NRa8uwgMSP/POUr2l9AKbwzleIemSuKrBbLXQUB1K9g2jnVUZ994+uCH/CEdV5OLWY
	 fMFiJ7tU5r9sw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Florian Westphal <fw@strlen.de>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] net: Make skb_ext_put_mctp() idempotent
Date: Tue,  8 Dec 2026 15:17:17 -0500
Message-ID: <20261208201150.3612431-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208201150.3612431-1-sashal@kernel.org>
References: <2026120856-specked-catalog-cf33@gregkh>
 <20261208201150.3612431-1-sashal@kernel.org>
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
index 0613bbd1e8152..4af4c88933aea 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7287,8 +7287,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -7300,13 +7303,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


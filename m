Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763658;
	b=d4rjXlQbK37k6gIlGnGohsUGE0BI403FLyK8gr61sfXl93Nuk3Pp5DqRH9LNaO9FHH47
	 i4NfuhLlneCD3UBdTJxh6DI7YWvkaphcrgac9b3mk/m7zNtEgfqYx93knW5yG/N7B/DHW
	 eNp+kU4Uebnm7/gOUXY5GmVzQ6IS/7x4UaQEMtqj1ZthFhR9722kKcHzPqdbBUpbGdseo
	 Pg9wu+1sJVNjwtX+VkjIYw9uIdc22v6KgBIa8lHKHeUQ2jKJqNJEEnm1Ujieh2fMHDdTb
	 S8rxNiHH0yiiEuIj+Ul8a3fBmqB1z6k1Ymye//J5KFDaGdgPGHbzfLmcIgwTgfrpu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H8LkKppMGPIwKZXPvZmvIINE0w3TnhG2AJbZMe0vJxA=;
	b=amUe6l88C/q8blfKQdgx9PsP50ixZQuySOzXGBrLMfjO7hv6q/1bSB1URCwzRpQ85n43
	 vFKdQViroxVSz5jxWchSz8ob9DSHu9bhJfOaj8NeulpLNTLEzaN7zUaUhFkpHekOJcRNo
	 GgYeS6xF2AynqHUWF8WiVKNHfVEN+NfguVX/AdF4iECRu2Z4D8p//6K+yjruJuojnYPht
	 ibtTZ0imsF5fxzPUltg30XoN5zhdza+xMvWN0BgxDEOPd3uumpuNOogk8esJpm/qJ13nA
	 E/wKtrQmlDPx3NAtNrin3DgmCwM8Bjp52Kk4VD4G3zojKFyHdBZEx6rMCyS28u0Dv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnuYZ+26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D94606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnuYZ+26
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590B51F00A04;
	Tue,  8 Dec 2026 21:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763658;
	bh=H8LkKppMGPIwKZXPvZmvIINE0w3TnhG2AJbZMe0vJxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AnuYZ+267aFdGgsRyUzxNKcjG/z9+cwIrMcS9evDO3prMBK6Hpwl1Dt6Hf2rKnXHw
	 HW6TJQbprjnFEF0xzIscaPqGGcP8E4C0u4G3ZbOegzs5WRUTT/s1aqchaLfWTE82sV
	 +n1dMVvRAnTOIWQ7l0b9bqOyNP591SrqOB6q7CqiVVkUmKBC6pSbq0kG2UnTgI1LOK
	 AuyRlh7wbAyKxFxUOZW5v9cEZsI2z4lpWbLIFGBWf/wypN55vyixkec5wrgDIST5R6
	 r100T0cWw9sZ25QSbOIYzDvOb3ryCx7JDzoI1yEGzmSHppUnsIdV02lEcrTrRwl5os
	 bVZdfpOTglZuQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Florian Westphal <fw@strlen.de>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/3] net: Make skb_ext_put_mctp() idempotent
Date: Tue,  8 Dec 2026 16:00:54 -0500
Message-ID: <20261208205617.3637840-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208205617.3637840-1-sashal@kernel.org>
References: <2026120858-vengeful-cathedral-0244@gregkh>
 <20261208205617.3637840-1-sashal@kernel.org>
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
index b72d6af920a0b..c535b483aeee7 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6685,8 +6685,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6698,13 +6701,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


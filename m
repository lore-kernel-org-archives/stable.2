Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762883;
	b=nNdAHf4mioIlIGcLn75KWviLQJRB1Aie1TGTNJpUcbyuVmABTv7wgb4fW+sldUa47Vye
	 dUsSHGvYSunp5I2H6E3mW3t9FB1Eo7dl8Pyec4V8WK9FCxnrSW+WkcSqHZ25q349JEvq9
	 h89gUSj1VU04icXXIh8w2OsuF55XkqwuDaij2uWtAHTOG8hziIZgN8IXCFI6l5cBdC3fK
	 JE78H1r+DJK6kk8aTJcaKmhLL7cI+1wKqAhDqf5cWGCv8nFWdLzWpO1ELp923oYUt1eJi
	 fqTE4dqQRHGEARh1wW/tHPdcAV7WJtTG2XSyaMACZ62PWdryAYY2Jrcvq3JI5ARS7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=26242JQMgDC2o4jqMmINkKbtEAKqNOIptwTHusqD28s=;
	b=mqQOsufIfEEuYKYL03TfR84sPvPb6VTqKUNi43GQs/fPvUNBnCvtDKSYq7Ify4X4C5v9
	 qZVOM78Fyu+IZEXwJfAYzYYas3ZoDddpZHdAwyobsDn4mgBPWCO4Hn9wBM5TANP52BmVQ
	 EWWOuUAyU3Br6Rkkyk9X3/xL9EL/Cs6wpTWERFA3Wu1QuS8X9eC8MHVnP0FW/b+UNpTM5
	 fkSqOGFZ2MH3n0bgu1Qu5facrUXKBE+TWTHGWqBZNndkPOzVDxcnP+hN0XOUy1DHu6M/g
	 QdzWhTTvJe5I7bM0b3r8bVsJ5wN+Sah0/igSSBXQEeHN06Cy3cbpd8m33NFxCWaJBCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpVQoJ9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CC5606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpVQoJ9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7EA31F00A04;
	Tue,  8 Dec 2026 20:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762883;
	bh=26242JQMgDC2o4jqMmINkKbtEAKqNOIptwTHusqD28s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hpVQoJ9rmfa2baAiJjJ9atOLfbTzwXR1/XPryk7NfX8/nQoWufMeernc1vPTW5LZB
	 TRNysuI5C7pEG7SoYLq9MK4pdO6K9sDHrDdV//5cFAlHZcR+CQY+l0AaMNZ6VtPEyw
	 YQrzO/EKzucdORHtdffxCyX+W/y5hnSIA/m2atzw0mKPVZkNbVj8dk+bqjhctXz89r
	 R1IY7bivLYcN3kncOFNCkKMwccOGZIxSaZd7I0vumsg9FNJJvi+X0evrF/FBMeWaRZ
	 spcU+dWSVFt5v6aO+Zsp+u7jF4rZjXj/5T8OLW8aKlOgCXetwDR8s90AQAIw4HRTAj
	 uQlyLfbRUNjEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Florian Westphal <fw@strlen.de>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/3] net: Make skb_ext_put_mctp() idempotent
Date: Tue,  8 Dec 2026 15:47:59 -0500
Message-ID: <20261208204316.3629894-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208204316.3629894-1-sashal@kernel.org>
References: <2026120857-lumping-backfire-50d9@gregkh>
 <20261208204316.3629894-1-sashal@kernel.org>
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
index d38b1b7fefbe7..fea0e6a131fdd 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6879,8 +6879,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6892,13 +6895,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


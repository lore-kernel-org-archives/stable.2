Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762103;
	b=GV2oqCitgerGWK8+ePAMCEHrRVTWq+QaCc+6dtCPiQkoOyQFFubkeEn7uddAs/DML+Kx
	 uBkEkdYQfpfw4dMb98Yj+Q9TK3W/8i2+ynsnJaKw/Jzu0Lwf/unbsQvj3fyR6guSo8BpM
	 cEKqP2wlYToqCWgGej1To8ipP4FL19RB5PMt0X8NAZ7THpmWlKiJhhFAoqCtiblBFTCpf
	 v63UJhtYIkl+k/MVypBiuHbyjPdZ+jgbD+Sv43B9uIP7hqZDUPSEyPAV44YCkckpzNN+N
	 DqsAyi4UvGD7ULsgMgE/hRSMi4Z9Xu9MuvXtSine5tUhafcBUI6+4gpmKiqwG01hl5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f5WS2zqtDC/mA1+XF7yHPSu7jH64DuEfmBVzb5Mbzj8=;
	b=DZzECp6o5oz9/ZkhMNGbm2BFl94ZoacuNelOMTd8GBulbCKF6zJyLN1H1GoSg/aa8HZD
	 kSM6pQGDlBYKVzeM1fojXr/EQqOHVxQeFbV5dOz5TwGEkOhG9RfBBktbRZfDp44lBxPfv
	 eAJKp/iaMlT63nUwvtUQZ3PbevSUthrhfuxotMZ0DRuCpbd+BuDT++8AkT2P2kgG3fMpB
	 KsqZHkDSLtHxcxz/Nvkaqv9bhnlQDGy29rC+dm07W7Pwjf9thPHhk0M8d2uSbv4TRk2eK
	 sQ36VfNDrNFfXfoSmxCfZHqPg1BnkQG1DNn7ifCUGSEp6d3LHHyWoQAfGVClDcHK0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdmnIyoH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F0F606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdmnIyoH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832EA1F00936;
	Tue,  8 Dec 2026 20:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762103;
	bh=f5WS2zqtDC/mA1+XF7yHPSu7jH64DuEfmBVzb5Mbzj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZdmnIyoHlsKu5IY4xSIFnzEA3GONaOdj6NJ6qvt+k54aerpAsetn7HcUGWmC4IOZ1
	 2cwebC17VibJ2Zp3vYPbMw88Ku5HNg6CG1yC4oDLPzSQbGfHpiQG1vGNENfqT5cHPR
	 wd7OvBkiiYjUH7ZtzogkXUMqlMFNavyV0MuAlLCym9KSuyDb586dEAVoO7IRbvTzME
	 xIFVsa3rhG0GV58YZN1bCR0Gh2sSu+rPglLi/NB8016Dc9IZs8haiXU9o5nOguXUA2
	 WQfu065xbQ4wCoe4noBS/9ob2VLt7ayd14VVGNTBBTw7D0ZhhsbT77gkXktb1jDAXn
	 yEpC2V+yp/Fwg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Florian Westphal <fw@strlen.de>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/3] net: Make skb_ext_put_mctp() idempotent
Date: Tue,  8 Dec 2026 15:34:58 -0500
Message-ID: <20261208203002.3621745-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203002.3621745-1-sashal@kernel.org>
References: <2026120857-contently-moaner-505a@gregkh>
 <20261208203002.3621745-1-sashal@kernel.org>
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
index d746081a2948a..228fade97019f 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7209,8 +7209,11 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -7222,13 +7225,20 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


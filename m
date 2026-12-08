Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760022;
	b=UFru10lahrE2D3S9sklhR6kkjyWMcKUMfE3Oehdk2ojjYAR96GPg+y885NIxxDdm9rG6
	 Ap8YEDZB7fc+WLUgUdh4AAqD/S+x82Q4yMP+QFSpSNSXRHljVwNo0rydJOzuyj+Wq3Yo3
	 VAuRINlgT3y8VCJlo+9CQGJO9hdWHHHcWz0v7rKnpjSKucWlkZAoLJj386y2FAUciIpO9
	 4nnWkUKLgC45WhTJgHH4rD0/Bnrl1NKLerKilyJfnj9QSz5vc1zQQuUlVj9tRK5TRW48G
	 WKyuwXkE4WVRQ4PuBlgl0KVKIC2blao8mJZ1wUmNx/u0mmtNU47FwP9huUIY8kOgRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mwyEZzGtkaN9hJqO1pK62iNIfZ2Hi4cYE8VA6QvNkO0=;
	b=P6BZ//sp46F/GdxhiTFiGKuW3h8+HXjN9mGYvYp0Ijf0qczSvC/6QayW/j93i/wUlEYv
	 lC2LkCH8PHV8/WUutbyWWPOgw8IvDqaqOtIxXAJUKLnvueQ00PmrjCE3BGQtJDM7vnorA
	 GCxpCl9vpH1KODMg2VquXAHje3P7r/jsNlBnPtv3UQHrllOpoRQyLjdsmML5EZVrgLcVA
	 RFo2avDNR31IgiY+mbc8Ijx+mqM5Qhx2D4aSLLHjDLzpOVhj+Koc7XZfA8h0Zpz8LIJUZ
	 fbwoAvRkxTaDktlaBOvLTtLRJHhJeYFBk1lRU85RUfYQ/SjihT8UuI/Gt/1yqfs0SqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nonWfCjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01348606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nonWfCjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C12E1F0092B;
	Tue,  8 Dec 2026 20:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760021;
	bh=mwyEZzGtkaN9hJqO1pK62iNIfZ2Hi4cYE8VA6QvNkO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nonWfCjfKUzMxqD+cJ7IV2u/bdkRrlh7CQD+athljcGC7oVMfabRYKYQwrmkJy50O
	 np1HZ+HlSQg9dhMz/VthBraJr4vFxBa5TgPAe1Jj/wttZ+s0sdMq0cYTK9u0UQgInz
	 6FiWZGUNXJ9k8ypedivUpXpdMhe8X538wthmxTQlHjeD9gBYwyhkzqt+XziHvkKAd2
	 Vr+o2xtJMKZNKmsT5v6EMJ7lU41ang7R8vpOGGX8LHgUxEW5jYaI7IGD38dM8LKY4z
	 oOAW+N4z1CBbhx+7/pr3S4Vfor/ge1CicR45GVkhzhdLvzUk8Ytjsfv4PAjXkxf2r8
	 Jye+oaPWfB0vg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/3] net: Make skb_ext_put_sp() idempotent
Date: Tue,  8 Dec 2026 15:00:17 -0500
Message-ID: <20261208195403.3595605-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120855-dingbat-docile-7e80@gregkh>
References: <2026120855-dingbat-docile-7e80@gregkh>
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
index 12a5391937b50..c7856a1692175 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7367,8 +7367,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -7391,10 +7395,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


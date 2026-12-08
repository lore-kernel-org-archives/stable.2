Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763657;
	b=CSLg+cEjo8VWdnqGQ+FSBqL76RtKAn2cvZls0vaPxMGKaVnfFyycFJOXUzdYRUlDtBRA
	 ahUPwebApyE5N7f7NxFtu9GdodF31EPKscrOFhPMntoJKe1FAu4DRwjKWvkh4NR+Tztkr
	 YkOFu5VgH1KB0FOOl+pq/kaexYWB+ojThfo5SCvFKfULR8mEaIwXaZVSwKsHhbFtIksNs
	 dF8IECoNU7wG+3/ukpe7Y4GCEul4tgHTW95ZG/Ek08hY7eoYX7dIC+4qz+rErvmfeSWY7
	 MijiVfTZm3u+qbN/2DS5awoYTGZk9enN+Wu+FoMq9D6W7ItDVskYzcQFHhcMhIFeUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W+GOcIdzN4rACYGzVwU6me1fFR+MB7S55UcMnpt3HvQ=;
	b=FF+4SJ/OFBxU5swfOkLArW9NTAH8fHiAwb9jGhIsGZRvsx1aKqVLwUpkEAp0eqyD5OiV
	 aLkSYm8r8eo3z1lOK9nZsNdhW/QSh42p5JamWgkOFVuS8rkXZ/CdJIe5Qt3sVq/I70lCp
	 WWVlpLCXkrxu7rtFdoEJMDeMYg0f0KAamSN42WGVICQsLOuVT5To7A8c5V8yXh2xRJjwI
	 wC1zMGiCuAL6qA4ufY9DmK3N87x4ZtL4qyQoK9B1rN4fac647/afzzq1mJJRYnOhy0+wU
	 O7GxAW/ohpXf0ZtwUxoNpAbA5hMDseHDmc0soG91g7Vc2zj7bL5dxO5vC5csmop3Rdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4r+JHRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF0B606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4r+JHRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF2E1F0092B;
	Tue,  8 Dec 2026 21:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763657;
	bh=W+GOcIdzN4rACYGzVwU6me1fFR+MB7S55UcMnpt3HvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i4r+JHRvPv39cJiBPZkA1/MbQVkLdsYV3qDhItJ7GjlLswAgP5IgzM61Cddw/uyJ1
	 LbdWBOSjfitDauzqoC2YAjLj83n/Z6Fvtu/q9PByp7E3JPRe6VhvVLHtqijPzsiIy4
	 ww5mqnKrk4iVC3SO0/2wjjMN/yY6bx3F4Xv0gQIg1HUhd7v2ilEac21H5E5yzfeTLX
	 y7efSK9csXLGU/D4nGWEVURJ4w8g7rmGuT6bcCArE0dIXIDvrmBBGsBEGKmsl2EWG9
	 wvZSr+eye8CsSy8IjaJfdhhyDn64Is7nVH480a22uvSrtFhXQaixwaHHS9xZ+E1tbt
	 zZTw8A4mASUzA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/3] net: Make skb_ext_put_sp() idempotent
Date: Tue,  8 Dec 2026 16:00:53 -0500
Message-ID: <20261208205617.3637840-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120858-vengeful-cathedral-0244@gregkh>
References: <2026120858-vengeful-cathedral-0244@gregkh>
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
index 423b329161df2..b72d6af920a0b 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6673,8 +6673,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6697,10 +6701,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


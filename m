Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762882;
	b=UoYXnfhmpj5hBwxVJWxHfhHdz+zkAf4KA8vCmfobk2hbIK6Iy8OLNIoU4EocBHB3UVVg
	 mFjA5aMw2Y0EjmY/sNEA71pLQURL9AHr1KdI8hqcKJZTbSpERgFEOWxJ79EDnXAkhlnXP
	 iQQq5wUb3SCUjFt5K08qKrtfWldd84/fHeIHxM01sSY4xlivvBHNhKEEpGfrdaHYOO8S4
	 paVyyzdAfnegeZ5kV0xvJ9A+xK1i1rplALTEJOQ0J+cQBlg1Q8LeZ6zPra7SAqa4pN1Jd
	 Qk2gYavT2j6yN8qzvfxEP3C70nm5WHc5jMfqCkGpzqrJJ/m2D71QYJAv2lsQP1FIFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZIPL/gNh6nFfmCLCMb9/jxQnhg0EX7huzZ3kmyfCLNg=;
	b=qD9oUZV0k2fDSfm4jwYUES/vGkVgIP/BpDPvIl5pZek6PkfIG2giRXwZWVvsXBMaOPm/
	 dbf9OkO4PV5JAxe1J31tWFfThBvAiWktu+LQMhnQAF2jlRx2PmmCSlFcrQO+/JsxizVv9
	 PLpQGSwZjUjoCWx/kL6A5+AQE3LDLyfXLRRlfe6EZkpLhbzbkJdmwS4KReRi5ZfFFfgjG
	 ao3wAEro2xXYCxHd4PrgBRqHpTa8adiwMmcwPJgQDwcl8pq5bAmtvG0/OuBTUKqL3LcPr
	 cE9qZgcpdwertJZVSQb4Z2vnLr1YhQKvRFytVXgKiagZTMne8llop42U6X0Yba/23iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyJhr6U4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA9B606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyJhr6U4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4C81F0092B;
	Tue,  8 Dec 2026 20:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762882;
	bh=ZIPL/gNh6nFfmCLCMb9/jxQnhg0EX7huzZ3kmyfCLNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cyJhr6U415puAcos2t0kukfkGiJLN07Vq2B3b/YDax+bKdUBWlafhdmf7hqCy0rqS
	 3D2U3jK1Tm/ZJNqUB23j2SKxxBc8ua5sraQHdNK/N6cs9xypYxv2YM2Pah6HacYpMc
	 FFkS8rML4tRk0rgON15tAL7jWWZZj6nOoZC49UoTqp1s7dvVNC5kwOOUXJippQf0GS
	 7fMWp7OCiTLmFI6Vh3jIRRDjrUrLwgV09MPdkxxzxC145V5AiEdNx7WAQkJyBp8iR/
	 LSBD/UwP9t2vocvyGwdUgjizH22+Uh2zp9dMdKH5V++pjQ3y9PFWrciYTmAAUO0Y0Z
	 sPMgLCUtcPlpg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/3] net: Make skb_ext_put_sp() idempotent
Date: Tue,  8 Dec 2026 15:47:58 -0500
Message-ID: <20261208204316.3629894-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120857-lumping-backfire-50d9@gregkh>
References: <2026120857-lumping-backfire-50d9@gregkh>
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
index 457485cdaff07..d38b1b7fefbe7 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6867,8 +6867,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -6891,10 +6895,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


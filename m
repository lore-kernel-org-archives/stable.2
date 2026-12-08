Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762102;
	b=oe1V2WvmvcLNQbO+R+v5PaSQpr+k6GRHwnYC+l6MJvaX+g1BP4YdvV9dnn/2CXpLNtfs
	 /IsS2j8+L2yjcuVw6tvLZafSDj1QXz6/NghnfXuEaboRzVuaLmmpQWNYtp06XCwN4XnHI
	 piZPdQ8BPWjSW2lQ6qMUW8P/1yHcT2J9qW0CWOz/DFFLimarsF9mLAmhMpl8yT3dqv+zK
	 exMdwKnfVTZJ5h3NoMaYBIzr5+hNpW1/v8Z5y1ZDOuK7VST+OuBYEcg/Ljoc+IB0Vcuol
	 FuhsIj7iccgUDeTurMVmdXEzVMCvJKJBLJKZEfFQCSlYvh09Qn+esizBoVEWB59vgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=guuVp1b4WP1wPQFnpctQsOI2AxLIJROD9xyF3gcOGKM=;
	b=LEnxsB/ueD2dGTvaDCu9xvJVp0760DK7OuhIWYntXwDRr2L5skErbrfJFvW9DlZGMX33
	 9bS3xUVwY+bM/aGAyfChD/z/oAnY0e46b07SMLetPGBQMBp/ZcD7+SfRQ3vHIfEK/JO8+
	 aLzQFfGIOxigbiQugabO6oxh0Wsd7xvsWJWUD7Rq3bI24aswRHgYElapvG0+W37alPewp
	 OwG3xE9dKBWMbGAEt/OolAnf3prhlXrDHyF337JXCjxqrX+FoH0ezi5qbW1lzagVeNAuw
	 q1WbhTwtQ1OYlcLxVLNIPB8eLF610KnULuRT2cgS6p+gdBtYxeTiveVxoPa4/AOPEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MYnc3A/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61266606A6AA
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 20:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYnc3A/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A886E1F00A06;
	Tue,  8 Dec 2026 20:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762102;
	bh=guuVp1b4WP1wPQFnpctQsOI2AxLIJROD9xyF3gcOGKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MYnc3A/6CKeE26Kdc5H1NGAcUcFO2/ISaeCut0292yw9AES3f22JJ9YgSaOXO0jf7
	 ds3BBLATAkFhHqOUiSUgwXNhvnlDJjxCQc2Wu77wn3JD01VSMiXVhYWPfMJdWHtbN3
	 u/kFZJW2WV4siiRK0un60WNhrwz59Z5dY1l2PIh5u8vkQN4bTk0yib9JQCenqEzFcF
	 m+8WtMK6e/AgTD1/V9c55FoX5634Bi73hkKIuYdHQd1XOOQVB76rTTf1n0hMC5VpOF
	 l1RhwCY21avuWte9uDFo/4leZh0eS87i3dG45ruRtxBYT8PpsRconxHJqGH6OoqbKr
	 z0dRKwPaPswVg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jakub Sitnicki <jakub@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/3] net: Make skb_ext_put_sp() idempotent
Date: Tue,  8 Dec 2026 15:34:57 -0500
Message-ID: <20261208203002.3621745-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120857-contently-moaner-505a@gregkh>
References: <2026120857-contently-moaner-505a@gregkh>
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
index 8458711360b77..d746081a2948a 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7197,8 +7197,12 @@ static void skb_ext_put_sp(struct sec_path *sp)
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
 
@@ -7221,10 +7225,8 @@ void __skb_ext_del(struct sk_buff *skb, enum skb_ext_id id)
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


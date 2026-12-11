Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991288;
	b=NjcjDs8XTrykNz6jPgHc3qaxnIjUyhW8whzyZpV0DEMj9672hlDvt88DAxuCNmKI7OH7
	 eg+p2lWhCiK8OrCirWqIZIUAWtw8ke0gc/YC8Coial42SBeNDWCsTLO79Erdrd41ULfUT
	 dLo3IeqwJQVx8qQZ/GJkrGJC98POSaWS+DMGds2Zjc+9aZchEb/Rf0FG+cTyxDlLjck7E
	 w9nbuA/+mmAHWb+n6h90wHo/MZQlcfBJDl1GlS9IlSyCDNJT3biB/dBd6Y/QkJgEFQdcQ
	 YLzzOdsHuDT5Rz86SLq+tYdqbxmYWR1gZAZROkOazAzmnZM8cZBg/GhYtn7zw0Mcuzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3x+OlfKqKfFftyhi9V/b5HFwJHHTI/SvCfYk61UqxxM=;
	b=07oLiVw8ETQ5D3a9Brq3HPqhT4aSZy4NtrNa0JXlpsOtW0N+Tggy6IYrfID0j0l7FvCQ
	 dDbe/EAIH5idq1svEf9da1Fe2cxbPWPtyGz+wsKHqp62eKwP5XWygXUQX2Mhiefujte3q
	 UPON26WFR1m3NbkPzTk4ZuDAOvFq7cHaxzkekBNoQVEH0fTfmRASSJ1miPnFQs83P8j5h
	 j9Yd+BHKc2GMUuThgJk5hxcdupydl6TENcqaT5i75SHh/ZFcwatQxwjrnn/V3HJOXu6CK
	 4YjMh7+Ds8qnD2/yyfKZVAsUMoa9Cn6u0UcVFl1zF6/EIJYIeQtZF4vLiofltYXlVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bd4v/x0p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A831606A339;
	Fri, 11 Dec 2026 12:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bd4v/x0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932D11F0092B;
	Fri, 11 Dec 2026 12:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991287;
	bh=3x+OlfKqKfFftyhi9V/b5HFwJHHTI/SvCfYk61UqxxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bd4v/x0pClhHfjSiv3UA3AsXKmBr8JZnDwg17hrLDJRTmMYc8Fp+Rt0hQgoY+9TjL
	 Ljd7hmasvEngzZtvKnjOiQVSG4CYc8Uii5b0esnW7A4E4dOLEM0XT97U8R83YWT2uY
	 zf5zjC1YOW3Jb1fEji/Q/j/Nwzzj10Y0h4/FOLy+VRfTdd+74uKlgvhZre6fAH1+YL
	 lchf3CinuqzfrRaGX2ILtiFGI6XnLQDgJ+pYyD6YKaTgnxPHD4HjaALz0HW4DbYqhW
	 Sgm9TDu5Zkh+UQrBRaZ/qjfFCRJH6oYByQIeUXrcZmGBcg9bC9btxC6Ji++KEceRo8
	 Lrt19GW/33SfQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] nfc: llcp: Protect local tx_queue walk in nfc_llcp_socket_purge()
Date: Fri, 11 Dec 2026 12:13:24 +0000
Message-ID: <20261211121434.3632213-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211121434.3632213-1-lee@kernel.org>
References: <20261211121434.3632213-1-lee@kernel.org>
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

nfc_llcp_socket_purge() walks local->tx_queue via skb_queue_walk_safe()
without holding local->tx_queue.lock.  A concurrent skb_dequeue() or
skb_queue_purge() on the same queue can unlink and free skbs during the
walk, leading to a use-after-free or double-free.

Hold local->tx_queue.lock across the walk, move matching skbs onto a
local list via __skb_unlink() and __skb_queue_tail(), and purge the
local list after releasing the lock.

Fixes: f31652a58bee ("NFC: Purge LLCP socket Tx queues when being disconnected")
Closes: https://sashiko.dev/#/bug/linux-58c68410-d966-4f27-b7e8-716fe3a1a026
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/nfc/llcp_core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817007cf..0f65595e94f3 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -47,7 +47,9 @@ void nfc_llcp_socket_remote_param_init(struct nfc_llcp_sock *sock)
 static void nfc_llcp_socket_purge(struct nfc_llcp_sock *sock)
 {
 	struct nfc_llcp_local *local = sock->local;
+	struct sk_buff_head purge_list;
 	struct sk_buff *s, *tmp;
+	unsigned long flags;
 
 	skb_queue_purge(&sock->tx_queue);
 	skb_queue_purge(&sock->tx_pending_queue);
@@ -55,14 +57,20 @@ static void nfc_llcp_socket_purge(struct nfc_llcp_sock *sock)
 	if (local == NULL)
 		return;
 
+	__skb_queue_head_init(&purge_list);
+
 	/* Search for local pending SKBs that are related to this socket */
+	spin_lock_irqsave(&local->tx_queue.lock, flags);
 	skb_queue_walk_safe(&local->tx_queue, s, tmp) {
 		if (s->sk != &sock->sk)
 			continue;
 
-		skb_unlink(s, &local->tx_queue);
-		kfree_skb(s);
+		__skb_unlink(s, &local->tx_queue);
+		__skb_queue_tail(&purge_list, s);
 	}
+	spin_unlock_irqrestore(&local->tx_queue.lock, flags);
+
+	__skb_queue_purge(&purge_list);
 }
 
 static struct sock *nfc_llcp_sock_list_pop(struct llcp_sock_list *l)
-- 
2.56.1.987.g2ec0ab4260-goog


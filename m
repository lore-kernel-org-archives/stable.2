Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991295;
	b=4PcfhA4AHZUTCC2lm668QV//EM1IeDzC67QOYmPAgIO8l6Atu8P+puAuxJJyahNA5GWw
	 pzuSoOKjBCHIQkbnHKvcKAlaxCoTnxHFl3XsUADszzW6GU8DU8YnnV6wAdxWGII7Q/Qgz
	 Dqd4wFOCay0+Xwja7LH/K4WnE50DmCo67yBhAkQUOk3/vur6UYZMaU+5cAInfFiX9MzKc
	 g44ysWe5b6n1CZxVF0ggTLW9+zJ07BzQxbF0+sswNNjO5vx5HYfdyd/O6LiI5+Y5yF7cd
	 UZ3ydSArEsRqzbHoXOQ2ntszSMzILeue0f4O7tIKwZ+G9hikdvT5AUG++ln1vAO6G7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J0UB/1ycmdGQx9AZgDdW8ghRCFIAl/D7m6lj5dNm62o=;
	b=B5eeJJLKmTXCutbdWW2x7bWIaagIy4EN01ICnhUrZjU7vwnp/gBOiLIWC4o7Wbss5p0K
	 6yh+wXD+ZEnFbdobWQnyxO3ewwpZbCGVEEVajRTNZDMRLJjR13sOm9ZUjvah5KhxHf2H5
	 MhBpnOJcmdy8f1nrgEe5N8j6ALqMg1qDC13DxuOyWMdPmvHR1SnE86KeQ8BfBnBUa6c4I
	 Enoq6hivC0WqSALNtn9mA2zDux4udFf7Cuc+dv7TQz28iFHnM/GBdhdyCl8WUorAKb8EU
	 ObPZ4vrmZwv4ki+IMqMBkKiZRB9p9Xkvt57gHsMPfcGmflK0EQxPHRXIKDdwPcyPr1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXEDW1cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AD3606A338;
	Fri, 11 Dec 2026 12:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXEDW1cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1FA1F00A06;
	Fri, 11 Dec 2026 12:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991294;
	bh=J0UB/1ycmdGQx9AZgDdW8ghRCFIAl/D7m6lj5dNm62o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXEDW1cxKfblzI5KRsQD7xLFmGYDKhmZSdF2majgx8+owLKwT9GXX06voRNnWE7pP
	 yM50wKtW2PcaJ3ytN9RoSWXKE5ClyekeOosgks69x+pevxo+uC4pKeE1BfZj+1dN05
	 cP2ll3wSVwNJbBCy4GheGBARgGhuhLV2py+Q7WYCBO4nW+QM7Bdfew+H8Hfp08X6RO
	 j6eyWP9Bv8ZIV96hfUVSNGEmv/FCIDdFK9J3QrLVTlKHxtG53na/gZGZEEkGeCSsZv
	 ph4QTaEOEU9ywMWsCl5jGOxAs1K158c82+E73c8LId6fCBQLnKFcI+cyqQ08tiEHvv
	 xajikoH8Ch6RA==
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
Subject: [PATCH 02/10] nfc: llcp: Clone received skb before queueing to socket
Date: Fri, 11 Dec 2026 12:13:25 +0000
Message-ID: <20261211121434.3632213-3-lee@kernel.org>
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

Both nfc_llcp_recv_ui() and nfc_llcp_recv_hdlc() queue the caller-owned
skb directly via sock_queue_rcv_skb() and then call skb_get(skb).  This
causes two use-after-free bugs:

  1. A concurrent reader can dequeue and free the skb from the socket
     receive queue before skb_get(skb) runs.
  2. The caller retains a second reference to the socket-owned skb
     until after nfc_llcp_sock_put(), allowing the socket to be
     destroyed while skb->destructor still references it.

Clone the skb with skb_clone() before passing the clone to
sock_queue_rcv_skb(), freeing the clone if queueing fails and leaving
the caller's original skb unattached to the socket.

Fixes: 968272bf0087 ("NFC: Handle LLCP UI frames")
Fixes: 1727cf937401 ("NFC: llcp: Fix Rx memory leak")
Closes: https://sashiko.dev/#/bug/linux-58c6b138-9554-42fa-9067-c5d9f965cd7e
Closes: https://sashiko.dev/#/bug/linux-a94fd20d-3346-488f-a2cc-a714a51b127d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/nfc/llcp_core.c | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 0f65595e94f3..45660f3767ce 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -912,6 +912,7 @@ static void nfc_llcp_recv_ui(struct nfc_llcp_local *local,
 {
 	struct nfc_llcp_sock *llcp_sock;
 	struct nfc_llcp_ui_cb *ui_cb;
+	struct sk_buff *cskb;
 	u8 dsap, ssap;
 
 	dsap = nfc_llcp_dsap(skb);
@@ -930,14 +931,12 @@ static void nfc_llcp_recv_ui(struct nfc_llcp_local *local,
 
 	/* There is no sequence with UI frames */
 	skb_pull(skb, LLCP_HEADER_SIZE);
-	if (!sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
-		/*
-		 * UI frames will be freed from the socket layer, so we
-		 * need to keep them alive until someone receives them.
-		 */
-		skb_get(skb);
-	} else {
-		pr_err("Receive queue is full\n");
+	cskb = skb_clone(skb, GFP_KERNEL);
+	if (cskb) {
+		if (sock_queue_rcv_skb(&llcp_sock->sk, cskb)) {
+			pr_err("Receive queue is full\n");
+			kfree_skb(cskb);
+		}
 	}
 
 	nfc_llcp_sock_put(llcp_sock);
@@ -1136,6 +1135,8 @@ static void nfc_llcp_recv_hdlc(struct nfc_llcp_local *local,
 
 	/* Pass the payload upstream */
 	if (ptype == LLCP_PDU_I) {
+		struct sk_buff *cskb;
+
 		pr_debug("I frame, queueing on %p\n", &llcp_sock->sk);
 
 		if (ns == llcp_sock->recv_n)
@@ -1144,14 +1145,12 @@ static void nfc_llcp_recv_hdlc(struct nfc_llcp_local *local,
 			pr_err("Received out of sequence I PDU\n");
 
 		skb_pull(skb, LLCP_HEADER_SIZE + LLCP_SEQUENCE_SIZE);
-		if (!sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
-			/*
-			 * I frames will be freed from the socket layer, so we
-			 * need to keep them alive until someone receives them.
-			 */
-			skb_get(skb);
-		} else {
-			pr_err("Receive queue is full\n");
+		cskb = skb_clone(skb, GFP_KERNEL);
+		if (cskb) {
+			if (sock_queue_rcv_skb(&llcp_sock->sk, cskb)) {
+				pr_err("Receive queue is full\n");
+				kfree_skb(cskb);
+			}
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog


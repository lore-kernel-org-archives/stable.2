Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991362;
	b=2FQ4IkQ/CqZvI7Jpfv4rO+7GKws6nNRIGK9ScDh25AbC+9WZ8kN7i7P+X028rrMH/lBh
	 jRVI7q4V/Ywt8uciV6wyIwXiNeekkTwHCOIZueElaOLpodYf5JlPeFhzT2UKHT2LobPKN
	 s16HFyMlCW8N7kKjL6g+TRDlwD4fm1psGhM/gtFaV4NZrIp+ct9mH2+3PaF89SqPAAG64
	 6Yx8vsT8yomow9QJEE2W2EKzp7Nx/1LVQubwWHUK/4+yDFKTH+P7nZCK9+goUbA1V+Hw8
	 em++7C3Cm8bq91roGA8OU0nUxOR/gc0UNLA2HZxqB0rZ3iYXl7CepH+bm7jrFlx2y/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HnD2lFK4y88oNaQiB8mGXURX5GJXyExbjhTe2SKFJt0=;
	b=kwQkY30dMtZSqYWotREH2sel3tE2fiCeoOtxCg7G2DUQCoVaAQjIs2InsIKbUKvDLTIu
	 DYdCH+8Ep9DBaodUylCsjD+SbKxSbhSHsDNgBp77ABXWsPiA1logY8SZ+Chw8Pr1CqO2I
	 JtqT8KKu1JBbGAKO4rox0OLVEmAB8WjVGdF+TVTD/Cigt76ej2b5P4ZLeXNUXHaqcWUbQ
	 Dm98dcjxdV14RrfVsiTxF91UpN+2ZPG5fdiGNzsJpubpXr5UK3SsXr9zIT2q4Fqe3Oi3E
	 WUk+7SmgmxD42k2F+jcGdqtrkILLp+Pr6eKQoktdKqe0oTCEY/B7CqcoSPNs4K3JMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV2ulK68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55318606A331;
	Fri, 11 Dec 2026 12:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV2ulK68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E8D1F00A07;
	Fri, 11 Dec 2026 12:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991361;
	bh=HnD2lFK4y88oNaQiB8mGXURX5GJXyExbjhTe2SKFJt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hV2ulK68jq6W9LWiq2mkXz4lp7JY73upirQw5Xs0xPvHQtLttcBDcXrsiwWlfg5rY
	 2B48Fd8kzwSvUReN2mogxBL5WB+QkIzJlbcfKRzc0GBUv+CzXIJIcBb6137Akj4hp3
	 +YK1bspxABL+wUogyci81Y9uBuKnHB0HZQmrk/P0fNgu2WgRz2KFZU+TivJb/kQR1o
	 Qs5epyHHobUk0G+mRMC5DgzS0IL0vuAVFOdn5onb1k6eqxCYkv1qvETTckM1iV0JQh
	 J1BAJ7VJj7E6nu9asrvlOjDNd1/wYA2T6krBstkN0uUqhk7zzBNQIRVn1zZK/FT+pz
	 AWrNXgL5CzMjQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilan Elias <ilane@ti.com>,
	"John W. Linville" <linville@tuxdriver.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] nfc: nci: Reject zero max_pkt_payload_len in nci_queue_tx_data_frags()
Date: Fri, 11 Dec 2026 12:13:33 +0000
Message-ID: <20261211121434.3632213-11-lee@kernel.org>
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

If an NFC controller reports a zero maximum packet payload length for a
connection, nci_queue_tx_data_frags() computes frag_len as 0 and loops
indefinitely while allocating GFP_ATOMIC skbs until memory is
exhausted.

Snapshot conn_info->max_pkt_payload_len with READ_ONCE() before
entering the fragmentation loop, fail with -EPROTO if it is zero, and
reuse the local value across iterations so a concurrent notification
cannot zero it mid-loop.

Fixes: 6a2968aaf50c ("NFC: basic NCI protocol implementation")
Closes: https://sashiko.dev/#/bug/linux-3ed34400-2574-46fd-8d7f-2380cb951749
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/nfc/nci/data.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
index 4253edea5c8d..369fd133f6a3 100644
--- a/net/nfc/nci/data.c
+++ b/net/nfc/nci/data.c
@@ -105,6 +105,7 @@ static int nci_queue_tx_data_frags(struct nci_dev *ndev,
 	struct sk_buff *skb_frag;
 	int frag_len;
 	int rc = 0;
+	u8 max_pkt_payload_len;
 
 	pr_debug("conn_id 0x%x, total_len %d\n", conn_id, total_len);
 
@@ -114,11 +115,16 @@ static int nci_queue_tx_data_frags(struct nci_dev *ndev,
 		goto exit;
 	}
 
+	max_pkt_payload_len = READ_ONCE(conn_info->max_pkt_payload_len);
+	if (!max_pkt_payload_len) {
+		rc = -EPROTO;
+		goto exit;
+	}
+
 	__skb_queue_head_init(&frags_q);
 
 	while (total_len) {
-		frag_len =
-			min_t(int, total_len, conn_info->max_pkt_payload_len);
+		frag_len = min_t(int, total_len, max_pkt_payload_len);
 
 		skb_frag = nci_skb_alloc(ndev,
 					 (NCI_DATA_HDR_SIZE + frag_len),
-- 
2.56.1.987.g2ec0ab4260-goog


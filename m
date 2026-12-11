Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991354;
	b=1o//TQ9wyl8SHC6WJ4GyUsWPnJigQ1PLruYJ6GH1M9/BHH9CgPwbiSYWRnbt3CUqQpQU
	 uBu9BAHZAnduXHnrshtorCoacCR9Ne/3xesvJRpFgL40Y73sAL6H/FhrCqg0ivxXj9ydn
	 /2s3wq7E0JNkFh3/y+mY9v5H1u1H6iKK5RtjhkH4bp0hoyG4lq5ZYlGD5HsghjwvuEeJw
	 lb9GbGxMUvJl8XC8VxFWNiUwcE4IufC5Qq2Uiggh1yr/iAqxjtQ5glnJR8Sl2Tf3bJQVj
	 zSUATp5YwhfNHbYBqgnt/h6+pD0pGVeBOx5kcdbzvzVAwa/4Zwnj/BeEeFIPR9pZLaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EWciBZHV3rUbU1xQ+G+3yXsGjWOOd2UsIsa+5wr9+sc=;
	b=lxVJvXDarJtrz90AvlPuYm/fbNnrp3mV7Cg0dZjE52Q8+fEO6yCCi0EIvKYlG6Kaqnic
	 VXg8MMhdG41wLaHgSEO6urMpRlCTkT0pnWdJWseQC/k1G/ixv8roVgD5YmktPSFpLZeV6
	 yW6/V3zg1HuOiblyVliVBR+ijiD7FtzXd+Hz959biYed+JxBsVnSqmOHVWc0gjZS44n7u
	 FddTfsJNCP9eMgUGMWBsO3rKtonZ0DCz4KbmY1FCqeHJkvinwvd9bNK6PRHCXzxK4hDOU
	 6VBYW3G03f2NLIw+wcZxisZvIl3Q2WvOmlARX+aFD1J4QFZD+bgqV3g1t4LGpgjzg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmaFuCmo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ABD606A32E;
	Fri, 11 Dec 2026 12:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmaFuCmo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F281F00A06;
	Fri, 11 Dec 2026 12:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991354;
	bh=EWciBZHV3rUbU1xQ+G+3yXsGjWOOd2UsIsa+5wr9+sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SmaFuCmoCuNW9rLQaJxvMTCRuubipfAkDCqIxoHp8dqrWtiIOHfpQwEwacFddpqlR
	 TAg5cyBdUeYr9rQJ3ujfGL3k13JojHo+EDCVG363ezLCFwkgUzwxBsH0+I9DmZBfgU
	 ZhsNps8VG952FIvFCVbId6W0DeIJP09wfLJlLbn4GjlqRAHTUDtrfDIc4XqBC09BZ6
	 ODGNKE3QLIONH7oIB8wUjWRTXd/ZjJKZWVkNt6BZz8+1wdcP4S8xnQgQsb2XkoaeZ9
	 E2e88/h5m3dwjBZGSApfdGubx4wxnYDTMeTd6ERpnsVO1e/T6AOWo6YKtm1ZQwSjHF
	 EYOGWbwKnuswQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yun Zhou <yun.zhou@windriver.com>,
	Ilan Elias <ilane@ti.com>,
	Christophe Ricard <christophe.ricard@gmail.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] nfc: nci: Validate skb length in nci_core_conn_create_rsp_packet()
Date: Fri, 11 Dec 2026 12:13:32 +0000
Message-ID: <20261211121434.3632213-10-lee@kernel.org>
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

nci_core_conn_create_rsp_packet() reads skb->data[0] and casts
skb->data to struct nci_core_conn_create_rsp without checking
skb_headlen(skb).  Truncated control responses from a device can
therefore cause out-of-bounds reads.

Verify that skb_headlen(skb) is at least 1 byte before reading the
status byte, and at least sizeof(*rsp) when the status is
NCI_STATUS_OK, returning NCI_STATUS_SYNTAX_ERROR otherwise.

Fixes: 736bb9577407 ("NFC: nci: Support logical connections management")
Closes: https://sashiko.dev/#/bug/linux-191ff0c4-6168-4b42-87cc-4dd6eee7a616
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/nfc/nci/rsp.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c94237f..682818d0ee76 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -304,13 +304,24 @@ static void nci_nfcee_mode_set_rsp_packet(struct nci_dev *ndev,
 static void nci_core_conn_create_rsp_packet(struct nci_dev *ndev,
 					    const struct sk_buff *skb)
 {
-	__u8 status = skb->data[0];
+	__u8 status;
 	struct nci_conn_info *conn_info = NULL;
 	const struct nci_core_conn_create_rsp *rsp;
 
+	if (skb_headlen(skb) < 1) {
+		status = NCI_STATUS_SYNTAX_ERROR;
+		goto exit;
+	}
+
+	status = skb->data[0];
 	pr_debug("status 0x%x\n", status);
 
 	if (status == NCI_STATUS_OK) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			status = NCI_STATUS_SYNTAX_ERROR;
+			goto exit;
+		}
+
 		rsp = (struct nci_core_conn_create_rsp *)skb->data;
 
 		conn_info = devm_kzalloc_obj(&ndev->nfc_dev->dev, *conn_info);
-- 
2.56.1.987.g2ec0ab4260-goog


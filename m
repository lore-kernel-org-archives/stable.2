Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560657;
	b=OTv7zdEfug0XsRBv9WHrJY3Otv7hwIDHBWfShvBTusyMA8sit8Q4wfsrVOQ9uRlekdg1
	 KNnEm3JqWmwTIO/8OwEd+Pm5BF4emvMoRT18Z5QUhEDYRY811V4KEp/ZpMqusqbZgYegG
	 OzXdNbmAR/OrSr463lXyODej402+ULTm5Q1QIbp43L5uxe5rxYFQxDAr3cP6cyMmnBFxO
	 lFWPB1PcrowcxmlzO4DzKfCLfGLIczO+GcKVtkopSA79P+O0ijpYUnk1YS3EhT1iQtF3i
	 Sl3ob0GTbxhPyRqOgoOgeGJMicUOh7XSVJ3SXyCe2dnE06R2/5OBvAdLNJhcGYM2y/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560657;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/SFOEBfdDU9UfwSr8lR2mrjE2vD6HNX7lPBH/0hVi8=;
	b=Sp2PCmOfVTxXH6VXVBlIzRnd2TC5r0jwQPnRK7wUgKyzsK59jOV5T2GnhTHKTI1LGZv+
	 LkztUSlcd2CnuefNjA41pji6pEzZu9srLKGWcmeUQ4W8asHN7MFeSvGeMukO0U8goxtP0
	 7ikgFN1yJX4JCZ3+3B8clRahmbRIn/fx2QZo1mMRi2xvMxoXweVhjI26femU1PaPtuCLu
	 9GLKGcZyslIldo7AbzDHkhTxV6ORICwyeF9Qq4R1WlhIo83aEnyK6lGitQscfXVxqg6mE
	 gXJFf2RthZx3MlKo4S701INsycIn0lI6536f/4uPaWrW0kg91Yckf6M0ktZryaJIvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=E1SlvC3e;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B75606A6BF;
	Fri, 18 Dec 2026 02:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B75606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=E1SlvC3e
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797560647; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=N/SFOEBfdDU9UfwSr8lR2mrjE2vD6HNX7lPBH/0hVi8=;
	b=E1SlvC3eNbnfiZKOxnz/m8u+BaEPjIwWXSJuokPlLQc/E6Wbq4rdA6ksf73RzKVwaej+xMheAP4MvZPTkCmhKk4kdWataZClPOVv7xif4qWcr5o+5rNQyGZWvd4L5ZsCMHO8HS+F7Kf3STdCQN4UD+G3hgggFLluMuJB60tKurE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08544483|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00641831-0.00100212-0.99258;FP=14361542726768029236|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kQZU6zL_1797560646;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQZU6zL_1797560646 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:24:07 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: =?UTF-8?q?=C5=81ukasz=20Stelmach?= <l.stelmach@samsung.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ax88796c: validate the packet length from the RX header
Date: Fri, 18 Dec 2026 10:24:06 +0800
Message-ID: <20261218022406.136649-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

ax88796c_rx_fixup() takes the packet length from the RX header and trusts
it: the only check is that it is the complement of the value in the next
header word, so a frame whose two fields agree with each other passes no
matter how large the length is.  The buffer, on the other hand, is sized
from the word count the bridge reported in P0_RCPHR, and may be much
shorter than RX_HDR1_PKT_LEN allows.

With netif_msg_pktdata() enabled, the length is then passed straight to
print_hex_dump(), which reads that many bytes out of the skb -- past the
end of the allocation when the two lengths disagree.  A malformed frame
is enough to read roughly 2 KiB of adjacent heap into the kernel log.

Reject the frame when the header length does not fit into what was
received.  Such a frame is corrupt in any case, and this also keeps the
length used by skb_pull() and pskb_trim() inside the buffer.

A userspace copy of ax88796c_rx_fixup(), given a 64-byte buffer from
P0_RCPHR and a header whose length and complement say 2047 bytes, is
reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 1
  0 bytes to the right of 64-byte region

Fixes: a97c69ba4f30 ("net: ax88796c: ASIX AX88796C SPI Ethernet Adapter Driver")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/net/ethernet/asix/ax88796c_main.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/asix/ax88796c_main.c b/drivers/net/ethernet/asix/ax88796c_main.c
index 11e8996b33d7..5f7c1902152a 100644
--- a/drivers/net/ethernet/asix/ax88796c_main.c
+++ b/drivers/net/ethernet/asix/ax88796c_main.c
@@ -469,6 +469,14 @@ ax88796c_rx_fixup(struct ax88796c_device *ax_local, struct sk_buff *rx_skb)
 	}
 
 	len = rxhdr->flags_len & RX_HDR1_PKT_LEN;
+	if (unlikely(len + sizeof(*rxhdr) > rx_skb->len)) {
+		netif_err(ax_local, rx_err, ndev,
+			  "Invalid packet length %d\n", len);
+		this_cpu_inc(ax_local->stats->rx_frame_errors);
+		kfree_skb(rx_skb);
+		return;
+	}
+
 	if (netif_msg_pktdata(ax_local)) {
 		char pfx[IFNAMSIZ + 7];
 
-- 
2.50.1


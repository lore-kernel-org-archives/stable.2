Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547408;
	b=VvsoH0ICECiimwvDaqjGCOnN1MCfzk/OtrM1S3wszxQe/ded4gImmFkq9yc2PGQNkyvS
	 iqmGujuMtOTKFY1rbWybWZYCUU6JD8djTjPFihcMCKtd9JA0ZOAsQlhALBwBeN91LqPkc
	 lBlDL3125ECub1uXoqyidT+DziHgd8EJ2RnQs7DdbMC0KmOmkvoKOlPMKhb1A8kY1Pk4k
	 LbQX4vz7Rvzs6kT98ZTTGzdqCGjhC6XwNvOU+3+Q6Q94X86hE6c5wY3vWg+l5gC+75Iu4
	 XFqiABhIv/EpuJTWnfh0PumyAz9Rw2oD/KaR4/rkAyiJ+VIbIHaWHKtRoVvMisMHZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=UA2JZF9/vnjSSxnNDVxC9vV3xsxMJue3YYiRoukd9aQ=;
	b=r6qISfadBwzF2IeE0LsSbsGLi7Ij5NG49lQhljpwDdQzizXCjLmaNalcKBGBlKqnsz1r
	 uoDhvzBhTAzihFwujZwew7bSVXO1i3F7dHnkHyu66JO1gJp/Tq3iXsWaWqY7B/acVfzIt
	 y+f0Y06w/mI6wPTwWyryNDpyTKos2T81rM/MyQJL0cJWnO2RngsCzN1z/INYsS3HshRiV
	 MeV1oP8BA39Dg8Ai8YIkm6RQI/hLulR3qprK8u04D1Ki4NAzo8dbxF8N75ezlqk/6d9fq
	 /cZYUgEBdV1efeUmKdDrrjw2mYZdtDCt98BFmPmxTZgDlkRdOCi1X34yqtvwIJ/i60w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b="du7Joy/2";
	arc=none smtp.remote-ip=188.68.63.170
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933D2606A31F;
	Tue, 29 Dec 2026 12:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=du7Joy/2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798547400; bh=GSyplexMytAvgCNNXiSJscbipf5Drs8dLc/W02sy3cU=;
	h=From:To:Cc:Subject:Date:From;
	b=du7Joy/2pjA8IVXpZ+a3xzay/ze5psk0AxR6nABQJcuR7dUjyGFaBYkcqU8sbHvYQ
	 7Rx3eZZg+njldnTAIN5H2LcVop29EozgQQQVqoW7szoCuICxnuISddyeGy7sPTw1HN
	 zLI6+Aw9BboLhsVCw64rLQZnf/xXqc1VcbMnLF5F5mQscPesF1NVYubGKAu5r5qr/N
	 JR/IW+v5yDKYIvgi9TGmnsxCwPlbnwiY+zhVuFQZbZU2St7JEjPBxGKy920weht9TU
	 aF0IYdW8N1RmfhNaM9QbQazhrC6b87xa6ILUSBDUb1VGzTofblhevhur0/TmmU0KKx
	 dR9UwDZKRsMQQ==
Received: from mors-relay8203.netcup.net (localhost [127.0.0.1])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jzCG02Mzyz8pdK;
	Tue, 29 Dec 2026 12:30:00 +0000 (UTC)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jzCFy73vVz8sZq;
	Tue, 29 Dec 2026 12:29:58 +0000 (UTC)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzCFx4bFdz8sdW;
	Tue, 29 Dec 2026 13:29:57 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 63C1180168;
	Tue, 29 Dec 2026 13:29:56 +0100 (CET)
Authentication-Results: mxe95c;
        spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Subash Abhinov Kasiviswanathan
 <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: qualcomm: rmnet: Drop packets if the checksum field
 is cut off
Date: Tue, 29 Dec 2026 13:29:49 +0100
Message-ID: <20261229-rmnet-ingress-trim-v1-1-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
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
X-PPP-Message-ID: 
 <179854739673.3093735.13648056811845779995@mxe95c.netcup.net>
X-Rspamd-Server: rspamd-worker-8402
X-Rspamd-Queue-Id: 63C1180168
X-Rspamd-Action: no action
X-NC-CID: AHJrT7kJ+37EC6EmE2FyvytYAnpmiARiadT1q2UK0A==

The ingress handler trims a packet to the length in the MAP header. It uses
skb_trim(), which leaves ip_summed at CHECKSUM_PARTIAL, even if the
checksum field is not in the packet anymore.

If such a packet is forwarded to a device without checksum offload, this
triggers a warning:

  offset (210) >= skb_headlen() (64)
  WARNING: net/core/dev.c:3700 at skb_checksum_help+0x305/0x520
  Call Trace:
   validate_xmit_skb
   __dev_queue_xmit
   ip_finish_output2
   ip_output
   ip_forward

If it is forwarded to another rmnet device with uplink checksum offload,
the hardware gets a position behind the end of the packet. An unprivileged
user can trigger the warning from a user namespace, with rmnet on top of a
tun device.

Commit 54970a2fbb67 ("net: drop bogus skb with CHECKSUM_PARTIAL and offset
beyond end of trimmed packet") fixed the same problem for the callers of
pskb_trim_rcsum(). Use this function here, too, and drop the packet if it
fails.

This was found while working on the uplink checksum of rmnet. It was
reproduced in QEMU on an unmodified x86-64 kernel with rmnet on top of a
tun device. With the fix, the packet is dropped. Packets that still contain
the checksum field are forwarded as before. Not tested with Qualcomm
hardware. The kernel selftests don't cover rmnet.

Fixes: ceed73a2cf4a ("drivers: net: ethernet: qualcomm: rmnet: Initial implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
This is independent of the fix for the uplink checksum from Minjun Choi [1].
Both patches can be applied in any order.

[1] https://lore.kernel.org/netdev/20261228121530.1107-1-sbfmt06@gmail.com/

 drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
index aa5523f4618e..3abda89a39cf 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
@@ -98,7 +98,9 @@ __rmnet_map_ingress_handler(struct sk_buff *skb,
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 	}
 
-	skb_trim(skb, len);
+	if (pskb_trim_rcsum(skb, len))
+		goto free_skb;
+
 	rmnet_deliver_skb(skb);
 	return;
 

base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.53.0


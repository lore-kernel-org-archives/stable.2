Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548531;
	b=0SMY9aIwNZybSrdnA4iqyHPcInBKHjd5dyfysuaGU/a7Y4XjnQDmaTNyqYER0hYogy5e
	 kW+08EAfsCWWz4g3pjh3v16/JVmLsl3KiACHyk6HtHXBeYyAsMCQvQF19TrYOJqDnVQiQ
	 QC+InpxvQJNbYxVPAVQugK0cjcvTBEIyHMPQp7B0LQkIVTE5M+WdsTvbFsOGpJPCawATq
	 4G+9sVRxMNRLp1akDScOlVFsELUgkXWMMa50Hau83LCAuwEOWDd3Bo6NcLy014/2PuvYt
	 lagpuGlSI6TxPYJ3f6JvoAvz7yjiTOC6G4Nakk/ymet2PXLnlGTOIVd1UhmFZNPrn1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548531;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=qH71G9d8Jcnvv2TejFT4rWIHhWP6DlNiP6cHLjKF+ts=;
	b=mJ3pOWUcfqGAIWUdhDZBZgxfd5/ebVQWPfcpZ5LWHgAIFzdKbHRg+sevF3avJMrhX/eB
	 AwzyRRAA8jCoaQPH+q+9TEhkIAvgtVoVCD2ERrXV4dMrFjYloGOV6bahgRoLEcepKE7DQ
	 cRdh+NB/dMeANzz0VDtErCg/8UKtuJ0qQ8oGqtdF7yyS32QQvnywQq8KZzPw5VEsFJHPG
	 8Xf/PK/Wedy25Mtt8BjZ5yHVVQLPLSgyN1UOCbk3lsCD2xYBBw+jT4G8tlqkMKVlRogFU
	 bmFVpO8BK13re7tFVcYM6ixGonVv2IQ3TdWcpmuf7LIHbRmvWIxdXY8gfpbPerqmJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=TFUX79gi;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B609606A330;
	Tue, 29 Dec 2026 12:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B609606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=TFUX79gi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798548528; bh=wQBM4R7t+KBbEmfqGThJgrYkuty2lxCst+CwuKxgOU0=;
	h=From:To:Cc:Subject:Date:From;
	b=TFUX79giJawLDgaV4xGnM0MtjsJSRPmppPl0nim+jBMY1k8rp86Bys7u/eQw2QQv/
	 ZPSNe1UUmn28B7SxzpHjJLJB72kepta2x9q6QbL7admz9FhFxk2OKc48fdZfV0eWdk
	 oDCubfp/QKPXKDhvrVJscl0UpE8YuCvMwsNJ6M8j6+YcidPCd86re6DODa6SFjsjHm
	 fwkPXk0x4cxMzyMQ67N6EjzJFJZ6/9d1gb+qW2PmbyI5sLS9eJKQudfmdZOCXa5iqa
	 Hhyj1bWGcgvRw5p3Zkp9kCBuFyWotCgdkUGja2Ep8sr64h22n1KIjPmmDOKgct4OfE
	 2am5awBZJmpOg==
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzCgh4znyz4PDm;
	Tue, 29 Dec 2026 13:48:48 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzCgh4DJFz4P1l;
	Tue, 29 Dec 2026 13:48:48 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzCgg2ymDz8sc6;
	Tue, 29 Dec 2026 13:48:47 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 31D3280189;
	Tue, 29 Dec 2026 13:48:42 +0100 (CET)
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
Subject: [PATCH net] net: qualcomm: rmnet: Queue the acknowledgment of a MAP
 command
Date: Tue, 29 Dec 2026 13:48:32 +0100
Message-ID: <20261229124837.393465-1-kernel@phwe.de>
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
 <179854852253.3232092.16083336056264551671@mxe95c.netcup.net>
X-Rspamd-Queue-Id: 31D3280189
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: 3VcJEt9KixYl2VrKhi9snE0ZtTZpruqNoS4hgrZpKQ==

rmnet_map_send_ack() passes the received skb to ndo_start_xmit() of the
lower device. If the driver has recorded the receive queue, the queue
mapping of the skb is still the number of this queue plus one. Drivers rely
on the core to only pass queues that exist.

If the command was received on the last of 256 queues of a tun device, this
is beyond the array of queues, and tun_net_xmit() uses an invalid pointer:

  BUG: KASAN: user-memory-access in do_raw_spin_lock+0x58/0xa0
  Write of size 4 at addr 0000010100000704 by task rmn/45
  Call Trace:
   do_raw_spin_lock+0x58/0xa0
   tun_net_xmit+0x9ef/0xd00
   rmnet_map_command+0x1e3/0x200
   rmnet_rx_handler+0x23f/0x330
   __netif_receive_skb_core.constprop.0+0x96c/0xd60

An unprivileged user can trigger this from a user namespace. If the tun
device has only one queue, the acknowledgment is sent to queue 1, which
doesn't exist, and is lost.

The modem drivers ipa, mhi_net and qmi_wwan don't record the receive queue.
The queue mapping is 0 there, and the acknowledgment is sent.

Use dev_queue_xmit(), which selects a valid queue. The acknowledgment now
goes through the qdisc of the lower device. It waits there if the device is
stopped or busy, and can be dropped if the queue is full. Clear the state
from the receive path that has a different meaning for transmission. Set
the network header, since packet sockets on the lower device expect it.

This was discovered by manual code inspection. It was reproduced in QEMU on
an unmodified x86-64 kernel with rmnet on top of a tun device. With the
fix, commands from the last of 256 queues and from the only queue are
acknowledged. Not tested with Qualcomm hardware. The kernel selftests don't
cover rmnet.

Fixes: ceed73a2cf4a ("drivers: net: ethernet: qualcomm: rmnet: Initial implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Philipp Weber <kernel@phwe.de>
---
Tested with KASAN and lockdep, as an unprivileged user in a user namespace.

A reproducer is available on request.

 drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
index d334727e1f52..22f95807aa41 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
@@ -52,7 +52,6 @@ static void rmnet_map_send_ack(struct sk_buff *skb,
 {
 	struct rmnet_map_header *map_header = (void *)skb->data;
 	struct rmnet_map_control_command *cmd;
-	struct net_device *dev = skb->dev;
 
 	if (data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4)
 		skb_trim(skb,
@@ -64,9 +63,11 @@ static void rmnet_map_send_ack(struct sk_buff *skb,
 	cmd = (struct rmnet_map_control_command *)(map_header + 1);
 	cmd->cmd_type = type & 0x03;
 
-	netif_tx_lock(dev);
-	dev->netdev_ops->ndo_start_xmit(skb, dev);
-	netif_tx_unlock(dev);
+	/* The skb can still carry state from the receive path */
+	skb->ip_summed = CHECKSUM_NONE;
+	skb_clear_tstamp(skb);
+	skb_reset_network_header(skb);
+	dev_queue_xmit(skb);
 }
 
 /* Process MAP command frame and send N/ACK message as appropriate. Message cmd

base-commit: a786e9f71866ac875e994e166e555e1da57042c4
-- 
2.53.0


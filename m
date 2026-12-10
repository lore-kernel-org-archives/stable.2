Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906939;
	b=nlepHZoWalNpZs/8/zXjToljjbIlm3L8nudjpuswHmD71w7CdVsWPMXMeuMRQX4KwjIr
	 ZZunRQTpPSisushCXzIAwIcvA5ZytMbWA0p/n57cy+hrz4yb7XR3pj04JFyzOWjh7gx2x
	 4DSxPdrNCOSmT3KYtIMw+XUOrbwmfS7oWl7RniK8PY5OmVuADYSEssf0hp7pyKd8S2u2Y
	 MR8I8Us5+ROQuYL3atT1DBVyJseP38dI7SWVhmRwXHuyHsRtrSMDl3BMhg3cfQ31PZmge
	 EbqR2ubMX097FNEN4SuxkJqABZ0xXYy7VTSkvutyotFmmAlG2INyW2D+lPRMEhoZXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906939;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=J+FhWBwwdbX8xw1ZEB3ZDXPPRDgFSUk4F1n5vpphfhU=;
	b=kX2uKzKtzh5yrXMkCYHFO9q6Bab85LXBvQrnUm4MBiJmoQniP/9ZvXHbCgPWBUMNiCXJ
	 f9kbUF0KFuYdaufs5T5jEWEm1fJEWl0asw0R4RE1VOfQGCTFA5X29E256g3QH2cFOsd0F
	 Irla2EWQVuO1jcZBbkVdSWSv07ruesNXlwD5meYy+2HYDPtzOx2F4MY4AIOq6z31y9H10
	 Lr5dYYVI2kp+hYOK0Qd1GJnfoRpA4kFXax+3HaaI6Qt7/+raLl49VpmGXkSpzrO0r5wdh
	 L/YCLXUhuDBcMXI7SRELL0RnxIVLMXxNo8umKpAHjBTxMnB+FZtFvP273Y3bRWc7iNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IOUg0bpW;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098F0606A325;
	Thu, 10 Dec 2026 12:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IOUg0bpW
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b627e;
	Thu, 10 Dec 2026 20:48:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hariprasad Kelam <hkelam@marvell.com>,
	Naveen Mamindlapalli <naveenm@marvell.com>,
	stable@vger.kernel.org
Subject: [PATCH net] octeontx2-vf: init QoS state before register_netdev
Date: Thu, 10 Dec 2026 20:48:42 +0800
Message-ID: <20261210124849.969554-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25fffd0f503a1kunm4aaf5b06936b9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGh5DVh4aSRpMQktNHU4fGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=IOUg0bpWun8hem/zUtFuFO/JQTw72FoVHWBVZ83D5crE9Hul8Ozkf0hv87Sb2UM6t4BKSNomFevQgVg2I8ZBRHmoDek15HYaMPYHG7JluCPDFxVzpi39AG7iucG9dIG3OWBywOoRmpt0dAYdCkGqwOQwLOTUymvh03zkdjdBZNA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=J+FhWBwwdbX8xw1ZEB3ZDXPPRDgFSUk4F1n5vpphfhU=;
	h=date:mime-version:subject:message-id:from;

otx2vf_probe() calls register_netdev() before otx2_qos_init(), so the
VF netdevice is visible to upper layers while pfvf->qos.qos_tree is an
uninitialized list head and pfvf->qos.qos_lock is an uninitialized
mutex. TC HTB offload on such a device reaches otx2_qos_alloc_root(),
which does list_add_tail() on the NULL tree head. On kernels with
CONFIG_DEBUG_LIST this is a list_add corruption report followed by a
kernel BUG; without CONFIG_DEBUG_LIST the NULL head leads to a NULL
pointer write in __list_add().

Found by a static analysis of probe() ordering in network drivers.

Move otx2_qos_init() to just before register_netdev(), so QoS state is
ready before the device can be configured.

Fixes: 5e6808b4c68d ("octeontx2-pf: Add support for HTB offload")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested on Linux 7.3.0 built with KASAN and LOCKDEP. A reproducer issuing
the same ndo_setup_tc() call as HTB offload (TC_HTB_CREATE) on the
freshly registered VF netdevice hit the list_add corruption / BUG in 3
of 3 in-window runs on the unmodified driver; a 4th run missed the
widened test window and produced no target report. With this patch
applied, the same trigger produced no target report and ndo_setup_tc()
returned 0 in 1 of 2 runs; the other run showed an unrelated KASAN
report in otx2_qos_txschq_alloc() caused by the test stub's forged
mailbox reply. On current torvalds/master (07aa4b02beee) I only
verified that the patch applies and passes checkpatch; no boot test.

An automated reproducer is available and can be provided privately.
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c
index abc1a3974930..1c2f0d397883 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c
@@ -740,6 +740,8 @@ static int otx2vf_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (err)
 		goto err_ipsec_clean;
 
+	otx2_qos_init(vf, qos_txqs);
+
 	err = register_netdev(netdev);
 	if (err) {
 		dev_err(dev, "Failed to register netdevice\n");
@@ -774,7 +776,6 @@ static int otx2vf_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 			goto err_free_zc_bmap;
 	}
 #endif
-	otx2_qos_init(vf, qos_txqs);
 
 	return 0;
 
-- 
2.43.0


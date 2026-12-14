Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236971;
	b=NbNciIsMjr2mr/mFowzv4cvSkY4Zin1ppNUiAUL3VqueJCxDVFpP8IoK5bw+9vLY5M/o
	 3Z1+s/fqtcox0DAvNBaeBqILltT/F7R1KPQfjxGlRMbPUkdqQKOqAAifSNgQGg4u/UUmD
	 rluvDAp1PqmbBhg1Hfcctn/uIxlz1gVOeS24/RhISSVcm3UnPsXxZkxKMSIbKog/ae5eB
	 V/hJordCzvf/MmR3gBcfY1yhTVHWenfKTRq/FNsIJGoz2T6nAX+rzlXiMRukiRdpweZr0
	 fKkBrCzKR7zr36RCbgkPJDnsDpcmDEacVTDTJedyThVy/coh5s/Zw+lcqQKM8WpYZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236971;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=cmsFM7gy7W+7cxTMmb/2mge4fLZuSYw0NGMP3TCgKvA=;
	b=0Ug2rSxW8CSl2zLP2wIwzyJRd/W6Jimcyd14cnV942pPUTpY9wKUhOWKCAsyBKtXZ5E/
	 KGiQoW0DrY95MEr0wXUECSd5gUjMbxJ0Xuwsl3JF0/N54+2i90n1qlLe5wZ+nphLw9vi/
	 ME3CWA5uLm5ZvHgoGyxg+ulsNchDN0zeglfSTYnntXOJOzRrUHNqeplNu/4B8Gp3mGCay
	 dZz0IJ0Obu554Q9ufWTn9gOLbkeZE+l4/2vv9K++IsbVfCBm3mRJzQLfOoRfJW4kWlO5J
	 sOu1bJPj/5TlCbxbhK20epWDbgujiTQHdHrlkeaof3LqrruzTQCgrOrRX/fm8l4KLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="HR2n3WZ/";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E998606A6A6;
	Mon, 14 Dec 2026 08:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E998606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HR2n3WZ/
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d387e3f;
	Mon, 14 Dec 2026 16:29:26 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	netdev@vger.kernel.org
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: wwan: iosm: register devlink once the channel is up
Date: Mon, 14 Dec 2026 16:29:25 +0800
Message-ID: <20261214082926.2497363-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273abc42b03a1kunmd38ef3ad19028a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGBhCVkhOHUkYQx9OH0IfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HR2n3WZ/7R8C7FF+gvJQMNonVPuxkhplw93B1p8k5U2SO0PiLnng2tPd3A+N384ShIk9vJViW70n78qg5ZXCwbdp2dxjEYmbVU1MGqVQAOXq1e2nTqIwW7D3VowRqCnhhZdmvbTS/uNlaZ5Wq4pgeQQfFO2aXSA2lXktD5nt9co=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=cmsFM7gy7W+7cxTMmb/2mge4fLZuSYw0NGMP3TCgKvA=;
	h=date:mime-version:subject:message-id:from;

ipc_imem_init() publishes the devlink instance through
ipc_devlink_init() before ipc_flash_link_establish() opens the flash
channel, and pcie->imem is assigned only after ipc_imem_init()
returns.  A devlink region snapshot or flash update issued in that
window dereferences the NULL imem and channel in
ipc_imem_sys_devlink_write().

Split devlink_register() out of ipc_devlink_init() and, once
ipc_flash_link_establish() succeeds, publish ipc_imem->pcie->imem and
register devlink before setting IOSM_DEVLINK_INIT so
ipc_imem_run_state_worker() cannot tear down devlink concurrently.
Track registration state so the error path does not unregister a
devlink instance that was never registered.

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 8d9be0634181 ("net: wwan: iosm: transport layer support for fw flashing/cd")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested (default and W=1, object-level; modpost lacks WWAN core
symbols in the test kernel config) on v7.4-rc6 (292ac9b693fa): no new
compile warnings.  checkpatch.pl --strict is clean.  The driver cannot
be loaded into the test kernel: it has no WWAN core, and QEMU does not
model an Intel XMM modem.

 drivers/net/wwan/iosm/iosm_ipc_devlink.c | 13 +++++++++----
 drivers/net/wwan/iosm/iosm_ipc_devlink.h |  3 +++
 drivers/net/wwan/iosm/iosm_ipc_imem.c    |  2 ++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_devlink.c b/drivers/net/wwan/iosm/iosm_ipc_devlink.c
index 301a9d2..b6d9327 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_devlink.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_devlink.c
@@ -284,9 +284,6 @@ struct iosm_devlink *ipc_devlink_init(struct iosm_imem *ipc_imem)
 	init_completion(&ipc_devlink->devlink_sio.read_sem);
 	skb_queue_head_init(&ipc_devlink->devlink_sio.rx_list);
 
-	devlink_register(devlink_ctx);
-	dev_dbg(ipc_devlink->dev, "iosm devlink register success");
-
 	return ipc_devlink;
 
 chnl_get_fail:
@@ -300,6 +297,13 @@ devlink_alloc_fail:
 	return NULL;
 }
 
+void ipc_devlink_register(struct iosm_devlink *ipc_devlink)
+{
+	devlink_register(ipc_devlink->devlink_ctx);
+	ipc_devlink->registered = true;
+	dev_dbg(ipc_devlink->dev, "iosm devlink register success");
+}
+
 /**
  * ipc_devlink_deinit - To unintialize the devlink from IOSM driver.
  * @ipc_devlink:        Devlink instance
@@ -308,7 +312,8 @@ void ipc_devlink_deinit(struct iosm_devlink *ipc_devlink)
 {
 	struct devlink *devlink_ctx = ipc_devlink->devlink_ctx;
 
-	devlink_unregister(devlink_ctx);
+	if (ipc_devlink->registered)
+		devlink_unregister(devlink_ctx);
 	ipc_devlink_destroy_region(ipc_devlink);
 	devlink_params_unregister(devlink_ctx, iosm_devlink_params,
 				  ARRAY_SIZE(iosm_devlink_params));
diff --git a/drivers/net/wwan/iosm/iosm_ipc_devlink.h b/drivers/net/wwan/iosm/iosm_ipc_devlink.h
index 35c2d01..fb3c38f 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_devlink.h
+++ b/drivers/net/wwan/iosm/iosm_ipc_devlink.h
@@ -172,6 +172,7 @@ struct iosm_devlink {
 	struct iosm_coredump_file_info *cd_file_info;
 	struct devlink_region_ops iosm_devlink_mdm_coredump[IOSM_NOF_CD_REGION];
 	struct devlink_region *cd_regions[IOSM_NOF_CD_REGION];
+	bool registered;
 };
 
 /**
@@ -198,6 +199,8 @@ struct iosm_rpsi_cmd {
 
 struct iosm_devlink *ipc_devlink_init(struct iosm_imem *ipc_imem);
 
+void ipc_devlink_register(struct iosm_devlink *ipc_devlink);
+
 void ipc_devlink_deinit(struct iosm_devlink *ipc_devlink);
 
 int ipc_devlink_send_cmd(struct iosm_devlink *ipc_devlink, u16 cmd, u32 entry);
diff --git a/drivers/net/wwan/iosm/iosm_ipc_imem.c b/drivers/net/wwan/iosm/iosm_ipc_imem.c
index 4405c85..f0835dc 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_imem.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_imem.c
@@ -1412,6 +1412,8 @@ struct iosm_imem *ipc_imem_init(struct iosm_pcie *pcie, unsigned int device_id,
 		if (ipc_flash_link_establish(ipc_imem))
 			goto devlink_channel_fail;
 
+		ipc_imem->pcie->imem = ipc_imem;
+		ipc_devlink_register(ipc_imem->ipc_devlink);
 		set_bit(IOSM_DEVLINK_INIT, &ipc_imem->flag);
 	}
 	return ipc_imem;
-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707202;
	b=aggw0F0c72J0b1/qkr7yFcJkzXeHAgudMNNz66ZtFzYSqulEdoB1DeMbT12VXnb4pCeb
	 4sZH5IFEKUcw2yY41N8pCu/TmzhQ+ynQfjvmtpW/dytmwGwAHLnLIkk0VizfHXBfLzwqJ
	 pctmmscY2OLA+k4cxreK2l6/tFirU+J7cRaa94LIAYvRZeeirMVDux5ScACK91CNDK86g
	 ug/WaW8Qir5zWg8HgGW95b/80DP/bVc5MJ5vlQgbwBp7J5rO0X7qmcKzgVEww1aApRg3Y
	 5x7SokC8ICwDC/tUqAHfF6+sOKa2rHMqBjTNRPSVJJew6cICSh+y6Qo94YaTd3LxK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5gK10jxXNpeJqUwrO0YIPx027nPCSkFKbUGyTrwM5Y4=;
	b=oGa8MccFxTGfOsQJsMg96g9+YqSTte2To7LeY5wQkBXk2+oL35bKFYKnnVB9GQLGly9V
	 hkfcT53PZIYISevBVKFE/tAB6mo+33am5lvwpECiIHcjXQP8uRlLbZCfVCm8tpTH7Ms40
	 dzOsDb5Vl2LR7pV8le3xeImni6F1U+8xJvf5gSGkJMqXDfWtMESFsRse9InEexHmFsbu2
	 07uqv09nfnIOAXVdSX+ubky2As4OvAvQYb1evDHACSpvrgjZmJtOJv2xJMidrcw995VOG
	 E9+49W1BfBP/+G8qMBDObo28EkjA1cYPg87PXyQElTTOZ+6mhWru/8MhVdodsA3Jspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+KYJ20b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD3A606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+KYJ20b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EDF61F000DE;
	Sat, 19 Dec 2026 19:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707202;
	bh=5gK10jxXNpeJqUwrO0YIPx027nPCSkFKbUGyTrwM5Y4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A+KYJ20bmfnCnQEMjsZ+qaxEsLx/S1krAwvesaypyE1VXC7pD1Tl2oeHqtjQzkkVM
	 IYtpVmDS5lkLi4SaMNUXvndb7GrbB36FOYJF10jDR8o9cSJwIzBkgNkev9nKzDD9C6
	 Nqq8uIxSaq2tWJGq/EwC1i/ZZadm1lG9Iuet1xfp8Zg5HzUxINzG8ca/CpL910ujcM
	 GzwcJ5Q2bxZEdJiqo49uXkEQeva/g0aBeQoBAolpTrAGv37xl7/H/ouyJ1WbrFRE1/
	 wYSYvlq7G/IUoX3Ze8wqrsGtBWoFu0Rt0wrBcWItWDKwwTodGZ/O4kGHcxch6XW6BP
	 trWfEzHxuVj5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xun Ng <tianxun.ng@bytedance.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] idpf: ignore Tx timestamp replies once removal has started
Date: Sat, 19 Dec 2026 14:06:40 -0500
Message-ID: <20261219190617.1398948-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121958-tiara-freely-3a46@gregkh>
References: <2026121958-tiara-freely-3a46@gregkh>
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

From: Tian Xun Ng <tianxun.ng@bytedance.com>

[ Upstream commit e2f982de55b0eeeb8df05412f39158c169ea99e2 ]

On remove, idpf_vc_core_deinit() keeps the virtchnl transaction manager
up until the vports have been torn down, so mbx_task keeps processing
replies while idpf_ptp_release() frees the Tx timestamp trackers. An
async VIRTCHNL2_OP_PTP_GET_VPORT_TX_TSTAMP reply handled in that window
reaches idpf_ptp_get_tx_tstamp_async_handler(), which reads
vport->tx_tstamp_caps and takes its lock after
idpf_ptp_release_vport_tstamp() may already have freed it.

Once IDPF_REMOVE_IN_PROG is set, wait for a mailbox task that may be
running a callback before releasing anything, and make the Tx timestamp
callback return when the bit is set. Matched replies to synchronous
transactions are not affected, so the vport teardown still receives
them; mbx_task is requeued straight away for that.

The last patch of this series sets IDPF_REMOVE_IN_PROG on shutdown too,
which would otherwise expose shutdown to the same window.

Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xun Ng <tianxun.ng@bytedance.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
[ sashal: Adapted the changes to IDPF's pre-libie control queue API with its int-returning timestamp callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c     | 12 +++++++++++-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c |  4 ++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index aa4271cffe76c..c7bd7ec6de3cc 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3609,8 +3609,18 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
 
 	/* Avoid transaction timeouts when called during reset */
 	remove_in_prog = test_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
-	if (!remove_in_prog)
+	if (!remove_in_prog) {
 		idpf_vc_xn_shutdown(adapter->vcxn_mngr);
+	} else {
+		/* The transaction manager stays up for the teardown below, so
+		 * async replies can still arrive. Wait for a mailbox task that
+		 * may be running an async callback; callbacks that run later
+		 * see IDPF_REMOVE_IN_PROG and leave the state released below
+		 * alone.
+		 */
+		cancel_delayed_work_sync(&adapter->mbx_task);
+		queue_delayed_work(adapter->mbx_wq, &adapter->mbx_task, 0);
+	}
 
 	idpf_ptp_release(adapter);
 	idpf_deinit_task(adapter);
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
index 61cedb6f28547..0c3c2817d1b61 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
@@ -556,6 +556,10 @@ idpf_ptp_get_tx_tstamp_async_handler(struct idpf_adapter *adapter,
 	u32 vport_id;
 	int err = 0;
 
+	/* The Tx timestamp trackers are released on remove and shutdown */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return 0;
+
 	recv_tx_tstamp_msg = ctlq_msg->ctx.indirect.payload->va;
 	vport_id = le32_to_cpu(recv_tx_tstamp_msg->vport_id);
 
-- 
2.53.0


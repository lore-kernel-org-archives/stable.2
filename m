Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649313;
	b=AUlkcto86crIFWFLBqPzs2v9VWo7BMZsrhfKFsNhUjHtF6Rd7forhsa3yhQbOQ6lqcgh
	 fd47N+nTqdl6LXrqul3RSrdc+bWAAIs1ua662u5gfB28Rj7e4+MWqBsuDmKPvWjnC/6Gf
	 OPndBacNLPL/6Da8JQ5IGaQgVriI2aVz+43lhN5W9Og0MFiPXX0L5VRKUO9gWkHLHqAKK
	 5Vzv7eRlu6T0O6VXbeAVSR5mPdj3wgiMD0wqCSnD1I0Q5aDenfKf4rtiE+pgqD2Zbb4h6
	 G8CM5TLm/LwWYRo0azdg3RLL4fz8b+q3tBBLIokzKug3NBmGllOrbZMGmOeb6fyMUNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649313;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5L17Cg1N7ILk6n7YQdvBuAMfv3+BYVHe9OSJKqXor+A=;
	b=zTX9jPqM74ejyKFpNxUntmigtCP3Y0J0nUcME2w3aqZ0s5sz+0D5sufUH1XCcCZ1ZKNE
	 9gwPdENcp+mGgMDqHgeohda0sex7NOxboFiClE5vzjtDdGCeVVoA72OUZW06KH0rIir9W
	 dFAJHHW+OphcspbAJhIgJCkY6oZ9J+0oKgS/mopPJOt0C9Kpacf6r74eRhGZGxbD9oYKj
	 QFFmBKLTZewHNB5J008rcVJsuaLeqFeJE5npGyWsSRyLZkcJ2hFDE0tM0mrZUsDccfs/3
	 bO/l/PY4Qr7zqn8IHmsW4+FANMRM9kXy5t5EMrnevDeYHB8BDKStrYgix2xsz9uee2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aVrSwLV4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50118606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aVrSwLV4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC111F00A07;
	Mon,  7 Dec 2026 13:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649313;
	bh=5L17Cg1N7ILk6n7YQdvBuAMfv3+BYVHe9OSJKqXor+A=;
	h=Subject:To:Cc:From:Date;
	b=aVrSwLV4lgdv/WtflWr6doHtWMrF8ebfU3GlfemNo+qmN+RjqlN9P+7aV3auETg04
	 DpOy/V3IWVigGLk2WMq445DW5XG6F8DESGEzdoYTWoIc8feUKnovKNh5IAT5WnxcZX
	 f17zxLEZEqJE0Q51Xgo41bgAuWZOhcvuEx4B/iVw=
Subject: FAILED: patch "[PATCH] net: hinic: Don't fail probe when firmware lacks" failed to apply to 6.12-stable tree
To: ruanjinjie@huawei.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:15:10 +0900
Message-ID: <2026120710-unguided-greeter-60b1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x c712df600d056cc35ef7621e43c8e12513bae886
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120710-unguided-greeter-60b1@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c712df600d056cc35ef7621e43c8e12513bae886 Mon Sep 17 00:00:00 2001
From: Jinjie Ruan <ruanjinjie@huawei.com>
Date: Tue, 24 Nov 2026 11:09:45 +0800
Subject: [PATCH] net: hinic: Don't fail probe when firmware lacks
 rx-vlan-filter

nic_dev_init() calls set_features() with force_change set, so it
unconditionally sends HINIC_PORT_CMD_SET_VLAN_FILTER because
NETIF_F_HW_VLAN_CTAG_FILTER is advertised.  Firmware that predates
rx-vlan-filter support answers with HINIC_MGMT_CMD_UNSUPPORTED (0xff).

set_features() treats that as fatal: it folds it into err and returns
-EIO, so nic_dev_init() bails out and the only visible symptom is

	hinic 0000:29:00.0: Failed to initialize NIC device
	hinic 0000:29:00.0: probe with driver hinic failed with error -5

although nothing is actually broken.  The bit is not in hw_features
either, so ethtool cannot turn it off.

Keep the feature advertised and let the probe succeed.

Also make hinic_set_vlan_fliter() trust the reply status only once the
command has been delivered and a full reply has come back.  On a send
error or a timeout nothing is written to buf_out, so the status read back
is stale stack contents, and a stray 0xff would now be mistaken for
"firmware does not support this" instead of failing the probe.

Fixes: 2acf960e3be6 ("net: hinic: Add support for configuration of rx-vlan-filter by ethtool")
Cc: stable@vger.kernel.org
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Link: https://patch.msgid.link/20261124030946.1229396-2-ruanjinjie@huawei.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_main.c b/drivers/net/ethernet/huawei/hinic/hinic_main.c
index 34ed5ea9e46e..3c5d5c7de307 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_main.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_main.c
@@ -1098,9 +1098,12 @@ static int set_features(struct hinic_dev *nic_dev,
 		ret = hinic_set_vlan_fliter(nic_dev,
 					    !!(features &
 					       NETIF_F_HW_VLAN_CTAG_FILTER));
-		if (ret) {
+		if (ret && ret != HINIC_MGMT_CMD_UNSUPPORTED) {
 			err = ret;
 			failed_features |= NETIF_F_HW_VLAN_CTAG_FILTER;
+		} else if (ret) {
+			dev_info(&nic_dev->hwdev->hwif->pdev->dev,
+				 "Firmware does not support rx-vlan-filter, feature left enabled\n");
 		}
 	}
 
diff --git a/drivers/net/ethernet/huawei/hinic/hinic_port.c b/drivers/net/ethernet/huawei/hinic/hinic_port.c
index 7bb6eb2a8917..ad271d7aa52b 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_port.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_port.c
@@ -462,19 +462,25 @@ int hinic_set_vlan_fliter(struct hinic_dev *nic_dev, u32 en)
 	err = hinic_port_msg_cmd(hwdev, HINIC_PORT_CMD_SET_VLAN_FILTER,
 				 &vlan_filter, sizeof(vlan_filter),
 				 &vlan_filter, &out_size);
-	if (vlan_filter.status == HINIC_MGMT_CMD_UNSUPPORTED) {
-		err = HINIC_MGMT_CMD_UNSUPPORTED;
-	} else if ((err == HINIC_MBOX_VF_CMD_ERROR) &&
-			   HINIC_IS_VF(hwif)) {
-		err = HINIC_MGMT_CMD_UNSUPPORTED;
-	} else if (err || !out_size || vlan_filter.status) {
-		dev_err(&pdev->dev,
-			"Failed to set vlan filter, err: %d, status: 0x%x, out size: 0x%x\n",
-			err, vlan_filter.status, out_size);
-		err = -EINVAL;
+	if (err == HINIC_MBOX_VF_CMD_ERROR && HINIC_IS_VF(hwif))
+		return HINIC_MGMT_CMD_UNSUPPORTED;
+
+	if (err || !out_size) {
+		dev_err(&pdev->dev, "Failed to set vlan filter, err: %d, out size: 0x%x\n",
+			err, out_size);
+		return -EINVAL;
 	}
 
-	return err;
+	if (vlan_filter.status == HINIC_MGMT_CMD_UNSUPPORTED)
+		return HINIC_MGMT_CMD_UNSUPPORTED;
+
+	if (vlan_filter.status) {
+		dev_err(&pdev->dev, "Failed to set vlan filter, status: 0x%x\n",
+			vlan_filter.status);
+		return -EINVAL;
+	}
+
+	return 0;
 }
 
 int hinic_set_max_qnum(struct hinic_dev *nic_dev, u8 num_rqs)


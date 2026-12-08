Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747027;
	b=rr5zD9rErGVLZ49sE4JOErEGidbKyF6hcbtEdEmv+1w4fE/eu1IHR2OtpxRRCrA1YMFx
	 v747ojVlP4q++OwZ7KifLby18X4B9J4yd0LNtvrj7/YGvVqTpRfFmDfNnbLeg+VSK+9xE
	 D/njbQe4w3GJnYQ0Wo7wHu0BPOyDyws1D0Iy2gZJhfpZJNkeqduGxL6y8rRj2PpJj28u0
	 JakUzPxECLTAJW7BOMLcCY77W8jiMOiS9WIHMls2tWvXddIIO2lCtGAduWTePAmYiLsHb
	 q6G1l/cFQpYHiQrp0T4BfoJR9oyJe4VoABGZ6MWPRNtxtj0z3uFXvl8NOkwFZAqyyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=prZZNY5zDuuG2Jdpwxd3A5YGdMHfyWWCYWIbd2AXIPs=;
	b=F4OKMOQZHv1cnx5nOqXt9TpAdhT7k0Xon+iGn/KPRk+LwciQuog7WKaROPPgRhXtGeEH
	 gFRe/rWB7hY4PVWQE3gIugHjioY64QpOWGmaEjjM3zhEa2OHGfQtfXlw2xSeZEisStZTV
	 CIkoEWYD4EWSdRAAdWgyZaW5obne6fCCYhcBj3fp0Rcz2ujgvEecwdmQpCFXdKs1mF6Tk
	 xbR1mcOyV5sdchNFaoegSK/PlcaaO1Xoa0goCec/gSQGckxdVlfgz/hX4h1AzYSmHGiey
	 uYzTU7IKOPU7mcxjpvHjFRqiZEKsmM9Z968W+3VkinpDLmlZ62gj0mE3lwKA41YBNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUeRh+Gj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B84606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUeRh+Gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7741D1F00A06;
	Tue,  8 Dec 2026 16:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747027;
	bh=prZZNY5zDuuG2Jdpwxd3A5YGdMHfyWWCYWIbd2AXIPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LUeRh+GjhlALl1NFVU166MiBlAuD39P3uhrDcSz5Sxys258N+t1z3UN6yibSf7iBE
	 P+lnMZtsrsq/7UjOD4V969POOyOzWfZqI5T9m6So0BbyVSrRSIuW275h2hNz4uDk+U
	 cERLDvCu2UbDr0xjXO3aO1yNFdq0KXpc2UqxV99biI42w8KEwllDJpixc4BMjKvTuv
	 JuEFxfT7AWMFUlv2IDGIlfzIsqyIRcl23ggtA97g1F8M/BLVo8dwVikKl68usNc4dO
	 Aad6MxTH8tIYIKr6MMFRklkFA2I17MzQ7Qvnr8UcJtXET6BQeelt/Dvc1Enme42FVB
	 +fWoonDhF5ZFg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jinjie Ruan <ruanjinjie@huawei.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] net: hinic: Don't fail probe when firmware lacks rx-vlan-filter
Date: Tue,  8 Dec 2026 11:23:44 -0500
Message-ID: <20261208162336.2818577-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208162336.2818577-1-sashal@kernel.org>
References: <2026120740-defiant-lisp-bf8a@gregkh>
 <20261208162336.2818577-1-sashal@kernel.org>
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

From: Jinjie Ruan <ruanjinjie@huawei.com>

[ Upstream commit c712df600d056cc35ef7621e43c8e12513bae886 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/huawei/hinic/hinic_main.c    |  5 +++-
 .../net/ethernet/huawei/hinic/hinic_port.c    | 28 +++++++++++--------
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_main.c b/drivers/net/ethernet/huawei/hinic/hinic_main.c
index 579c3dc0014cf..8ef4f512f4f44 100644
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
index 486fb0e20beff..00f5e905ea9f6 100644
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
-- 
2.53.0


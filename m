Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746691;
	b=l3YrLywlsjFxpyiO6zQzGEjFnebEhSmdvWvUaiEvmAsY91T0gilAyeQwF6iG+sTSGkBf
	 7n/54mVtiz4I63JAkEpR2TgCUAF+gqNwJJnRMRj8SPcB0NeG/6kWGJ9j3a/oDII1kaZfR
	 jOKXpbOiX6c3jCRDbFNlkSRzuQkP1A8TnaB3esx3BhyLxNnnJS7k+sCWW6FJF21Qunl/c
	 mmFzBC/lENyviFRvZEBOwg4GoAUhdFqR8BQa2NveeoltT5kP3OvgIxQGqWksMx8ca+u42
	 ZgQ7Cp/cfw08O0fsEnnVE5GP4MBr9LHcCVu2RxqZU8GGMHe4iKB0uH4jIocMjiODYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+zhC9drcmMDDltcwefiNdGDiiiD3mYQNn9OygG8nlE8=;
	b=rdCcTjbnztixcN8KnJ/OkFpqZb97ZrJPWYENwH2nxP235faqUz0/nbBcQH6V/mmysOOI
	 zfKLi9l4VK/sEdcmUJSa45GUt9QEWlSBpgThAMMY0UWPoHn1OeH8tpKJhkHXy/zHa4HEX
	 Q2+Gg6d/oeGANvK1xznOZ+hGt6cukGEwgx7pQ9AZNryQ7CsXEAntg/wUA0OG/Pgic2/Sz
	 e3v22qTi5GotYSH7vWFpYigbpVpiueFZ4R8qkmMAfqH5EtK5bNzrGx+rQAlDWiz17JSU0
	 yuJErD2ttaA6mAbXhjwmzmPpSadAUNJHHnDC1RQ0hRkCCxKGqSaPRR33jzb3xF4MT7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8VAqrx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671B9606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8VAqrx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937CF1F00936;
	Tue,  8 Dec 2026 16:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746691;
	bh=+zhC9drcmMDDltcwefiNdGDiiiD3mYQNn9OygG8nlE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8VAqrx02hoJiTD39kilhy3ABO2gzKR8bGFfw8CJPqpdGA1qTh8+mnsRcxdHs0mb0
	 fAkU+B70R6K5uUkH0GA+Hi9nDaYYb2MOY8azMicH2y3JX7DvF5o07GIKQQAt5g+Wqd
	 sOtwuxhoSMWs+Cb0hJ8r7iyw1bQ7SnM2YSHAJ+emFYTzgVLTiGzUhwF5VU/IEJhWim
	 ojPUgASfS/yT1PVvrWNqQ/k2WUDW/jyWumSN1pKWCblbApHWdMrWSYDVPsdUF9tR92
	 uv7H/vq20dt2G0h1F8TCh+sBxzUyk4P5QRg0KdwsWTImN9cKjq7UReKETxL3B+KUyc
	 +By+oPWU8L72A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jinjie Ruan <ruanjinjie@huawei.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] net: hinic: Don't fail probe when firmware lacks rx-vlan-filter
Date: Tue,  8 Dec 2026 11:18:08 -0500
Message-ID: <20261208161800.2789124-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208161800.2789124-1-sashal@kernel.org>
References: <2026120739-sincere-unloved-6a28@gregkh>
 <20261208161800.2789124-1-sashal@kernel.org>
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
index ae1f523d6841b..b511212b637ca 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303806;
	b=Zb/mu5jUXYeAAtB9bUyivFTje7rgaZA/ybZCsyAIhNF8JKaq8cw8yjVu6ijvased8gzl
	 FeYUrzMGtbPQdWJ0Oh/Tc6JA4uWa+IP0YBRQuez8MFKJpyMffvtKgp+jICfOp+EzMvl3i
	 jAEqm9no45DcuhtKZ2WBTqYavF22S4Y/oYHtQGZFGLpqvqXiPonZM+mp5pqiEI17yfIEI
	 mUXNyYeTFU6DfKlGZm5CXuIPSFFnlImZzPNnMTtkI5n9bOZNOey8EmyAeL5NKwgxW2Kt8
	 NN536FLAhHq2SUsKEZHuBSv8WRMHQt1hb7/ZFCqYvpl2EZL0/an/v/Wqe3emSLE1CfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=rhkxhEPoX93+si0MQYAZ+7korYzyBLagZOF6vH3h2Uc=;
	b=h4RwXoH+5dMsWeT+odIrUKbThKxFvAkUdJNkXsU6EXs5DR4RThAwY/2Jcke+KSLfEklL
	 toBMYfnb7HfirlZjNW8XOIW5mOg2vBDR6XREbceM5MKdJ4ft6ZgAihP/1DTaGeJ2bvnK9
	 D/+pR5lWSdyJFrpkQThIo9NDXDtBZXjg/PjMz6dssQbyQlm65+dASdOZd/lSJqxN2UVC+
	 fnWH9MTaYoC8Sr7GtvDPMEQMZXWfvPnVfqqKgDSBbNxB3FqX6MU0BT3aqH0rUrfqvDbGM
	 4gcSw45LGV8pXmfp4aWljCyXO783uIiTrUWRTqEKODAXUFe7C5j4/SEMsPF4GijoXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=3c33RMe+;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54310606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54310606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=3c33RMe+
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgFWv5jBQz8XrrZ;
	Thu, 03 Dec 2026 21:16:43 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303803;
	bh=6M5YCwDIRQpKcBIwZHibpMMtTrqIek04aH/peujWw1E=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=3c33RMe+jaH6A5zFhVKDF9xT3K0WeD5ka1hEUyaw1gFnVVs9GpOMLHaerSM5qDnga
	 7VmzDoxJVcdPNHoVvroyu68fLunLcRSg5pg7591k8nYc230okhygUpVloARamFalOh
	 xqC3SPwGn3/HGmEZfvQup9pkgsXQ2kbF+JJ7jCNhPHr7KoDMvrH1YhKDr8FIk5exzL
	 UvAxPLgUbDVL2jJTBCJQGwTo4uBKisKybhvpiGKowEVRaTdVnOruuT3ZjLp6/NyDyh
	 4i0deUron1TEMsA4U/XpeW+M7SXhqNMlrWLoJolm0CaP+KcDf6TqY2gGCmQGx9ceHp
	 VzhBW+lvyB/8Q==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B3DGVTf069682;
	Thu, 3 Dec 2026 21:16:31 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:16:34 +0800 (CST)
X-Zmail-TransId: 2af96b116bb2719-8a2de
X-Mailer: Zmail v1.0
Message-ID: <20261203211634957vQCH9AzUnzzZLZ67QXrle@zte.com.cn>
In-Reply-To: <2026120222-egotistic-jurist-7adf@gregkh>
References: 2026120222-egotistic-jurist-7adf@gregkh
Date: Thu, 3 Dec 2026 21:16:34 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <stable@vger.kernel.org>
Cc: <hch@lst.de>, <kbusch@kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDcuMy55XSBudm1ldC1hdXRoOiBzdG9yZSB0aGUgREgtQ0hBUCBrZXkgb2Zmc2V0IGluc3RlYWQgb2YgaGFyZGNvZGluZyBpdA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B3DGVTf069682
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 21:16:43 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116BBB.001/4jgFWv5jBQz8XrrZ

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 62dae895f986f7459fea1deebd89a0bce76a886f upstream.

nvmet_auth_set_key() accepts variable-width hash identifiers, but
nvmet_setup_auth() always skips ten bytes before extracting the key.
For "DHHC-1:1:" this starts one byte past the allocated string's NUL
terminator, causing an out-of-bounds read in nvme_auth_extract_key().
Other nonstandard prefix widths also select the wrong key bytes.

Use %n to validate the complete prefix and record its actual length
for both host and controller secrets.  Keep the offsets as int, matching
the scan result, so whitespace or leading zeroes in the hash identifier
do not truncate the saved offset.

This is a backport to 7.3.y.  The offset reset for a cleared key is
added in the empty-secret branch as upstream does; this tree acquires
nvmet_config_sem before the assignment, so the locking layout is
unchanged.  nvmet_setup_auth() already has the upstream shape.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/target/auth.c  | 14 +++++++++++---
 drivers/nvme/target/nvmet.h |  2 ++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index ccba84b134..a4cd045515 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -24,20 +24,24 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 {
 	unsigned char key_hash;
 	char *dhchap_secret;
+	int offset = 0;
 
 	if (!strlen(secret)) {
 		if (set_ctrl) {
 			kfree(host->dhchap_ctrl_secret);
 			host->dhchap_ctrl_secret = NULL;
 			host->dhchap_ctrl_key_hash = 0;
+			host->dhchap_ctrl_key_offset = 0;
 		} else {
 			kfree(host->dhchap_secret);
 			host->dhchap_secret = NULL;
 			host->dhchap_key_hash = 0;
+			host->dhchap_key_offset = 0;
 		}
 		return 0;
 	}
-	if (sscanf(secret, "DHHC-1:%hhd:%*s", &key_hash) != 1)
+	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
+	    !offset)
 		return -EINVAL;
 	if (key_hash > 3) {
 		pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
@@ -52,10 +56,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		kfree(host->dhchap_ctrl_secret);
 		host->dhchap_ctrl_secret = strim(dhchap_secret);
 		host->dhchap_ctrl_key_hash = key_hash;
+		host->dhchap_ctrl_key_offset = offset;
 	} else {
 		kfree(host->dhchap_secret);
 		host->dhchap_secret = strim(dhchap_secret);
 		host->dhchap_key_hash = key_hash;
+		host->dhchap_key_offset = offset;
 	}
 	up_write(&nvmet_config_sem);
 	return 0;
@@ -177,14 +183,16 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	 * Skip the 'DHHC-1:XX:' prefix. Keep the old keys until the new ones
 	 * are there: a controller without a host key needs no authentication.
 	 */
-	host_key = nvme_auth_extract_key(host->dhchap_secret + 10,
+	host_key = nvme_auth_extract_key(host->dhchap_secret +
+					 host->dhchap_key_offset,
 					 host->dhchap_key_hash);
 	if (IS_ERR(host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
 		goto out_unlock;
 	}
 	if (host->dhchap_ctrl_secret) {
-		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret + 10,
+		ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
+						 host->dhchap_ctrl_key_offset,
 						 host->dhchap_ctrl_key_hash);
 		if (IS_ERR(ctrl_key)) {
 			nvme_auth_free_key(host_key);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index aab65ef2f2..4427814197 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -390,6 +390,8 @@ struct nvmet_host {
 	struct config_group	group;
 	u8			*dhchap_secret;
 	u8			*dhchap_ctrl_secret;
+	int			dhchap_key_offset;
+	int			dhchap_ctrl_key_offset;
 	u8			dhchap_key_hash;
 	u8			dhchap_ctrl_key_hash;
 	u8			dhchap_hash_id;
-- 
2.27.0

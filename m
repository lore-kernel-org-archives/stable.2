Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303796;
	b=g8mp8kPcBMCfx/7POTNqVw3bZDYP2llbrAWVvaqovpUEbjGEvTAPxw0TfYnY3EENcnUB
	 u4WzleDGDGvClozlTD6mtTC4OyLI7ISu/qZG5vOpD5HMm9GyGkBRBn3G3hG7JYbh7TcwA
	 9jjS9brhw1q4BIAo081Rvj8TVjC0ZUtd12RkPEVkiBiTxe6ruM+L3bd+ffP+foQqdihG6
	 vCqMnAr/QXeLrbNpK8Y1KT3sseyJHON4Xf6JipF//I5hCMpa8sJXq5bHK6R7TBRtZzV8H
	 H8tMqReMsZVWmw1OqOIu3lJlOlhTlLXzofm/yjVqm/AwrRWnkFneBIkT3YQnCcUkRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=nbNJzIW+4u25TkR6srLT2GjGfShszTfIEvj598dOu4s=;
	b=k/FL5no4GMlkRnbs87dKNUGYYWhekrimZQFeErpBuDpgKCtrni57XB88Z9yO5CK6Igcx
	 eYyS8JvJ1gvIyQGmby9PyCOH+z9hOSY91GIq5Gbp2imoIzNyn4B7UdJ7JZi+olL44HRCA
	 YTyNVAifzRf6fSLo4R5D3DztasnaDFJrl3AITosxPj0Yc9BzkG0I96o64f5iVs0JVS+7/
	 vw+Pfu7yMnWQN6iRduHnEEPZTbZLHSX/qNY5UGOT16GDecdyRt5JL/0C+9jMcrQ0Xe8VH
	 DkyB7h5k4XrvGxXhdwymoFF6RkHXE8fK1ga6UTcjK2+i7fsklqIcVDra2uWWOmD85uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tE22MYrI;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC31606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=tE22MYrI
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jgFWc6Pxkz5B7RM;
	Thu, 03 Dec 2026 21:16:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303788;
	bh=KaJtGxrvP/9Xm/41IXJ0fTV+ovsS4BuCcsF9NGVBBGo=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=tE22MYrIqfbEG/XavgYi0jZpjO3p4ZvgpwiI0M1m8MuBkO3dmMQrsVVX8zb6VdtWt
	 s/GO4ODNrhhuRkU0R/aImqJAtwm/F1DsWfkdjDui4l8W/iSlPj8KRy0JxV6ssFp0AA
	 AvXuucw5EJ/XwBWtBiMpYFL41MYw2twCJRAFpqmEXu+l6flrQL6wS5poesTdVpIRZM
	 8I8WtzrNTQ+ps0DMRYA8CeSTz7nRtALeYEvdEj7jq4D/jVMjf5Lm6Hp8KdHNfgMfaP
	 zT6wuyES5fY3N0zE4pf4Vahhe1BL+lVT58vzhpATRYSsGYWnumqDeovKnFfrlXPmGP
	 vmdVr4taK5rUA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6B3DGOiu085443;
	Thu, 3 Dec 2026 21:16:25 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:16:28 +0800 (CST)
X-Zmail-TransId: 2afb6b116bac92b-8c4ee
X-Mailer: Zmail v1.0
Message-ID: <20261203211628030qeNHHp3UaTORTSV3fleug@zte.com.cn>
In-Reply-To: <2026120223-dating-dinner-6f7b@gregkh>
References: 2026120223-dating-dinner-6f7b@gregkh
Date: Thu, 3 Dec 2026 21:16:28 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDYuNi55XSBudm1ldC1hdXRoOiBzdG9yZSB0aGUgREgtQ0hBUCBrZXkgb2Zmc2V0IGluc3RlYWQgb2YgaGFyZGNvZGluZyBpdA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3DGOiu085443
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 21:16:28 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116BAC.000/4jgFWc6Pxkz5B7RM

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

This is a backport to 6.6.y.  nvmet_auth_set_key() in this tree has no
empty-secret branch, so the offset reset that the upstream commit adds
for a cleared key does not apply here.  The %n parsing, the offset
storage and the nvmet_setup_auth() lookup are otherwise unchanged.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/target/auth.c  | 12 +++++++++---
 drivers/nvme/target/nvmet.h |  2 ++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 6ed832c4ec..43e9555f66 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -24,8 +24,10 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 {
 	unsigned char key_hash;
 	char *dhchap_secret;
+	int offset = 0;
 
-	if (sscanf(secret, "DHHC-1:%hhd:%*s", &key_hash) != 1)
+	if (sscanf(secret, "DHHC-1:%hhd:%n", &key_hash, &offset) != 1 ||
+	    !offset)
 		return -EINVAL;
 	if (key_hash > 3) {
 		pr_warn("Invalid DH-HMAC-CHAP hash id %d\n",
@@ -48,10 +50,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
 	return 0;
 }
@@ -172,7 +176,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 
 	/* Skip the 'DHHC-1:XX:' prefix */
 	nvme_auth_free_key(ctrl->host_key);
-	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret + 10,
+	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret +
+					       host->dhchap_key_offset,
 					       host->dhchap_key_hash);
 	if (IS_ERR(ctrl->host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
@@ -190,7 +195,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 		goto out_unlock;
 	}
 
-	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret + 10,
+	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
+					       host->dhchap_ctrl_key_offset,
 					       host->dhchap_ctrl_key_hash);
 	if (IS_ERR(ctrl->ctrl_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index b62f9300c0..2fbe1cf182 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -301,6 +301,8 @@ struct nvmet_host {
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

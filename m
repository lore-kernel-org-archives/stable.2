Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303691;
	b=aAPHTSoHTvzmyj9eRr3Ri+0IU03x82h2fhSfqSNOPp8+esxlnx7oRVQBm0zm1NqVT0np
	 MqylGKc0KWUL3hLY1zFjeq+vVSKHD6E1zsp4sOf7GPpO1gjjRrSDpcuuPRWKI3K1YaUin
	 5MkYY9ZbZgzfsfCE7V5ENAR0wgb4CzBl7tJj0VKBHtW5WANqEql2FdHYVGuLwhz4ZBpwx
	 uYDvoVk9Y7nX/2u7qIawdcfdSW+U61O6aGuxa0roXO8x+S58zHMt+TfqnvvU8LBCtBnjV
	 Jaqin7pj/uMw4sfXtcWM5Rdq1HdPwa7i0VKiMsE4Bev9eq9exVEb4yD45ht/Iri0SVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303691;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Ut/CLWrHtKK/AWph4Lay9AdBaBEQnmLs80MmN5mlcHg=;
	b=H+ZxSSUqWPUeU2vU8tffIg2xQmls6e0p21bxREMALr/ZZbfAZjN2q0tbwDxgXkrAOf0X
	 gIYKoXdDeB4FOLD24ePpGx2dz7EfziKYM/fgwftvNuVbCKx1pTyuZaUeWfeoV0OdYzYaV
	 kfqopJ5yZxD/k/FEg/97ATLBsAbwGnWtstigzNU6h4HDg2mwfpNYd14xb0O88iSxQMTip
	 estRewHNpvu3voKsg8wM/SZh2aBse5TIZjF4WFLpXUiAodksJh3xDSReYeDGTniZHTcUG
	 AMKjfvihqHSNTpKjYImGoBLIAvZJo33vD90Fb1M/oDzJNlmsFBv0Nr18HKjC5VPq0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=xj4H2Ugi;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7991606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7991606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=xj4H2Ugi
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgFTg6t61z5BNRf;
	Thu, 03 Dec 2026 21:14:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303688;
	bh=nrUeBdgykpNMsCuKmgTI4I7m7o+tBC4ILFODh8hcJTg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=xj4H2Ugi1qwZz9+haxw8ERN42bXxvZzsjY4bYL2SGz5fk4w1JZPlvO/dZXWs1Gtag
	 BjOTlg7135oYzf09YBzgxsMb+wPZFTDVXe3HxkCMDBVBopdngYuW9P6qpmMBktMHx+
	 REJOCjmKWAI5VTJ/cot4mT8oEgs9JNaR1d64mBKJ4gB/eQpMXAfrlqgXGUl1RGFpN8
	 rfDclXKyfSL4xhLYiDYiinrXqGFHCZw2r4IJp56Vt26PLo2Da61Qf4Z6UEM67fJY07
	 UQQ8DrVcUWiQX6BGfVg0+vqWz7OQ4p4GGOwaKBb9afulvQXz/9XY89dc3BCLMtYoIC
	 Vs3c0+jJpo2JQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B3DEhtk068391;
	Thu, 3 Dec 2026 21:14:43 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:14:46 +0800 (CST)
X-Zmail-TransId: 2afa6b116b465b4-6419f
X-Mailer: Zmail v1.0
Message-ID: <20261203211446981N7QvLZuY6YWj4FIn6hvcN@zte.com.cn>
In-Reply-To: <2026120224-saddling-reboot-6034@gregkh>
References: 2026120224-saddling-reboot-6034@gregkh
Date: Thu, 3 Dec 2026 21:14:46 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDYuMS55XSBudm1ldC1hdXRoOiBzdG9yZSB0aGUgREgtQ0hBUCBrZXkgb2Zmc2V0IGluc3RlYWQgb2YgaGFyZGNvZGluZyBpdA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B3DEhtk068391
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 21:14:48 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116B47.000/4jgFTg6t61z5BNRf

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

This is a backport to 6.1.y.  nvmet_auth_set_key() in this tree has no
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
index be8affa1aa..e04f913a2e 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -298,6 +298,8 @@ struct nvmet_host {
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

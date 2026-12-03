Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303800;
	b=XaEG9JZK4vHBc4DeAI+L8R9VBhBitTGHgltUbvKCVFz4pQm+fQw0pmVHyfuRf91baYbB
	 UC8tlZXqMVjP5o7PQ9Bnws7N0yLA+NW9XqcRhJezDe1ofGn5W6qe88muJeZiH8NwOPPjz
	 S1HrwaP9/jjugMUvucbNpWu0P3VIk98jzt5j648g1TfLh7ixK96nSdTHS3t3WCEeB9JtQ
	 m3omE0j1t9I8NJ9tYLUrpHjB0ffrREYnCTKPF83UG8R/JeHwHSAMN/FRwUwJRdNNb02O1
	 to9+oHs4L6o7Y54UtuNvJMwNglhqsLKgstXOq3wVTrcQNHYF6dNseFtbNguBTN5HH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Bu9ZCfYXfroSE1YmSuWfb4T95aBkMGGxVrMPhW61fQo=;
	b=b3slF+SJop8VafhbNCbP99Z90sz1MgnEzUAYGlcn4jKBZw5xUAYSaiEfLDpIKXrgrr/o
	 cA6Vrjf14xse0BJfH8VRU70V5y7kNQx4/xUyxiFUqUuxqIqQvSfnaSzOZhHqJX76op8hx
	 HChzKhcWGNDZdQcktwhEU7pbYYMjUFNuK+nUgXEH0wJyR1GoWuWsvrnOHMw/NzSdPUBWN
	 ZZng5oTmtr9a1L3Vv1GK7oWJUw+O7/nynJQRsr2/bNLkJTZTMHFO1gvlxOBZ2PnUD1w7U
	 B1mOxWbBwIK+Z3lJgyxKfTQuGn2uH5rDC9gM4G8D7jxPGAh2pmCLkY64SUbrnR60l7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=w5QA1MOG;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59414606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59414606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=w5QA1MOG
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgFWn4tjSz5BNRx;
	Thu, 03 Dec 2026 21:16:37 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303797;
	bh=a1mtmTZQko6Sex9fQLAY/VwtNr4IUZWZdavYBTMG1Bw=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=w5QA1MOGBW2BW7fsqnPZgQV+PnqwPBvVHu1K4ndzlAi7DQRV6A7ADPbwmO+3+GxCR
	 AU1G8badLugfwbaAyDbFeQ5TgqHvK01LQMPVjWmhyYyMOuSrZPw57R/M/lng+yb0zf
	 6CzH4zMtcgypUqQGoNJIz7P0rvFdZQvfTRYSgyt4IB4MG7f0Ka2nsci2pusDfB2zqH
	 9Eqx35gNqa2Ys1PAqoqJ7/ODNsC6A8p57cjfFeFwTPRGvnO2jdnOUx+Blr8Pl1cb8F
	 B6+LsObefUX2oOCz0vPbjDI4SwRpsYT80TnqyaVn3/MFJMhQRzvcrXI7MngyfZ+xBE
	 MODIp2DwpCeng==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6B3DGTZL085479;
	Thu, 3 Dec 2026 21:16:29 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:16:32 +0800 (CST)
X-Zmail-TransId: 2afb6b116bb0afd-8c6c0
X-Mailer: Zmail v1.0
Message-ID: <2026120321163264964M6NTGmkArkYvBeK43vy@zte.com.cn>
In-Reply-To: <2026120222-collision-neuron-268d@gregkh>
References: 2026120222-collision-neuron-268d@gregkh
Date: Thu, 3 Dec 2026 21:16:32 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDYuMTgueV0gbnZtZXQtYXV0aDogc3RvcmUgdGhlIERILUNIQVAga2V5IG9mZnNldCBpbnN0ZWFkIG9mIGhhcmRjb2RpbmcgaXQ=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3DGTZL085479
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 21:16:37 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116BB5.000/4jgFWn4tjSz5BNRx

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

This is a backport to 6.18.y.  The offset reset for a cleared key is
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
index 1ad1754a95..b982002c94 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -25,20 +25,24 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
@@ -62,10 +66,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
@@ -187,14 +193,16 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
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
index 232768f1b2..6ee85a520f 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -385,6 +385,8 @@ struct nvmet_host {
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

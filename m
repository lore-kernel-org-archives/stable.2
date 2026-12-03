Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303797;
	b=eJTk0PtGWdJ0XBINQwXY6IMEYCnV/dzxTJx3TOFfeOVFOReH4VrORXdCb0IpdzJhIeIc
	 D7VodYhXjYueo9bv7+tSRz7fdanGN3MjPTS6RfIMii/D3RpvFDAjVl2gAUEBJRPhPo6de
	 REdjy09euybgUXBFJwtQgrSUxaXqdNYHgNL56iyW55x+HHf3NOLL39/NSHHRTEhtegUiU
	 kMXsPfS2l3mjVyalYShIt2sPQzOF/ARysCQQVla3gQGXUsykMvnwu8K9L2voqqa8Ak+PK
	 N5IykbtPCic00zFVtrn4PE8x2nwtYKZBBpu900dqo63P9QxhbRWjbRTLIpKTSf2ukOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=IcUYieE6qDZsj+yYWe0ylpVbXYLMisypXPL0ZEA/WGQ=;
	b=1btuDGEbmHkaD+Rpl8Hghi9NqiCoEpfCYouLaQFXe1JG0UDIp3DqQZR3cPyxMzKStJfw
	 kfORHpmcAOExTZtUff0vUXqagkunRCIxjbHx+prQRK/sJdZAP/eXt9GG6Ndwlznpc46QO
	 PQ5MWmmCL1pXRaUV9gbKiZ3HVstTdJYSjwkAv7hZqr0926oNvMv9b2VtloYG749zAJmRj
	 RsvIPwJvwwprmv+QDSzw3tKluD/BencTIU0HwKU7oxvql+MIPQ4+FkQuTY2qCaPTLb4A6
	 hewim8Dny5ERrvLTEhKreRuK+4qLvQIs7+kuVXYwAW1ZyvyJl+Wf0JMp0t1Y2dRUs7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=E5e6rPyB;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75951606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75951606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=E5e6rPyB
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jgFWf3q2yz5B7RP;
	Thu, 03 Dec 2026 21:16:30 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303790;
	bh=+31gvMXtYuu/1rl1hw2EPvzbqUPoymVRyasf9+icMFM=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=E5e6rPyB9h/B0ubZppIgLVSwDr5fXHExZRDkhAWRAs60/0r9iIw9aFNJWpL96fDR3
	 KmLv0NVhKvhyhdWx/G8Be1s2x1xifVdcVJXFSWCGW7KXnPF+7EA9Q7P3o6ekFXyySo
	 cidTzeyQ5sPPT/kb9IAoVcyFtzyHy+vWCFGUAtCrOiMPpMtC+HAxqFxsnMfVrd+fvg
	 +QArkc04jl10sK8NDxxu06brvabfR5yee9NdyUimpnrxKqs7BQr/aCZlGQVWVluqRl
	 07n5A7zlaCQIRfgTvwWDTCbYrr9sZS38OEzvMH+vJT+HFjpiiNLiRujUurB9NcUsWn
	 3CAJ8s2r3rfqQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B3DGRXv069647;
	Thu, 3 Dec 2026 21:16:27 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:16:30 +0800 (CST)
X-Zmail-TransId: 2af96b116bae549-8a10e
X-Mailer: Zmail v1.0
Message-ID: <20261203211630348JvwgL0XoLIxnkkh4f2E0U@zte.com.cn>
In-Reply-To: <2026120223-numbness-doorframe-62cd@gregkh>
References: 2026120223-numbness-doorframe-62cd@gregkh
Date: Thu, 3 Dec 2026 21:16:30 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDYuMTIueV0gbnZtZXQtYXV0aDogc3RvcmUgdGhlIERILUNIQVAga2V5IG9mZnNldCBpbnN0ZWFkIG9mIGhhcmRjb2RpbmcgaXQ=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B3DGRXv069647
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 21:16:30 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116BAE.000/4jgFWf3q2yz5B7RP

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

This is a backport to 6.12.y.  The offset reset for a cleared key is
added in the empty-secret branch as upstream does.  This tree acquires
nvmet_config_sem around the assignment after kstrdup() rather than in
that branch, so the locking layout is unchanged; nvmet_setup_auth()
keeps this tree's direct ctrl->host_key and ctrl->ctrl_key assignment.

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
index de4fd9eeea..d73263e925 100644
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
@@ -61,10 +65,12 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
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
@@ -186,7 +192,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 
 	/* Skip the 'DHHC-1:XX:' prefix */
 	nvme_auth_free_key(ctrl->host_key);
-	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret + 10,
+	ctrl->host_key = nvme_auth_extract_key(host->dhchap_secret +
+					       host->dhchap_key_offset,
 					       host->dhchap_key_hash);
 	if (IS_ERR(ctrl->host_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
@@ -204,7 +211,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl)
 		goto out_unlock;
 	}
 
-	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret + 10,
+	ctrl->ctrl_key = nvme_auth_extract_key(host->dhchap_ctrl_secret +
+					       host->dhchap_ctrl_key_offset,
 					       host->dhchap_ctrl_key_hash);
 	if (IS_ERR(ctrl->ctrl_key)) {
 		ret = NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index f169175070..25e923f589 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -318,6 +318,8 @@ struct nvmet_host {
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

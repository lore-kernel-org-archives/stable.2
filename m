Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119513;
	b=SK5Qsut+G3tLxxQ0D56Z672+8Rwro+QrDJ6wbZ7QvMkn3eVBvBOJJz/u6jE6v3SQF37s
	 DF5CEKWE98oDwqg4Ytlk87QWZEHxuYOvKmNWJF2GmKCJvmXeWiVD+Xa62seY/6/twfl77
	 SzRVNcSgYFcPVoeY8DENhgR4qfo6hnP6zHb1t4+vbqW8xrUobcl42cXV2nrp2KjGPWWwE
	 9sJa/P4i0z2TJwWrIqgN3/0uS/A8nbP52X6954kmBaSiHa5HFJT3gJlo4vWCnzQ/KLub4
	 AU8GAWlTIj/Jrr3HT/vddl+qcrozFSMPzluyI12ma3rOScdUV39dhE72T4sG8n/z6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119513;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=cGIGyQsMM1ZyDCDwDntwYKH8/M7KiTQ/C8JNmV8DTLc=;
	b=DRrByH6vfo18ns5YpJAOywZAG4TGgL7xeumRX41WiErgfmL5XruJ1DbJ8GB8mNC8iFpA
	 uLhFgshzV1odPS8YJZiO1Mu2YEO9q6ZMD7WAV1ZMD7T80B6zuooHibhgYkHZVX7wTBGN7
	 1UPA4L0NfIih3Z67wQifYDOj9CYdtBU7rnPYeWVQ/xH4901/96Gz6sMbRen3pbxCybtdB
	 UaI311mIvJGqLbiTKdGevYvVN/TmjKz5EJ0F2CZbLp7u1MfwZsUmyLlN/z8ehXIw3wCAi
	 h1hHDWW4ZpG8sF4uLYHFeL4iHFa/HJR4valSNgh1TArNkux+zYG8uvzSFQMjZBJGlSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=F9I4vzDF;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF63606A31A;
	Thu, 24 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=F9I4vzDF
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jw91L4Qpfz5BNRf;
	Thu, 24 Dec 2026 21:38:30 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jw91B4y5Rz5B1Ks;
	Thu, 24 Dec 2026 21:38:22 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798119502;
	bh=Q+J3hGG8JrWc/x0L45MbRojN/hfY+1GdOjEQoYwcYcQ=;
	h=Date:From:To:Cc:Subject;
	b=F9I4vzDFxid3DAII+Auk1qxeW9waWXJTYymaeiyV26Ip/ZfMkKlGPj+b5LKCN1RQT
	 F+V35Ww+uJulLog1N37mIiHYeMrDDQZdmIZIt+rWuX0H5bX6HyeuyOaMAMS4Rl/lST
	 KU+ScoffsbD35qt/V/FJHjzuGk3hs5x1T20B9KdOPd1tajFG+joYDf947tu4alU81Z
	 4BQUHrky8kMuxQB69qVePTW+wXAdM6iT9agSRifMWOGzfduANpMBiyjxpVJKwB37Z0
	 5eBC1+dYQVHurnGVM2cIT78edTSVdELeCRa1fiI0rzvdm5SK21Xpm2SqW+ZKKOR21L
	 O4Mn050j2Z8yg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BODcDwM026262;
	Thu, 24 Dec 2026 21:38:13 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 24 Dec 2026 21:38:16 +0800 (CST)
X-Zmail-TransId: 2afb6b2d2048d6f-68389
X-Mailer: Zmail v1.0
Message-ID: <202612242138164953SuiYPW1U1chMbOw0THL5@zte.com.cn>
Date: Thu, 24 Dec 2026 21:38:16 +0800 (CST)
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
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBudm1ldDogY29tcGFyZSB0aGUgZnVsbCBuYW1lIHdoZW4gcmVqZWN0aW5nIGEgZHVwbGljYXRlIGRpc2NvdmVyeSBOUU4=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BODcDwM026262
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Thu, 24 Dec 2026 21:38:30 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D2056.000/4jw91L4Qpfz5BNRf

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_root_discovery_nqn_store() refuses a discovery NQN that collides
with an existing subsystem name, but it compares only the first len
characters of the subsystem name.  A subsystem whose NQN extends the
requested discovery NQN - for example "nqn.2026-01.com.example:storage"
when "nqn.2026-01.com.example" is written - is taken for a duplicate and
the write fails with -EINVAL, although the two names differ.

The check also compares against config_item_name(), which keeps the full
configfs name, instead of the subsystem NQN stored in nvmet_subsys.
nvmet_subsys_alloc() keeps at most NVMF_NQN_SIZE bytes while configfs
accepts names up to NAME_MAX, and discovery_nqn accepts up to
NVMF_NQN_FIELD_LEN - 1 bytes.  This allows a discovery NQN to slip past
the duplicate check and still match the same subsystem in
nvmet_find_get_subsys(), which compares NVMF_NQN_SIZE bytes.

Limit the discovery NQN to NVMF_NQN_SIZE - 1 bytes, the same limit the
host enforces, and compare it against subsys->subsysnqn with strcmp().

Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Compare the new NQN against the subsystem's stored NQN instead of the
  untruncated configfs item name, and reject discovery NQNs of
  NVMF_NQN_SIZE bytes or more.
- Use strcmp() now that both strings are bounded.

v1: https://lore.kernel.org/all/20261223164257850FhrlfCb2VnEF7xYHWfQuv@zte.com.cn/

Tested on 7.4.0-next-20261221 (QEMU/TCG guest) with nvmet configfs.
Writing nqn.2026-01.com.example to the discovery_nqn attribute while a
nqn.2026-01.com.example:storage subsystem exists is no longer rejected.
The same guest also exercised an existing subsystem NQN, a 240-byte
subsystem name (stored as its 223-byte prefix), and the NQN length limit:

                            unpatched              patched
  prefix of subsystem NQN   -EINVAL (rc=-22)       success (rc=23)
  same subsystem NQN        -EINVAL (rc=-22)       -EINVAL (rc=-22)
  222-byte discovery NQN    success (rc=222)       success (rc=222)
  223-byte discovery NQN    success (rc=223)       -EINVAL (rc=-22)
  224-byte shadow NQN       success (rc=224)       -EINVAL (rc=-22)
  222-byte prefix of long   -EINVAL (rc=-22)       success (rc=222)

Only the configfs discovery_nqn store is exercised; no transport is
involved.

 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..86adb9f5e147 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2475,7 +2475,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	size_t len;
 
 	len = strcspn(page, "\n");
-	if (!len || len > NVMF_NQN_FIELD_LEN - 1)
+	if (!len || len >= NVMF_NQN_SIZE)
 		return -EINVAL;
 
 	new_nqn = kstrndup(page, len, GFP_KERNEL);
@@ -2486,9 +2486,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
 			container_of(entry, struct config_item, ci_entry);
+		struct nvmet_subsys *subsys = to_subsys(item);
 
-		if (!strncmp(config_item_name(item), page, len)) {
-			pr_err("duplicate NQN %s\n", config_item_name(item));
+		if (!strcmp(subsys->subsysnqn, new_nqn)) {
+			pr_err("duplicate NQN %s\n", subsys->subsysnqn);
 			up_write(&nvmet_config_sem);
 			kfree(new_nqn);
 			return -EINVAL;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.27.0

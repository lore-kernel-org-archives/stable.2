Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016650;
	b=by8MZyVWP+EgwX3Jy3YFLvTjGT/5oN6qfJV5C42v1ndKfkLwr9F1LA4FGmC7GbTXHcaD
	 Zz/WW/bdPJ2elsHl8f8KArCeqvRvTwwpWohjA6OiZf4ALnkkCbzzM0n1IWD4GzNAgY4E0
	 ixWkp+fABzjfOnDOlA+4EjTkNAECVQjuuTNRLYrTd8yu6oc8/Awfi376BFoYprTO05kO7
	 7NbbGh255iJ7MZUk9lZrRFJuB+ALyG1Pu3IpyNbxMPFfLUWihkZ7z7wLe0VlOrl12Lv8g
	 ipL+pHUsTYM+vftNQ3HKdsL1W5BU3iCwhEtzK2IGnYebjlrark/zA6iR9EXlWMVnFNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=NAOcMEVoG5Ef1Pbl0OgbI9vjVmzTEm4d4wpZ1mxwY2E=;
	b=zThO11N9AsSXLasa/DZiKsKKZwWIbgNIM57vjzmWb3F4pSDeWrAx6FcoLxfIA6QT3fFC
	 uaPXq0uK4/aVexKsssgp3QLR7WljRyqtSKyqz7V04UhCAgSNc8vgiiVaPbCaBJv1sOodG
	 qBwnTx8TFh6Jd5Ca17Ul0inyk/LPfFqxC0rj5OmErQU714LhTakW/OlsM2XiwoKxOffCg
	 lgqy8+AiG9+oxTZvwlvdmiBcADet2fTtaV3ovGkjUPaeKTWjOzfMe+tV0PKcQsGOCyWKI
	 cM+EO884sUIwqT3RwVKT2u6zYMwKpYzjkMnm4ywKNYLFVzDBnI/MQYqdUwBrIH9LFHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="xRjmv1W/";
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F39606A31A;
	Wed, 23 Dec 2026 09:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=xRjmv1W/
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvQzD0Q1nz4yjjC;
	Wed, 23 Dec 2026 17:04:08 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798016648;
	bh=WLFf2fGz+IOq7Gal2CPvsfzW+BCNog1zFkROjvlz5qc=;
	h=Date:From:To:Cc:Subject;
	b=xRjmv1W/SZvCQtdw1vCWw40VAUZBb1Lp+XXASfVYE0e8paK8Uh1Y1cQofMWb65biI
	 OFEObTKURApDlbDqhHyyipvJDaQ8QrRyFAwaD9qccSdB0qzY1lIybKHZkyNznCg6t/
	 5LfiZHQyrOnYBzRRqpYZpI7449V/Bcb//zfmL38Qi3PoD0n+JCyx/7Cfc796Fa+GJF
	 h9D/e8QlL6EEXdhuvbbSG8eWfivBKn6t/PNsdT25u9WgEXRXmlcmuYQHF1OWoB087Q
	 esrs1y6Nq/W/Fqb5K2mwwIEew/Uh1qd2LluHwHvJy4eHKC2Ot1n8UvBZGpJY2ZBX5U
	 VIr8iFo9uxy3g==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BN943w1029150;
	Wed, 23 Dec 2026 17:04:03 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 17:04:05 +0800 (CST)
X-Zmail-TransId: 2afb6b2b8e851d8-781d8
X-Mailer: Zmail v1.0
Message-ID: <20261223170405526JBAtQF92mnuubDyYQneIN@zte.com.cn>
Date: Wed, 23 Dec 2026 17:04:05 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIXSBudm1ldDogcHJlc2VydmUgdGhlIHBhc3N0aHJ1IGRldmljZSBwYXRoIG9uIGFsbG9jYXRpb24gZmFpbHVyZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BN943w1029150
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 17:04:08 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8E88.000/4jvQzD0Q1nz4yjjC

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_passthru_device_path_store() frees the current device path before
allocating the replacement.  When the allocation fails, the store returns
-ENOMEM but the previous path is gone: the attribute reads back empty and
a later write to passthru/enable fails with -EINVAL because ctrl_path is
NULL, so the administrator has to set the path again.

Allocate the new string before freeing the old one, as in commit
2f271b812170 ("nvmet: preserve device path on allocation failure") for
nvmet_ns_device_path_store().

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with nvmet passthru
configfs and failslab fail-nth injection.

The kstrndup() of the write is made to fail with fail-nth while
device_path holds /dev/nvme9.  On the attempt that reaches kstrndup():

  unpatched                            patched
  device_path reads back empty         device_path still /dev/nvme9

failslab must have ignore-gfp-wait cleared for GFP_KERNEL allocations to
be injected; the injection point depends on the allocation order in the
configfs write path.

 drivers/nvme/target/configfs.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index a276d0b849c7..5246657293e9 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -976,6 +976,7 @@ static ssize_t nvmet_passthru_device_path_store(struct config_item *item,
 	struct nvmet_subsys *subsys = to_subsys(item->ci_parent);
 	struct nvmet_passthru *passthru;
 	size_t len;
+	char *new_path;
 	int ret;
 
 	mutex_lock(&subsys->lock);
@@ -995,12 +996,14 @@ static ssize_t nvmet_passthru_device_path_store(struct config_item *item,
 	if (!len)
 		goto out_unlock;
 
-	kfree(passthru->ctrl_path);
 	ret = -ENOMEM;
-	passthru->ctrl_path = kstrndup(page, len, GFP_KERNEL);
-	if (!passthru->ctrl_path)
+	new_path = kstrndup(page, len, GFP_KERNEL);
+	if (!new_path)
 		goto out_unlock;
 
+	kfree(passthru->ctrl_path);
+	passthru->ctrl_path = new_path;
+
 	mutex_unlock(&subsys->lock);
 
 	return count;

-- 
2.27.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560654;
	b=1qLliFQi4AypAWQEJYAuwwv24vb6p7VunvgveyYON8Xed4PVWwctCJR/io1A9zkumTXj
	 O21/+A4nRHyD+toGKItTBn+VvxZ2397CZ2fdA/Crx85kWCMuhqtir744sCHzVHJ/syAtY
	 1+37pjaJB1rVRiUNWMyRsUzA8qKr23Uo/DBb6ElLrXCP+EwPwrIS9xkp+b4EQ+mEyx9a0
	 xk5obDBzEfLMhq53afEzk5PLcKSKoIaa6XOZU8GY8D6Hb/+sZ8lST+YJYoU9al0DLDy/j
	 jGURQvNlGkPHA5wast4HJz/sjFSbf5yqvxa2X+FOdlKBDzqBd/mzwOJD1WxlY6c8zsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560654;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thFQOhjjMctoAy9ByyLcvFK5M1yqq7Y/MKZV+7UN/mU=;
	b=WocKF2QvH7EWonhVtp/CvhXlX5opKGxFkMUrgiZyK37Ui4VLlbG9Rgg5/UKp28F4C6ob
	 YfzfTOq2FcgO2lR+927TydS2X8XnEN/4ilepwACoRrGCbXuyXEhhvhQunZ2Em2StMsEZW
	 M2wj2WmL0vYYidMjyBNfbadvcD1uxCH8OjEytl5xTHniKI2+w2q5biOFa7gg1zBvJ05HT
	 2tjMmjtxVUxVr4xiUK6X7GTMjB//KLcRt88TJUUyiJrhSkjWG2lBxDoLzvNODfFQT30La
	 uhhMebZVHWDfJk55/ao463+58EE1qgs1uow08kz1dTDWbsYz77ru6/pyIgcZm5ZO9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=IEUA4Hdp;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599C9606A68F;
	Fri, 18 Dec 2026 02:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599C9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=IEUA4Hdp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797560648; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=thFQOhjjMctoAy9ByyLcvFK5M1yqq7Y/MKZV+7UN/mU=;
	b=IEUA4Hdp+xWr9H9YArvhJ9+mz0biEmOeKiCKE9AggfI1tjsnw4DyQ5hFVKnJtJUbThbN9WeLegrK/iOtZ2otZs8oo9u1kG5JHuipsAcrPGs3cM7bUwZF2AR4l+uYgllqQFXYozqWLmrXCqRkoehhe1IUpOtuxtuI0Ifepmjji94=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07755224|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00681912-0.00294137-0.99024;FP=13503323673918858938|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kQZXxLw_1797560647;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQZXxLw_1797560647 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:24:08 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] firmware: tegra: bpmp: keep the debugfs read inside the buffer
Date: Fri, 18 Dec 2026 10:24:07 +0800
Message-ID: <20261218022407.136844-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

debugfs_show() asks the BPMP for the contents of a debugfs file and writes
what came back to the seq file:

    err = mrq_debugfs_read(bpmp, namephys, len, dataphys, datasize,
                           &nbytes);

    if (!err)
            seq_write(m, datavirt, nbytes);

The number of bytes is reported by the firmware, and nothing checks it
against the size of the buffer that was handed to it, so a response that
claims to be longer than the buffer makes the driver copy whatever follows
the buffer into the file, which is then readable from userspace.

Limit the length to the size of the buffer.

A userspace copy of debugfs_show(), with a 4096-byte buffer and a firmware
reply claiming 4196 bytes, is reported by AddressSanitizer:

  ERROR: AddressSanitizer: unknown-crash
  READ of size 4196

Fixes: f2381f652266 ("firmware: tegra: Add BPMP debugfs support")
Cc: stable@vger.kernel.org
Reviewed-by: Fang Xieyan <fangxy@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/firmware/tegra/bpmp-debugfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/tegra/bpmp-debugfs.c b/drivers/firmware/tegra/bpmp-debugfs.c
index 33c6300af964..da8c871df04c 100644
--- a/drivers/firmware/tegra/bpmp-debugfs.c
+++ b/drivers/firmware/tegra/bpmp-debugfs.c
@@ -617,8 +617,12 @@ static int debugfs_show(struct seq_file *m, void *p)
 	err = mrq_debugfs_read(bpmp, namephys, len, dataphys, datasize,
 			       &nbytes);
 
-	if (!err)
+	if (!err) {
+		if (nbytes > datasize)
+			nbytes = datasize;
+
 		seq_write(m, datavirt, nbytes);
+	}
 
 	dma_free_coherent(bpmp->dev, datasize, datavirt, dataphys);
 free_namebuf:
-- 
2.50.1


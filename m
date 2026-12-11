Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984218;
	b=AG/d5Ae9BCBfsIULwlb59rfoAgnvjUEuXDZDySNsoqy6sr8vjD/KN8YNMr43HKJFQnmU
	 5HP65AxE5FwW1e7SdC6bVlBrr4hijiUrSvkW8G93So1qD0sdMbOjEQl2g3gahi49oDZkF
	 crEDa+sqoNUEeXT3ASKadFPuQdprZdWc5jmorU7bQDb/lM/K/H/yQYStz0EsNBAk0FrKc
	 v5h5YsTisTP1kEIiPD0NZ3/4VpZzSlzwRvg2S01dIAbrG6IusIngxyXw5bK4LNxpc09x4
	 p8xI+jBPGh7+Vn60DudUX77/47Dtp4h6H8Gxo0b7BCmDcxi+rPhGFjWSOEikQLTy/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984218;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vj9e0FpBhEC/1a4pf8agUgrwoGG3P7cz9AhFkxOpv+U=;
	b=VRIVM0gxDhM2hdQx+ZdFybdl4/LW5izHmdJPJHo/AVHSA+VaugRq1wE6I3Z2Eo15m1fd
	 lU7T09r8B783u6DtMY5OtvkpVOrhkH9iKTf1Uzy9AwJBCZU8eV8xzBEu8Hz8v4xINJxaJ
	 zNvmzqVnQBM3huygWrd2N6wr99MRAXb6LnOjHzpM67mU7EYTyrLFt9Nmo3ybvO47JvjUN
	 YnaVzHjFx86T6IRbfhTB/rzpghuIYq/8FTQKFZ7KaHQCoNUMgYACXS8Wyf+LAI75HcKFM
	 SQXEsJCuhYcdNkGQ/dIDRycund//bUnYbY59gM+kQJLGpK91OJ4fEEdn7QNrJeKN5mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qFTxuUlZ;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30099606A33C;
	Fri, 11 Dec 2026 10:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30099606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qFTxuUlZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984209; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=vj9e0FpBhEC/1a4pf8agUgrwoGG3P7cz9AhFkxOpv+U=;
	b=qFTxuUlZpvxCL+eg6W833GHueWxmrpz9gLCrfoFixlBxT9TPBcVEI1cEouKnhfS8Zb8/UzO/qt6+x2ypIJ1FG2KOpxtLusSyF3nAtbPBk5vjq6/dLEOwgHyI1cizaeT6F27frbX/Xo3eixPwV2RHhk4ts8Ouh9UIi++GdZ00Xso=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09031605|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00371091-0.00087984-0.995409;FP=13650755893198421786|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kLVy-nC_1796984207;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLVy-nC_1796984207 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:48 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: linux-kernel@vger.kernel.org
Cc: guozh23@xiaopeng.com,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] firmware: gsmi: check the variable data against the SMI buffer
Date: Fri, 11 Dec 2026 18:16:47 +0800
Message-ID: <20261211101647.1859726-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

The variable data is copied into the SMI data buffer using the size
given by the caller without checking it against the buffer length.  A
variable larger than the buffer overruns the memory shared with the
firmware.

Reject data that does not fit the buffer, the same way an over-long name
is rejected.

Fixes: 74c5b31c6618 ("driver: Google EFI SMI")
Cc: stable@vger.kernel.org

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/coreboot/gsmi.c | 3 +++
 1 file changed, 3 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the Google EFI SMI callback interface; not exercised at runtime.
diff --git a/drivers/firmware/coreboot/gsmi.c b/drivers/firmware/coreboot/gsmi.c
index e21e7408cc6d..cacc2abc92e6 100644
--- a/drivers/firmware/coreboot/gsmi.c
+++ b/drivers/firmware/coreboot/gsmi.c
@@ -451,6 +451,9 @@ static efi_status_t gsmi_set_variable(efi_char16_t *name,
 	if (name_len >= GSMI_BUF_SIZE / 2)
 		return EFI_BAD_BUFFER_SIZE;
 
+	if (data_size > gsmi_dev.data_buf->length)
+		return EFI_BAD_BUFFER_SIZE;
+
 	spin_lock_irqsave(&gsmi_dev.lock, flags);
 
 	/* guid */
-- 
2.50.1


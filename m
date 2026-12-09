Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812005;
	b=bdPhuMdBon3h3UqjR3Gj4EaFS6tYFUbaehquvqp3AkpYzG+khAyL6s9VChAxYR6in+Kd
	 yeZHyKP0f0lPW1I6ay3Fd1iUS9A/EoBGlfeM+YOOfq+wxy4Y9DKevCAEkzmYbmHmSdw05
	 FCKuUvHf9ud8HV5JVjz+2Z7vOGRsL0L1ptoKZg7xJYJ4ybDNLMSOMMoeWwh00N1+WP4YJ
	 qTG4zrXZbeIxoRXmORxXP9dOf1oNiy/5m6YYZwgd4klm7Goe4zKhLUXdvsx4F4qeLnzh4
	 /krNRTmc3j6s027ppJhGlu+X/eizyHt+PzngFK4aW3GXPWO6SLQA/3YCFILnrZHfObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=0FyPe8UGpr0Y9tJGUzp36QzG1SvZ5mHTE8Pyy4N/ses=;
	b=GfWm8H7mwFPGTk3NVlLWFBknQjkyiK7dwg0QLXHj9TZ1gIrRuN850Mvp4WDnaIY/qELd
	 AtibZQjpOS2mtqoTcYoCI3KKIRlddxCEfooE9CXRs5kLMeAupQGF3rURBt3XYxRNLANNA
	 5CenrB17xQtfMyTQReCYsVKaxWI3SIIhe4OEmP0oTdxRVLFf4YCXWPuS3CqZUKOA25B0g
	 oojSL4jHL2Vszf9X2gyGyjYwws+qETmt0vxEhP7RuofvlJ05enqWr3A2SJ0WivQByNfv9
	 tB8vtsIboQJnyRReRT839R5yKwxk2zbeaj834U5ZQiMXPj6txCEbF/zRARo3zWdMbPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=aXiHPNV7;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F052606A31D;
	Wed,  9 Dec 2026 10:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=aXiHPNV7
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jksSh2nVjz5B7RV;
	Wed, 09 Dec 2026 18:26:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796811988;
	bh=wSMoQizdtTJ7aufLs492kETgToYwGxaR+zUR33UUbtg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=aXiHPNV7cAPtKTjDEE3hyuu1A1uFd53k+1nD2JlJQrDQ7zkqF4rGkQnAHPPeiQKXD
	 5IaGJTBxaKd9wP2G5WFEl4BtA1Dfkg8cj21rMczCtUoPwnxm05vn2my4z1AhrWNCgU
	 UFTk/oLwOWA6GbQf3uynqWRnpQ01cVTnD8hx1gWUUoI35Tlh5DaIxpcZmniQw8zpkX
	 02HjJc0gbJR6uBRTIhIxuhpdqbhpipVSLuv4gJAb8sJk/HWiO2+ERQo/aWP0PN2xZS
	 OWgscdF5XjqIqspoM5Ea7bsnkkzwt0vUQo4Hy2kFsY6UVjhPB1+S6E6mst1Q8i7FOe
	 Odter4c5nm3+w==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6B9AQMiP000695;
	Wed, 9 Dec 2026 18:26:22 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:26:25 +0800 (CST)
X-Zmail-TransId: 2af96b192cd1cf5-a5368
X-Mailer: Zmail v1.0
Message-ID: <20261209182625362SRTsczUoqeY1BSdPUbyYY@zte.com.cn>
In-Reply-To: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn
Date: Wed, 9 Dec 2026 18:26:25 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDIvMl0gbnZtZXQ6IGJvdW5kIHRoZSByZXNlcnZhdGlvbiByZXBvcnQgdG8gdGhlIGhvc3QgdHJhbnNmZXIgbGVuZ3Ro?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B9AQMiP000695
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 09 Dec 2026 18:26:28 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B192CD4.001/4jksSh2nVjz5B7RV

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_execute_pr_report() takes the number of dwords from the command
(cdw10) and allocates that many bytes without comparing it to the
length of the buffer the host provided:

	data = kzalloc(num_bytes, GFP_KERNEL);

A host can ask for 0xFFFFFFFC bytes with a 64-byte buffer.  The
allocation then either fails after the page allocator warns about the
allocation size and the command completes with NVME_SC_INTERNAL, or it
succeeds and nvmet_copy_to_sgl() fails with
NVME_SC_SGL_INVALID_DATA.  Either way a malformed request is reported
as a target problem, which the host may retry, and every attempt costs
a huge allocation.

Reject the command when the computed report size exceeds the host
transfer length, and report the bad dword.  The host has to size its
buffer for the report it asks for.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a 4 KiB null_blk
namespace exported over nvmet-loop with resv_enable=1.

The guest sends a Reservation Report (I/O opcode 0x0e) with NUMD
0x3ffffffe, i.e. 4 GiB - 4 bytes, and a 64-byte buffer:

  unpatched                            patched
  resv_report status=0x6               resv_report status=0x6002

NVME_SC_INTERNAL comes from the failed 4 GiB allocation; the patched
target rejects the command before allocating.

A NUMD whose 32-bit byte count wraps may still pass this check; when it
does, its computed size is within the transfer length, so the allocation
bound still holds.

 drivers/nvme/target/pr.c |    6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 8c818f24815b..9be050a76dfe 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -861,6 +861,12 @@ static void nvmet_execute_pr_report(struct nvmet_req *req)
 		goto out;
 	}
 
+	if (num_bytes > req->transfer_len) {
+		req->error_loc = offsetof(struct nvme_common_command, cdw10);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	data = kzalloc(num_bytes, GFP_KERNEL);
 	if (!data) {
 		status = NVME_SC_INTERNAL;
-- 
2.27.0

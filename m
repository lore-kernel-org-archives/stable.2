Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.93
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781643;
	b=yzFhOwzcQLlA88WYLVjlgjKKBe7bOojO/0dItLFnimadnbZXoJrDm3gT2x0ndyv6fiUr
	 +qSrRDutYnmxQ1xkxqDSjEDncZT+iQ8LwX2EojGWSGZRd1ECDnYQ7uK2wxnZJumthf4V7
	 0lgdJ9E8T1h+wOtKzyeuKGvuwQUK1+ZUkbucW/pjBEMawv1leoYwp+7+twDXGuMAk4ORQ
	 NEt+btfuF2fiWTD0m2HzsId0wwT4KFWt1JNEIyAC/7sBeHy+hXDzC0meGkhA3jTaLrcUI
	 fkyKQ60hmUYJevu2s5eMJ+8M+iAKhHYwQnsdvhsqAyUmcaSnhUlKWY/EaDAWql5YjIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781643;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=NNCpXdTk6D1hczOWpGDohJk2WcgP1GlqobhK29rCivU=;
	b=CeLm6BLOoTIiLiRN5AWNcQbzvNtLkj2DUOyuTFoJPCJijM3rh5Q2EcMYW9iG/gawHKmh
	 NZyFLVKKUIUla6d+NSPyf8HccBlcIIF7ZoovWVpfbzQ0g9INTefTSHcF609DH91BDEb5e
	 yg9A+S4z/GI1Zits67rgQXjsSdr+xwWomlCp5TZyjzTAjeTbrcurCvYCRcQ8D3hziHdnb
	 ZQLA9fQWc1tgdwNeNqe+P1uv92dJIxSMbmre4eHC5VNOojUQbsFA5xUpRMKhR00qw7XB3
	 p0vv/BPyOxe85Vntw7CTJ0AerfrCgfTbV1pBv2S6EhvUUK477SSMjAk7PNCuScbJ4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b="bhmS/taT";
	arc=none smtp.remote-ip=57.103.79.93
Received: from outbound.st.icloud.com (st-2005e-snip4-11.eps.apple.com [57.103.79.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB866606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 05:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB866606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=bhmS/taT
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-5 (Postfix) with ESMTPS id 75A7B1800157;
	Fri, 01 Jan 2027 05:34:00 +0000 (UTC)
X-ICL-RepId: 01a2cfbd-9efb-7de7-83a5-addf308b271f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798781641; x=1830317641; bh=NNCpXdTk6D1hczOWpGDohJk2WcgP1GlqobhK29rCivU=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=bhmS/taTxzBjiEMrJktrI2joG5PSysDiQS8D5tvPBb5TVKzE90fUFbCsDvV5/Sty7ZfrJBKc0dBHQrgCKMFA8kif1lrkI7GWaAWVw4vEhFjDFv8UlcvyDE3MPdeTSYrbAnXJCh0SywSEkXlY3EKVJC30VRdzlUqvGhVwTwxxRzyTwamjdjwxRI6VDatOBaBKXD2rFEPalSfetzove6f3pNF3lKpwHa3zuH3YpnWmzZ22J1N7JUAfQ5K9/5UeINmFHhkgP2Bp5a81t9mQoOHbE50sftwqzqyHmoe/dlf8zUas/Q6NgF8V1CxtkL7SNnzyzaPsj7Y1SAWooY9m4iMlng==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-5 (Postfix) with ESMTPSA id 3B409180012B;
	Fri, 01 Jan 2027 05:33:59 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Cc: Kartik Rajput <kkartik@nvidia.com>,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH] serial: amba-pl011: fall back to PIO if aligned TX length is zero
Date: Thu, 31 Dec 2026 21:33:47 -0800
Message-ID: <20270101053347.43770-1-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-GUID: 3zWN0ZkI-u6j5rLuQKrDOqFyUjXPgIoT
X-Authority-Info-Out: v=2.4 cv=DOEacCNb c=1 sm=1 tr=0 ts=6b373ac8
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=YY_-XKmoFe4A:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=fpMW3eChgMEhEGMGJwAh:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8
 a=RCyWdm0oGJnm_TPxNJcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAyMSBTYWx0ZWRfX18+j4v23PkCH
 E9NEW7nT9t2hkERKw6BeEii+MqDuSBktAwm/N6DQnTKaqBe7a9vlfprq3JWT3KmnRs529MPzo+E
 viycsyQOCSL/+lnz6m8oz21dmVV5ZNf5EL1O9krYWlCt0D8dtBeYyvqNpU+tp05CEMomfJ+3ifu
 9jBWXWapo/B/0pWnv5jxO7EX227CxVyPhW1VEmUxjXU8BVLNmHSNO7GYnzMNoKaMQUBGo7rfGVY
 +hDsYDjrB2SlZgyrC8copEKZdciqD8d4GkxW7JW0PJF49bIxE68epEduMcaQYrguKmrNBshStrm
 etHVIobGLRZDVX4Neh0MBvIkG40Rv6txzw+u7dWlG+2ZhD70owdLQ85jX33X4Q=
X-Proofpoint-ORIG-GUID: 3zWN0ZkI-u6j5rLuQKrDOqFyUjXPgIoT
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAyMSBTYWx0ZWRfX8Qvuzq9B2drc
 9yT4Vzdnk1rrPXd85YRoBi4Ha2kAXzDhcZZEq6b8xRtyDiJSoG0GUJouG9AkcX/2Q6dUm60eN0W
 qFHXLy/ZVgd8LpAvA8vu3jtaKzuc1cw=
X-JNJ: AAAAAAABvYdSgj4SbdlQ0zd1s8Yh6ECXSSTBGibXJkjj/A+J+h3SiF7WE8asMxupgqu/0y
 38Y5DK6x6I1elrstgi1bON5uFMMYMAJeKpiR2ajDiraPmRBIBUoANsL0tV27l+LyaT+MrF
 N9RVrfT6bHDcP0weHpHxkGlcKdvlOSBcnp0j88bV8QkAzbirBzPFFvJjldqCTd/7ioevny
 ocJInlr+cpQI82eL+3VIn4E17TwoQbq/2LT1MEA+2Q9R8inl3UP6JqCiTsVjTOOuil+6oT
 dq8CBWxxJakcs5lpedX3a8HAkBoODiya/Yd50FMMYF0LwIpfkjxzDOWxHoz/penEBU1UAg
 6xHfNMQy7WcVIuzHmTmS/1je97kKRy7aPOmu/580sBxAJ7Q+pvEUsJIZ/nEc8qVAiXgaPS
 Er9ZhHGStsZkk+m/37RM7Sm/f6B4mn9MkgVsKzHAzgOgWn0VChvhMjJXAM8iIdod+tp84r
 s/zhcCBVZRtm8YImzzrDzjFD0Yi59FwhZhxITq4rC0rR8JrUJzqUIlr92lmP6qHzZ4kopI
 mAQYAUPfNkg4JYRp51diBg3nOJTXda/+SGzhvk04yhYD/uTHlvOgiMP5+R2YdjbqVrGSI3
 uy/OxIhOyfVwZxBK6iL/3w/5miOlFz8MR6oncRf3EfniXa8kfmnNmNzxnlWmA7mEmC7xlJ
 kCgG2bxjShMQL75ImDULf4tvdscXRYjzHE+ksolehYquF/1jhp/IgoH71Lwr3m/xFCDvPM
 baDxcARTHz9UvgFJn2C3UOH9qpjb2LTibEJN0/o1nl3bQbA6qntwVrJUVNLB2RfZaClzbz
 25+3tDI/+N6up+K6VMc4w17IhzefE/BEB3XC0x2e6GCRPBk6+CzmxqZqZq76/5K6LX5WoU
 V2j6Tekz+KiM/1BME3to2PGqhwBidK3P6nTeq7vNChd7uTcwWug01is0pLbJVP03NBa+Am
 Fh7tO9f8MLMxdg76EYwNE2ac61me9NUVwZTP6xa4EM2CLH98tVmtf31NhCVkmA76S0eYEg
 kS4NRmsmxYe1hSjbgehFBczjiIvB8m6NXg8QYWX2DOUHzZOIRpsLOQ+7+AoG55OjG2DUx3
 PIo65afrc+HolqJYsiF9O1Ev1NvyTrgO9001yuxnZGgmej9w19FIzBlUBmZn9ZRXreI9DF
 VNs0uwo57nJP7KF+grIDzt/Y24WEUgVWI6UAYBVuy5P5NUfmD8VJzYTVTA1eUKUpwKkAW0
 BVTM67kVl7/QchhuDPPBSezTi+JGUX5n+8y0Mm6J9DAPIi29NFbQDFufMhCMJNZ6yeyTX4
 Q=

Commit d925538446d3 ("serial: amba-pl011: Respect DMA controller's
copy_align requirement") aligns TX DMA lengths down to
1 << chan->device->copy_align in pl011_dma_tx_refill().

On HiKey960, uart4 is a PL011 rev2 (fifosize = 16, so fifosize >> 1 = 8)
using k3dma (copy_align = DMAENGINE_ALIGN_8_BYTES, 8 bytes). When an
8-byte write arrives -- such as the 0xff36 baud-rate command during
WL1837 Bluetooth init -- count passes the count < 8 check, gets
decremented to 7, and ALIGN_DOWN(7, 8) turns it into 0.

pl011_dma_tx_refill() then maps and submits a 0-byte DMA transfer,
triggering "k3-dma: DMA ERR" and leaving uap->dmatx.queued set so TX
stalls and Bluetooth fails to initialize.

Clear uap->dmatx.queued and return 0 to fall back to PIO when count
aligns down to zero.

Fixes: d925538446d3 ("serial: amba-pl011: Respect DMA controller's copy_align requirement")
Cc: stable@vger.kernel.org
Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
Tested on my HiKey960 (Linux 7.4): no more k3-dma DMA ERR or hci0 0xff36
tx timeout, and WL1837 Bluetooth comes up fine.

 drivers/tty/serial/amba-pl011.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl011.c
index 7b1f99395..f9fd9ffe8 100644
--- a/drivers/tty/serial/amba-pl011.c
+++ b/drivers/tty/serial/amba-pl011.c
@@ -689,8 +689,13 @@ static int pl011_dma_tx_refill(struct uart_amba_port *uap)
 	 * requirements. Some DMA controllers (e.g., Tegra GPC DMA) require
 	 * word-aligned transfers. Unaligned bytes will be sent via PIO.
 	 */
-	if (chan->device->copy_align)
+	if (chan->device->copy_align) {
 		count = ALIGN_DOWN(count, 1 << chan->device->copy_align);
+		if (!count) {
+			uap->dmatx.queued = false;
+			return 0;
+		}
+	}
 
 	dmatx->len = count;
 	dmatx->dma = dma_map_single(dma_dev->dev, dmatx->buf, count,
-- 
2.47.3

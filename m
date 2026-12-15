Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317322;
	b=YTuTN2dv/0bW0Y0bf4vu/cByLCEri8HOC9NhmJFd9oT+CEMmQ9v2JObPKdLPbu30nHtv
	 l5UqKFfxiXXLYSWSZK4UAE+Y9NTDLHv5yoJ1zOVUXR0BST/aJaeuYhAyZR7ce9VmBEO85
	 +KXUM+THz333wWJ2r/u+XTjMmonuyYQkNAMMlWWGd2Y7jmd6Hf6BRj209ytraD0RnKjiI
	 4rMBY7ufKrW6LBEHoqOvTnwBI4QFc0QhW6ZF+oS1CQavBZMv/805ggzonawrpu5bvzw9B
	 UOSyPm+qELuJsDH9bY/N3ciLOkZkCRkntfOzS9vswiZywveBJTOQmm+/Y4YlPpddGSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317322;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:
	 X-Original-From:To:Cc:Message-Id:X-Mailer:Content-Type:
	 X-Lms-Return-Path:From:Subject:Mime-Version:Date;
	bh=69zOrA+OlFr4nLbxAxlFuOYpjWLtcrDsdfgxji0jM3I=;
	b=0MDX7RBB07OS9H6xH8paU2Zn0yn0cvyxJY97JNOe9Ky4vsWoQCEOnQia/HSC5/zDlB0k
	 3n+cCCUY2eID5iW3HTKiiZp87Xp9E7eVeRmBkHfdulkjnFer8uqxDAYccacWVEK7vZFdO
	 cKex9SEsZe59AwmHs2DBycjxZXw4iVxynfr7+tvXYwh8tem0nMiG7aXuwGbQFnR8prENq
	 2PazQAWdxs7MzMbSYkOz2No9xdKbJkXbWW2m041Sbhx/4Ax1gQNkqNnpcnSVdzKQ5Qc15
	 Hha8m67YBgwtMZOs9G5hHz3P4nI5TQKkED8QquwQy/OHwlemjHJw4zv8egSLW2aIHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=E9uY4gZU;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68822606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68822606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=E9uY4gZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797317315; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=69zOrA+OlFr4nLbxAxlFuOYpjWLtcrDsdfgxji0jM3I=;
 b=E9uY4gZUF5B0O+kyF0dDFCC6gD3lb2DiwT5+0l81pjk2Rb2PoT2I5fiJux/7pFpjc/w2kp
 l0PYFVeFMfu46sXQEzqYyeqPFBF8JOYks70/mwizmMGsvFBbl/DXhOHfPr/JfALE4P8ATF
 Y5Tr04SUpc2lem78E5nrckxMlqON+zgTGmgjpw2k1Gn3MNWy3NY6bbFROhZDCZRdBuc2Iv
 vt3iFmENodjaE9cVOpL6Bvhy5rVixLpq6dCRg0hvgQveq375m2MNFdsg5ITBrtFvxm9Zx6
 Ytn+yQCzr9v2A0X6WaP0PYXc1xSiNuemNqCjR1aARDP2FhZI+d329sEdosCRNw==
Content-Transfer-Encoding: 7bit
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
To: <linux-scsi@vger.kernel.org>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, 
	"Bart Van Assche" <bvanassche@acm.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Message-Id: <20261215064818.62214-1-jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b20e2c1+5d9ab5+vger.kernel.org+jiacheng.98@bytedance.com>
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Subject: [PATCH v3] scsi: sd: Fix out-of-bounds accesses in cache_type_store()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Tue, 15 Dec 2026 14:48:18 +0800

cache_type_store() caps the MODE SELECT payload length at 64 bytes but
does not account for its offset into the stack buffer. A MODE SENSE(6)
response reporting 68 bytes, a four-byte header and no block descriptors
therefore passes 64 bytes from buffer + 4 to scsi_mode_select(), reading
four bytes beyond the buffer.

If data.length is smaller than the combined header and block descriptor
lengths, the unsigned subtraction wraps and len becomes sizeof(buffer).
The payload pointer can also lie beyond the buffer, causing
out-of-bounds writes to buffer_data[0] and buffer_data[2] and an
out-of-bounds read in scsi_mode_select().

Validate the combined offset and require at least three payload bytes.
Reject lengths exceeding the buffer instead of sending a truncated mode
parameter list.

Clear block_descriptor_length and longlba before MODE SELECT: the
payload excludes block descriptors, so the outgoing header must reflect
this even if the device ignores DBD.

Fixes: 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache type via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
Thanks to Bart Van Assche for the review.

Changes in v3:
- Reject mode data larger than the buffer instead of truncating it.
- Simplify the offset and payload length checks.
- Describe unsigned underflow and the resulting out-of-bounds accesses.
- Clear block_descriptor_length and longlba to match the payload.
- Add Cc: stable@vger.kernel.org.

 drivers/scsi/sd.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index a1b21ea14e54919ba9f8718d67c48e71618b1af9..9000d445b840fa95bdb473f76df16077eae06a71 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -227,6 +227,7 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	char *buffer_data;
 	struct scsi_mode_data data;
 	struct scsi_sense_hdr sshdr;
+	size_t offset;
 	static const char temp[] = "temporary ";
 	int len, ret;
 
@@ -268,10 +269,13 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
 			    sdkp->max_retries, &data, NULL))
 		return -EINVAL;
-	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
-		  data.block_descriptor_length);
-	buffer_data = buffer + data.header_length +
-		data.block_descriptor_length;
+	offset = data.header_length + data.block_descriptor_length;
+	if (data.length > sizeof(buffer) || offset > data.length ||
+	    data.length - offset < 3)
+		return -EINVAL;
+
+	buffer_data = buffer + offset;
+	len = data.length - offset;
 	buffer_data[2] &= ~0x05;
 	buffer_data[2] |= wce << 2 | rcd;
 	sp = buffer_data[0] & 0x80 ? 1 : 0;
@@ -282,6 +286,9 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	 * received mode parameter buffer before doing MODE SELECT.
 	 */
 	data.device_specific = 0;
+	/* The payload contains only mode pages, not block descriptors. */
+	data.block_descriptor_length = 0;
+	data.longlba = 0;
 
 	ret = scsi_mode_select(sdp, 1, sp, buffer_data, len, SD_TIMEOUT,
 			       sdkp->max_retries, &data, &sshdr);

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.39.5

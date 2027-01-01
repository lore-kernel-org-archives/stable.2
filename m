Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835447;
	b=KkO+6wE2mdyZ4i48hUzxW9NWs3x1UqU2bugqtB5Gn9ruB6VdLc9iQpmOU4Hvt3bTZ2Wy
	 nArvMTEfvi/VWT9czad2RDlcxy0bbzIkZSb7KDA8JchxlPIv3CsLD91ZxXcLDH/KmoJxw
	 0jpdL3l560/mbm1czU5SUy+txGiz4/CLYLdc7Rdoxc3ztgVusFcSgevduDJIktEHKmr2K
	 Vt0FzBX37qzMfKTEt7HwM9oxhFphtcYSEJrmoMiCSyLpuQV4i34q8LWn42inToCGYV2n/
	 qaVyg/uPGZM3kuAVPVNodOpWKdr/HOtVzAzsdCrhSazMSL2eNSIXALhl8/DW57klbFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JfA8zO7ze1GpHZX2DuwetxH2A1pLk1mIRpPmpU3+lrg=;
	b=k67df5fu4UGiz9RlaxKf5p9FGOjIAtZk2LvAMfWJvoRIYmU+tw1V9F3SUC8thbS2SeQQ
	 FoNTjqhqChnRnWxPkAQNoxkTYUgGkieJMv1SUEsjipuiiBnZepQrNWDC8lp1yb/A75PqG
	 pB6JflKjO2o+So9siO4pu1iADtabg72wZfbjy5Ie0WByXxEriS7jzdxz/Emm/Ha7yy4bG
	 KOLdJSWqf+eyuH0ZzFaTFhY1cQ3CHp2ors7QtAQ7NH/loehiSRLU9UV/a0Ybl8t2kS3E0
	 u3XkjCT7KY8eWzzLdg/y3rQ/efdhTyPXA8QONuAARueSTrE+SwzJOzcFxmk17SlSLSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvEHFjYq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118A0606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118A0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvEHFjYq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5638393f8f.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835445; x=1799440245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfA8zO7ze1GpHZX2DuwetxH2A1pLk1mIRpPmpU3+lrg=;
        b=pvEHFjYqgxWaAco1Uc7UnAT9hmS1yRFRgopqw2NYMgYi5flJ+Jjs7q1yPiaLlMSjwH
         2MTN+E20ojlfmZVsi4maA+Beq6kLOLm/7PFGiboDk2Dc3b+u5ou5YoHZiwCIH0SxMTpI
         YmOVDIOGX8t2gCrtiAYampsL90xMa5Bw8IIa6NIO/ZZWzRkcp7sOYCQmNVstrilcZODL
         04uT+MmWfcBH3o2BGd7lDQo3QeoefgP59mZqDzmvJA9Y8jeENWBfsgn/F+jUz6rqCVoB
         2nWWedGg93482m3wh9+qr8gJn5CP/YCA58UodC3ni9bVzVB8chePlWrsVMtLU2XEYuy1
         L3Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835445; x=1799440245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfA8zO7ze1GpHZX2DuwetxH2A1pLk1mIRpPmpU3+lrg=;
        b=ibxltcderhr4pZVDFnW6B28Yxx6l18hF93t2d4h4tOaH+sk8eBEYK+MpQ/gqEPD41A
         ym3ZzaHIauS3Qswl8PFWO4t724t5F/i3iDmSmPFLlkBDmKwG/4U0ClNtFu275aVKbzI9
         GBa23NoFGebhRlX3OaRIJvZA2Tw3JbQ2l1d1WICbilRkZ0bMaVjwrPo3ZRuBL4tO+2lU
         zhafm8du1czAX34a/LbK7Be1mSYfj4kJfwx+71LpPnYaW33LdhzCRQ7lNiCJ6kBxRHfV
         FAatNYcM851JSUEzft1McrouD1zNKZv9wEd8FyQKjV2se3qr6jhA0+xkV2VD9hS6v8CC
         qjjQ==
X-Forwarded-Encrypted: i=1; AL+hErFwhOTIUCgz2ewQbmoGwnn9nKgv+lEGFcGv48wnbLhb5dj7M17mhXIVkXFIju9C56qqLLGOk7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnvP0nR4lLyXwyrTu8HmUp6Fjf6hbmSc+W1dAlI8jKJ4FXvIXa
	rTWSYvNUKizpdU2nrE9kgfCEw3AysK/74y7wrMw8vRU4lLZ3BrGvejk=
X-Gm-Gg: AZFdTZfMjqxq0f2auaYfKgsw5AsXpHXz8JvhyipL5YZdFom9VX1jvWNpBtemBe855rP
	jjJzZ56ZvFwyD4+lsA+hg+7hrGEorHbfVk+YuNJmoqoXtvHt+30ErZViKszHpGhSP0a667u6iAr
	GHSFGbFFPGmmfaYDq4ouyx4ohTa30zG9+G+WtuATDLezx8T0LDka0/UJ4XRAMpK21Cf76uNWyg9
	6QlgtmGD0WdmSTzhGb6x5ik7ySvs/RKYQBOwjAaesroAoIGn/X0lvy9iZK7yONhzuef3af19zOV
	JRR4yeeCUon7SyHZfkKhupxb5X9lfypBeHEvMt62ogw+Rfskkc2TI/9NKPKCcGoZq+Cc4byZtIM
	kajNai6fK9iO6I8WdPCt/bGOMTnCqhxc/7sOngGhBx3Jmt2kcdG8oyHALRdih5ahpeVg4iA7ETm
	jSLyhpSmr4+SXJyjKW8EcxNPx0qdtZARLRlgyUEujlBTTS1EfzkT98fq/HWLBCVb1J+yMID34jD
	TAVb1Atg/suD+FRU6aVpz2YZ/xRMz23KGdg3RDoaz6ohfnG8I1/IpUZ5LUlrLoL+q6O+TQmVf5v
	hliTGJ0sfAIH8+Tn/h66IE8UQYstqwLf6Y5X
X-Received: by 2002:a5d:59c5:0:b0:4e9:b74e:67e with SMTP id ffacd0b85a97d-4f00dbfc844mr49283842f8f.21.1798835445151;
        Fri, 01 Jan 2027 12:30:45 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm66097954f8f.33.2027.01.01.12.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:30:44 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net v2] hv_netvsc: reject an invalid RNDIS packet alignment factor
Date: Fri,  1 Jan 2027 20:30:35 +0000
Message-ID: <20270101203036.2791546-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

rndis_filter_init_device() computes nvdev->pkt_align as
1 << init_complete->pkt_alignment_factor. The factor is taken from the
host's reply and is not checked. The shift is undefined for a factor of
32 or more, and it overflows a signed int for 31. Smaller values that
are still out of range give an alignment that makes the driver add up
to 4 KB of padding between batched packets, or that does not fit in a
send buffer section, so that the send buffer is no longer used.

RNDIS limits the factor to 7, which is an alignment of 128 bytes. Fail
the initialization with -EINVAL if the host sends a larger value, like
netvsc_init_buf() does for invalid buffer parameters. The host is not
trusted in a confidential VM, where this driver is also used.

This was found by code review. A regular Hyper-V host is not expected to
send such a value.

Fixes: 7c3877f275ee ("hv_netvsc: Implement batching in send buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Reject a factor above the RNDIS limit of 7 instead of clamping it to
  ilog2(PAGE_SIZE), which accepted invalid values and made the limit
  depend on the page size of the guest.
- Describe the effect of an invalid value in the commit message, and how
  the issue was found.

Tested with a backport to 6.12 in a guest on Windows Server 2025, where
the host sends a factor of 3. The device works as before. With the
received value overwritten for the test, 7 is accepted, and 8, 12, 31,
32 and 0xffffffff are rejected on an MTU change, as are 8 and 32 in
probe. The device recovers once the value is valid again.

v1: https://lore.kernel.org/netdev/20261231184518.4045250-1-tristmd@gmail.com/

 drivers/net/hyperv/hyperv_net.h   | 1 +
 drivers/net/hyperv/rndis_filter.c | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2f..2ecd7f5db7528 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -887,6 +887,7 @@ struct nvsp_message {
 
 #define RNDIS_MAX_PKT_DEFAULT 8
 #define RNDIS_PKT_ALIGN_DEFAULT 8
+#define RNDIS_PKT_ALIGN_FACTOR_MAX 7 /* 128 bytes, limit set by RNDIS */
 
 #define NETVSC_XDP_HDRM 256
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..1da2b3594e89b 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1115,7 +1115,13 @@ static int rndis_filter_init_device(struct rndis_device *dev,
 
 	init_complete = &request->response_msg.msg.init_complete;
 	status = init_complete->status;
-	if (status == RNDIS_STATUS_SUCCESS) {
+	if (status == RNDIS_STATUS_SUCCESS &&
+	    init_complete->pkt_alignment_factor > RNDIS_PKT_ALIGN_FACTOR_MAX) {
+		netdev_err(dev->ndev, "invalid RNDIS packet alignment factor %u\n",
+			   init_complete->pkt_alignment_factor);
+		dev->state = RNDIS_DEV_UNINITIALIZED;
+		ret = -EINVAL;
+	} else if (status == RNDIS_STATUS_SUCCESS) {
 		dev->state = RNDIS_DEV_INITIALIZED;
 		nvdev->max_pkt = init_complete->max_pkt_per_msg;
 		nvdev->pkt_align = 1 << init_complete->pkt_alignment_factor;

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.47.3


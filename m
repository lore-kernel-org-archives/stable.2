Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106042;
	b=yGzFNWmG+SG6cebCF0Pvu2uW0LDdaPb+Kp+JScMvZYEWEOi5W+7P7jbM7FD5DD0S8nq+
	 KjiecjeUnbUkedRWDnQRtpn/hcDsK1uLbE/qdiM3YmqHLm6/Tp/eDu1QUkM7FXPGdGVgH
	 VDnifNK62D/o8SB51Uo6tmHhu2ntXjyWo2VdCdg3c6bbWSP3tpi1eV0XNJPmpZ2ys5FMD
	 Blim1+Y+Z56sFOZ3NUPPHX9uQNe7srGwRmn7yF9Xa8hyylPFqSacm7ufhZFYAzHAI7XZt
	 U3cwk/7cjReRqrpU3dEPpiTsH0Mf8Ml7JvurSdmhDShU15pvF5a46Q/aABusEIfXUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
	b=1LKpRk35NjGEV3c16c04LSV7okUhs5DS5AvJcjeYfrGe3TxH4Ra4DkXQ0Z8Y0uy4FqDT
	 6z0a/CZ+PnXiM1wq8Vg5Zmk/QQbGmE9PDqyU5vnsFNRabLmGsWvx28Fhrs1EIieBWIROR
	 f85W9tuct25I2D1wCviQxUR4H1ztcRDqsSxNE4Y0ya6cbbAdFaONSwZGy/UxU+2fB7oxL
	 6s0be93p2i0n+LSLxUK44TMgiXGHMlRew7aKYB9rRQ/NVyCIuBdiyKQAiP/rhLiqtPklj
	 43+Gs88pWWFaj1b/Cq8LAEo5LsooN8iglwAqFDpVJ8bqqw50VRcyWlnzrQDEyfdA+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DepwLGY7;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E08F606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 06:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E08F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DepwLGY7
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ccca948203aso7732041a12.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106041; x=1796710841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
        b=DepwLGY7oXraZrauCc4GGd7akpox+OWQGqBEXdkZ+MOUDpy3shWeDdAFGPPGXcZjOt
         4K+st6EWWlsgI4SqVDm4E93//aVM+AxgPxqeWnoqxCkNNXftbkvTgTgKJ7qiJ1g1+BBK
         nxNbqaXjRsR5gIsUvedblO/wBSjNv5ZLt8do6NcN+sy7Hk3C38rmBiQvJxkNKfJAFS3r
         EOfGtHRF1GmDVpY8oqaRMbCr9cooi1MiauzqJRTCECesOFE1xd2+xyLVeB7zJ/pENK1t
         UMoY5y17ocpSM7F8LbfzizV1MFe7vQF+TR3VciHc8xTPId4zUIYV2rmcSwS7t4eOA7Cx
         43zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106041; x=1796710841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
        b=CzSUrnnw73xx3shTP4hefElmwjeJrjv3SKKWJGz+j7AIOgqtl51Bmt6SMmBjIulter
         Qm4qLdUx0ZQfsBI2/ksj+EwCX9SluYTlpdnWVR9IieIm1BNf6wmHcrKyJmIWWOuuavgo
         LqTtzm6jCby/ddQIdROqemAOCU5W861JMFoNwWkPdkzgPx4WkomIIMMBf8Zw9VXjz6YY
         T+NWUqFqFSerO+AEdbNfEhHu7uWPSKOUv2HwTgTjrnHsBFuzKbybQDfLdYNGAtC8/cIe
         0WF+fFXUi8ZOm+7Oxfq/0XMw5NZaPlENirHrI/lD/Mnw5fHrTR/EtNlb0XpYMTV6ezsc
         OEaQ==
X-Forwarded-Encrypted: i=1; AL+hErFoIWkEbyTogWQetH6J6s/KzmSF0hp+ZUQCQJtH0zdt5UCIRPUXwqZLnGFBv2yX2JbMASwaIE0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q0BKosMcW/WvaoygJy3EhjnV14Bz/vPIWEgTESe91pAhVO2At
	8R5JVxGP9ZK1Rho3reR187pi2/5Qv8U0Wi94upOlph0AO4/3kmIbafuGiNAtex1E
X-Gm-Gg: AZFdTZcSFEHY4zpQs8cI89I7dQMEV8t7qjDUtZkR6YL/znC23EhtrDs0prwNme/H3aN
	XoossuCWHeoKetAK0+vQ0enciVbs5OPV7Wo72Cy/APyWrHgq2PQQcET0FB28N1Lv2iJhtYkRKrk
	K6Cj9keHtyaq9FK4b9MsfES5Q+CVNXWR+ZyYySDejITn7vgkdgnMsscv7Lq32+IsVAhbWfPG30I
	jXCIR+dr1WzL7RJfWZFz0wqz1ppg0qTjb3OuAKoTpX/FiLUKIbIjgCk8BehY8RYmPW9dVyY4kAS
	LGin/13nM5bNb6JtBSV7wJ+ytWrlntf5QIZTnls1mJ+GB+ohtQxCXSswINFwcj4llT0UrVXzAGd
	bm698cSLLJ1HsN7dTxXemPbP5XKkR2iE7QvQrd0M992xnElS9U1xgW9Qu4RNRYaaDSwfqYSZQv/
	C1+fbi68b2bJnydBKxhOAc43fjmU/Idk0JB5sQfO+U2KTSX6jTQ+e/ybBzwYhKVJgWJ0+XXFxGx
	9xw2Cbj9oUDUE/yretKnmRWl+OU0kCfZxg97e8ImrJioNyU6dki9YcHjRZib08LZB8I0AdT4y6I
	agzjENIqa/T962FnaC2onRNxYvjABXDWA3/61l9Q9Xev2Hdf5AtUaSeTR3Bmn17R/WYydC10adk
	FJsRq7lTja0bveOCniSzax5jfKqKU
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr32464038a91.4.1796106040780;
        Mon, 30 Nov 2026 22:20:40 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm57913883a91.3.2026.11.30.22.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:40 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] leds: trigger: tty: fix overflow in ttyname show
Date: Tue,  1 Dec 2026 14:20:37 +0800
Message-ID: <20261201062037.880601-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

ttyname_store() keeps whatever the user writes, without a length
limit. sysfs passes up to PAGE_SIZE bytes to a store callback, so the
stored name can be 4096 characters long.

ttyname_show() prints it back with sprintf(buf, "%s\n", ...). With a
4095-byte name that is 4097 bytes, with 4096 bytes it is 4098, both
past the PAGE_SIZE sysfs buffer. Reading the attribute after writing
a 4095-byte name gives:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff00001281f000 by task cat/114
  ...
   sprintf+0xb0/0xec
   ttyname_show+0xec/0x140
   dev_attr_show+0x48/0xbc
   sysfs_kf_seq_show+0x160/0x314

followed by the "OOB write or bad count" warning
from sysfs_kf_seq_show().

Use sysfs_emit(), which never writes past PAGE_SIZE. The other show
callbacks in this file already use it.

Fixes: fd4a641ac88f ("leds: trigger: implement a tty trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small fuzzing script and the fix was
written with AI assistance (Claude); I reviewed and tested it.
The patch is against leds-next; it was tested in QEMU (arm64, KASAN)
on configfs-next (2e0fad9d2eae), where this file is identical, using
a uleds device with the tty trigger. Before: KASAN reports and the
sysfs warning on reading back a 4095- or 4096-byte ttyname. After:
no reports, the read returns 4095 bytes.

 drivers/leds/trigger/ledtrig-tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index 3725571144..3b8b269891 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -67,7 +67,7 @@ static ssize_t ttyname_show(struct device *dev,
 		return completion;
 
 	if (trigger_data->ttyname)
-		len = sprintf(buf, "%s\n", trigger_data->ttyname);
+		len = sysfs_emit(buf, "%s\n", trigger_data->ttyname);
 
 	return len;
 }
-- 
2.47.3


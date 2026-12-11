Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000420;
	b=p1R5SobnyYsX6zwtjpfRaDARjdL2wY64XXMxCdhCUIMPxild5fSoMsZXqCfeYWuXa9wt
	 AbwIqgaHwEhrCIWfrCakaWnhiqoxHfZBDgZdymPx+kYNl4qzwRZejUy2pcnCNxx6I3RDu
	 vBKer42/waFoWn3EZt4McH6CuUY6omL6IZ486NN/IvdQAwNfZG2u3LCC7lHF/xhKCUexm
	 eFWSe9B1/7NceYp5Ki6pzPFhZJOnOQGs8wvo4xyYcHgxnuQ76kwhDWRRW+vl+UtuQOD6h
	 6ZeC/p/Ap/9ziYmNpI0t+tjBMC8FkIR+DsIEbOWRuIfLOomBElmkMCfCHuZrMsv3h8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
	b=FbA33qJyGeDkUYAsx4g88dfTGErjhV8ZTGKx/jfH3H0TdRe+qWYfLQLQmKULavllEue1
	 opSXlPjGWHvLh21JmqNwr17wTIFTcYmxJ3og6F8ee4tLHHWhZD69G5l8dTJVmVGGpYBaH
	 n2NqS5y/P7dZcsjp6Mz2/YTdkfdQWhsvX30/9HNuXalpPbb3ETCx4VfoH1FORq3ofR627
	 gAeIcl1nh/3xyE5FzYfrAVhNpeVk/kmeFUrj63U3SI0XjwIWRcwdWARktrermZV0zqtYz
	 3It22uXovNJqonyIZSRk/ssNEeeCS1UQSVtiAVCZ5fA6v89qhI6lLLqotj9SIDGboSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kdy7QcZ6;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5E160A2607
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5E160A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kdy7QcZ6
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so737510f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000418; x=1797605218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=kdy7QcZ6buazOxarB3Q9Eh/75PNom18MxsJIzwq6LKrMLymuLdcqab8XqQO4r9Gzem
         QN/nudw42N+4k8w/BrOxBe/phxY3xGz76KZwkAa0Pf7lhj7i5ofrOyOprQ0nXfYQCxsw
         XOj8hm/9T9pi7Axv9lUvwf4tgf1CbbDX45lJcpgJ5rGXc5iMpOalNCjbULmxHNJz/LxU
         V1Xtc/HApE5MghuJgnljsTuIEURTkvKQNEfm4vA2mrPiyZVYNVcyjsSIsMPFXj/gqh6O
         RtLAuXxoWh72XHnu5A9A7pDyKb5HWoOwSW+uu8GmzzL96tSMBUNIWH+PYMLLw0cOhx7S
         Jx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000418; x=1797605218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=z4GasokQuV+H8ZOM/a0agTUU7tMIzTH1/fVnQwRl9QiitCk/npTlPUuE+/eQrVkEpP
         mPvkkWnxMTP4m0UZGce4bVdIzT5B2cbe4ZEmhuuuKKHhTYNstRA+9jEs++U05JJffDQ9
         DR3YZbUpd0tmpiFOrtCi6AglhF8EOA405KeQjX3Dea+BhIYmqMulwG2iNfV8wpW0+/cj
         hAA3Ufw9CYLX3u4qMYJrCEbdMM/zgKHReziryaryRlqTNkxoDEITtovCS+4BTIUR4S9d
         iooAZlLxBOGzTM+bm7kqu+BxhLJNzioMk+wbfpQbL049g0IvyWOTKPCuaFeQE5gulXtF
         5yMA==
X-Forwarded-Encrypted: i=1; AL+hErH9HakzCaG1wXIw6aCFxIKpxe95+8pz3X1tgQT98ivwZPpDCLXQIdB/c5hVVM07HpIVhDeuXR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOMLBLfoxsl8fyMZIDcmRDAF8RldFlaEB1GAgLIclxqk/iuiHF
	OQaM8vitMKHFg505TWPY5FfnxwHZITfiFXfVF9+pJzw0bNmDlie9Sdw3QGThpu+T0VQ=
X-Gm-Gg: AZFdTZcT8f/8MBuqtETJ8x4FfePEH03auKD2Vbbx4/L4ohTac7VxHbe2i7NreafA9fy
	9EyAQIedFLt0754ix2t7UCnOm8uktRLYSKQIcGOkfxXePANL7n83rQt7F0O4TaUP1lIAWq7vsRq
	6T3dRv2yEUjAfjP2BUI5PW5tAVHAQ5bX31XtyGICVcyjgtHeJbi26xTfhLq7Kpn41bn3cZdlv58
	v1qTUjjnp1XqlvQfjZTOYGlb+jNAhjNIu5jkL5Byo03lG/FN70szMWDRdD6T5bDX5yDOP+bnXD6
	5Hy6QcwTyZsOLdcYpWZen0vi2le4k1/++XjnwGUDpowgo1TARRkaktvd6zd3Des+TiOMKyzJwlR
	k7MP4vXCrl5/PA+/yavr8cBanKSxpYcFOqDW6Swt+lX/AnvpyqUUOWH4KyTHP2IOMLAIspoPwdB
	TJPQr07MDJaaXgV9CJados0DLism2VIeHDrqX6dyEk1KeHuhNdwJZs1cxCpQr/zV5CXW2VWAbC5
	P4nmu2IdUPoqQxnDAkWaolSm6rrzpuMIO6JLDGDGkm1Jjq7wadj7THsDE3M+DOUajm3KPScAz79
	lgLFLV3PONdP+ZfocbX0esbGYxxQFcFZguEaLkrivejmnXEhdcSsqz+cHkUY8HP4OPTd2XBcDOl
	T/WxUOmFZST85
X-Received: by 2002:a05:6000:2482:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4e33e3b6b4dmr5515931f8f.31.1797000418327;
        Fri, 11 Dec 2026 06:46:58 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:55 +0100
Subject: [PATCH 5/5] drbd: reject out-of-range sizes when draining data
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-5-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Linmao Li <lilinmao@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Linmao Li <lilinmao@kylinos.cn>

drbd_drain_block() receives the peer-provided payload size through a
signed int argument. A wire length above INT_MAX therefore becomes
negative. The receive loop still runs, converts the negative result of
min_t() to an unsigned length, and may receive more than the single
allocated page can hold.

Commit bd910a7660d2 ("drbd: reject data replies with an out-of-range
payload size") addressed the same issue in recv_dless_read(), but the
error paths which discard payload data still use drbd_drain_block().

Reject negative sizes before allocating and mapping the temporary page.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index ead4ce1b0952..4869434dc73a 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -1767,6 +1767,11 @@ static int drbd_drain_block(struct drbd_peer_device *peer_device, int data_size)
 	int err = 0;
 	void *data;
 
+	if (data_size < 0) {
+		drbd_err(peer_device, "Invalid data block size\n");
+		return -EIO;
+	}
+
 	if (!data_size)
 		return 0;
 

-- 
2.56.0


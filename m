Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000419;
	b=xfCgZ5jqJZ1Pvh0GJmnmRrXdpawaBETVdc3FyTcr6B9IJXpq2Hy9+FBVI9qAmI7Wz25c
	 Pnxrp7KagY3ldVHHkudY5Eo0zkQQu+p+frLxHumgp8q1IH9LqTkUExDzBo/rs8Sw7peii
	 bx9OIwxSM0UFpTzyQF0/JsN0897Ue8SWN/nenEbdopnkWnPRjoJZgOJMls3jRbLn68tW4
	 h7YurbenIpp2yA9VYkv60ugli+zPQ8JEAa073si1yzyycjgiBZ2rGSw598tyurnzlR6Ol
	 5gUHZrfQrKm+KBOSCAt5khANAZgjDINnZh26dm46BTAHoq8UkJX6LoUK1xjLAUjHUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
	b=slr19xxdEonwmbSYzhM1eArhEj5lsg42FiSSTfRv98PgFc+aCNiHsajux7uNBotwqizN
	 yTR1sqLQOfmoGvqlQLyritxcqoudSCImBxqoQmrrM3pg52i1EGq/w7l0HWzPw+Zubck0/
	 6IbfcalsHtWsUVlDc6z74uMIhypeq9f0p2UzARhuksPe1LRjtXMsxVIpyi4NobvMeyyLa
	 3QOS0oZ6GnZz0yNTd3PF2y4FF5wfWfIIy2GF9ZBk0ycu+DBEeFUj+i+X5aSTLre4IpQjv
	 NdHH3she08k//HC+MxFr2YB9dDJo9++Lwd5QhGhRGoIa5VNopPtVXoqJ9JiYo9DicqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kvSZvXSs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9620606A6B6
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9620606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kvSZvXSs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so598321f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000417; x=1797605217; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=kvSZvXSsYgFZhLJbGKMu5Qan/flOLPjmRY+buB7hD2Lsxg9ktqoNXduzZdKro0IshA
         hgyhCCrBxOUhgCMvIQHgRe3Ahj0rUQrZ/J26k+ykIF8n8K9eMTrHu3jA80nzBFiaYzb0
         m/J8iFCbReXIRUpXkH4v0UjeXyKPmjw1VGFBe45sfPr9QFkaGQ+Cva/n4vKJyKbXWv2B
         XgeVw1C2HDrIli+okRX2kxGF8rIQxMu+6SmUrnhVEIEOFveQ4m7Ekrw/pTq08c8SkNfY
         tyJpkK2nL0u2dAYyYojciw+LYmqYa+vG9i3lq1qXwRt2pYRhW2whAUY/g6v6HTgLfLvJ
         h8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000417; x=1797605217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=B8XafA6i1zgd70yv4zlTDyHa1XbnXeEYTkJ4S2yn5+PIG6MuIOzeSwgPOkMFtDnnY7
         AzspBT/8BGulVkTpxE1/gvDBJCm6NXrGbySt1wPnN/MuQtgR0PZhfrOBzcrw2J2GYd33
         L/AhGrarZS9kaeHJ4bH8CXaT8i6pk2wUcBJye57w11AteyvBb7aMhOyZL5rfXEyNsJN7
         byLzhRUbtDiU0WJanNNop3L+h1DNP28Oo+tyQa5/5sJQ50GGzfUp8muszOdCVcBeQIU8
         tn7akGUzQxUdEq3uyJ4rL1WXfrZcdJ1DO7AtRw0UR+ckDFqGfezkX4HnkK9KdtD5MHgO
         cELA==
X-Forwarded-Encrypted: i=1; AL+hErHbIJexJ4QQMrLRDg4kiT2QBF295295xznlfJmgYKRH4HVMsyUqgXUkdz1LaGfFKNrw5ndxRVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQz42EggW66wLqlszr62QgVvBA8L6G8PnHLkzGE9wz/Jh+jeS4
	9hlt7K+pjsfmuHeGgbssC2k0zKrVYPNzLssdrFVLmq5jH2i/h/0vbEgd9VwEeiJADR8=
X-Gm-Gg: AZFdTZfYmMEqwQCg47HabNaOYnQXjbsOYj5V1lecK9xDXil1xTVyhn6cy4j0L0ojbh/
	CVTqthajLnHCMLWevSpnwUjY48uGwevPwVv2ygOTWCtGIzyuh9X/crrO893ts/ID3JdY4CYAH8d
	uoXnOHnQ7VeUoJD2zU5316UE/eDU2+VJ2cWR23+cuLTOyr5tRLbJiyXd5OlG0b1/PTYjK4mnILT
	7nGT/4X3d5rnbjLNTpNIRhtCCGfoKDdlWh5nUuhPDVQ5vNvVl5VqA4ivTSfJnmMWhxB4G0Cg0z0
	bHPmtTNNW+GySYZBUFIItdm0Tcc7jiJk5Zq9nM9Q8OIET7xRARgZw19MxHCAt+rIlfNAR/wiFcZ
	2V4pnDg0hq8BaiEO/9BSkkWvIqTM9lHXKFIvhBxFZqJaRHl+Z8+blTLnNcev3Mpaqv81mj3zD5y
	LvMosJ2iOrdA1GYUltFLi2HFQoDwfAWgWGol5Up0cjrJDJ2XklYkmRkp5zcglPEYK39ljCCCNh6
	tbvkxxsPKuCAcwJyrN6Xdj0UIzNNuJwiASFIfykG4L8TOuSdBf/md67+XV2pZ7xH40yOyINOKMq
	v4MV/DimH/a08v7hpGLU5wfFQgrpB92jXxm+yQBCTNcLOdju3rG8yEtIPYuSIpaUO54YyJ2r6uo
	/FRRMAsdan0k6
X-Received: by 2002:a05:6000:1786:b0:4a8:714:7ad4 with SMTP id ffacd0b85a97d-4e33f5f9620mr5200562f8f.32.1797000417313;
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:54 +0100
Subject: [PATCH 4/5] drbd: Fix double put_ldev in receive_SyncParam on
 fifo_alloc failure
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-4-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Wentao Liang <vulab@iscas.ac.cn>

In receive_SyncParam(), when the fifo_alloc() call for the resync
plan buffer fails, the error path executes put_ldev(device) at line
3790 and then jumps to the disconnect label. The disconnect label
also calls put_ldev(device) when new_disk_conf is non-NULL, which
is always the case by this point (get_ldev succeeded and
new_disk_conf was allocated).

This results in a double put_ldev, causing the ldev reference count
to underflow. All other goto disconnect sites in the same function
correctly rely solely on the disconnect label to perform the single
put_ldev — the fifo_alloc failure path was the only one to
prematurely release the reference.

Remove the spurious put_ldev(device) call before goto disconnect
to fix the double put.

Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Fixes: 813472ced7fa ("drbd: RCU for rs_plan_s")
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index c6185f563dde..ead4ce1b0952 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3794,7 +3794,6 @@ static int receive_SyncParam(struct drbd_connection *connection, struct packet_i
 				new_plan = fifo_alloc(fifo_size);
 				if (!new_plan) {
 					drbd_err(device, "kmalloc of fifo_buffer failed");
-					put_ldev(device);
 					goto disconnect;
 				}
 			}

-- 
2.56.0


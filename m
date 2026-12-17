Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519021;
	b=I/uQGG3EEvRCXWsfPC+hr+90NQvysKVZbz2lj3EIyzygwV2zN1/L8zu4zoM8r5TppEB7
	 feCADnfnNAU8fonv08ML7OVQEJAKhpt6Pdb+5+WeBTrehUbgRVnePRwzi+83/46EgKtC9
	 MqoaZDGWHMY3xxrAdA637b+NnovO8rAWVFzzxy1FnkZaa0PJ1qZwR4IBz8ypm4p+Rr+OF
	 mO0QYWUDHDuSEfzoNmq+KZMlvRuRYcSvwOFpKNICGQncJtu7V1LJ2RqnZYcTqx/KwpEPH
	 0DNiaR5hIVxKWoFfnERYyM5sblZ9/cr1NWbNXtFnmjC+9uzzFFz9ZS41k2HDufK885A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
	b=1dugEj37uGFWLXRcupJ9/dVBtOA4D2tK5eJ2+r/9c94kAgMgG5hYPwrMpDC8X5Xb7n/F
	 3/wEBIK5k8FwSnD6CIork1zNWrtXAQzqcU0myf9v1cpjMTxL7hBJkOBqpuIdQmZqydX9Z
	 tNq82HVpSgeQIWK2N9pl6GFm0L4DfOjCuonJdBv4jwrtiSY6nm5YEYQNlCHrSRtC8nSMY
	 uM2kj7Du/uAW+e5diIRlyldvTHUKU7lZ6aj80xOjd1KWaDIfmzGKiPed3vwwBEU7YiGJd
	 8C2PY544WjfgRm4y9Nsw/MgytrTjZd9AMSuB700kJ6CkKSuJUaHey4wlDiYOa2ezSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBATurrb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E45B606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E45B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBATurrb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso625277eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519019; x=1798123819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
        b=kBATurrbkEPSEVRNvOk8QzK4O0APg5zsGBQFgVtKc/+c4BZpP/yrVZW+N1sxDGnTlK
         cYzC2LW2uwGlTVyAu3kntzcLWlR0qBSmaS1EmucnB/NCSxz3jxeTtRULf8gq3hSsbgWR
         70uOs89kOLSTJAxFvcyaoxTbyzVnjQbZiyEGmJ7UASkcrEjh9QqWVuBbXGKKzVA6vI+n
         F7Bi/lugrnHV6twsTfTQClQ36sJ4gxgIo/L5YskvRkusxB6REYkkNfOxyMuDECqbJdK1
         RRFWb+iFJLKpR8chTNwFZA15m9mx4mGTd40b5R+o3EldYrMpfu2owhv6bybuFvJCNEuF
         PAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519019; x=1798123819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbYcFFkICWMbYTa3Pm/ClZtZxYGuxNt71oOe17Bavec=;
        b=QxI/K6gyvrrngf0ANWhI7Em12WJymnmcsf0iIfhbN8SsyD9oPwEEwffSEVikC/JkqZ
         1cAlmQQx/M89DUi1+MjTX4AXIRn1G0D7pgQPi4+E+nzewoiat24hboCb9I78s8hQo6BT
         8lyfQqyWELnBJcNcdQRTcFt5A8YyW8yDO9HDUsISn06UIAsfUiDIjQlNnUiuJVsvF92p
         lKekVfLJZRfE9v2h7S45w1Y2xFeu5D2AZhfzHQOyPZu7NZRAoSPRGm8NplznaDPYRfo5
         WHgG2XveuL4vAskU5amD0XlXY+799wNWH+l17LWSFvIMooJoLwoRs767TGV927CKLwa2
         DQBw==
X-Forwarded-Encrypted: i=1; AL+hErGXbI02H3GWB2MoGxjyXJZvQqd/+sN+8/IW1eoxCPo/tq23wPLa7x92lwls9O52txvev/GqK1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDoEDEOjNxlUQlcFlcVqCZK151nLhZorEandNbFD3KefkR2YvK
	FQc8ues2SKweDEZ0h94C63po56nrAbNC+bSCFwDw868x5oq7iUEq7z7i
X-Gm-Gg: AZFdTZd/GEX8b5qX5dJV0c1bBT7ejLvXIQJL5XLKpq6dRnZ+oFw/NbNhkNfFBfYI1Yh
	Et66PlZPYnovQTFJcO1KWFkbm0MsSOEH2235bp7Qi3uvmsxCbNzzJ6j9j1gzJgVMKjwr6DFiv8/
	1XMVDFVhOwzUPMqm1e/DP7rstCOi8BPNrt0hyyFuhrwBurEm6oYu9r+B0GVfWAkkJDGgTmyTxbR
	OwzejLkyH207r4COI1Ao9EJyCBMuzY1aFFeP0WNr4yBurZEC7Yab4Uq3vZahgGUdWbXjM5IJ0C4
	OWeRIS2818MMCEojod/ztsK8YBNygDfGWA//zW/yXNKxPhohqnQCN8getcIVSoIWMpAdYHEeykh
	LEvrexLpn0AALSGhPwbSDD76KF6VfXkMfMlo65EvHYmiZkgaJsXHJ7K+3ZRZkuRWDDpIvweg01c
	ZmSce2TcK+pirOHlt993LkwZmEUO8PFKeMLPR90WXe3EeisWEd2Y3+/G+B8fwUNXPYO+bWZBdrA
	qUNSDN+9JUVbsmSduH/9KLS1CHVvVCEKH6b2LpmVSCWOW5tHU2pj/z3aF9RDh5uVRw4BRNqkVI6
	ToSLUUWWCiNiqh/AW9RzekR4ZYYJnJm8GAuqOacNrXUJnqj4GkUGG25m58E=
X-Received: by 2002:a05:693c:63d2:b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a6590981amr3226303eec.11.1797519019081;
        Thu, 17 Dec 2026 06:50:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm19350746eec.4.2026.12.17.06.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:50:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] usb: gadget: max3420_udc: do not hold spinlock across kthread_stop()
Date: Thu, 17 Dec 2026 22:50:11 +0800
Message-Id: <20261217145011.3934863-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

max3420_remove() holds spin_lock_irqsave(&udc->lock, flags) across
kthread_stop(udc->thread_task). kthread_stop() sleeps waiting for the
thread to exit, and max3420_thread() itself acquires udc->lock, causing
a sleeping-in-atomic bug and a potential deadlock on driver removal:

  BUG: sleeping function called from invalid context at
  kernel/sched/completion.c:116
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0
  preempt_count: 1, expected: 0
  Call Trace:
   __might_resched+0x13f/0x250
   __wait_for_common+0x3f/0x200
   kthread_stop+0x80/0x220
   max3420_remove+0x32/0x50 [max3420_udc]

Remove the spinlock around kthread_stop().

Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/usb/gadget/udc/max3420_udc.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/max3420_udc.c b/drivers/usb/gadget/udc/max3420_udc.c
index 6dbea43022a7e3..4779d9c74d5510 100644
--- a/drivers/usb/gadget/udc/max3420_udc.c
+++ b/drivers/usb/gadget/udc/max3420_udc.c
@@ -1296,15 +1296,10 @@ static int max3420_probe(struct spi_device *spi)
 static void max3420_remove(struct spi_device *spi)
 {
 	struct max3420_udc *udc = spi_get_drvdata(spi);
-	unsigned long flags;
 
 	usb_del_gadget_udc(&udc->gadget);
 
-	spin_lock_irqsave(&udc->lock, flags);
-
 	kthread_stop(udc->thread_task);
-
-	spin_unlock_irqrestore(&udc->lock, flags);
 }
 
 static const struct of_device_id max3420_udc_of_match[] = {
-- 
2.34.1



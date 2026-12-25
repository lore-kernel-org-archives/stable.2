Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224350;
	b=O3Zli+2kIOJZtuP/IUg8CGCcdcK1L3sb2xzJKkJksOcQgsq5/Lg7btoRSdYssBTSJVFB
	 OYbbLN4HkoEwEXXaHWkgCjiuHx4Lm/1YYMi/pGDjXngPf4f8PN3F8W0kkP2nDVcxZeTv7
	 15iuJnUHEMU9kRPlecbrqDvlztz366FpgLaUXUFQy2vV3syV98x0nLHeKTNK8YDTmtO6k
	 lZueQzJD07CQPzY+nNj4BR5kJN3R2k4fx/sKYs5QjFMXhPAeQp9kdLooe2De45+o0m6wg
	 F7Tst0lU1e5W9N29pEllaJyfph+pN94LHiyA0WZhkoXjNHpegQzk0/h3ESLwUB8Z4pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dT5X+crjYGzaLJ8xAALY4nXZrdGyutfiwZC/kNHL1xw=;
	b=cOOAKGeICCKQHTfCpySVI8AtAj5I105XhhRx5DoGDHHgmE/W3886rtVAbnFvJWJb2aSZ
	 zYd9+Jgwx4TQm5ZrA7yNP3zxvGboh7eZcsLkYPntna7pn82bmh3w7jHNFss49k1hReSis
	 71GbxvH3KH2H7AiJB+qDNYatg6W8XKJCyMpH4jrrRO6yR2nYQRy5HOkSs5Z6YdLTcNZ5/
	 0uAuXjX44m6UY5P0XPUPfzQy2gH/tERsKxyWUMAUrjQHh+T5kHD6NPNSrjFrX3rMeLmzb
	 CFxtOYuy4rivgDEsP/szZtYJyebJzF5nTj+eilCVpkkg4juIhV/1oJKuVnxnQgjc78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/C4zR2R";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7F8606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 18:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/C4zR2R
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so2805498c88.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224349; x=1798829149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dT5X+crjYGzaLJ8xAALY4nXZrdGyutfiwZC/kNHL1xw=;
        b=h/C4zR2RqYheesbOm05Hwph25tKCJNaqysJ5l3CkZ0I03knn1KH49NgAhleMJJCLwy
         a/uj9AK33z2DXBR/xcYeCWvxod3oCW60pB6XMSb6N8QfWfhQ9fcDXeap/S/7trtHtCCg
         tlCW0q7FyuGYDQPE8ptR2zu+fWxuGiLREMLF8KmIBk0UwIKC/g3d+YPkyBXDuQJ8soFn
         L9duS65WZLp+EvS2wY/WudXfYFrVwXaSm82E0Id3Nvike51mbRMbvhmPmnfYHj3IyMG7
         Ivm48zyF2yG6Z469qE17H9jdDxQw1l6NOrwnCLJDauYSS5nj6teZBUrh6tfOqpf7k8TK
         KZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224349; x=1798829149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dT5X+crjYGzaLJ8xAALY4nXZrdGyutfiwZC/kNHL1xw=;
        b=FQGtOzssJ+B1HrxZbHsCsSmLGAh2IGCOW4wMjVKK/gE0vvrVjKbT9s2KS3Lg+UO1Wv
         yx1cfFEp1CpqnANbw/KpvBvSU2BJ4t1jZ3eG1duMAjqZIo4xTXBhN6RJwEUEzAUC5jrs
         lJtDPbtGA6BRTkRbskmGou7f9NXLsPUX2LnQnQ1ybrq6bPQKycQ5VkUgJx34nD8tAARs
         kWcjvWioqUXLp6t9i4L7LgpWt+y35ll+0ylmI+ccTfS9tnfOC54ekJQV/98+xmjYIPZj
         CAvMt9MuJbO58ofVajGUe22bvuhpE4DMO3PSLI44kc/NHhhsUMHu0AxjhOvUsWpSANfN
         gALA==
X-Forwarded-Encrypted: i=1; AL+hErEA7Wz7haT0aKobasxDn5ZnQUnBof9Q78KuclzhF3Hy1Y/8yYrSBUc0QiA5/9PYVUQZoNhhAw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDID0aXzN3it+I5iLlKEb6jBGYL1geOMxu4q/B3FKw7wuan/AP
	PfgHaVbPK1wUr7SEh3rB0hd0m8FcRrfo3GAPEB++VNG317hrj9B/wRM=
X-Gm-Gg: AZFdTZf5JxEloK/qI7XEfh9eWviu9kkohMJm4FlA8+vVq4boBq8v77wxjtifnq5tt/I
	1p/oYeyXbfEw4hey1J3urpvnBwWFaHpEQWtQFk8kU64+V3Z9uxI831B8NgTT230UR+JXurEKMkt
	uW3tkSjGUqY4aBs/aFwle7TSOgtxjkY1f2VV7A8IGqOwZi/4bPjj+xwaCQWR5OQHsmEOBEjdf2k
	MnaXiK6BJXjWHXWegmGVQrxBLkJ68mYxVQQbkH7Y5fBV1+LLwzEcSw4a/oz8UWSCyH8+1FFqvle
	jNRpm8VtvH1YQUgv1ytUqxOlO6+/Qm1gZTX64YgA0zoE+k90RpREglIgZXgSjRkUPLLEsi1i9OJ
	zzOGHI5m4KTJVwm/UGnJy89pX1NuLPxbEqEEBkj8W8ughoU6O3S6mScvaNx/Dgbf3jwjM9O42QV
	W4NHJQq8f5xLqcL9XPQ67gxgCsGM9jT9O7iaYuGMlSUg81HaWMAqdHkrdMsIJMZcLMNJpPhf1Za
	3JJTFYvswmJ8vhHFOcDPnyTTxFgPY3LFnmvfItpssI1dRwsCsOBuxbqdylAKoUcpEVSrKxMHKjT
	pstBGIjMx6CZSAFtKPTBqFEAYp9cDlQfGDnoHO7tLJMYp0EP
X-Received: by 2002:a05:701a:cc48:20b0:1c4:35ab:579 with SMTP id a92af1059eb24-1c9b89465f8mr11655943c88.24.1798224348748;
        Fri, 25 Dec 2026 10:45:48 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm58555039c88.15.2026.12.25.10.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:48 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.6797-5-zeroxjacks@gmail.com>
In-Reply-To: <1798224336.9820-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_poll() tests dev->interface before it registers with
poll_wait(), and after it sleeps it looks only at the lists.  A poller
that was already asleep when the interface went away is woken by
printer_reset_interface(), finds the free list full of requests that
can no longer be sent, and returns EPOLLOUT; the write that follows
fails with -ENODEV.  Test dev->interface under dev->lock after the wait
and report the disconnect the way the early test does.

Use wake_up_interruptible_all() for the two wakes as well.  The fd can
be duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 31 ++++++++++++++++++-------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 96ffcd8..6cca304 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -805,12 +805,24 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the check above and the wait,
+	 * and printer_reset_interface() wakes both queues so that a poller
+	 * that was already asleep comes back here.  Report the disconnect
+	 * the way the check above does instead of the readiness of a device
+	 * that can no longer be written to.
+	 */
+	if (dev->interface < 0) {
+		status = EPOLLERR | EPOLLHUP;
+	} else {
+		if (likely(!list_empty(&dev->tx_reqs)))
+			status |= EPOLLOUT | EPOLLWRNORM;
+
+		if (likely(dev->current_rx_bytes) ||
+				likely(!list_empty(&dev->rx_buffers)))
+			status |= EPOLLIN | EPOLLRDNORM;
+	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 
@@ -929,10 +941,13 @@ static void printer_reset_interface(struct printer_dev *dev)
 	/*
 	 * A reader or a writer that is waiting for the interface to come
 	 * back has to see it go, and printer_func_unbind() waits for the
-	 * file operations to finish.
+	 * file operations to finish.  The fd can be in more than one epoll
+	 * instance registered with EPOLLEXCLUSIVE, and a plain
+	 * wake_up_interruptible() stops after the first exclusive waiter,
+	 * so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1



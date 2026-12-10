Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871131;
	b=SqxJI6buOGv9p6WHBGaw3GKlaL7Z8tjyoVe/lFyx4vpURnul6N8xf2IPXD+ZhMPlDFLs
	 84kwt/YH3/YW5+r0nstzlOjn44AinhJDEqp3aNJZqB4MgoLLplz1wf2LqUkymIAPuWtzQ
	 5c56yMBbKLWROPsVWaKKKUiy0uBo/2m/9Wm/mSXk0M6c38Ln6NVlLI4t+MPAJE3sEsguX
	 9KmXrroJwNWJeJ+c1MYRzVU5RGXT6CGGk75ZwBiHWeLVsuRUY7hcDWbfUy14rSdrDEJJu
	 4TPRPRj84hbuBR+as1+sjCokDEKXV9s53WyIgu20CuWKYyBktkyObKBla7ty1KPjXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
	b=4hIB14tUnMkHsS9idi4yKZdZWng6vZhcf1/pgJ7Y3xLtCkLIuvG4x3L5T601ZHUTkKRp
	 +wSMsbbISG2qebSBijmq9TFnCAx9TJADDn1JLwOVa0/s6RfakqCjYJ0bz+AE1uxy3tekQ
	 8kkFUbrQthL+d3Ac42036Jp8JA//QAhPSx4rmVXig5wOGReH/nBlJL/f8YEnlpZF9nU7z
	 e+TSJ0wVw0/9yOVYlmDPRqnxGTakTQWnoYsfiXpWVzqCCoQXUJOL7TxSlvfupJM4WmqGk
	 aYzRv94et3rbpJUQhiB2mgFomC5jQ1KgHogFxYaeIcNhEw5rP92smGgKAgx701LoqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kewoKh5U;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BB9606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kewoKh5U
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so331945a91.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 18:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871130; x=1797475930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
        b=kewoKh5UviC8s61smwQC7W6T3zRBO8ihFnzOmY1aPjD1q9sCc6uGQjFc+lZqdBeBeB
         hgpKla/gHh2xGm8kbF/G0rHHS+WfydYHxIrjb4NzkBnI5IpPfQsZe0pTV4DoAiz9qxBc
         BP7vCF/ncVXY6bVbvE5KHvpe130C01jsOsktu8L3Vvq/tOGbKg9rxJaPdWZIzvMH1wFP
         Eq9F4XvggmrTC4dJJnp5HR4hikS/OAO4eVncnbwX3nhjrJWDEECGoua8aVgAZQNnOA3x
         Ku3aGHJ3MKVQrR1I1w6myzywiDU6M1O8qJT1yLi8IRWSCcrywq2mgzoWCjYaMaLFe1F+
         Y10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871130; x=1797475930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UXmhjzmrSz9c7UGZC3PvW2Va1zzLFwfvXp87xtgrDI=;
        b=mwPDXZ7tb4o5DOkeEg8WSvAc4ESXOY1VOnD1Ky+pZgE5XJ0ZPUcwEI3Eg3voG+O8vc
         AhSuXWfyNPTe1h5of52TdtrEXZxZC+LeTt05iiRJsDyaRK9ZQqCKAdK/b6ZJ+mbrE12k
         cHHT8+rfILnf/CUIZRbdaHPjAUGpUpCnhzYV1IQhYsxI6hMqVv5boGWwyQJpA2g6LKZ+
         pRFs1OOv3ky8s/EzHSxXaJ2Njhmq6qZkFdITiXiSk405DlQePoskPxr3pWNXVWtz/EOS
         xz8rWYJOPsucqS8v7qCvwt6VyxFx5lDyJXqYzQpD0mGAAqOzO9bW+gLiUGdt+iq2lS6j
         ikUQ==
X-Forwarded-Encrypted: i=1; AL+hErE4kzsPchUIehAtxbyYySlo78mw3yC7hJ1Q10Djd0SLrrM1YRpsNRA2aKUJpJSW+Ku2xnnVUR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrOCYFd0xWwr2ikaSbxiQiT6hw532fL0GSVLRByUlmaIsWeMXW
	C0BoQWqNv8boavbua88syOJbOcKQ03TSy1mllU4rk8otWW0WCN0qvoxN
X-Gm-Gg: AZFdTZcxRppKEVmbwkD8rQH9Aa4GbAPkgX8JcFfNsewuBsHE1ttPecBmq/bzD+OfLED
	KQVn/GHrQJUbMbmoXAejKXRQh34HK+ncxcxb4SwNupbWUdZG263RdEBE+MmhdzR+XI8JiziM6FI
	EYtctfqujAx5hWkIvDrRc0+jZcdaW+zyPKyLLYhNtPQhnmC6XP7y7QkUQkeNJkegpQVvb7skRPc
	Hb8rXixplVu9JmkXvSdTMhQlujKzfAXybdPhFcYogWL9Wq9okLGpo2Dks5Nbpg4ZOAdrbDXeDKD
	DPc/eGokcxBQusq9lG0jfdvDqEYDMFHR143fqjybNOPHkcz4hFrCCjE/o2I5QkNf9CcGZ6O1ICO
	LxFpq3lztUmOgHALOOsO1NcHgN1ffdrCXo0eWteyVDa5wjSzK9ecPlpeTKwJpU2GY63MuTBrQ/0
	4y8t8Zd+88vcCWhDm1wB/qhNlA2jij0riNnc+oOOT9Qb9N/cIbyyQpOs8+MLWHDESVxdEhfEzqB
	a5aAJWlTgcqrQbGoAnKGHCkvXSD7VfyhfGAR0nKCUDouD38qHQCWgWt3HBAh42EfxwJiTPt2QU4
	fuDH01eUdy0XF8ru7UZpwlKLh5EKF9mCVyIZNA==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr5145407a91.66.1796871129924;
        Wed, 09 Dec 2026 18:52:09 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f9436f2sm666268a91.4.2026.12.09.18.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:52:09 -0800 (PST)
From: l1za0.sec@gmail.com
To: Bartosz Golaszewski <brgl@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Thu, 10 Dec 2026 10:51:31 +0800
Message-Id: <20261210025131.3401706-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
user-space in error path") made gpio_desc_to_lineinfo() return an error
when the GPIO chip guard cannot be acquired, introducing a new error
path in lineinfo_changed_notify().

This error path can be reached when a watched line changes state while
its GPIO chip is being removed. The state-change path may decide to
emit a notification while the chip is still present, but before
gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
Driver unbind, hot-unplug, or device-tree overlay removal can create
this race with line request, release, or configuration changes.

At this point lineinfo_changed_notify() drops the file reference and
returns, but it neither frees the newly allocated notification context
nor queues the work that normally takes ownership of and frees it.

Free the context before returning to avoid leaking it whenever the race 
is hit.

Fixes: 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to user-space in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 5d53bfcdf726..1146198415f8 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -2535,6 +2535,7 @@ static int lineinfo_changed_notify(struct notifier_block *nb,
 	ret = gpio_desc_to_lineinfo(desc, &ctx->chg.info, true);
 	if (ret) {
 		fput(fp);
+		kfree(ctx);
 		return NOTIFY_DONE;
 	}
 
-- 
2.43.0

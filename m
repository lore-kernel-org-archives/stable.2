Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566328;
	b=kACbd9DL4HcO4+XKK31hOuRrtnqZqEef1/tosX+4BsiMRmZJaA+KQkNYCR/AWqSkzT78
	 UXUJghcSSCqB0PYj/iX5ii4cDbejBQzAd/C4yZ0rQhL6XO+l5sT8TGhR1BLFrbvZ2VXy9
	 fs/9D3wqMSg1+89wgMS8qF9TvuEznKP4AoGy4gcdoj6Ap4V08T2S8VonhlK8gT3lnIN1f
	 3dd/iCFQC+jjlVWcKLIB6S6o2UDZ+/glhTeA2Qi8WG2F2i+ccsY7AYW35irI/CKc90zPn
	 WeqK7Bxri420wh4jjpyCCNjBYEzwwVXhR+7vlq/fV13+P3aNSHtmNwP+pEZ/pQi14Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
	b=F8QuKncnbeohy29Td4iGmtKD4iSNC3HK/jXIDLBFMgtwnHLQozm54dJK5ec7PDoriXET
	 6jYOUjDD4PD0/KO7c1Yum9GEtEd41pEBMzqdxYroyDsta0g9CW5n4JPdA42UXHO3uujW4
	 5yjkDdsxmHR32l09HmXbpCo9/nxz1gCWxR8Rio1Rl5tBPguwHDM5jVgOmOh37yZ61zqx5
	 o2E2OkmM7RbGSkDWfDBJE2crstYjuB8BLTRhrab+jwVyMBCHoGzxumFoAkrXnacx6gwr4
	 wyExP6uVOxZojalAvZ+8gAc1TTrqQ19xgHVd6dths0P8YwwROfdFK3IOTRqEFBQG46Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLDr9VDq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D163606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D163606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLDr9VDq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so1470723eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566326; x=1798171126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
        b=uLDr9VDqg4PhYXCiPfCe18EJQxj6ipv0edJcE7B2iH7xeovoAtSvQztAGah5rhl4IM
         rVFpbz8ux7wJi42cn0wkKdxJOQXg+lgiSw9vDs21s+qUHc77oX92OwV5FNt4Y/GsDwiy
         NFa3Rs9eRPDRNtN2EgE1vYqzJGjOXol/cF1xnEKmQD9lLwhyPf1gmeypU7/eOQlH0iPV
         x2RWVAYJfEsLnZxqT5RAwil0jL2AtWtSQg2QdzY77Cg3Yz667NfrBN0X+FAceBygqMxF
         Um2c9rVUB+paEJUpeR0eQoQq6FOfFwIEdWuhPVrERsUZdLtU1iibWh164F3bDj3B8jGV
         76Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566326; x=1798171126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dSHzww9rqJSovtgDWnQDVbN5DNqBi4oMs/leHTrYkJ4=;
        b=rYXf5L5iUrcaMoAeJbZNAUvtBAIsWGCBRpyHfydeWSeSRGG9nqP8TK2v7DYouIaE8p
         FPzEp84lIrLW+sBIPKYJcpMsybdPBaQROdlJ9EPhSI0B/l7f4bQbPW8wnp6o6QZmsDSL
         OZhA/NP+jIavsewRPkdG2l4Lxw7LO1tUx0haSHbxevD3mSTI+eGqhuCet+BLMx8iauEF
         EA0jgTCngmqicguZf2gifpvRxvlxp5qGThHFIhnF9g2BuNaSNJorG0xwrnKK89x0TXTP
         dWNNq0sEfALMzH1CCnikd5giIR86ha875R8xScPzPTZcQKLQ8fmiawMfB1ui3qJMHzzm
         Uu8Q==
X-Forwarded-Encrypted: i=1; AL+hErHodbS+Fy2ZG8HieJRNYJhvR/CFD0LjQ4ayw5Vtdivtg8MsSVQG5Ol8I34nRiiGs9mfNfZBTAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHpg/F2itZ4Q/iajJoFWpqAn3IJO3v9ENRFKJ7vBVLT4r82iaA
	6ShupD1TNIYM7gfnOGXBcmgNhfcOhdLIrvT6ZwdmSGjZUHfEu6gV2m8t
X-Gm-Gg: AZFdTZfgjzAioOWDyqeh9nm2U7MP+EQ47NLU5hU4ULgF7Yun8k+JdEYubpKp4H20SNO
	5e7cxbEHi4bPs8yd0ItPLGuOOqR5rBs+DX4j13daW/r7KkDxkPZMpqyrvgo3bCjpuW30YQavhAG
	6rIIwLDGu2DoDhq90o58HnlxcicYTTTVhGg3fKw3E4lzKlK+/fjciO3aDl91JvLOvTVp00D0zNI
	oTcVa9nkQOj2CDhz+7xFrV0lzsGFmc3Weja2F0PvNLdtyDfGsjzPiQZmzYZkf3Sv+wDJE705bJx
	qhwf3cIycBm3HDQdlvPhl7B50XaCSNtO6jLBSMIAzb68DqjXS/oaFDNC+i9bPyNfpXT2E9c13en
	Q99Qr4UBdG9cMQTF8I3lhLzd+G1J27lHhVva6oK9jVTsfeXl22w/JRa7vo5hKRSy/d+CQ3oZZNV
	rscJNkqZCosliwYnopvrs09SU6wOS3QGZXGJT3bj8n0kVWPpYkHSxNRlnWGtZ1RUgoBMXaYgQ+s
	PaQ8YTjZw8SSYf83DimWOUNOwKWKqBn+YHzb1zn1g4qPX+3BrZTqJJ1Vt4fdaHDocWfUS6NvZxz
	kUdCz7dhnu/E5dUftPx85dtEieySDgj+yyDBKBcOVvTOPejHDJMuRaeRYo0=
X-Received: by 2002:a05:7301:2f85:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38a725f2a67mr6321548eec.20.1797566326019;
        Thu, 17 Dec 2026 19:58:46 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm15128381eec.16.2026.12.17.19.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:58:45 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Pawel Laszczak <pawell@cadence.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@ti.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] usb: cdns3: call cdns_resume() outside cdns->lock
Date: Fri, 18 Dec 2026 11:58:37 +0800
Message-Id: <20261218035837.1345-1-xyangxi5@gmail.com>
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

cdns3_controller_resume() calls cdns_resume(cdns) while holding
spin_lock_irqsave(&cdns->lock, flags). When power was lost during
suspend and !cdns->role_sw, cdns_resume() can call cdns_hw_role_switch(),
which calls sleeping functions including pm_runtime_get_sync(),
cdns_role_stop()/cdns_role_start() (acquiring cdns->mutex), and
pm_runtime_put_sync(), triggering:

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 102, name: busybox
  preempt_count: 1, expected: 0
  ...
   #6: (&cdns->lock){....}-{3:3}, at: cdns3_controller_resume.isra.0+0xc4/0x130
  Call Trace:
   <TASK>
   __might_resched+0x13f/0x250
   __mutex_lock+0x62/0x1090
   cdns_role_stop+0x3e/0x80
   cdns_hw_role_switch.part.0+0x32/0xa0
   cdns3_controller_resume.isra.0+0xcf/0x130
   dpm_run_callback+0x92/0x270

Move cdns_resume(cdns) before spin_lock_irqsave(&cdns->lock, flags) so
only the cdns->in_lpm update runs under cdns->lock, matching
cdns3_controller_suspend(). None of the role resume callbacks
(cdns3_gadget_resume(), cdnsp_gadget_resume(), cdns_host_resume())
expect cdns->lock to be held.

Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/usb/cdns3/cdns3-plat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-plat.c b/drivers/usb/cdns3/cdns3-plat.c
index af67e8bc160c83..c33ec853a5a03b 100644
--- a/drivers/usb/cdns3/cdns3-plat.c
+++ b/drivers/usb/cdns3/cdns3-plat.c
@@ -292,8 +292,8 @@ static int cdns3_controller_resume(struct device *dev, pm_message_t msg)
 
 	cdns3_set_platform_suspend(cdns->dev, false, false);
 
-	spin_lock_irqsave(&cdns->lock, flags);
 	cdns_resume(cdns);
+	spin_lock_irqsave(&cdns->lock, flags);
 	cdns->in_lpm = false;
 	spin_unlock_irqrestore(&cdns->lock, flags);
 	cdns_set_active(cdns, !PMSG_IS_AUTO(msg));
-- 
2.34.1


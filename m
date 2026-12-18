Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566808;
	b=sxLPl7mifo/ptFew3b+nJjM2POwDMPKQXElwLiXw/1CFpiaOD5Mom8ewXS/T04vy8VfJ
	 zOqPc6hl3CtAn+uKwQtMjqiuRN9xEKpAvt44BkgmYEqdNmFkWkBFPjP6CSxXK3++lTrOn
	 ogIkc3ij0MT4S0UrYQb1jRhEZi7jK+1qBwsN9SO9ZaEv8OrLunTh+dOC7iVRhnPLwcbi+
	 DUkzcbygyRlsaJapXGstUG5KhihV2DCN1pwESIxuVS6UO5SMCd1A9lNwjHihCHsOpfwPc
	 t6n9LuIP84+d8DrQjePcLFeWrylGywQ/776DOJyMj/NdCA0FiZtS9hO+8Ptt23VMzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
	b=3mKDwD8b/6jkm0oUuOwxHOfRuBywoBeIpa6G2Eqd3PdQo0PYR89yRKh1A3JKumIaSm38
	 UUZs6JaCCu0q4A6X64vHE58QUud+wUGLBAXyBiHi+w/zEPUN8XSAvVzHYdVomuM8p3zoh
	 4srZqHosKaO6fBKZvEj61fe63lTlRgY99bsQmUsCR3g9uK3ZWr3OMQL4I9LifLun1UjFA
	 oOQpxdDHHtyAhHI4pMtt7jrrLEzVkOjbrE0IqvnaAiqH1JMey11yBW3esalH0r4nziZp4
	 R1OWQ5JuHzMnKPKD3s0sR1+/RMtRN280Loc6fkr5MO/wi3g0YNVm3pyKGkOrvW1Qj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdRuEGwL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90862606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90862606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdRuEGwL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so2523810eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566808; x=1798171608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
        b=qdRuEGwLvfrgZ3Z4QpEczRxSCWooFjQkxCakGwdCVY0FX45e5TYsbEGzv2oWi/3LbZ
         1dMBQQoVJC6DNdmdYwPnIOBWDgirjKEBH7+MWkJwuHaJ4OYHHFCqKqz3QEUb5ZVPqlX4
         WD9qex3lpTQPD/UOOgLF+GVDI6eMRvuOvA0y3EzmXIJx75RHg5yv1qC8Ec8poSE9+xqj
         FickwbCs2xSKFLPxA5VUU6vF8a3jSnZAdWAj/LhJp2udU5ITn2PRrLaOfikdsEfYR9zD
         xJitOZUA4GmldfiAxTCqDRlyAR6MJANjEYb+Jxbmog49dppkpoN72lbaoZypOvdarL85
         yMtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566808; x=1798171608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
        b=cfnwDCKUqlYd7zEflBziN4g4l/uZP1YeO1YPhjXmx9jXgJ/ExM2N2cOhYqu4w4B0Zz
         RWCgjCUMc7wL/1S0eUnO7KLmNX859jJso0+DugDo8C2aZsslr0Fz/9D+b3SnhxwSHZSc
         oB1YRwGK61KWdLw86Xcb/k6uYcLfPMZ5N6stMLynSMq+VEGDsfJNSdJtSlz/m9nnr8he
         3SR75OYsfqdl33G6JniZB2aOkA2AMUNO9xIP3/XaA3SjrkCrieNIELCYHUZiTD86JWMX
         gAVZWaZkIy0zZG3dH/kpSCmruduZo5/u1/2NYw7eQa78LrGU0yRghT51W2a9OloLCshx
         THYw==
X-Forwarded-Encrypted: i=1; AL+hErETZ8EMOmfBvZaWXWeRVBwqXYk/LGscDrL/xV0iuJ2jpM03TysjRjRwsXKaetI3ImzsOH+jb3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqGd77jjGwQCI9WITPB5nSvN+h6iFKBZ2e4ZUfML6uok8UqWal
	E4CKOpfG0sEwXxNhkbcBzULNLTCLXRJRCYW8vNTCpBlCDAwLc/6kG++b
X-Gm-Gg: AZFdTZfYRrzCRRmbRR3wFFFzlpJifkHWi+AzscGV5qTzeXx4Zd6qGqK4v/G0ynX1m+H
	SxhGLQtTf8sGBtICK0u2SUXMyPE6cmWXc2Ulk27dbFBiM/bmIRdVytDr7FcISBQrvHeNAcoSA4y
	85Pj8ZL4z5SqYqPTPLPMuqrBAmEfpB9Wma4r+brPvQkTsEXpMXFMMvrr6FuqeXEbWJxouPgnX9C
	Rfw3KiFlk2oKW7emwY6EZnflZH/5rjfBo5ybAXkoX30g7+TdIguk9vCyBQ7kPThZfWZRqI/PQLS
	qsSbPOaIc1PJeOmAKxqcmqeHDp35dIYMhtpp8xyC+rSN5nNENygoWHvKzcb0nuXkD8y08dogIy/
	WHtV6fhWtj1HmgC8CPXXAnPNlFuiEZ6sRiFV6sT3o7wmUk0SJhMp2JtVM2+4eLIRHtveBQxYOPu
	EylHOf+jskXCMO1vZzAIyGfAzTUzvlq898mtU6VCt/m6yX0muy1mEjhKIbCU0OfPgzspItbCvIa
	LyWFQEwis9Ci3nCZwfAdoDVTvexN9cbHX04+j/sX/cuoSLHldTdJEfVncgaoZ/lJzh9cZkZ7wPn
	1oblCxs+5iXkQLveN8zfvzY+vrMD1e2ucDnVqareRqEDyKeOyu+/o+eU2eYTCQw1bZr+JcZBlmv
	HzQHU
X-Received: by 2002:a05:7022:b043:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1bc09c58837mr4224153c88.27.1797566807064;
        Thu, 17 Dec 2026 20:06:47 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm22422942c88.5.2026.12.17.20.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:06:46 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ntb: avoid deadlock canceling link_work under link_event_lock
Date: Fri, 18 Dec 2026 12:06:40 +0800
Message-Id: <20261218040640.7029-1-xyangxi5@gmail.com>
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

ntb_transport_link_cleanup_work() acquires nt->link_event_lock and calls
ntb_transport_link_cleanup(), which invokes
cancel_delayed_work_sync(&nt->link_work) when !nt->link_is_up. Because
ntb_transport_link_work() also acquires nt->link_event_lock, waiting
synchronously for link_work while holding link_event_lock triggers a
lockdep circular dependency and can deadlock:

  WARNING: possible circular locking dependency detected
  kworker/0:2/32 is trying to acquire lock:
  ((work_completion)(&(&nt->link_work)->work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560
  but task is already holding lock:
  (&nt->link_event_lock){+.+.}-{4:4}, at: ntb_transport_link_cleanup_work+0x1b/0x30 [ntb_transport]
   -> #1 (&nt->link_event_lock){+.+.}-{4:4}:
          ntb_transport_link_work+0x46/0xa20 [ntb_transport]
   -> #0 ((work_completion)(&(&nt->link_work)->work)){+.+.}-{0:0}:
          cancel_delayed_work_sync+0x69/0x80
          ntb_transport_link_cleanup+0xf3/0x100 [ntb_transport]
          ntb_transport_link_cleanup_work+0x23/0x30 [ntb_transport]

Use non-blocking cancel_delayed_work() in ntb_transport_link_cleanup().
Teardown in ntb_transport_free() already calls cancel_delayed_work_sync()
outside nt->link_event_lock.

Fixes: 3db835dd8f9a ("ntb: Add mutex to make link_event_callback executed linearly.")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/ntb/ntb_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 111111111111..222222222222 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -973,7 +973,7 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 		}
 
 	if (!nt->link_is_up)
-		cancel_delayed_work_sync(&nt->link_work);
+		cancel_delayed_work(&nt->link_work);
 
 	for (i = 0; i < nt->mw_count; i++)
 		ntb_free_mw(nt, i);
-- 
2.34.1


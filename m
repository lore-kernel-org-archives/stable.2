Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573453;
	b=eNgquJckDulocrUD0OHxzVw4Tt38+Zrm/Gsh8gF3jKxP9uM+zhF2TpV8YrVcryBfaXUj
	 Pnyfnge0QA4HebLYntJFZyeb8aXXePmjVU8wb4KxhBotySoHOL1pUb+dGLCuvYyEhGuf+
	 gKH6ehQw0nOY/y0Yx7+E2uuFVezwdKT0Ngziai5JggI+8UfEnPHu7iswFZcLh04uxMuI0
	 p39J+WEl/yvyIQaMvYTnNE9t99YQZlE7jYplevZpo/Tq6a0JwbGGRwjj4SetywbSJz3dR
	 5xLnuDUjES2sa32CAHT3n1rppGuKM0jwuW3CFDAhhM440tfVnPPJyrwYlDu3/JDpzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
	b=KS0nH83O5Ix5Fzyz+wLpOGwfdNkHYJrJNGIEPpk7Ri+1ngApaLQty1aaiIypolNL/fLw
	 axS8GegxAaKsau/k9od/6F/5dkmqrxDMZ6xm3YF3fN3Y6i5B+DcF/rxGOqiPXk/CWGj7a
	 5AXFmDPn+7DMMxTkl8vT1Vey/CIx3bVprQyjTFo6hDowZhhCWH9NSSi06wGLABMTLg331
	 6bIVtTUi8duHiSxkDbuZO1ooTrMDco/jcQUXBh0wZ4Ks5X23hJr37SwUHGBEiD7HjAZm2
	 rfxxM64EbRWZmbqczuzV3Ri4T6bMgT+PLU3Py7xyK7CGlwkYxnx22N+/CWEHqHGNxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq21gOQR;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ABD606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3ABD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq21gOQR
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1937876c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573451; x=1798178251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
        b=eq21gOQRDr5hELBPGYTbMTgKauJ9O7jpAML7J+wsXPfcyLfP73cxuW7kA/valrkdCt
         BAkTR4uScbZu+pjGKHYpGcrhkXzRUixqku9XVzczXx2OZcbrzfxN8SjKSfvLRl59ABa/
         V/iOM+jEWusLam9b8jrJ1DC/FixGPsfg2FDpo/b8Nrl1YSfPEk8p+cYbYEcHbCLVkPYW
         DWfVjn/FNCfW9fJKU2KqipWhuD6axNI9N5Rx21u4LYxq/uUU0sUfXsnldxu+7FnsasxX
         QTwzmQCyo+8AMQPWhZxTdEtxVeeqRfcIkIETu2CL2bjDyXG0XxCdpdO/mNDWre+ZlUiz
         ZD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573451; x=1798178251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bf+2kaKjLTtkT5L2qMSdl6xuoJimCtwdbMvgfI3wDwI=;
        b=MRzMdDXt2Mxyy5Ggk/qrTcVI6WTbRp4aBxmLg/vAqo3LqxAQy7rPQtxaTTpWHtwuzs
         BQfvRrjT79+oEQxjP78aBee8zRnM5wArIebLMUd+DLqTfEcKFOqXox4j0eM57cOycnjy
         fAcoEpkd5KIIW+yj9RoTmERuxaM1/+1G5YjrHiGvUuxqUzowKaGD/g059g/lqCuuaCh3
         3IdZLO633JBXE6KMPTRfh0KzPTadKOk/EKV2fyuyOzPMpozW0xa0zXmPfvpeMFL8twZt
         W81qfgJrvZhWQ7a1R+k6A6cja59u2yl2IssUSUcWJusKKJ6H5YbEL9S32NVH6+/ryiqB
         SLWw==
X-Forwarded-Encrypted: i=1; AL+hErHgbF28P1udXzmZLBnAVeMlRC0fJxRepnZ6oMz5kbmR3BalEX4DZtn8jjIx2JEi1uy6u5cBXLs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDAMjlse1V6hhFrluaCL4D/3NdrwbfCKW3u5SABimb5f3GLl2l
	5yqd4n+JURjrKqXOvqtz9GRiakDDfRLJq7hybN3JbCSoel4RwyLsoJgPI1JInSTlPy0=
X-Gm-Gg: AZFdTZclyYOjBSBHRKW1XbyZH4gfHYcR23wifmX91ojHTc7g0x/hxlYLGpzdAssYZj2
	gSlnKknJzm6mZ1W/Pt+1BvpY7Y6ASOadq01NA033m8j/irGwlb/DA271pUc0dp9BLAF/pNY1ym7
	zdJaEXEQLicYYAoB4xeTYffhb5kGjBD8OAfXJRq9uyR2xHG6ARajheL1o0W8/EVubGgJvGlsZl/
	I11tG+2uFjOGaMitoFdb15jmovX5u7J3HZgfOvct/G0QtmoY5HQwJk0L+vzSWwL1RwJblr4GRX+
	/V/8LV7Re7AE0ai/N69987vSmb5xb6uvSisMYiA4idOBefpFBt8x0PyWJTL+GV6fYQ6jncImAhq
	AMYHbhkqfd4xz7JWYlV7XiYFDFBNHPNbN/eTRiap12XKa8h1/I5DJnJW5odmgWG9R4+C6PTkzQo
	lzQQwyzZOTGURvLq42wlkITuX+w678rvjzgVswUo3gE0SIoqD84SI+R7Tt+gt2ANLpksVjbMktZ
	pOCqKiaQhK3vN7s2OvAEQh2ZOWnm/HvWxPchj43S1CvfQGk0lltU616YNzB8c5W3LTGavtlx8ww
	obftsEh8IZGKwWENZzfJnnOO70PXgH6Nn+BURJ9qu5h6Iak7SrnZrrKS1/0=
X-Received: by 2002:a05:7300:d4c3:b0:389:a992:beeb with SMTP id 5a478bee46e88-38a725c2023mr5560746eec.14.1797573450956;
        Thu, 17 Dec 2026 21:57:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm16516745eec.3.2026.12.17.21.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:57:30 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] wifi: cw1200: avoid sleeping cancel_work_sync() under bss_loss_lock
Date: Fri, 18 Dec 2026 13:57:23 +0800
Message-Id: <20261218055723.49611-1-xyangxi5@gmail.com>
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

__cw1200_cqm_bssloss_sm() is always called under
spin_lock(&priv->bss_loss_lock) (via cw1200_cqm_bssloss_sm() and
cw1200_tx_confirm_cb()). Calling cancel_work_sync(&priv->bss_params_work)
and cancel_delayed_work_sync(&priv->bss_loss_work) while holding a
spinlock sleeps in atomic context:

  BUG: sleeping function called from invalid context at kernel/workqueue.c:4766
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 104, name: busybox
  preempt_count: 1, expected: 0
  ...
   #2: (&priv->bss_loss_lock){+.+.}-{3:3}, at: cw1200_stop+0xa8/0x260 [cw1200_core]
  Call Trace:
   <TASK>
   __might_resched+0x13f/0x250
   cancel_work_sync+0x53/0x80
   __cw1200_cqm_bssloss_sm+0x30/0x150 [cw1200_core]
   cw1200_stop+0xb6/0x260 [cw1200_core]
   drv_stop+0x6c/0x1f0 [mac80211]

In addition, callers such as cw1200_do_unjoin() and
cw1200_bss_info_changed() hold priv->conf_mutex while calling
cw1200_cqm_bssloss_sm(), whereas cw1200_bss_params_work() acquires
priv->conf_mutex, creating an AB-BA workqueue deadlock when
bss_params_work is active.

Use the non-blocking cancel_work() and cancel_delayed_work() helpers
inside __cw1200_cqm_bssloss_sm(). Interface stop already drains
priv->workqueue via flush_workqueue() in cw1200_stop(), and device
teardown drains it via destroy_workqueue() in cw1200_unregister_common().

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/net/wireless/st/cw1200/sta.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 111111111111..222222222222 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -151,7 +151,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 	int tx = 0;
 
 	priv->delayed_link_loss = 0;
-	cancel_work_sync(&priv->bss_params_work);
+	cancel_work(&priv->bss_params_work);
 
 	pr_debug("[STA] CQM BSSLOSS_SM: state: %d init %d good %d bad: %d txlock: %d uj: %d\n",
 		 priv->bss_loss_state,
@@ -173,7 +173,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 		if (!priv->vif->p2p && !atomic_read(&priv->tx_lock))
 			tx = 1;
 	} else if (good) {
-		cancel_delayed_work_sync(&priv->bss_loss_work);
+		cancel_delayed_work(&priv->bss_loss_work);
 		priv->bss_loss_state = 0;
 		queue_work(priv->workqueue, &priv->bss_params_work);
 	} else if (bad) {
@@ -181,7 +181,7 @@ void __cw1200_cqm_bssloss_sm(struct cw1200_common *priv,
 		if (priv->bss_loss_state < 3)
 			tx = 1;
 	} else {
-		cancel_delayed_work_sync(&priv->bss_loss_work);
+		cancel_delayed_work(&priv->bss_loss_work);
 		priv->bss_loss_state = 0;
 	}
 
-- 
2.34.1


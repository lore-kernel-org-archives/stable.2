Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816257;
	b=X2xK65wQteQzXd6oMqLVQ/MoVDSH+BG9uoou+MAmw4zgPCwJcSwtasl4lmE+1DpEIKWg
	 zwUIDWtGCyqW8Kc/m2Uq286iXoIJ3t1rcRFj2IU9ebYGICnC+WxjD23e0eYH0otHGcupw
	 NtWvZYzy1JTd+oNcct4bn3Oz/JUsu3Uvs3IeIK5Vd5/2vEVsfKHqoAPJLNSzbvXJZ5Hz1
	 M4nnH0z+GyRQp1yj2yevbdKrnjOl/iTZ8SwJHuRgjYQ2+npqHVFmW8CNVfRWhY6c8V+Sx
	 hzd4Ln5NHlaGrf0FTE19ZG+/is0yQj8JzWmlrLnsMUb3Ca19sdL1iPmyZvQiRZ11qqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
	b=hWmxyeOsAWlCfB5DAo1Hj79x9CBw31c3kXnS26AKSLPXmKzgmmAyNTHJyc65lsxytUTN
	 D6zkPGqnXfZg7EB/K7XqOAyV4gSzylvIpBpGmbqQKfa/jqjVQ8y+xj1mG3J7ECU6b+6PN
	 EriEXYglLzgDtv0T9NunxbxsSStrJdDl/3wTNZCcYwzNksSFgwE0Rwn4YJs1IuVhjLYnr
	 k6g4IZT7yLVntlcbf6q/P2+BYv6EK17H0IkYDhdcq7zPrRVqirslY1SqYhkOXFSsr1FO4
	 D2SF3t8a5JKNC4rHO4NT03quN8iUsyYA4hJCiIMCEmXo4SEu9cx0JgWKYyohZCqBPkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RCt3K+UD;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E05E606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E05E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RCt3K+UD
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6077965e9.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796816255; x=1797421055; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
        b=RCt3K+UDyWu3AKbOHF2sLOZEGSYRcBmeDGJMKAMGhZ8KSv7pkzcvBfItYPce1Zc4YM
         0O5+6LG7mg3o0aXS0qLjoIgbXK16inE+4r5SzcjNNdU3kWsX4QdIRBa8cQjEJmCEmFZM
         3Ti4lwjXzuaCsFcDb5Yg5t4O20ecBGAnpwOiBSEmTt2xr2HWEL/iaotQlvT3SXaEYZ+Q
         6oihqLl2hfV/s1vTCorav7tpdEqOBOzrCoNUkzEAAR+sk+qj2zB1LXj+E3yyQPDUmQNK
         i7LK6XA7GS5zmcDp0ERVihWkTQMyIWJ0InFZ8gXxmbZyO18e5s4P4hn4+PkTvBO31sYp
         WlgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816255; x=1797421055;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmAXMLclRi/dXv8gF2+2hWvLq4tJHryYA1qY/ia2Uyk=;
        b=cEx472AdXVwVRIiE8pG1Kt4mjWYj8duGKaborvH494eaY9Q/vz06x5GGf+iLo+kuaV
         w1J9jeviAENo4mIWG/bswnNFw5G+uiia80x84D1DrF+sE3cRg3BmRo+AR7vQ/BobTfvL
         qcgixvUMmPMUELdWbKfeASAKDbD5fol7/1Qzz60znWxNy19/2teXRz/1j7NH41uf8g2J
         aDrH5JSi7nRaboYr3HwJl1CBkZ/jkB9crgseA7dF0i/ZKNmHgVrnSLAZMnSAuuKh3PK6
         fmRKE9fSQ7KovQ26/96pXfoUl/A8+CR1dL1rxyM/9sZTHIWgLoD6ChFyOKO05oHt8Trl
         P5bA==
X-Forwarded-Encrypted: i=1; AL+hErGAT62HNe6UlBAWiwxmUKN6hf9ioVFuQGiji7Dbt92eEOPZuMI5iCIxnSqWMSnf/RjxFjn8cQ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t00ub3L41AnIO6VBsP9KdNeqwa5K/6ZNVMbuygrtq5noDs0Qe
	F+11cJZ9YnqCQ5hWyvV31STaGk2YLrhKbu9Yz6DkC0elnH0mFPNupPlhlPvj52bh2as=
X-Gm-Gg: AZFdTZc2RY5QUTsDhX5EFXAszj2j8HtfurzXUS6wcW+BfyseIpFT4/R34/q8YCB08Pz
	VRoEusVKbuRwgW/0UnW2H68titQ8vh3qgOni3z12T/qHqSUhJF39XqaQCFHO+cq10u4i515gIOD
	EOS1kPszj5mknX8kLTYa3pKspIb7euQ040JYr+0UdiDCmzkvQtz7Mx//He3PBMmdMuqMv4DAhKQ
	SSyHqlqRAkzpmtuPhQLMGgICdE1iR7yjOAy6jNS65vNFi7mjdzG3JpTSGagrWJNSBSnYLbRjzvr
	MvdSIZxhawVq0pve1WhOYe5S8vYCNl8I/HjcHYeJhUreZAbemTuy3JA6hEGLVtr8zhEXgmUzPil
	XLI49Wza7Ajxfuhu5A12k99+DcbMxGvCOW7ZkwbePAKLhAKGGa7wfO6oJYlS9PsCirIUaMta6h8
	mCcZgULl1WjzIjqZDD/uTEZeGj9PS6GITVS6khjkj22BNd9XczaFADCRz4lZyDDBDWi3qg1DHz4
	j6mR44rpM++qT9+IJXSEiiEHQ8GfLTdiHklj1gjIIQBCvH+yfGeavOp7oEAPPodbVehjQlVl+N0
	aO/dz54MOLI4GFtmeyn8vcQPhwaVQLscc6IpJ3YLZhA5CEbwWWJUo3BXC3Ih3zugkk3CF/0IgeA
	NR+jm6CtRfkpX462LXtFVG/khSfQq+FA=
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr60791855e9.4.1796816254777;
        Wed, 09 Dec 2026 03:37:34 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm26981825e9.15.2026.12.09.03.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:34 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:37:08 +0400
Subject: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread under
 i2c_lock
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net>
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
In-Reply-To: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Potin Lai <potin.lai.pt@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587; i=alchark@flipper.net;
 h=from:subject:message-id; bh=R0+TUQWuoQzJ/daPJMBjx77OPlxIAOtZjAq8sn0Cfck=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRL2pZLf13h8dN6gVzrLIedbmo3369csvT6/abL/XtPr
 vsbuPXvkY6JLAxiXAyWYoosc78tsZ1qxDdrl4fHV5g5rExgQ0QaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb6/x1GhncLFcy/sh9yEc4zf/ZdQ+r9XjHhK4fWpLNPTXhlUOCXsovhn87BNYX
 hCy+nq96MZ/zv2XfRRPFeb4Kn8O/FC05ti/HaxwkA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

pca953x_save_context(), and pca953x_restore_context() when the register
sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
the interrupt thread, which takes i2c_lock to read the inputs, so an
interrupt that comes in between the two deadlocks suspend, or a resume
that fails to sync the registers.

Disable the interrupt outside i2c_lock instead. It still stays off for as
long as the regmap is cache-only, and should the thread run on the
restore error path before it is disabled, it only finds the inputs
unreadable.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Fixes: d233087c19f6 ("gpio: pca953x: fix cache_only and IRQ state on restore_context() failure")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 36 ++++++++++++++++--------------------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..4b75de984352 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1386,37 +1386,33 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
-
-	if (chip->client->irq > 0)
-		enable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, false);
-	regcache_mark_dirty(chip->regmap);
-	ret = pca953x_regcache_sync(chip);
-	if (ret)
-		goto err;
-
-	ret = regcache_sync(chip->regmap);
-	if (ret)
-		goto err;
-
-	return 0;
+	scoped_guard(mutex, &chip->i2c_lock) {
+		if (chip->client->irq > 0)
+			enable_irq(chip->client->irq);
+		regcache_cache_only(chip->regmap, false);
+		regcache_mark_dirty(chip->regmap);
+		ret = pca953x_regcache_sync(chip);
+		if (!ret)
+			ret = regcache_sync(chip->regmap);
+		if (ret)
+			regcache_cache_only(chip->regmap, true);
+	}
 
-err:
-	if (chip->client->irq > 0)
+	/* disable_irq() waits for the IRQ thread, which takes i2c_lock */
+	if (ret && chip->client->irq > 0)
 		disable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, true);
 
 	return ret;
 }
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
-
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1


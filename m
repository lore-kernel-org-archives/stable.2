Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260983;
	b=CoZzZ2SIEinIxOdJqKK039GsR78/ENt7T6M9W1PBfqi0boCbS5yJFgcdYbCX6DGG4fLp
	 RIU0uPiiQa71RgHjEDJMzKyJulyXCN9rB/qtv3+v+OC+oLsUzEG7rpZLjftqpTIk1uGol
	 bBDKVuRGkq02EeKlfaoOiOgw4tZbzQGgWAlfgozTy31bf+bLGykpyyTNV/8fYgezVyymX
	 UUT3gTCElaWu8XZnSUX8WLFlAOx/rxpKta2JHRxia0d3sTwEF3IniYBp5rJeeRrpiu484
	 ooSRHUk3Ky/cUrc5j8RM0u8P3j4//yi4DZEd2UJJ6COfhoAgOeT/512KZ5GeHzF10ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
	b=cy2mn15eIYy30N8GtL96pcRlZovVovIXAq/LmYrdfdDzJ3pfPaY9EaB4ubrT1nxpreqQ
	 sqGyrfFH7jtNEdvYYCUIl8Rbo7wTe8nSD2DAYDOipplWVKdy46iVgri6dAdTROjTC9EB3
	 VLzNtSt9saD53hQjSOKOif7xDMz3J5DkRjaabMJEoJFbSCVbLaO+CScOzYqttwP+WxUK9
	 shV+I8YLCSY0N217A5+ZI/DyvrIt1n60Lyjw+CQfIsaz4DhCMHCC3+h9ZaTHPHCNhot66
	 SRcHvy9k1C45E5HnYJWWBZpmbVbi008smFfBn/wUDHuks4+ltNrd+hlSgVKU8o2o2WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2dCWcY1z;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EC2606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2dCWcY1z
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24890335e9.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260981; x=1797865781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
        b=2dCWcY1z4HrVQFlNspyvnskEbzNpJG7Ib2MWxSUt2FFtQZf1TwBj2Z/0+nKvW7c9BE
         OUzxAvd+Dxws4Ew4QdNdAuGXnnNxj/IIgrwKTPnIXNLWlLvLaKpL4zgIqVnizB415PXp
         sT14J9u1L/MZhhT1VTPJ0p5DHjpfngtPzAC9DAZROvUSxE9ycI8zezL/TnT4kHGjoYTy
         8ur03R5R1vj3wGjxZJOvvhtS8N4GRGK6B7DhIX0NsKOaGkDTEwpY3g52rrUQ4sXcrhYl
         yGelfexc0Vsnc0oabubISZs9SWCD+VS5Gx6dSlphFv8vSQu7btH41LzIfvFFJrktBBzY
         1azw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260981; x=1797865781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
        b=uymg4aMr5vU00e38j9kHF/t4c3TLoGwDbA87qcS6loXjQTTv4IcCx6I/4wqo3be1vb
         aQx5ghP6WV/7+nfsV/nE8TPU7WEWIxS+xcyFZFGOPGcwqZQfJxJPEI+O9y6R8FZAwE/x
         QeYCb1hpOa0NEgzZyHqfJ/yYoiatkqS/Up+LkbEC4IBmTzfP+QodVCE07NKOfIWC9+65
         U+WpLO8ClvMz80wGcdNMimnyJlL7xi8PKGKTSJW0A6VTsNsSJxkMHc+b69MwBsfBNzTP
         qpVW6D+N+KlLTQZvskZvE4ssxUhR20TOY0lRSJJUG/e0pozL9iORGRmp6UKXiuypsRH2
         L/zA==
X-Forwarded-Encrypted: i=1; AL+hErGjD4OxMMdj+6XUvvukhDhr12h+deH7lubmH0jHm3ABvy6zi9iFGrm9vMDtkLZu70UO7TCtcKA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KNxQtIPK0DQOw11zGED+L0B36JfG2j5goFwJho8sd6RoypFmc
	I0MP8sNHsa9uH0usfQ95avvWy5Ias/zerTdcoGiuJXN2dbkJuXLDNA53dm+3SbBBvRQ=
X-Gm-Gg: AZFdTZfL526aFNWI4QvgbgBN29MAUX3HiWdQlBNcWy+IUfgSTfJFrhm2D2/rZMjohmh
	hf7ZHI1f7vfAg7KJsbg9l3xxHGzU4mQ0yYPRdf+N0PpnZaYB0ZD24upq6wUNXdewok/e9xgA/O/
	B1sAU7Cob+kfuaykbf1DfEbvmYYP8DU+gTiooOesmvGcE16F7Kxoj1A+xxAErbQxbKz8CJuNb8w
	BMzRNKEOnBIKgrJKckQueknHHERXjYQFiZxme6aoT/C7BlWDh1kbOa/mvyIq80j9D8QOBKIsl63
	2vxAva5bUG5buBcwA1uf4F/nHdENxKs2vPAzqLQCH0N9HosuAXBPygnJSZg+UknZcyJsyegALm4
	RB6a8sOQEreh57Ed3DKEz0VDD3G0bbo4s2I4jPLndje7vF17GLFoWuKL+qbxySgI6iOhJNoumHR
	JofkdKCmGzuNLceI6GQyFfRHkTaqgD8zgn1+7SFxnmbI/0d5eh7PrX6xVmxRCbibeC5N8sIfdvL
	SSh7/hqYVxUGFl9bh68d537g1frobEpY3zun3eUO8UrTt2qsLwJG04VoAVoVVgGJ3QFv1vY5hsu
	riPIv14krV04mvOVCXWeoT6238ZczK8GQeZTxl7n6+zY63VtqI2/eW7S1AcTa7hDv5Zsx7uL8GK
	5PYa7tS11/SJgT/1ksxF7za2Ti75kEhw=
X-Received: by 2002:a05:600c:8012:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bc3681e7d6mr115631095e9.1.1797260981217;
        Mon, 14 Dec 2026 07:09:41 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:40 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:30 +0400
Subject: [PATCH v4 1/5] gpio: pca953x: Don't wait for the IRQ thread under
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
Message-Id: <20261214-pca953x-level-reenable-v4-1-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
In-Reply-To: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2855; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ppB1XrzVJtBryvE1b+Z5VsEoWhOjaEEc8XvTVLFob1M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2ryFZcXa1k8UP357K7OnfPFlwKUvfbmcN49YTzT
 DOfu7+UOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqx7UM/2tScpu4g3W0nvdH8Bns0ki2ajj68ClzpvJj6d4yoQA9GYZ/+itra/Y
 yiqmuLHT6/I7r3HdnLhe2073/mhPDN18+tXcRJwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

pca953x_save_context(), and pca953x_restore_context() when the register
sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
the interrupt thread, which takes i2c_lock to read the inputs, so an
interrupt that comes in between the two deadlocks suspend, or a resume
that fails to sync the registers.

Disable the interrupt before taking i2c_lock on suspend instead, and
enable it on resume only once the registers are synced, so that a failed
sync leaves it disabled rather than disabling it again. It still stays
off for as long as the regmap is cache-only, and a still-asserted
interrupt cannot keep the thread spinning on unreadable inputs before a
failed resume disables it.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Fixes: d233087c19f6 ("gpio: pca953x: fix cache_only and IRQ state on restore_context() failure")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..9fa9e7349844 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1382,14 +1382,11 @@ static int pca953x_regcache_sync(struct pca953x_chip *chip)
 	return 0;
 }
 
-static int pca953x_restore_context(struct pca953x_chip *chip)
+static int pca953x_restore_regs(struct pca953x_chip *chip)
+	__must_hold(&chip->i2c_lock)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
-
-	if (chip->client->irq > 0)
-		enable_irq(chip->client->irq);
 	regcache_cache_only(chip->regmap, false);
 	regcache_mark_dirty(chip->regmap);
 	ret = pca953x_regcache_sync(chip);
@@ -1403,20 +1400,37 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	return 0;
 
 err:
-	if (chip->client->irq > 0)
-		disable_irq(chip->client->irq);
 	regcache_cache_only(chip->regmap, true);
 
 	return ret;
 }
 
-static void pca953x_save_context(struct pca953x_chip *chip)
+static int pca953x_restore_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
+	int ret;
+
+	scoped_guard(mutex, &chip->i2c_lock) {
+		ret = pca953x_restore_regs(chip);
+		if (ret)
+			return ret;
+	}
 
+	/* Only once the IRQ thread can read the inputs */
+	if (chip->client->irq > 0)
+		enable_irq(chip->client->irq);
+
+	return 0;
+}
+
+static void pca953x_save_context(struct pca953x_chip *chip)
+{
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	/* Lock now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
+
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003795;
	b=NNKygV9dNYh7LH7YkA0wkH/LwLV5frOu1LpFqci+22CENSRed/fmogX16eia+5qCumMu
	 EZf8q8rtgAAYsNWGOPvFPdTqftf8OF+IEtWp9vKJ6baMODW7eBvCGZ+c/w54BBFhQ/vEe
	 /D73mtqqMEKqiFKpGaLm/9iOOXiL6/mRybUB09MXDDOjkCLIAoTbncbOpwjGgcWL+h09S
	 jdL/nKmkx8hFjqGOtGwptop2ZMZT9NEDQbABbXfF1ESsYt22J5ZRSlVHZiIJAsG81kStl
	 yOxv1vw0wgH94LLB/3L0tlD6AmHy+dPlNtBT0R41JX6sS6TlkwIqZStbi3uzcnJwnFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9p+puKMAJJHhkkhg2WV8Bn1mpDDUGCw94n6dVgXCts=;
	b=mMKwBsFEyiDFl1bvDaS+oIa3fdqvf2fvtRYJRhPoNs8M89mMp1LE5FrkShf3Ceoxo3Sg
	 UrPbLJrU9MA5Quc3EaNjCsAcPlb6DmiIOwaCFR2pTmEvkBOKqN7qxW+rDzuo0Wn+08NyJ
	 F4FKaV2aW/3TeapZsY82uhMnvgAuSEuBekO97Z68DuPvHA0GCGnDbIMpJBKFluPZcOULa
	 FhRGB59sG9RS5r2SfwivSpVD2727dS/hN6Ep9DVEOIyeVDrStvyKNIDavI6wzI5XCNXCS
	 balBGDiO0/5YqBUZUnlGtJJPHclfYVQoVaYWE8M9hkxhyihroNUsRB5230oNlto2QHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEx1U3mR;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D37606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D37606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEx1U3mR
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6105964a12.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 17:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796003793; x=1796608593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9p+puKMAJJHhkkhg2WV8Bn1mpDDUGCw94n6dVgXCts=;
        b=sEx1U3mRo4up+p4V4AqGIKNxAc3UJtrUQci5G0Wxy2S1WQOTI0YqkrWlyD8kZeS77s
         K9hQHTPOfRdD5UZsADB7QWlBlp2LjAlb8cmmwv7Ez97oQWNeKCgkm+nw2XUT82/TYWHV
         7IVzD21+hi7zSu3GgTd2du97FkoGYB4JLuMZT4kBtjyS5739xL1W/U9zT2Jrf6vG8LO/
         2+mrKPgCB77yRYjWYd/3wxgCxDV3AL3K9uNP2wrU+sDw8T8Z9Y2geescBjn/Z6WsvRaR
         lbJpAbWFSqkWkv92KJqzx0j4m+PsXFgATkoYSGG2bDmpWunDpC5d/R/eO8JoUs2EBlt1
         SDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003793; x=1796608593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9p+puKMAJJHhkkhg2WV8Bn1mpDDUGCw94n6dVgXCts=;
        b=u46asTNf4yLhYbK0uocsBso/qIlTrFQOKz2W/MZ8toX9ke8gSUOhdQJVAMcfojUJYU
         0tI+bqg8A1VhbQ8LtSnhNmu7AnGvUuKuy+dArR8cmAwnxL7VIb5q4CM3xGnBYE8s52k8
         27BeO+A88hzhlzM90tyllQmeM4tHFwW1DyNOjnIxR+AnWf//c4sEYpnMf4yh6BbVSuqp
         jHNQ0gFrKiHYuYL2wFu1weAGUCqswCetsJy563l+LpaTeKTUrmYTNw4qCUWo+5Yp/K7M
         PwhyJqrIhcsz2brNEo5rPRXRSn83prUQI8AacjSsYlrUwLPHypYFyblfNl1pqh/27vqm
         c5JQ==
X-Forwarded-Encrypted: i=1; AL+hErGf3CkEp3O/5HjOEjetshJM3trb3u4nCxJWhKXZ0CH+ug7WwLb6k9Vbug+1wHCOF8PVMK0Nvo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OJ7Kx/gXBlFLyZITgQMJUmWGR4p+1Amd6ChIvKIu40z8L+QCI
	Hykc3WuKjUEFeD101M2ZinoYHegdXcwExWSbvqcqz+NoUrlrc2DWQgmj
X-Gm-Gg: AZFdTZcFKcH0m4uW0TK6zinWr2glDI8Yf8/GQhxoF6BD8+w9ygrmrx7K95PpmyNRhXv
	H+Qxydwcmwn6VPeYrVxISoSt4hs+ZnFuaxvIjQw3yjXQ6KHd9X/zRGTFT9AFG0m9ni1HJq1D1ki
	YYW0gGXhz59vDszjUm82lQL9LRsdkdWbv9HcBr54P0umSPWscleKVmHb/5ciGKs1aUgqhRJw+vp
	uvV5HLiM3BKd9cHk76J69HqJZuebnAONhjQKhqVMMnaNefUGcPMcuL4/yW/66JdFSoWipwSqQqt
	l7AZuT0XLTPtnJueAWpMMJzTnakKriGzpRa7vU4FrCYnBO6wZrfkhqXmdhZCAN28GCW/EFdVO62
	Y6SjGeQOfeQ6ONN43nlpa03KIENC9RWiCJT4JlzHsSa7zMkZgZAFjZzHkpPwF9wNX3LLoJlcMis
	8YXjoUdeiY/FrBqJZPr/AOQfClNf3lsiJxVGLMPhVsJA9Z64/c0GNMkBxHTw1JYw0dUtOEzkuCA
	TjhzPbEypXUU0k15PZ3jGvEAD5z/URXN1xjuMLjThZvVqjA+EewFGxC6lSdkWsD82tb7EhpbqR7
	RV0xdRuiaPBGBc5CtKtiWW0tPmxXJmvVIQB6HYR4qDKUG/HxP80gnWYQBszuhssyWdYCrp/+hqn
	qpUekucqjVAI+B5ZRmse3G1eTEzdY0LiZibBfaLLgNjtolxT4ai08ONA0INctt9Z0/6Xpm+Q=
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b41c92c55emr30452549a91.44.1796003793302;
        Sun, 29 Nov 2026 17:56:33 -0800 (PST)
Received: from sscapacity ([115.145.173.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm49129697a91.7.2026.11.29.17.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:56:32 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-pm@vger.kernel.org,
	Jinmo Yang <jinmo44.yang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: core: do not queue changed_work once psy->removing is set
Date: Mon, 30 Nov 2026 01:55:23 +0000
Message-ID: <20261130015529.2128266-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.53.0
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

power_supply_unregister() sets psy->removing, drains ->changed_work and
->deferred_register_work, and then calls device_unregister(), which
frees the supply unless another reference is still held.  Two paths can
queue changed_work again in between:

  * power_supply_changed() queues it unconditionally, after dropping
    changed_lock;
  * power_supply_deferred_register_work() checks ->removing only when
    device_trylock() on the parent fails.  If its trylock succeeds after
    cancel_work_sync() has drained changed_work, it calls
    power_supply_changed() while unregister waits for it in
    cancel_delayed_work_sync().

The supply is then freed with changed_work still queued, and the work
runs on freed memory.

Check ->removing and queue changed_work in the same changed_lock section
of power_supply_changed(), and set ->removing under changed_lock in
power_supply_unregister().

Fixes: 7f1a57fdd6cb ("power_supply: Fix possible NULL pointer dereference on early uevent")
Cc: stable@vger.kernel.org
Co-developed-by: Jinmo Yang <jinmo44.yang@gmail.com>
Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/power/supply/power_supply_core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 1cc203f2780b..f8b21dcabb56 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -154,10 +154,12 @@ void power_supply_changed(struct power_supply *psy)
 	dev_dbg(&psy->dev, "%s\n", __func__);
 
 	spin_lock_irqsave(&psy->changed_lock, flags);
-	psy->changed = true;
-	pm_stay_awake(&psy->dev);
+	if (!psy->removing) {
+		psy->changed = true;
+		pm_stay_awake(&psy->dev);
+		schedule_work(&psy->changed_work);
+	}
 	spin_unlock_irqrestore(&psy->changed_lock, flags);
-	schedule_work(&psy->changed_work);
 }
 EXPORT_SYMBOL_GPL(power_supply_changed);
 
@@ -1955,8 +1957,10 @@ void power_supply_unregister(struct power_supply *psy)
 	 * cover, and it may still dereference driver data that the caller is
 	 * about to free.
 	 */
-	scoped_guard(rwsem_write, &psy->epc_sem)
+	scoped_guard(rwsem_write, &psy->epc_sem) {
+		guard(spinlock_irqsave)(&psy->changed_lock);
 		psy->removing = true;
+	}
 
 	cancel_work_sync(&psy->changed_work);
 	cancel_delayed_work_sync(&psy->deferred_register_work);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0


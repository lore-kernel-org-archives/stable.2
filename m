Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854820;
	b=pNVywq0ZPCyT+tm8qn0Vn0fUhD6oaCRkmPb43pl5wNVTubMlQkGETVqJzDbn6sngiZru
	 5uud3lwbXA7DwYoYSBm+TZPf4/xoi7T+9nWQmEb9MrmKkRlbPFz79G4NSQ95qRVV1zU0v
	 kGME7Pirr6p1AQkcbIBAD3D/I4qX6BCvoZqcZAkEitVE8VY4WiiLo1u2TVJPD7q80kptv
	 vUXMmSN+VdYl49bRbB2vZyDHE1nnsGNxzj8r0QXUWAQS7HkR/jdprQZC9vBmrpbqRKaZx
	 85iZ82UG+0z/UZCLIz0xFPYpo62TaWHWLmvvbCHCVL4Uswc2V+i8x0AN69ONh6+I/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
	b=3EqCY9LfiYIp0/CQMkqmk9UB60zGgK4CjqevOe7AIxjVlY+YpvPKUliGv32J1LiQu+yY
	 0uwE6hsOlc78ZZfVcgrPYMe6etdD71EybD2jDO5EMBgAn6uxOcs80kZ+BRTbt5t84qkPs
	 L8+Vo/vgMVUx1n7/dbTYjI4i4EKv46f4gUewiJDEh1O5AdR1u5SSTMEsEJDK4KBzTixhB
	 z/vtd/gFDckIgsPj3htYNKdq15osw3nxZWJM02brm+UBvcc/u5hA3i52dr/YeyVU72/+M
	 g+kixKZJdui+FBNT1zjPtPJdPRI1UXtomvnE+xXA6ps3cujjXwT2RVs1fc8xfctxrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B5pEHDzu;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEE5606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEE5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B5pEHDzu
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3885196c88.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 04:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797854818; x=1798459618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=B5pEHDzuQNULcB0qvZmYcl3etZAaA93jDmvOlj/7wxuMZYbYzxo35h7byFV+QhPD6u
         x+MNMbCfUTQqLn0AkSNIzeWqV7eoHuRi+9rAiUa5CfnEXr7fY2FYzHoKNOofY5ql66ao
         axc/NAAe9z4OLbLQzN+YugMiKy+PEn61qISt8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854818; x=1798459618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=UG9aDiy+pUM6mRYcVAIjDw0bo7vhqvoUmOqqIM53acoVVgY2IPcnB8AdN8JU1vIvuB
         SOUyIobSCQaahhanX6cvoYQJUGJlYJgqrzPUYg4OptBhftVoDh4mwFlmqLmIU0B+ZZqG
         mr5W5Q4mNS9WzFoAOrw5bXVt2timYl8N6IYbFS7QdH++3Z5Zv8iX/RVzGWKBA21NqRaR
         Bh1A21EIZP2sXve23w4reQIUf3MlNKsyVlD4zJRjUBVDC6fMJA5C5NT6enwU27Wvxp+R
         ip86YkA6HPXzrkMd/fB1o1lHlQ+5ySCM/PA6aoyunpBqPLD827QXWfZz6GJK5WnfAxIP
         mBBg==
X-Forwarded-Encrypted: i=1; AL+hErH4njDjTWuUPwcA0ocJFIPaNzVTtH9I+1Ommm9eo6ugZKa7rynovneh51zaPCmi4hHoJ7zeAW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2H8ADZZuD3LB6Ftr2ivBR26Tuf+xOEf+UhRzXUNXO9eE2rQlS
	wUbWOzVWa+GB5I/OlpkYCy0oUGBONVolY33Q29BPECiMLKSUQfdLqJu5kjTRYemq6Q==
X-Gm-Gg: AZFdTZfaGrvf2LPEeJxCpDeaZdH426vaHK2VIi8RRCI1fcpSjBnf+0BcyF83u2oZtiF
	w4Eos0rVk9FgQOmEc8vYNHddB09evn37pFRxveBy5EMtHsxxnLHuhgjUCLXNdaUIpWzsshJdjCl
	aZ62WPtrhCAs8Bw+ZwW4y/+DzkbJT/YVeqyMDQJTMVldOvVnyVhfH3/br+yD3EwrjCu2oK72/oM
	vl+A7F2f40mbJ8PkxPSjK0RlV5U6OAqidKGKpjB7etImpXAO6nA30DeeSd1jnvEgaOJ8+1acGx9
	09+34L4SJ6Mrc3QveH5cGfMf1czvybAdOpEQfjQN7HR9nMg1oIgscnWajIwCitNgKwqanbK7f2A
	SkRozXXia1ANKQhv+EsJHM+2HwNU4wYzOxpgEXUYkw4crx/Cugzwl+3sgU6MPL1OFQ6LIx2Swzj
	Nkjfdfw4vGcgpW9ARZn4c/hWxUP1o1Fr7Y36mFPv/UCIGtYabcaYQ5yf5k4/5WdKXvl0/9oetp5
	pMgOs5EawB+GL5GdYti30TFufXzs//S48e7R7KNUFug6H6So2P+eu/RtxdqvaBUWFZrMsR75FEh
	wKGL9SlN0jGsMihtCwRuf8l7iownAY/bXYjLpUdJHeogi+ne5bE0St+DpsklS5mvFxTwaOagc8A
	RQdAcx4cYmcApBWuWwpE=
X-Received: by 2002:a05:701a:cc1c:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1c1c3fba7bdmr6038897c88.31.1797854817854;
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
Received: from localhost (108.126.126.34.bc.googleusercontent.com. [34.126.126.108])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15f8c886csm26016777c88.10.2026.12.21.04.06.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
From: Padmini K M <padminikm@chromium.org>
To: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Mark Chen <mark-yw.chen@mediatek.com>,
	Chih-Ying Chiang <chih-yin.chiang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Padmini K M <padminikm@chromium.org>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btmtksdio: fix UAF in btmtksdio_probe() error path
Date: Mon, 21 Dec 2026 12:06:49 +0000
Message-ID: <20261221120649.1263452-1-padminikm@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

In btmtksdio_probe(), devm_device_init_wakeup() and
devm_gpiod_get_optional() are called after hci_register_dev() has
already succeeded and published the hci_dev (including queuing
hdev->power_on work). If either call returns an error (such as
-EPROBE_DEFER from devm_gpiod_get_optional() or -ENOMEM from
devm_device_init_wakeup()), btmtksdio_probe() returns that error
without calling hci_unregister_dev() or hci_free_dev().

The driver core then runs devres_release_all() and frees the
devm-allocated struct btmtksdio_dev while the stranded hci_dev remains
registered on hci_dev_list, causing a use-after-free when the queued
power-on worker (btmtksdio_open() / btmtksdio_setup()) or a subsequent
HCI operation dereferences hci_get_drvdata(hdev).

Calling devm_gpiod_get_optional() after hci_register_dev() also races
with btmtksdio_setup(), which reads bdev->reset asynchronously.

Initialize device wakeup and acquire the optional reset GPIO before
allocating and registering the HCI device so that no fallible operation
remains after hci_register_dev() succeeds.

Fixes: ce64b3e94919 ("Bluetooth: mt7921s: Support wake on bluetooth")
Fixes: 8fafe702253d ("Bluetooth: mt7921s: support bluetooth reset mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Padmini K M <padminikm@chromium.org>
---
 drivers/bluetooth/btmtksdio.c | 51 +++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index b6e16716b169..679ccdd21c48 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -1428,6 +1428,33 @@ static int btmtksdio_probe(struct sdio_func *func,
 	INIT_WORK(&bdev->txrx_work, btmtksdio_txrx_work);
 	skb_queue_head_init(&bdev->txq);
 
+	/*
+	 * Acquire wakeup and optional reset GPIO before publishing hdev so
+	 * probe cannot fail after hci_register_dev() has succeeded.
+	 */
+	err = devm_device_init_wakeup(bdev->dev);
+	if (err) {
+		dev_err(&func->dev, "failed to initialize device wakeup\n");
+		return err;
+	}
+
+	restore_node = false;
+	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
+		restore_node = true;
+		old_node = bdev->dev->of_node;
+		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
+							     "mediatek,mt7921s-bluetooth");
+	}
+
+	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
+					      GPIOD_OUT_LOW);
+	if (restore_node) {
+		of_node_put(bdev->dev->of_node);
+		bdev->dev->of_node = old_node;
+	}
+	if (IS_ERR(bdev->reset))
+		return PTR_ERR(bdev->reset);
+
 	/* Initialize and register HCI device */
 	hdev = hci_alloc_dev();
 	if (!hdev) {
@@ -1491,29 +1518,7 @@ static int btmtksdio_probe(struct sdio_func *func,
 	 */
 	pm_runtime_put_noidle(bdev->dev);
 
-	err = devm_device_init_wakeup(bdev->dev);
-	if (err)
-		bt_dev_err(hdev, "failed to initialize device wakeup");
-
-	restore_node = false;
-	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
-		restore_node = true;
-		old_node = bdev->dev->of_node;
-		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
-							     "mediatek,mt7921s-bluetooth");
-	}
-
-	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
-					      GPIOD_OUT_LOW);
-	if (IS_ERR(bdev->reset))
-		err = PTR_ERR(bdev->reset);
-
-	if (restore_node) {
-		of_node_put(bdev->dev->of_node);
-		bdev->dev->of_node = old_node;
-	}
-
-	return err;
+	return 0;
 }
 
 static void btmtksdio_remove(struct sdio_func *func)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.98.0.rc2.307.g244b56dba8-goog


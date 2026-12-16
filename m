Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439692;
	b=UPSXzhVzUizxzHJe6iHsphwz/Qk78Fc1JrGDNtJ+rGw1++jQ1qo0aQpyxACJbsXwJiAi
	 5ejQ7rHi0iLAHIzocJBcO9uVkWJgTR4DGLx2AYwlvdad678DB/AZh64BREU09OJUOAEGq
	 5Vw88bDk2Rk+cdnMe2cnyraZJf5CJBUpXIpUhba4jsclyTaDLJSsdqvGvcOn43116KB1S
	 J7h/s7fE/aOFwcTK0YFUgT/OnI96sxW8b+eYnwFcdIyTtBiYH8Hco06aSxKGntj1O0T+o
	 naWdWHHDPCfnmKYwRbuNHZLvMh6lhw43fpgJW6n+Sz1E69V4R8nXo0/0+L/e53JtZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
	b=H6f3nKXEK1SqrOaXkjOJTXythPkGJ9UqX75XjH61TT303rd5SqNUXIcHc0v2UaXEILjA
	 ERZjwK1GFsykgj+XAU15D7YBJ5RCXU4TA4LzsFC4aPyWHkBzhoPBX7xpYs/Vww9sY4/n5
	 VSLyJWRJHZTG44oE4F6UaMSe5OFJ1grLa1trHDJOnUaDizL8CDxAwoFEqBaEirI9HfTYX
	 TAarEkUTj1vl3NYD9Sgwo4ka8aTGjER2OQmMQARDfZPgetOzmZIyoyS/TH9rQTBG/rJLP
	 j5x0XRAmwd2s9pmHo1bzdVmdefqkovIb4tf0MaATkjICuMDljhkgvMre6OOw1NaBrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd9pQXoo;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49A1606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd9pQXoo
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so4178078eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439691; x=1798044491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
        b=Bd9pQXoo8WV3K4ACq7xugbme8eX4mr5jSPbYxF7vdyuQj+dgf1ooKMZobxmdaJKl+v
         ysGRs0DC4lZq07oVdl9xwAplpSjVgEbQ6S/EIL+hyV1Pmj4kSyI5IaoTJrfkzypjayH1
         5gBlFZM5kzZx1BIJTepLR/D5x+0b+pJJNDsXo415i8j2vwu6ira/WXwO+OzHs7qo6XAA
         KXrFiLxrCyn2Kt0uEEzBmRgpf3TJ30ahSG+duuKzUvZjxylRqK+bZ+56l690ujsQOWKg
         xYzI7yu5Cj2/nXW5lRX3gMqt0PtslXwR/LwSRThLaqYo9hWneFXaEKOwa/oyH2pEMgCz
         kYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439691; x=1798044491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
        b=1PIKXJ4N9tb1dTrl3xf3h+4/V3tuEiade1oYz6gPE1Xq2mTpmsw1RGKHvusDeVDLv3
         KqjqverFixQHFmJn5dyCuUrErg1exNjKTeS9jO5Bus2Ci+6eIaHXBIgDaxWs3P9mTSx6
         wh1eWPEbmG5HMWg6o3Gpy07FkcyeSDH2aLGdc44k+/6VkRWVg5vU2fARehe+gzfISEVI
         +mTfhihpjJcpV0fOUQSTtbaGqEGDCfM+yGOLbI5FsDoLsNyFu4+WMxgWvm9sO+1Ga5Y4
         iO7bEWWq7AW8kUUBnG7Q2nrqilfBpiWqMNi9vvVRS9Xv6pWKQfIGnK32MQfjLPgD8GoA
         maJw==
X-Forwarded-Encrypted: i=1; AL+hErFEtpfur8e0kOdm6HDvYBE9r5ZtB06bT0LNC62VQZVVleMvu0TN0lW+nIO3rH3QD3pkCjP4gTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpJw3EmFi0ZDOP1ip7FG2MZA9tKwcncVuNzytUaH6ucQEqTZWz
	k6aqca2ly6gbgJpWH06hOS30rTn3mKUKeLqxqaWf41sG8M1j8TLfdO4=
X-Gm-Gg: AZFdTZeQYt11XDrVwhH6TtpnwlHg6oCoBpLtmxKTCHoWDokZal1CYhyYiEalucNc91c
	d0xW35GdC/S/3Z0iJWppUXjoYq8mVmQy7y9wkcW65EuP8u/tWsxfe5sTNCgKg7l61KCs3Dxn9xw
	Sw0tt3uJ5P/WBk9RT8YYvtLrHeLtHqLlIzhhwNSo6a6vPHbtSgsUQVPcW7Qa7DheBvdW0Q7Omxi
	Zrvazhil20oRMXWNo6Qw4Zzob+RAUwKgk5gPf7QFb+yQOBPwcvMQdQBAGXT64vJ8cBQCvqy5QxK
	/uyDpLuF1wnNB2S855BnKM8YzpUr+RGzYtYJbeZgD8tTR1BzhhNQSVgL05RAg/c+NTOpw0M9Lrp
	gTbnRLXZjhbBQM8XpBXk6Liq0AbdYtrQwjtiFeHZ5wslThiV9YO4xUsed3DNaUl6FuRsviIj+XW
	Jx/Pej4nzSI6SjNOHduubAXyw6pLh9Kxs7KtuI/DPP/k51VJNLWh+YyzhR/1qU8X+jIx320sJ84
	Mk/fH1UyFpXxDE282N7yxu/QpjcqBgo29y1hIG8XIYgGSGpdO857GapzJQFfkCriDiY5y8T1npr
	A0U2vQnx6w4BD38XUNz2gpuZG//P9mWi4PUF9ZvZJ+0c2EdMzOvvwpt4SkF9PN6FidHxjU0E6Hr
	CmAwUtbO1z6vZxeMozrn7qn4cmpLcPjKuxLU=
X-Received: by 2002:a05:693c:65d9:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38a595198e8mr2487011eec.2.1797439690357;
        Wed, 16 Dec 2026 08:48:10 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm12705915eec.14.2026.12.16.08.48.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:48:10 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Vadim Pasternak <vadimp@nvidia.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/mellanox: mlxreg-hotplug: Clear hpdev.pdev after unregistering it
Date: Thu, 17 Dec 2026 00:48:05 +0800
Message-ID: <rc-300c-20261202-vc-208-a44952eafb34@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mlxreg_hotplug_device_destroy() unregisters data->hpdev.pdev for
MLXREG_HOTPLUG_DEVICE_PLATFORM_ACTION items (the line cards of the
modular systems) but, unlike the I2C branch, leaves the pointer set.
The data lives in static tables in mlx-platform, and
mlxreg_hotplug_unset_irq() destroys every slot on remove. So once a line
card has been extracted, a root unbind or unload of mlxreg-hotplug
unregisters the freed platform device again, running device_del() and
put_device() on freed memory. The same happens on the second unbind
after an unbind/bind cycle with a line card present.

Clear data->hpdev.pdev after unregistering it, as the
MLXREG_HOTPLUG_DEVICE_DEFAULT_ACTION branch does for its client and
adapter.

Fixes: bb1023b6da37 ("platform/mellanox: mlxreg-hotplug: Extend logic for hotplug devices operations")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Yuanfu Xie's patch [1] changes work initialization in probe.
This patch covers the hotplug device teardown path.

[1] https://lore.kernel.org/r/20261212044200.2936825-1-yuanfuxie@stu.pku.edu.cn

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_MELLANOX_PLATFORM=y CONFIG_MLXREG_HOTPLUG=m (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinding or unloading mlxreg-hotplug (or mlx-platform) after a line card was extracted, or a second unbind after an unbind/bind cycle with a line card present; NVIDIA modular switches (DMI board VMOD0011) only, and only root controls the unbind.
Found by our LLM-integrated static analysis tool under development.

 drivers/platform/mellanox/mlxreg-hotplug.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/mellanox/mlxreg-hotplug.c b/drivers/platform/mellanox/mlxreg-hotplug.c
index 79a9d38440a4..ca10649b3ffb 100644
--- a/drivers/platform/mellanox/mlxreg-hotplug.c
+++ b/drivers/platform/mellanox/mlxreg-hotplug.c
@@ -193,8 +193,10 @@ mlxreg_hotplug_device_destroy(struct mlxreg_hotplug_priv_data *priv,
 		}
 		break;
 	case MLXREG_HOTPLUG_DEVICE_PLATFORM_ACTION:
-		if (data->hpdev.pdev)
+		if (data->hpdev.pdev) {
 			platform_device_unregister(data->hpdev.pdev);
+			data->hpdev.pdev = NULL;
+		}
 		break;
 	default:
 		break;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

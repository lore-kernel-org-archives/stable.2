Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612077;
	b=dFEQd/2dWVwOT4qf1sNHrU1TxNre8x6hFecT5qZVdIl5U6CtUcW6VYn/ip5ZElGGNTeG
	 pIneWsNz5sFfklIrmHXeXLUKaIDdNJDYU5OF2ws3dhlLZ5UjEjlGilB2BGEApLb3VT1pT
	 +0mObcBhWTrJEay6HUKpps+iOy+jrhw9lXDLYYcnKigNRdwZvLB7EuOS6EPFuX3HSWydL
	 8XbKLYkRPTs0yQ5XEPrLUfe3aJSZH/xaau97aPLj8ovZVngGgMDZ/khwrfFjVWlgLyeav
	 9U+WRZLOMmy6jGMeMxBbPNusnvdZQVMui8Hv/znL3DZvHo+vzALEFyYdcRdXgsTIkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
	b=zHlhz7oQ9PSo+35hupApaj6Ze5pfBefy1lf3H5spAklwQStwwA+L8oQlQNO+eoMthzGH
	 9z2NeA8z//yqmYNkIX/qdTJT9uASp3u48kkFy4jyQnCBiPLBLBbbDqspTT7UHRWiIxIa/
	 fjxcX47ixTpNJCq6NS7Ou2jSBI+XOFe2GJGX9l2oCEMtM8bPmGBTf+FOaQAdbiUj187WB
	 AUinqgsVrGcATmUg3/FQwAAB8Nn629lOOOzx1QvHQ8sKPwJKfF7PpxRpTLtKi0gqLGFgj
	 GvxasBmWAVxg1DTF/u825mAt5SW5KVD/eXdTnFMm798eEbLN8cO3zooCQJmJl5Cloxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsGUY5ZR;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CA7606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsGUY5ZR
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3099303a91.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612076; x=1799216876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
        b=VsGUY5ZRCQuW4atOg+oL8mdlizHX243YCN4jM3ONQFZym89z9pOxubQ5ygZqdYUZ25
         ERcZ7bljMemOUpkUcvPdSG7IQsORGQtDDNZVibYAhVaCeVTqqVE0SsKUa0Bm6CbxGHeL
         v3+XCrnIhq5xum6nt/SClC8UwbA2fBC2p+tINSxuL7QgEYAOktzVkGN1QPPLupkTQrRR
         6J614wQe/doz8b9+6Pbwjur9cAHXOWJ3yIJetIIcWAF3VWkWimCF5EZOLWjvyUmHTI/v
         PR4EbQrTAebJprVKgz4+WOM1ZyzIxZI/J9/SVjX0yLfbA8MMZRDfxUx/vHz5j9cMmsGw
         JKUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612076; x=1799216876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
        b=z16jHQTcOJbtm10sW8t60naq8Zw4U2wAxbpEULjYf7ORnoD6iz5W/RFK0MQNWurElc
         qcFhmsnHD6zlZMLAi7xCA1QNZiJsApq5PP2NvZBJdaqGg4EZnUUIJyabcFhsVSq29e6Y
         t56aBJrpexAJ9hxtBowrUFdxcoYPcUxi7YV9ahCg+R/gPCys2G72euj6ZOSFkkqJ634e
         dhXbb7hnWBlBigbRCuOmq/SL6dV7nzdWnaFL7VVLlti/aKVo0/FJjfsfbvuCuD40Y1Ly
         b4tY44utyyc6UAyvKyur9y6jz4svwIU4YS8R2pd680sr2yRa9vNRVhO5nGM7ya1V2UiA
         LfEg==
X-Forwarded-Encrypted: i=1; AL+hErElQJW1zfvKTDcDfXE5Az38/Slqr+FQbV0LLkWkXr0tT4CqLJOtco+lb5w/wi7uv0XBjM9fU2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuLCH6fP3YXdipMp+vtN++rWzFzo0Oq73Rqru4Sf3Mkp0Dyrjm
	woj0A4MOLshBsm5OXhT5e50KR5w/EkGaNLlu8uVS5geZg33jG2NV774m
X-Gm-Gg: AZFdTZeXVFecoBsM1Cf4QlOZJd1ZX0ny07MRftHV4AuFunhof4AJo0nM3ccMbC62fcG
	laB68L5Z4q/lsfTQmJ19eIcM/9yScgYmd8mCfZ1YX9qtTdfVG7+79u55N2N2eE+lHHDI3/RR1l8
	YlltmBKGD4hoFZCifLERduNdPV8DHbzBQpA6x+3JUnK/vl22BQt/P/gUxcf+oxEm15XXBKwoH9a
	YFTDoWcsMnbRgX/q0LDhzTKXgrmlq0wKSumU5U3MLbA9Ajw7xvmekO9Qk4VemzRgW0lgEU14XAb
	Wx2FBYd5AJaq0ClhBbUwdEY93+QaI3D5hhyjHwTXXSTC7p6l30s5D6Nj0mcr8o7ZJuN3ZMChGmm
	8tVEvQnuqiK8ancT67nFgevoeJxNSYr4EzpM6SqQkpvPGt54KVCSnS1xuNDoPFK/pZ9UnxAXfhB
	lSI2+/Zoi/f/H2bjFPTol5wxb5+rgdvnHv4+fjp/emrTTjioJzKJzqxu8H/PTi+HFCKCGou6zGW
	PFU2w2gwi59AkCN7LBena/mpBolYMFpdVpaUFcBtgo2V/iehpHexLvT42321OmnpUbVnd8/w/qZ
	E2Cyp5mqJ/zVJE8YK366sUDK1kJqPivYQTM=
X-Received: by 2002:a17:90b:4ccb:b0:3bb:7763:d245 with SMTP id 98e67ed59e1d1-3bbbaed31b6mr19674391a91.5.1798612075556;
        Tue, 29 Dec 2026 22:27:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:27:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] iio: trigger: serialize pollfunc attach/detach and fix loop configfs UAF
Date: Wed, 30 Dec 2026 14:27:47 +0800
Message-ID: <20261230062749.1388607-1-0xbeac@gmail.com>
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

Following Jonathan Cameron's review of v3, expand this into a 2-patch
series:

1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
   iio_trigger_detach_poll_func() so pool emptiness/weight checks,
   set_trigger_state() transitions, and IRQ pool updates are serialized
   across concurrent consumers sharing a trigger.
2. Fix the configfs removal use-after-free in iio-trig-loop, dropping
   the now-unneeded -EBUSY check on loop_trig->task and cleaning up
   iio_trig_loop_remove().

Changes in v4:
- Add patch 1/2 to close the pollfunc attach/detach race under
  trig->pool_lock in drivers/iio/industrialio-trigger.c (Jonathan).
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state() now that patch 1/2 serializes
  set_trigger_state() transitions (Jonathan).
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info
  (Jonathan).

v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the patches; the final code and changelogs
were reviewed and edited by me.

Yuansheng Yang (2):
  iio: trigger: serialize pollfunc attach and detach with pool_lock
  iio: trigger: loop: fix use-after-free on configfs removal

 drivers/iio/industrialio-trigger.c  | 45 ++++++++++++++++++++---------
 drivers/iio/trigger/iio-trig-loop.c | 40 +++++++++++++++++++++----
 2 files changed, 65 insertions(+), 20 deletions(-)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

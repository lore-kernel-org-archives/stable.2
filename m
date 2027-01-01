Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833846;
	b=ndYgRN7UJ4+t3f6xev0sL9wG8HoIcWik4IR5ayHWvBC3jkdxpjTG6jFRkM72DlnbxTQp
	 3hkk2UkfQPB2XasA73HoEYwEzMPhRjOlx5XX+ZpSKmSj9w7ZGjw/LH/2wLw00syRogzll
	 6kM2cVrwbr8IGD+UNnwcog3V3YpcIY7VTTltXjJqNLbjRYJIssU0j/3oQ6J8PQXn831G2
	 eflvYcpVg/rYQAb0KfvcfYzmjvcp4dzBi3WIkrOr8lVRdYQdacxUmXCfVneuHvgZZyhdp
	 2CazI/1pdEexPW/qj1y6HMmTGKg5+D/xRgTWEsANM4Cjcm8JFQR6TFrYCygxxkx1YJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jj4OXegpgsdhLF3XYGFGKFhHMjeNJbyAPmgGupZA/To=;
	b=RiFLz+mhfEgKUmJJT22oc7drhtAg3zgpv4Qujb5B+zYfYQyreLRAXUEl+TdhiBDW6l5l
	 7h45tuULJN6m7KQ56JMfJD750jL+FzG4Z9vboiX/CeqiZEWkr6tHQWPWq0AjiFFLoasni
	 A3dPd0XtNh9Dby0zxucfFHr2WyUwkrZKdykKzQX5ZPUuC8nkFXCVgXk6o2qGNX8xB+TXe
	 Go/+nbKxEBJssNEp1EhcFFErlQe2lvEW/Ry1pu6GadzPQFeHj3D1mnQU1/Fl2uvF8Q91C
	 tSR8OMR85loq6WevZe7zEwQ8oCtisJv5OiP1Wf9lHH9D6VyQwCF0//wine0M2dMfiMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XFFdcq2f;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E4C606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E4C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XFFdcq2f
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-483a66818edso4558816fac.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833845; x=1799438645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4OXegpgsdhLF3XYGFGKFhHMjeNJbyAPmgGupZA/To=;
        b=XFFdcq2ffq9uDEJBCdsIZbmWKJ0+C/YNodu058bCWqrnfTPUNcWbHZw8R/DPeT0n4I
         22GjlWxWtk72vhM6icmDytSfLgecP7s6eJ3yjc7oafWMubC/At+TEpXGIKVBjk/qIKl/
         PumAsYL8OoNlSChOhv3eyPimMi22EOa1tlXAxAKO0huTnGXnJmQ8RAVPfrkgAmWy+xh5
         b6oZNNJSE4TwZsEMzCHky3Xdgk11ejZ0syt3WDtIJJeNpYQw54sARqrzqkFJIHoluiF2
         /GMQ28EBQmZBJqZZU8mMkov1K4ZlkkYDJKw6UPsdF97v0GySKez54GdtNLkBuTMt0tmo
         FF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833845; x=1799438645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jj4OXegpgsdhLF3XYGFGKFhHMjeNJbyAPmgGupZA/To=;
        b=bVrxNeRM+PMwcvC5YAShszVg5EfgUCEpdGoCq22aOSqjlJAfpi5VKBIPpgF7PhszrT
         81UpioiBrDNwYjGzC2VPwSyXnhp+BOc9hDijmqO9bWKtnYLfTHRT7lU3Yw4iaAeV4Sj7
         DhG9h9vgpAeGIluyI/Cd9PLcK4Kb8xYYVN0oKNz4jLoMa9N9Mark0P4e3HtBx8AtikhE
         r9/2r0KonX4ppTUAr0WORkERzeD3jPLqI/5IOCHwXC4yK/N7a7cVXYWGq2tD4abdhwIQ
         LJyaBQSisxKCmFVqoLEGFP3YzUc64vp9IJrq059iW9D0IdXdFOSOiXv5kgcMROQouyER
         jPBA==
X-Gm-Message-State: AB4q+uFnb97h7dr0YcLNM6QTOvSnY+9AdL+7PgiSMGlPG6kJK1OUJM9v
	m/zICGrHrnrIoy0DhjWnoXDIpOUcBkHd8v19ngEqdHRPzESDUdpCB5lK2AYM1lBoc9QoudF7O3V
	090QuHDE=
X-Gm-Gg: AZFdTZfycO7GYghIOUdYhjl/NOVALKJkNnQEEPNwqwbELzBMqTXPU/6ZTEz4p2w7iQZ
	8VtzjOssEn0CCbvgvHgAnZ66ZETsXrPC2nxd3q+SoxDSAKpbu1NBsDq5hLuY3v+sFm+6oySlbZo
	erWC35G0mCYQ4Qpl81LVilXZ8BL4N8Jep6KHSTC4lAxkz3xDgdyfTvBu3wEWW8ovjgzIL+R39hd
	nNQj8wbF88WbofQm1oHnQI69GkQoJ3tr9O+a8XVDLIkgHXMxkmvpa3nT7gqXOmY3MGYaMCWzRv8
	3DFmLESZMChztPpbwIBgW5HRunqFOXel6RvjKm9BsC6fXJ+I4Ego6aU20ZyWoXCaVDo1FgUNdrr
	FS9Znq52tZeda1nn44BNA3hA4t9IusTssgU90miT0zwibhRcpAfd2tDHEfXvuFdXHtAI6QsXIG2
	TAwap3euHGfn+AioJvPEXfjUA/+fVGTvSL3zcxIN9EfdcRH91Vux7H2rjMWD7pLZ68mbeeZyKvj
	ZJtoEtp1F7fbscmIq+QRnlQgUGdo699QVxEJZAmz2KH0PS9FHw+WQGsJmooH2GGLw4Zw6SDgaDG
	IlXnOrahCvx1d6cNlr56I3/jy6wGvxUaXk5YiCN0zeuQ4PgSaYAkftOeQ7smXspSpwHRnzkD2kY
	PyWOeWnrF1WzVjwAP7LUGgbVBCcbRt/hCwUZkFiSjcKdy2VPevgyIvAJMYQ==
X-Received: by 2002:a05:6871:2ec6:b0:4a6:a925:e13 with SMTP id 586e51a60fabf-51a76637b9bmr29464518fac.14.1798833844671;
        Fri, 01 Jan 2027 12:04:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 11/13] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:03:38 +0000
Message-ID: <20270101200340.2877106-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 79a107c702d0..82929ba7bcb1 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -313,7 +313,7 @@ static int io_sq_thread(void *data)
 	struct llist_node *retry_list = NULL;
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN] = {};
 	DEFINE_WAIT(wait);
 
-- 
2.55.0


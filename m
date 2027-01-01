Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833774;
	b=QQY/oBdxUqBH8U4wWAJTv7Z6mdW6JnvjxR/wBLPNtYwRjMSkDLIoQH8AveUwoQganRId
	 Oa6DNeWLN9KFnQb7e/n6mO2MTWFNLd4wvxZxxSxG7cLZt1EXBt1J/CsWGD8nNGnBJuDQm
	 FpNujchz2U6dpDSlsDrD0yE1TVVZ5aXWv8A4l1BxMVV1Szbw5rStRYJ6DLxGTsOgL8tUq
	 kxkn3IpYqpQ8JmNZafyCy1ZSwdLzra2sDbxrKct2gSyZzCjriaBqdCsrMmSg6X0ScgoLh
	 AVuB0qEydlJxymDxbhj5EywlSwp31k330BkG3iSDQHyVkbXP+RFYLEPKYUe6G4TtzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wBG/6hlpIChUxx4orZztkMUZzH556PGkOcmSfeKBdWQ=;
	b=mwUcCzS345T7C4jxCMeMDqU5B7JSd/CvMh0cW8xq/dvY8BJdhlFbi9/B7qmfJDTAtWiD
	 smjhRY5IAdrnIIAsb2/FS1PxzFxAm4khlLhOHOCB1qdIGQDkk4gRJrEMieDMLgasCK1T0
	 05nZAxlXUbLZ63jyOTabvIeSGc7OYDr9hm+hFvkf3Cp41nb+Kgb4BS1VENf5LGyvhFip4
	 DyPiPZJ/blELMKYrpN1cczVWGqT7rOS0UGtCFEad8YWJUBSnq8GJMbGHThCeuhMPvBKlo
	 /r1uMjoTSoEccyucVLbs1QI+6MXpLqJDg3pS1zPu5iMz1OoMk9mNYCxaDH0YWqXt76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=POlmFfsi;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EF2606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=POlmFfsi
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-523d251aaa0so2953672fac.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833772; x=1799438572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBG/6hlpIChUxx4orZztkMUZzH556PGkOcmSfeKBdWQ=;
        b=POlmFfsiNWJ8L5TbOwUiozVjnKP894BgGdoX4vnzUVYS4wExk7Q4+TxlmjM4KABljp
         ObKMnbm+LRI0jBYG1/UuIjluqj3oiaT62+ZupGtSWddLKQMAl8zDKWTbX3WPOL2Sxe1m
         5jGxI+1kTyNV6VulW9Yap7f1r2dyQZdhhLfzzXUYe0qdtLh1BT0euGj9K3kR6HyD+zWa
         Gv/J58x3Jt+uzO3ntKVXQjp6qP1sUsbYanzmnXaHMFzNuNokR6E8nIHrWB+euesDpEfY
         lYZd/DKWCTg6By5BsiF8Tkw8f44wcoW0xiZAV6l9IID0jHltjelCFzmFLKo2MMgUxBCu
         E6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833772; x=1799438572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wBG/6hlpIChUxx4orZztkMUZzH556PGkOcmSfeKBdWQ=;
        b=JGXRYenHCUUVjiEIW2O+kWdQuiBFadUcaNZM3gf05yhTYlj4HFJElnXStYW5cXrtiC
         X0tBVkK3shzuT7E+PuXl1fKuFMWJ+/AidZ2IZaIImaKgfrLL29KCk4rm6OBcOJp9RiRY
         4VVJXBwI8o0gqbIL/RkMYW8o7VLMxVA/Q24WYI02v/wx+LwatWbM0+jFrwjRcZ7rTnK4
         2HJSgo5mVsvNAbC19CV0M6iuyo0AS/Ock7yTfuc7iCh421ASsd5MqFY5myEqo1lmEhqO
         1uIjtL7Pe773aCsI21frgCBmsamhX8fHOJDQRHKnI/pe7b268xCSuQzohGsPREFAXaky
         YIyw==
X-Gm-Message-State: AB4q+uG8e3uAvRdqV42ULkZRtbumn6AQmvNYdumMqHfajOUzpW2eKkR7
	f1Go3VsFmZxYHkPVpeBgZEI9GnCxjYSpJl9M1atblKQnL5+ZM3ytMIB0HYuUrFx3V6UREPbNI4q
	Y7dHa3ac=
X-Gm-Gg: AZFdTZf4ZdvXIsnjEiPcU6hG2CbLXm3vglOJv9y4Q/9eknF79UKS0NfMI6ixU5q7Hdz
	r2uIdF9R0Xp4apQ/3t7Kp5HKCwCjgJRx/fesDaBeRrM2x+WmTKo7rlfQuppDNaEBvAWawFif9Ef
	P5cS60V1065YqDZ/u1SM1KYlMAXVwIf0rXnCkHWkA7CUMXYkrYs8/YHQG3Mk3rDL1lyzYLQxIBI
	HK4uI81V5NqMRdZuGbBGmRvpkPoGe1+GzTt5SfiZ4wcaiYvu5z1H4mmmDvjPqxXkoTpCF4tsBcL
	P4Ba8+Obah7GAmbXl2MTBauaFx9budan2QPaWoKSikgpoRJ05bFPH+O5PGbXOXdp9N62UazJauE
	4Lnq2CpHO4OCivV+W/qmAOTGwe+Ms7vBg0nuav1Jkv8JFmw8bQ8ktZxH0k8iAAtjg1h5VXyf4tT
	sHn1GHTsO5L/qY1XIGstI9jWTWxc/hit6g2dcMYPmNltu9D/3FdsHFEzSiLvgkiInGEKS0S6stv
	fZiO2OObZOX7EOwdIwNvXQ+t2L0uhk/QX1ooM3Uf3WlseI0esLhJI1E57Wax45FXPcsHeQaHRRN
	VXrlgyGpgoJ9M5D2zCpeyRsJpC7dmO77RyPkGxL1VFl34x6Fi6q7oXrn7a9/bc9cl6UOilOTl8o
	r5z4ZP5pUSXMbU5WWPud8p3t3442esRQAL277dOytq2BFuQiBwT4fvC+V4MU=
X-Received: by 2002:a05:6870:670f:b0:50b:28e9:f8a2 with SMTP id 586e51a60fabf-51a71600764mr26618722fac.3.1798833772115;
        Fri, 01 Jan 2027 12:02:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 7/9] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:02:33 +0000
Message-ID: <20270101200235.2868480-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
index 2db7c320b255..1fa65cda4580 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -241,7 +241,7 @@ static int io_sq_thread(void *data)
 {
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN];
 	DEFINE_WAIT(wait);
 
-- 
2.55.0


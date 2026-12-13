Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159011;
	b=pDIBVSO0367UvHpLeisefe+GHRCcLS61UBETlNzCcn+mYucS+wZVgL3BDsrjDiEoPwWt
	 jUoYpKbFZdA8yZOXxyFWVwRnSLNoYVcF1Yx0YL2I+zQFqMSJ/Km4ZcCtpTEuObf9JqQn1
	 6y9aE+bbN2qCNGjtsbmt7TMx0fGTcpjh27slgP4Lqa7MpgjrTX8MmA/hSv0jUOSyA4Run
	 1wUJQYJkhZTgJHAEE/1ChXLxYV8XACLqA35TZRV1moCaIkZ4RKAbsQyUIHlgPH2Ed+kfv
	 o628TMaPXsJeT2E8vsgGwI/FqfUI8It0cZhu/ceyJvPbca5WsgVOsZdezj6vTypglZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F/Od22aOUpUmEr3eh7UQofj7IdNVqFde08wmM8tjFwc=;
	b=rssT7bXN8fiznTUf6nwP/xiJRIWzqxZpLMMqCpa7+wnZ6xuSGWcyLz6GPpyUe6E6muSK
	 0i5vXrEI/JW5bNsGunh2Or/CkVUWoxQgWfpjeH5WAhIZiszJKNvlu3tH9KGViANydkyKL
	 cuk7GMCnTFkG8dkPBK4+mN6J6/C+Je2Yuva7C9tVhEIZn4cbq2QIP1zoNz6HF7uq1vWlM
	 Bxi0jMX8wBvKVuTL3u6jeAkZCQpcX6TQoQFGEyJqgTyfk0uPfziu6/sFYfSo8MM/8ccyc
	 VGGTdcag/kGJVjw/ynAh/RIyIFjDhm+P+d8Pf8eBv6ApoUxriUEP6Mlw7bKLfJMOTxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZRmv0c;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FD6606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FD6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZRmv0c
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so3598182eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159010; x=1797763810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/Od22aOUpUmEr3eh7UQofj7IdNVqFde08wmM8tjFwc=;
        b=pzZRmv0c3ArOcb4B4V8Hpsz3QqiKTgV5sTHr9Gpzc1Q/ZoH4W+7XZfjCJ8TR+NYO/q
         HSAqP7JqhzKwKAH9nBSO0sFzkaZp7E2T781nN/SEv5tNujioK30DixLjq836QwyW+seY
         GG+Zn4Uv2XJN9E/N2N5oEt5XLQM+pedK4kaZ0ThSZ6zLulIVyAQAI/9jf17EiyKM6Z/A
         rKYFwG/ZOPvjXGyWwZy0mLtB8SSGNwRUpx9cPyFQFeKjrc1qwWPy/QVzlD90dZniocTl
         +k7ivB3WUQLo2pzg0Jj+l4PwSvMt30Fy4vDOmJdN45eH30mllj6pvPgkA5S2uRuMaEQH
         rXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159010; x=1797763810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/Od22aOUpUmEr3eh7UQofj7IdNVqFde08wmM8tjFwc=;
        b=t/M3OHe+M8Xt55BEZAmG0qOf4FKHTRmmAW36DdQ51Tbjk+WV3coOjWgBz5cjRcZCNw
         va6yWoCUAso+aE6Lpq9/Q40gD4CY0QUF8u4tW3MRt0Qs1IhmMC1BZPZClibkJztqDChh
         yZITxpa3sdipmYaumyGiR3brfi1Z7QQ7+Np/w2PUdC/UkGuPT3dWDESeiQnKhdkVi8B5
         vukRCwdnw8qzdjyxfExy1c+ynueBuBc6DRT1XqJY/f0nVma7prbPyhiLwu0yFMBTSIJe
         2BR1QAzQgY+iC5F8rSL/1nc1EIs04Ql9L8rbA+bUBe8PeJ9KIAj9XLQNkK8EJzVzXvwd
         vxLQ==
X-Forwarded-Encrypted: i=1; AL+hErGyTcX6IyqZK2s4HYr1PRFwo9kL5bVjXcZqLcpsd4QrG0o3YCUysTfPpC9ZK/Dt/V12seMJQqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh0tGoCg0Jt4xJ88RMcT6GYeuzpB0DvHi1jTcccuOPPQ6rhfqN
	jd6i3tKWvNuhSdxbz1DqhNUGtn2UWWawgKz738WgQ3XO5EUif14J19B+
X-Gm-Gg: AZFdTZfYJRMwFfh2XH9mnrX6+C7U5KQRBnETbjzmm9d3wg3/EbRsSatRr+8sWuq/K3l
	S+zC+eGGJ6gpcxWpORsQUdXEGZIGac8oL3zxLCy7ZTSrhbS4r4ndiGz0ejXH2m5ER8mutgchTcs
	fPBf2YWHaWSN2QrX+99V88Lgq1ciqHU4EXyTiKROw0YPULEF75MMkANFpFIcXLNUkjEaUU3swOV
	hhF4V/CXtuiYHHc/aAyJTxO6I3YWwA2Shs5hyE11/I2aEx0nU1Uon69CndESLBgfSfuuxwQti1N
	BcnCe52pN6tre/C0YR7Q+NrjhrzlsPZEXNcXbncJh3cYCAFEC2ompy1OS2MM+e5hZCstrWs/x5I
	jcom+LthULKA49DA9WUJ0J6lYIbnguM9r3iTEUGSjFXmMG4P5D4wi2i5MKNrLY/esvGWf/kNoN9
	r0Aikzzkj6rtiqF7tsNofTxAeBepn6YVGGLDiWmC2U1e++t4dQbXbg1nxfmuJd7Pt5wY938TPRa
	K69KrwclP/XSRp8HOJQQon5xub6q3am0a+lYh3dCtExA5OtxfiXovLaR4V++yT9qC0USsWZcy8d
	xVc1GTcLx49LyqSYSltQ2Zg2SgP+VZMG0VCKkINJ
X-Received: by 2002:a05:7300:730e:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389fc97e275mr3560865eec.37.1797159009664;
        Sun, 13 Dec 2026 02:50:09 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm20241365eec.10.2026.12.13.02.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:50:09 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Sun, 13 Dec 2026 10:49:37 +0000
Message-ID: <20261213104937.232440-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
without calling iio_trigger_notify_done(). The trigger's use_count then
never drops back to zero, so iio_trigger_poll() and
iio_trigger_poll_nested() ignore every later trigger event, and buffered
capture stops after a single failed bus read.

Skip pushing the sample on error, but still notify the trigger and
return IRQ_HANDLED, as the handler did before the conversion to regmap.

Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    This is the same bug as the vl6180 one fixed in
    https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    BMA220 hardware.

 drivers/iio/accel/bma220_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..f1855643d6ab 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -235,10 +235,11 @@ static irqreturn_t bma220_trigger_handler(int irq, void *p)
 			       &data->scan.chans,
 			       sizeof(data->scan.chans));
 	if (ret < 0)
-		return IRQ_NONE;
+		goto done;
 
 	iio_push_to_buffers_with_ts(indio_dev, &data->scan, sizeof(data->scan),
 				    iio_get_time_ns(indio_dev));
+done:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0


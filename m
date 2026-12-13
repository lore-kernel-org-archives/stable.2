Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159145;
	b=lJTH8kip3rmq5eiDCFUeHEDcsCn2qVjfetBJTUskzQoIR7TRd1NzPohlhAyhDtsMiSBs
	 UQQ8wLUqIX3XaIsGv3QWMAgz18U+aaaDm+cFzMrkRuGJQm3bYZa7B5jHAPmopDc/mc89f
	 IDmixa1DC7ygO8butLGulr+YbaYxRiCKkn/0GynuaY7G+RYVKRVLVaXgrljqAi27wlF8M
	 SEElJA28jcUy8CtIVcgEYhpe51IXz8BQmL52tFM1xmVK7HCHqV27dmvWvOR4DbYCKybD6
	 QS8F9hifiyQXx94JM8+gMMo8bTpoVCfR9an6GkuC/tgeQ9fPuvIP4zE59Uon2CbWtRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y1I6Q/OTmIdwonZFg5pZVg5CdNxqM7opgm1b0EJSeBk=;
	b=kF9i37DTogjV5ERwlRw+Dx4WVUphTsf8Pn+kVRGUYj+VltcB6M7vR9+5B3CIvh4e42qD
	 Egj3hRf8FFs1qd+9nRVQv/gQz9ACGrhjCBQjrzkqp+csAzm0XC7w2CLVjeEwawoDYWe/A
	 SNGbRkSEnUDP3TOEvstPeYj8w6OxsnfXK4JNqKtYysafjGwpbPRYNJRxjSxJAMY6PMlCz
	 nV/+ORN0u1QQNyH9ySCU0y3zkCS19V4aCeYNhsQjxdydrcfVNZcvVTsTlItdG1AxCh/lg
	 paWOZOMe4rJ9xIrZIvJKU6OcAl2bODr7CkRf6fkP+XzMGBoRAtEu9bR1pybsT4kOeZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEQnwwbY;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED382606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED382606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEQnwwbY
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf36e63so3599503eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159144; x=1797763944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1I6Q/OTmIdwonZFg5pZVg5CdNxqM7opgm1b0EJSeBk=;
        b=hEQnwwbYjKCMAEZSHCG5OICT56t413LqGUBMES9g+nKrjdRQJb5e+lI3DltM43Kfk1
         yHbE45yHypY9BJoAiGzNLVpMFk+9hAgxWosU+HDY9kbfUCwwovGawvXd3L4gncof5mWi
         iAqdwRpT7XkWIVLxxudU/Y9hv7BdurYkpUHZLg+N9dEVQYIgUL2n+UdvfMhgsF6aruik
         jXyW/eVcvYuCEKcCqatIi5pgEGWWmVyniPWiS0Gtwa6sGiDTG1gUep8r4u/j/mj64VaK
         g+A6sZZg+oG0rJpCiYuKcNHRWm8o8oB9znnaX9CMVXUNdo0ej5gj0jGshImHn0cmuCwY
         xCnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159144; x=1797763944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1I6Q/OTmIdwonZFg5pZVg5CdNxqM7opgm1b0EJSeBk=;
        b=Gb146baJ1I/UJnpjkgH36h/pfePo7+QAtGtBi4qJvkbZQIEfrt40CxruR9hw5D1/iL
         6MSkfyX7ASstfPCkTwVGkF0ZAIpct8hdcXrIp8vgbjG6bp43Rp7Jgbam3cni/lrp1+AA
         O2pVWPOZhCd7VFOVIxQPl4sYAKQE/NLUIJf3RRF3YVkJVeQ1psl54uZoGX5ubWLw7oTW
         ECVQXaHQW0uOOav+JG6YRsfjzf6bqV8tp6WH8E8es90LmewMPy6y6ZB+wa+VgRazkg88
         AQQB/3mzn5/S3tKRL4j7aYaJwX7VVqqWpoOpPYQxuPbD5w97TnzUl3eJwpbfnVtGpemQ
         v+cw==
X-Forwarded-Encrypted: i=1; AL+hErH6MhFIj0TaHy+jpDPIR08p1IgLdfT2DN88wVxlkqaPCsJJvJm9V6pyvYupDcfCJlsbkohUhPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5VepTGiLhDNYgRCX5I8KBrGpIeX1ITH+vHatGY5zCh4lsc4ew
	PpL833lBznEi4/ndj76vi9XVFoQnhknA/n+tRyqyPWMmsCBUb9WUGhF+
X-Gm-Gg: AZFdTZdsGQH7ktizI87U+aJRXx2dGRgzbGxj7BU4hQGXD7VfXGptgD8uaxeKAfs02S+
	uuL6qk9rmX+lPmAWtLkJRX6EBqV5xSSxibH/RHiv6bEiqXGwuPKmHyv5aCI4laAjD8eIQFTCHZL
	CdJsK8HT6ZqqTRRKRO4zcU051bXrL81LpY07cLMWOzmPpSmbrSwvjrSsfAOEDfqQwId9Cwlrh+8
	31PjfnPjDwkabRrhkPkxjlG7PD6Gtin3X6sl0HJZWVmzG9PKQ1CpBy01MknbxNzAuAbqPpjHLWx
	CcEBhxiNYxcP2sa7zdlU3122nqiYv3MSh0dOWHMIJ1t4xU8iE+q90KUa5gSxCiopuy7zR8pVSOE
	F0l0XcT0aIKCH3PKiMMEJrpMxloMzWlYH2WbEhK5GKtjtiyOWdWxMiUMz4eZWT7EWiTGvYGK9eJ
	IdDWE5vMKCWaHQxD4+1Tz9NDGiy1yptFkgDRuklcVNrpAV1Mz4oVkUMkenH5VKYMAlPkx2PZNlx
	6bQ8guxJV1oallL7rYZxysp6oqad+WDcpcwbIW/7NFFvvGnfxdJ7IM8g+VzWXR6DUCqEQLf2h1x
	5+iE+OcoPKb9WBeHrYr7pfBedPS2rz2dKcjAUTFW
X-Received: by 2002:a05:7300:4313:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389fc953202mr3655794eec.25.1797159144103;
        Sun, 13 Dec 2026 02:52:24 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm16620173eec.20.2026.12.13.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:23 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: light: gp2ap020a00f: shut the sensor down after unregistering
Date: Sun, 13 Dec 2026 10:51:48 +0000
Message-ID: <20261213105148.236017-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105148.236017-1-vineet789thakran@gmail.com>
References: <20261213105148.236017-1-vineet789thakran@gmail.com>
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

gp2ap020a00f_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a window
after shutdown. Enabling a threshold event in that window turns the
sensor back on, and nothing shuts it down again, because
iio_device_unregister() does not disable events. The shutdown in
remove() also updates the cached operation mode without holding
data->lock, which the event and buffer callbacks take before changing
it.

Shut the sensor down after iio_device_unregister(), when no sysfs access
or buffer is left that can change the operation mode. The interrupt is
still requested at that point, and the rest of the teardown order is
unchanged.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.

 drivers/iio/light/gp2ap020a00f.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 5654bfef11c2..ccf922ccf37d 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -1636,11 +1636,12 @@ static void gp2ap020a00f_remove(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	int err;
 
+	iio_device_unregister(indio_dev);
+
 	err = gp2ap020a00f_set_operation_mode(data, GP2AP020A00F_OPMODE_SHUTDOWN);
 	if (err < 0)
 		dev_err(dev, "Failed to power off the device.\n");
 
-	iio_device_unregister(indio_dev);
 	iio_trigger_unregister(data->trig);
 	free_irq(client->irq, indio_dev);
 	iio_triggered_buffer_cleanup(indio_dev);
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846879;
	b=KhF2XmxvGLVz1ttI3aN1/ioeqKIiq3baVmK38yb46UMTVn7Cc9AtHUMALExOT/KVdeEQ
	 dsiqhrI/wr2F/E/WKrt0L8iGJSCgMD30PcPzc3RcdhM9nb9x37PQZXDwwmFPr8rVdhNZ0
	 4S+hK8sG4ogaK5Qve/rJ5O0vF0M552ngKSQfTtW3Bt6xWy1p+duB3do0ZbtC51iDXQRMK
	 HfQKBnxJ3qT8jlF826qcNKEtgTajr5OyBeOF5hxPhyfDY6arPWA39HBs6KDlZhW9Y4P3I
	 nTMsL3w92bG4rtm2jXvapYAIPjc0e9RSpAVUXVp/spqegaHLxTuo/PjT2YYgo7XJ9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MS0i50xFGtz590qCVYjQ+a9Jt8cLQmBxjfMge7BuipM=;
	b=wWjcsFzurhoLgJkwQ1Z8FLCWiVXQlYR0kQytoHbfAtxe6m2XA2eLZorAXZmLLfs1ZQfg
	 lwLPHGwFE8OH/Q43XeO+95X27f+eSz38bCoJFD+quecRUvgwGUTs1Mf+9pZ5NQuDIhNmG
	 FHMHNmxiQdXHLpRLeeEZL9iZzlBlDZ1q/fd9a5j+A9rXdTolGWDSbNj9eE7E7cm2AYDJW
	 wlAHAAx7Z04+KPqtYmb5mclUlUukMlYj38xkPnq8WkmWpsih5uXovQOKXydSi6uiyF5gV
	 /6WXZLfu8+J7/PUPksgs1JDCKOmxEEbjsHz2/XRwsR1wiwnJzvlM4fLWs37mDwfE6fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iN8nSUgi;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFAD606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iN8nSUgi
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1d18fbb98so29377095ad.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846878; x=1798451678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MS0i50xFGtz590qCVYjQ+a9Jt8cLQmBxjfMge7BuipM=;
        b=iN8nSUgi9WpiiWEoMnqA/CYuIDsGmLSszQr0Uw9zXm/rH6njRgU4kYb019cDR8JeDw
         fcpOAlWtX5H3V/O/uOKhfsH7eQ8u7uFDj/+z+98F2M054GKIuwnCxu7kfA/xmd5kB7Rv
         4idZAfH43jZQrOGXtjmoQM1WwBBWbGXIbh/QSjeAZ/VkzfDQrPMozDiSH8hGsArQnp/o
         geM6JvH89/WZsaMXoJLw6nqbuAYEpgrrHG4XRHHvUQB/DKQcaAJBb+iGIZ0kWzkWIo3q
         MNuffSYJHAv/yYoL8PtVDdiEeXYjW1iESvX+71LLPKEnY9EhznIHzf93fk6Hm0jztbqU
         Ym0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846878; x=1798451678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS0i50xFGtz590qCVYjQ+a9Jt8cLQmBxjfMge7BuipM=;
        b=XDG895Yhw9VinFqLk/0Rx4LPqcqdz0MQtpNvnFWo/5mQq/ksOXXKV6KvZvEdRPxlK0
         xVtsYyyfoCJf6Be91QCBoTd/8jdcyu2/YNK6Tns752fp4MlUAaQ8qUDImlSXQCLrHb98
         CUwkX/aGf/UEZLb4K9Cm9c1Klc/xffv7LRC7qui8uYarWc9Q6seqHcy8u6Y5qAaH1Q59
         gbhs9nfIBbfcxu8zF4sZK3IPz5yMeY8eEF+mk+fSbYGJTLdCDZ9976Wb6NeqbkihR796
         YKu8cEy7vrVQrzQgCGx56cwNL49bWt61YLZEv00r79dcfkJ7OohSCO4lqYszY8DR51Tt
         +TkQ==
X-Forwarded-Encrypted: i=1; AL+hErFIbksa0+itccpNozWU7aqn4t4Br2KjSfDk5mzAWxb0uHyOt2OYqCsq7gh0LRH2nQdnrP5hvUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw4+MkpCGvX6eE3lOv06Li9M75k+07CrDWH/he9q/0qsDJ0iK3
	KWpyMUUQRTFZVKZpk6JIQhAULhRE+qLCZdUngdsIAT1K5qMbmPTCTJJV
X-Gm-Gg: AZFdTZdr9g3hytlnmUt/Or7BUf20lD3lSeMpbA7Abq6K9x39ljs7jixtoa/C+TNq2Vt
	om4JjDEzOKUT1BhnUHg6u4yGRsl/onNfkdN4L5bfMFtuZfM/DO+TRdTl9cZvOKOBckOwcpY2K7J
	UPE7zjhAQqY3kwKwCNh4/33LRIptilaOQXrbSdIcXx4eD6+sglDSTkrBXi44vS4crgfjKCFYMrI
	wUX+CvBXC9ynvcupSsogbw9sR/D8agyAWwKBzURNuBDkI0J/v2s5+x212huqiwgaDudHS4rNitr
	omLupEXXiBcc52+SBOHFZd8RAcQzGcok8wXfNHfmH2C5JEBQSFRPX4XEK/wPKJPJUJEBs9QPorh
	B/psG/Cf08ORV0dyo3XbZPjSmv7XLkP9pMrKmmHx7yOp5N6IZPKPUluv95c315O+iaY8UXl5aKg
	diS0bMLzXRSWVFnWmXlFSSgAr8B94F9RBJ4QB+OzweTZRmyWVTep4UJsz2QzecfOtxthB0tBi8q
	kDc5+X3V4pUlS7OBDfA8AY5E0EAHvr4CxnMJjZCi7SxwMybl9AylYMUur0CLVvyf5k8ASPTJ3Wk
	n6V2qHeH1YfyWeHuOfu3pge9LgN4pY3cmb+HopC46oTCkWlo3MhoM2N581QPINcuh418O300+NH
	AK8B/xj6smQ==
X-Received: by 2002:a17:902:e801:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f590dc2723mr55015645ad.43.1797846877965;
        Mon, 21 Dec 2026 01:54:37 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm40968905ad.71.2026.12.21.01.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:37 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno Sa <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] iio: adc: ad7768-1,ad4030: do not divide by a zero-rounded PGA gain
Date: Mon, 21 Dec 2026 09:46:23 +0000
Message-ID: <20261221094625.69396-1-vineet789thakran@gmail.com>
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

ad7768_calc_pga_gain() and ad4030_set_pga() both round the requested gain to a
fixed-point divisor and then divide the reference voltage by it. A zero or very
small gain rounds the divisor to 0, and the division is by zero. Each patch adds
a check in one driver; the ad7768-1 one also stops feeding the error to
ad7768_set_pga_gain().

Changes in v2 (Andy, Jonathan):
- Split the single patch into one patch per driver.
- Add Fixes: and Cc: stable. v1 said there was nothing to fix because the code
  was new, but it is in v7.3.

v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com

Vineet Thakran (2):
  iio: adc: ad7768-1: do not divide by a zero-rounded PGA gain
  iio: adc: ad4030: do not divide by a zero-rounded PGA gain

 drivers/iio/adc/ad4030.c   | 3 +++
 drivers/iio/adc/ad7768-1.c | 5 +++++
 2 files changed, 8 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0


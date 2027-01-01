Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789191;
	b=Qz8bRSycahQorpyJbu5zqI8/HmVtEP8yYiVMiJ+pm9ZyG749n1rKbLFdch0l52LAqCUK
	 Z2X+5qFPlPAbt2C84AqlZjZyCDFAb/lAwdFy1WwPWWbFMYnNSu66ReRlczBghL9kvAwGa
	 FzE3QnUHVDnDf53KMPlreMkEyBWcW9wK+NXykTXpXOe249jcsaNeN31HI/+rAuGme41E8
	 XCNk5kVwnZwcE1tFNax1CwqFHr8RouEe21EwkUndNfePn80/3VxPNzmfjQxF3dut7LHUF
	 LWz3h9XcNt+FBqDETvDtxaYcXiHabXjtuhEe9jgLQvf9E6vlNNhHSGDbw4rq/0xxfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
	b=JizMXMfR/aHAj2zju7dbOyOIfhRCOjEk7m/yK55F4VnwfkUCqm3R54O60gue88SUyUwZ
	 U6CrzCpBLBaVgXx835HD3lj1Ii4TrT08STZhIPdYBfpc90/oREboMR/drNbG4UYiu6Vv/
	 HGmzmQc3eB8nzv61S/d/Wl7pYEAkXZd2VZrKPpYapoUZfdY27/foIhws+wgjcWABtrH4G
	 u9YNR2axLnCFLTfhO1tNbn7LQQvS6f0/4RrF4/nDANnupWZUa5QfEKsL3wQkFcD1uDS82
	 AfCyi73eLXiUC3ZttPi9cH1lK089jpzCzt+aHt0WjWgq2NmoE1SLzCMWj9YKhM8Fs4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0qK1VWn;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08037606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 07:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08037606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0qK1VWn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so12969492eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 23:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789190; x=1799393990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
        b=a0qK1VWnB+aUkIIY2bMGruNd2MnbxT+YkdmNq6O+DdvOrqE3Hu6x2sLOmwjB7pEx/X
         7uaAt/aHQ/Da3g7FejHHJk1KLGaS1msiggCxD8ZzBP7w2gwbyuj+UmYUTIKUsQuzvkRM
         k0ZfGpK2OKjC8VFhYhQHG4kWhaaq/ycYR7fkE2TqiyBbtuDlPio+v1Xp5T5cYYZPQZCI
         iNVBv7fHK/vqhvVbEgYcMI2ZE4gCvVTIHTNhZjHg5PXiNGnSd2tc7+uc/Vp8Dqu66byx
         AH/E6IzZ4x5irPGIQRQyyBe9knFO4xEIA60F39abBdeG7jB8nSR3LaqjpOjH4AVGBQLV
         zrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789190; x=1799393990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pemim5Cc9Rex0q03tXsl/YeHHzX2cwzFqVnoOZ2mETM=;
        b=NptMG7suT+QlVeDX/g+IgFsb5gBdHSzNdwj2Li9fXX9QzTTIlfk4de5jhxWrAkpI3F
         jJLVB1bsp64oU6f5C8BM6T93qTqKV9sXaJW3W1vG9fMvExwhNrb+hh8goiugwTuHwXH6
         c9VPwolzbKURh4Vip7n2f1FZeuNgG2vmtrQm5QQv2L5oaujXyaUvAE0ueohTpFitxnoU
         ULIY+uDaa6WzlvZ1pIZJHflitcq7IS+Vj9oeOO4lCenRO9qnSKWdAxdGz6tijMgNCVtv
         0doMsk4Q4WbqSmAPVzmPjMzyYC/Nk+Zl+V/f6X/F23PzMoW3ABk7dsWzAnWSCgucZcGF
         1VoQ==
X-Forwarded-Encrypted: i=1; AL+hErHVFcz1XPrBHCJopAxCbCdUPgX5wob/LIS2AXDlJ9O5agWTavhofixMZfmafbg9S7gK3hHcfDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJghtkx1UaWO/NginYqBIVNzotfTYqKIRAPzdtf88cKL158+9x
	SQgPWnnXW/A1e/nckoDKfuvop7MV1mLKzCYaqTABHSali0W8LdBOSMUH
X-Gm-Gg: AZFdTZfRyGiNh8uFZrSAEjIjsWG8InhMSLI2l6JIjPVSjO6VLo2DaLRd9EYlMWnLoZc
	Hsc6ABCvZNqMJWfe0oLFDxV7l/STdRfRbfP1JqdReaY886PdTjUaSrfUCuSZSX9WOkDyHQu3jIp
	NtPBlW8SDbusBIWZO4ll4HJTXoosgleGbdODDaxsdsGjpKYWExGtRWpdtqzrN7f1Zpc2xTsY+P/
	N5+jFgLIJlK3CDhmkZ1HfUG962ho2hQez/zbilcyv5uNtiYnwuP9pfPmkZvsqwgKHGD+k8xU+eF
	uBwYYJL3e5J+nTHIuaSM06KZnxZA9zmi/G1BIh5tcSgw4KxlYwRH5aTBZColmpHT0Gu0SFfVxIP
	WOtkzeVQz9QGam6rn2sdTmhs1Q7uhXcqqEx9xQ6+PVHvzMH0yhf6QzS83yl5kipJCHc8nKs2p/v
	sDW/AFGNt5+c3uXkMjuyuByrk7BWZJly3V4KtPu1nT9i8CgIXUUzEQaQ/PrslwA8FtY5DJWwMJw
	K5phdE7AEdtEbN/4EYjUPqlIuB6+gEBeuBLgqCSCA5dAD+1l7lT+ypr6F5TqqeQdQjBJeSjUl2+
	fHXrlmjM4XZMuFDrzX6p7zLRvFWrsh9qBjpg119JfMRdgOMjTEQZ4N+1
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr41431012eec.16.1798789189902;
        Thu, 31 Dec 2026 23:39:49 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm59967420eec.18.2026.12.31.23.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:39:49 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/2] iio: trigger: serialize pollfunc attach/detach and fix loop configfs UAF
Date: Fri,  1 Jan 2027 15:39:41 +0800
Message-ID: <20270101073943.3638705-1-0xbeac@gmail.com>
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

This 2-patch series serializes IIO trigger pollfunc attach/detach under
trig->pool_lock and fixes the configfs removal use-after-free in
iio-trig-loop:

1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
   iio_trigger_detach_poll_func() so pool emptiness/weight checks,
   set_trigger_state() transitions, and IRQ pool updates are serialized
   across concurrent consumers sharing a trigger.
2. Fix the configfs removal use-after-free in iio-trig-loop.

Changes in v5:
- Replace lockdep_assert_held(&trig->pool_lock) with
  __must_hold(&trig->pool_lock) on iio_trigger_get_irq(),
  iio_trigger_put_irq(), and __iio_trigger_attach_poll_func() in patch
  1/2, and drop the now-unused <linux/lockdep.h> include (Jonathan).
- Drop the Suggested-by tag in patch 1/2 per Jonathan's review.
- No code changes in patch 2/2 (kept -ENODEV per v4 discussion).

Changes in v4:
- Add patch 1/2 to close the pollfunc attach/detach race under
  trig->pool_lock in drivers/iio/industrialio-trigger.c.
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state() now that patch 1/2 serializes
  set_trigger_state() transitions (Jonathan).
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info
  (Jonathan).

v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com
v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the patches; the final code and changelogs
were reviewed and edited by me.

Yuansheng Yang (2):
  iio: trigger: serialize pollfunc attach and detach with pool_lock
  iio: trigger: loop: fix use-after-free on configfs removal

 drivers/iio/industrialio-trigger.c  | 36 +++++++++++++++++---------
 drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
 2 files changed, 58 insertions(+), 18 deletions(-)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624152;
	b=LjH5CvkDzIAf7KMc69NKmFeuvZ468uxmlYDKm0J8y5b6o62lsQgWGovfpXgDO31z7Cax
	 sJW7g4tMfJB7AJ07rnRuEMp72cFeN0snAiPHZYPEiLIcelBx1SiK+3frfK9U8Q7pxxj3+
	 OhtMoHYudOu6XWJ0pkqSEB78gBCaKiVWctc48WwjTYiqN/PN2XSQYk2d25EDj4sIerF28
	 JWUQHaUjEftNrbi1sAYSdS63/Jwez757baj+L2RE7Rm49tn57IHGCvU7aBquBX5yrETVX
	 M94vvz+t/k1kKkV7eE0ECxFSb6ghUpKigzMEXy6o+Ut04QNN5NDJNiPIjPs+7UD82Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
	b=UzVQTCyB8OjUbiTZg514cNJ5Dkg+YMPWK0PzNboBpjMI2Dsn/wjfl8WXP5yrAbmNREsx
	 Zj3eaEUqfF3ExvOPy+NSeJq4E3vfcRao2rEsXPU/l1ZgtUydIwNFE7BaU1Jk9kaKWqfXb
	 c6HrzpwD0PcohphNembfv//r8to7Iy6o3zuigeckEX5BEzghN7vqo/JJGa38A9hI5+/7q
	 W2O1oTlTN6Ka2rvd0O5fSfTKq3jj4zCV7GK54ls5CP6zNgleISvDuGpTadEm8PTRkeKdR
	 iG2sCzLnB1+EC4AmjGRcHemTTWgZZRyf+r6Z01W1i7pcoQ86skjhCcP9PCFzxoC3bnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5jneTtZ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80108606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80108606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5jneTtZ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa42d64daso11812269eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624152; x=1799228952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
        b=B5jneTtZYnxwWXEP1PudVLgGhCAxwMOjmdpvL4edgiP0IMgMFTq4gujbOOP2H5lXT1
         x0Es9v5nSKUVdSS8GF/Mp0bRs6I1OmAp/aVSfCRzRGXW2vC0FyKKqXX64E56smkYzXYR
         HVZOqR0hQDF/NGdLED5pDvMT1BGC6p7IxUpz+Afl9HNxfxVJelFuP0vvgRvqVfcB5nkL
         0MiKaKNyPVRcpRkH0ZZYscttjmedpYQumiKflP9y3M3SsyIfMXdzAw6vq4CHLm4hmQQJ
         bVvXyBrBBff9QnX9lYmYg6z2icjDt8NqYPKWLpzhivKSC9twAJREwKeVzMKZfTjkfMqJ
         KLMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624152; x=1799228952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
        b=RGdnjwNipceKNAZcPwvIZuNnYxRjs01/NbK6UMDjqi15cERKPht3PKl/BCLprPlElT
         mAxJDb5p2VezPLBRYoIt5toMTCnfAHU9VEHt09H/pmgYB8c77S2hQ+dJKBbOffh5eVrS
         TrID6EL/mg8FqJIga64cP9IEqX1BFw1Idp5dXNQrLtqWwTonR2w1Mz1WY5MqM2/J6lHq
         qM+cuE/FRrgIgrbEeFEFkcSyAjfx6CXKZeQgMwIM4uNbFDdOzI5uU+BZWwqjVMQzq29h
         mPr1AlHpKG0kyQdVI6tXJzlRucDGYg3McDlHJHpjfxY2ESsCHy+NYbwOZhTdjjuZMtgu
         mkcw==
X-Forwarded-Encrypted: i=1; AL+hErGJOZyjuiSMWAyBAq1ENtb3g7tc2/1CO/F8Ky8N3vpjq9sdKDZxF3yAQqyUtR0je3JtnSmKYKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6nioWdyBAJGUMIE9UVVQUhdaZ1oksPMR+S1JKLsPybhD1H4qQ
	fsB4LlNoHsZ6ClVE1rEyFggHzNIKAvPkcGyJuhXNqByPttvslcaDRIwY
X-Gm-Gg: AZFdTZe2OLPPQyTRYJhnV2Bi7m0S/lR361qubKQTMf33EanxFXpO/UDOwrAxnXy02Uy
	MeWPq2MzqMw1PzIc5OpFlWVZZJBytuAoUPg5MWjQUnHCuKs7KFDaSD4GbcxTCtMAOcBxG4Jiwwy
	5PiCT+th0wwpC0bUcmgOXoFFvxAilGl88CIumCC69XVPO9XdIDUkHo5tTozqUOnmilWJb74eSaO
	UgnyRvyOIYe50Uw9kKRwAS5AtUFGXXsyrRV1wU30wzMq83d889zGe0Lcx5aaUwx5ih/xL+1iYlx
	UTUcI6gcfBEKW02hmmsP+xDL0dhj1lcbFsg0v9T0jmUgugf5Rg/06gG3ofqR7rUHvJNDYmDUREQ
	JBaiN+amfTntkdPiPnWnCf8yY3GMalS+GUrS/4AEId8Lg43j/uy/jVuOhhmUk9b8HSPRQ/GhIj5
	bjaAhYjdYSX8XkSwhrURnd3oC2oooNUYiGRQvHMTDhLSzbFcyKoNNfjelDAwpuhIOPWLbhO4FY7
	cRRCXdzrPJDaJPm/jKnAAy8/5CFbX/7u9WiAeyCoCyOzodTMksTr7G4/15A+nKGRRQSdotfJcgn
	49nRy5jygOJxHMC3egpaG66YsBRBT4DIkjBfBBchTGCXGBE7cNsIWwv8HxH/gHSBpsK+hNHBFnh
	15POsTNRZLujh8kMdWbpZcYmtvVXvyqwtFzwql58wrqLG79uRN1C5PvIygvDIFQ4uhaVLyLOr2S
	Y1rLOTQpPC5m7VUBPT5Cs=
X-Received: by 2002:a05:693c:a8cb:20b0:38d:24ee:596f with SMTP id 5a478bee46e88-38d24ee74bbmr17873001eec.29.1798624151493;
        Wed, 30 Dec 2026 01:49:11 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:11 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Wed, 30 Dec 2026 06:48:54 -0300
Message-ID: <20261230094856.66025-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230094856.66025-1-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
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

kmx61_set_power_state() is called with data->lock held, and resumes the
device with pm_runtime_resume_and_get(). If an autosuspend has already
started by then, the runtime PM core waits for it to finish, but
kmx61_runtime_suspend() itself waits for data->lock, so neither makes
progress. Everything that needs the lock after that hangs as well.

The window is widest when reading one sensor while the other is still
powered, as kmx61_set_power_state() then writes the operating mode over
I2C before taking the runtime PM reference.

Do not wait for the lock in the runtime suspend callback. If it is taken,
return -EBUSY and update the last busy time, so that the runtime PM core
schedules another autosuspend.

Fixes: aff8609addd0 ("iio: imu: kmx61: Add PM runtime support")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index b181484..f7e44a9 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -1454,10 +1454,21 @@ static int kmx61_resume(struct device *dev)
 static int kmx61_runtime_suspend(struct device *dev)
 {
 	struct kmx61_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	int ret;
 
-	guard(mutex)(&data->lock);
+	/*
+	 * The lock is held across pm_runtime_resume_and_get(), which waits for
+	 * a suspend in progress to finish, so do not wait for the lock here.
+	 */
+	if (!mutex_trylock(&data->lock)) {
+		pm_runtime_mark_last_busy(dev);
+		return -EBUSY;
+	}
+
+	ret = kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
+	mutex_unlock(&data->lock);
 
-	return kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
+	return ret;
 }
 
 static int kmx61_runtime_resume(struct device *dev)
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882126;
	b=oazmQe0T88wubbxGkwN+WKyzLkCPiWY4OSDSN3tP4eQrgIyEn7PFFhLQY56cwgdN5zmu
	 VFrqrKnCYaoBu9ngTI4yu9ISpKlObgxu70YaEHIVbmFziwXxmulhZ76ugWZueIL+T35L7
	 QTBGp3CDnV4J8lKN6L42fM66OVXz7eflzIeT/AnggEDH71o6GQDldsHo091+T+JBde/r3
	 1W+EokrRT62wGD1EP28t/C25DUNe/Re3J/jtrBy6934wHciBPZHNNM/IGQCxUtP8DC/5Y
	 QQ4LIsKlEGhOjhAOcSb0oYWA7OkmJvs8hsoejbySpr+9yT7+NdOcFYp7fW2tRHDZOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
	b=ZEHb6ASyjBYZq/6iCgEY1EEiUr6GnU2FIqzexesx0oI4RQIuvDs5lVmUgKoWfFQhfIkH
	 pd67kWCooBOhXNJ8CggFvNApXrkoyGhtJtOJOVvF1o7/OLw4QPPRYgWu+KIQPTnYmVZJ9
	 TNh2wb2N8WBVg6mOoAouVdBKajDzWr1+W2lc1D4FrDMrH8wS1hpdP1fAaQCH6avOAkv/3
	 pviA+xVW+ORoIqj33evZdTGxqLLdS0pOxaHcTR27iO/DYI+xUw80RH1MynGuvRgSE3/ar
	 TZh8rYo76BMASvPUbOWpqHPicLlfjs/JV+qXOvpfX26BRmOw7glNi9JcL3ZwSoUfDkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f77ZJ/zY";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A574606A68A
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 09:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A574606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f77ZJ/zY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso17661387eec.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 01:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882126; x=1799486926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
        b=f77ZJ/zYzYaxu0KFEAjB4fHpL3+Wd/PzELYDj5UauVnvVJOyJ+TX3zwLLOYGviiwOQ
         makI+TntyDioSaolrxvtsSEy7EBF2me50acMi/ZLIQK1WmvLHLr3bhdFA2e9EjEfXVBL
         ov82XFBdBcaLp2ZFnMotRNqJIfOXfwH4mJDSWmYTqdBK8ZB2dIkwv83RDgSE0OhhrCx8
         yZ1uvSRZ1KGwDsEGFz5rqNqwFaIMnbsH3rUvTLaf0B7UMP6HBkko+uF3Daret6ETskO6
         YhkgKG3iKYTVA9w8GcbB9BzLRN1VKcyrkknGim/v6xz1Qe1YKTCBI/0t+GNPvcJd99Jp
         AiRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882126; x=1799486926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
        b=BAyG2lr4Yz9xZrmm0eyWAcaBIuAXyR2gyI5p8fqGRHHxl3pvJhGo05wfhzXnH1qgIM
         3RpUplo4anqjnL17M3GoMpQmQTynsDmHtDjBK3BVhZij+oWuGNzLE6V4nIMrMfHhia5S
         3fUeJ/x3+qV5Gf6kTzMwW2BGaqwHDToQLyPX/YG0bs41SWqJFDp/iBoB9W81Gl3fcGSg
         A9dWOiB5Py9TWmD/aiZDVR1qRKvfmWfBrBV/AbbosIyp39D5+QT0zzSnCIIdPfE1wEDf
         94xKjE0vrLMqmAKxhRwmB4poNwKkmuF0vvOSwpYFG8Tmyih/c/fmHqXApnmC4P8HIwaY
         Fpug==
X-Forwarded-Encrypted: i=1; AL+hErHnUfVvt2J2ukGK9PxhknaLN09z1kjJ/Jfxa7DPGHKA4DJEZeN1JTQJ9vQn1S4mSFAG/QYaDA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLi6QThyORUr3E0NcUImvQmEJiqJnHUIOofxYmjWwRc/La7jLy
	eAOsCQ4/Z3XdjywV4sHdcmNdtpteym8o5Aa0Om8+1paPUAtRrFGKv/e9
X-Gm-Gg: AZFdTZdzkeoBJXRMmohwPDOySnDv8HuxZmzdPMjxNVsisBLopPUOCZ/kF29Rty2+L4E
	f2SMDXZKuuRhmszGMylkL97FTGIsNf1wRoqs0KeF0C8xbGhOKSt5301GkFlvxZT38wnXFh/+0t4
	fOn5Chay5fKfNDpQClntfPZAwz3JHvA584O94vgLT3jOJVG2QgtxtR5rBVBlT71f0YPTiNixpI4
	e3Vy0R73RoNa2DXkeKUiXfcQypbgldVegspk4BbZbXCBDUdz3x0thiPtblIB3Cp2N0F/p/Fr4xK
	xE42nZbZVpsGDDwwlWL+v9H8TVuDPpEFqwwzCdnekw2lzTaQogfaOqSufiNYKPK++PfHVUe3ME/
	rW4QkFq9zbKnbgFXc9exc+nZShzyu51lHsG6yQ/nqrV0D6MIaSgHDLnojMANPBK5llyPFYJAevc
	dnZ9bZr3CTi9MIsyD4GBLuO67L41R2nJQvEirWpx27vFCTbUGbHuMaXHDXjLTlkuARp9vInd1ND
	eguBQePqJ4voeZC5H79XWBrWovk127zhwm1e5t2Y0RbPfxENcUZk4+gcuNSDatcQUCBEaDb+vJY
	pD6tJembovAGyK+Q8pffci1Rs+NnO1+DgrLqIsyl0ZZ43QbZMnjir2u4TsMnkVihzvJxmtfwKL+
	iEUYOv/w1rgYG7yyKzpZh1haRti9//uHV1cDBLzxSlHrwzgj2faSbCFa3Sfaz0vE+BbrRcw9rrR
	vcOr0gTTTBFNxuHJp6ptQ=
X-Received: by 2002:a05:7300:2389:b0:38d:6b19:fef1 with SMTP id 5a478bee46e88-38d6b1a0784mr18949652eec.6.1798882125531;
        Sat, 02 Jan 2027 01:28:45 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:45 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] iio: imu: kmx61: fix runtime PM leak when event and trigger overlap
Date: Sat,  2 Jan 2027 06:28:33 -0300
Message-ID: <20270102092833.58448-4-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102092833.58448-1-grondon@gmail.com>
References: <20270102092833.58448-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 8c1826b..daa9a55 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -936,6 +936,7 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
@@ -1019,6 +1020,7 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trig_on) {
 		data->motion_trig_on = false;
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
-- 
2.56.1


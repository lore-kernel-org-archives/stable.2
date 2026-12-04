Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355931;
	b=I/ZqOabsXwk1jaYA4tvDc4bXhXoCL97/wFgtloc32fwm6ERVAGghOoMWIo+j202E++Ak
	 iMSP0Yaiu7lNT3M2dreDBs1+SGk9o04uffKuv5pijB7y2smSOJKxXikT9lVWjos2+UEUM
	 EiV6dxYe85SWTIQ3Rlns3GA4O+qU+FgjYUjBYTsL7gu3oen2tLnVFFvnz+ohiYtqv2fIo
	 Rm67vKJXH5cGMHb5oj5vG6gg1EyQwsG2fTKGQNF6Fbx9mMrx7uAoqvCyaKgTYo+kyuCuT
	 dFaXqwRvAarMzK0xC/Cc9B5fvdHWOzKFOn/5+X9u0D14UMt/1qXPhO3LGfc8xRjepYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
	b=I0aTSlkHLI8nMMVbo5C7HkTtad15V2ns5It6hpk4ydQNU+7+x6Y6nEvCuQKoco6/yeCR
	 Vr4ovs6uHPD2GPXdPHBRuCoaEeYO/gkkgQiqeqA5IfkLjRe6cKFf+6hrkwUI5/YzCk4Bf
	 E3uf7kZqKq7ayFMMmilOw/EIY8BhIafgMpDf4eiJ4hWATICIkm7ML+z+hCulCIgeRgVEz
	 BExdn50f99lH1UETkJgIy6lnr4C38CeRzC3EsfP2vk7VrLyOosELO1ReJ/0wYeXOGRvAE
	 8Xv/iXRPWAI17P9KOSadSoKFcA8AwOgrZ9Y9sOou6OJfsFBxAbziKV2bSSuwrv+PS/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHkinndC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1B4606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHkinndC
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so329211a12.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 19:45:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796355929; cv=none;
        d=google.com; s=arc-20260327;
        b=HbRupn1kebyfimb2Yz3Nhb/vmmNV73l3u5C6ry5pshBKqkX0Skg1k5HO1z9CNR6dn7
         zhoR4/ETM1TAIA+ltF0Is83ERX2Af3wCyaWYgTF6QNm2rjhOMPwER579YTCWv251uid6
         FptLpVs0gW4ChuyVCnOX64XL1L15wvKI2Y5DWaKh8tSaEidVZgjEj0huHslJ0vEbi4z6
         LO/4X11ePCSVj9fAkP77bSWSKopsVs6u0mx7F6xZgWjKGkSrtkgd6nwIQHSVjSwymdqh
         er2r10Q5mbVxIfXRAeEe/Mo33pjzPRn9QGg7/wTDbRmIXE5J3/zt8vRqIvB5eNUash7f
         suEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        fh=YQgftILoflr4zIIynm2O8EDCzix9WvFVIVe8YKpaf0s=;
        b=eIWASrEQiCH+DW4+cqMvkaxgHiEIMKwZWKq9YsDfG4GdZHCMLu8XdjBkUuRVEzMh2f
         NZZSE80JLAm1GlQ+acpoi7Y/A9UFC9HF9qtLeI85lJwyVy9RDV21xHU82n5oOsYFGPy5
         pebQYM8X9Q3AMr9/yWztPZmpkc8oUPQDaibw3NJB14h0fbTLeVyNYIISa2irDU9KvzFc
         gv+qBE0yX3A4jtM5pq29TCvZXL9ynr+G138KDEyt7npXefU9+AOfskw3YjD+moxE7ZJA
         GEzHY3VAQNElrYuBjUhJmrCvFB2FFcfiJRldmZgKvXsm8vDZ6DGEbmobVBc+AqDQrrkX
         ptlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796355929; x=1796960729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        b=mHkinndCZrcT9BIOXgvBsdaJ4rzrh7wB+25xIW0oF/YawNLFV7ECGHlk24LHQp1Wv9
         VTDcsLhJq+iLLGS0njdNtF35WN85Rb2vHrwzAtjoLxDbB5iEfFcjY33NToZsrapmROUe
         Z/a5GxV20iA9c9miiaEvm+NxPzMI/Tf2Ov5Nk0fJhA3F3ZbCBXtVdMVa3k/cv6cVfZpl
         qB8AqlzK9J2I8Cz7ieFUwV9bb8hT+PV7y06FYXlp08dTvx6mn1UJdnlWSkFSb1FifWJ3
         xOm13KWB9fjdxplyxlgSCl5JCPwXwDjnSnTUV3MEJajaJAyATXxBJYrFNSlxDl1jPTx2
         GrBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355929; x=1796960729;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mDzC1I+m15JeaVxmsOuuT5n9n29Pu7NDIQngXeFTLNY=;
        b=MXHeldAd/txWR7UUHHSeEPwvKkMW95LrmcNyw9JlybDyt0y+6q78Y8m5yP2bS/9m5e
         6bsrQrDzlqZZ1CcEvzZw2kmpRXisqpvc62gJapQhWbAiJYDtZWKtYkNSkB8dPJgWeuVT
         iRH/LyIR5ZAmPLyu9IedNTpQoWt12Mi3Pd36Z37xRpGd7he5n1Qd1CNdpnC4w7dMPyMR
         3VJjvlXeYheLdyik45PH69MtC3lmrCGhs0W7rZHcSv4tEGg4Hj7bVA0FpF811wvh4Si2
         w1xQW5m3wdgnOR5tZbj291Lfx/HRPAsiMAZfCGWwOmXpxIwUDwizm72cntI6KQkQMynf
         HzoQ==
X-Forwarded-Encrypted: i=1; AL+hErFuztk2sCKbJGBasb0EgTaDqvzotC9LY6jg+GBqckR1PMXmD7D0PjCIC/JET0P3kobzj4lMT0E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Piz25YXcWlGKiFADfYXwy554oz77MkoryGbqrBZH6ZdOHUVMo
	idFNrV9WhOhFOT/zrR1psPiCMwEegymaIU9hLvtaqdudTx28X9uWaWfRx8yiYUndNhci43nmGJS
	5oaJe8RcCKelAqoT+fTCSFepam1ngEnfdGIGVSKQ=
X-Gm-Gg: AZFdTZdupIOVLU69f6aru1PGHy9D+JLs9ggLLLzMN0C1OqixnTsgC9qTatE4RQ+jgCr
	pjuCo46LmxZh+v61WwTwp/yRiUzCc4S9Pm7OfGKjs3m53XiveFDCwio9deNdKRSXhEbZdbEkK87
	NRNfr1I/CVX+uwPv1qANENBwU1zkULrziX7zx9Calh6eVDyqnElCS49XnuYjwGdIPlTIkUoTPgG
	qN1NPcYTG1AoPdof4Rr37p9R/sOjvOi6A7CIP7qijJOQ+uKRo34WX++UlL8jbTsC+/p4QXWDHbm
	+QDBglMG9UAx2aJV20FCLRYm2dbPAldy+6yewWd3iaEduDVySsVULOsSN5hxKMXj9HkTuCDTVr/
	y0MbsDDbsUw1Q4q2SAaesRe8AMpuATwdK/qczCkWvHHw5J2j06djKXqD2fPxW4JJwKhsYhJG6D2
	PCVGRTgsbTth+RLvVl9/U=
X-Received: by 2002:a05:6402:c9d2:b0:6bb:57ff:d5b0 with SMTP id
 4fb4d7f45d1cf-6bcc1d0ada4mr546199a12.26.1796355928961; Thu, 03 Dec 2026
 19:45:28 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Eric Westphal <bonanzaeric@gmail.com>
Date: Thu, 3 Dec 2026 21:45:17 -0600
X-Gm-Features: Aa3M54qYzpwdoU3-D5Mk0lqobZmw81Jx-ufcCh7VrDcNz8qzQCPMxs3xY5UumdY
Message-ID: <CAJP9nBe5HnVDvU0Uqb2=sonJLk=4JzY1r97nOQo+iaAcjT9m-Q@mail.gmail.com>
Subject: [PATCH] iio: pressure: bmp280: fix bmp580 buffer channel order
To: linux-iio@vger.kernel.org, "jic23@kernel.org" <jic23@kernel.org>
Cc: nuno.sa@analog.com, "dlechner@baylibre.com" <dlechner@baylibre.com>, andy@kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 8bit
bmp580_channels[] declares pressure at scan_index 0 and temperature at
scan_index 1, matching enum bmp280_scan. The original triggered-buffer
support filled data->sensor_data[] in that order: pressure at offset 0,
then temperature.
Commit 872c8014e05e replaced the array with a stack-local scan struct,
but declared the fields as temperature then pressure. The memcpy
targets stayed correct, so the pushed buffer has the samples swapped
relative to scan_index. Userspace therefore sees temperature counts in
the pressure slot and vice versa.
On a BMP581 this was observed as buffered values of about 26,800 Pa and
98 =C2=B0C while the sysfs in_*_input attributes correctly reported about
100,601 Pa and 26.2 =C2=B0C.
Reorder the struct fields to match the scan_index mapping, as the
bmp280, bme280, bmp380, and bmp180 trigger handlers already do.
Fixes: 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array")
Cc: stable@vger.kernel.org
# Replace the placeholder Signed-off-by before sending (do not use
# Eric Westphal unless he is the submitter and agrees to the DCO):
Signed-off-by: [Your Name] <your.email@example.com>
---
 drivers/iio/pressure/bmp280-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/iio/pressure/bmp280-core.c
b/drivers/iio/pressure/bmp280-core.c
index 3940b8e..6f3c3a8 100644
--- a/drivers/iio/pressure/bmp280-core.c
+++ b/drivers/iio/pressure/bmp280-core.c
@@ -2625,8 +2625,8 @@ static irqreturn_t bmp580_trigger_handler(int
irq, void *p)
  struct iio_dev *indio_dev =3D pf->indio_dev;
  struct bmp280_data *data =3D iio_priv(indio_dev);
  struct {
- __le32 comp_temp;
  __le32 comp_press;
+ __le32 comp_temp;
  aligned_s64 timestamp;
  } buffer =3D { };
  int ret;
--=20
2.47.3

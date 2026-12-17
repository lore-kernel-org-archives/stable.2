Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516729;
	b=n61rR2SbKCyP+2lVocUwrNmNPnRsE6AlKDQVJbOzce5+HDPePolY6ALCReVz3F59YQEA
	 gNjivigVVagM6djHIzXB/FvXs03TIQDm9TSiUnwndpaGQZzioYu2q5fFrfm3Y9V27FV8L
	 N29AJu4N9R1erXNBSf9nol84V7yPaeLfMqvjY0R2NvAsOVWn3/TUhXWGB5ZDq0lpp3YtM
	 NdyrjDB06BIOH0kKVXvOdRyEaEUI73Prf7g0p8EEZsuVl3psmUaOW5jOi7QSqaf2wmqSt
	 imOCwRoFrG5u565Ge8u8W3N1VzaJatw0lqGjRJZGIRjbkscHakoh2PM1W32bxiRC+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEFjSFJ1LajOiMLRgOMZq6w3YSLqqNpZDLq4ahXFaU0=;
	b=E1VYo7Ey4ih2a1nx4e7Jr1sYIrNBmj3btbaoW+QDSLWmWUPKmzWmrSIfFvFBHOLjoMnH
	 TmyIxjdK8cuGZH4AiR/rYD4buGpkKUwZPtiXJl7crItT47ZfdM1d/hbJbqSCyDgHb2q7E
	 aC9uI+uxq5k3EL3461SrUXHHe4CMS564auK2ateZ8Y2so3cZcjFMGLt+BEZ/0FpONf56F
	 Mg2uydpVABNS6oqvGvYjpPovUaTn6rM7HmWnkbi6296Dis6KtXYU3nzyKcUYjg9UeQkoW
	 33OTcOVvYP27bh5c16bJc6hg9TYoMGq0X3UAV7Ivax9o0BxecSFhq0SP+VKVyTHH9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ke9fc6la;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B44606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B44606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ke9fc6la
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so160430a12.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516729; x=1798121529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEFjSFJ1LajOiMLRgOMZq6w3YSLqqNpZDLq4ahXFaU0=;
        b=Ke9fc6la5/ZekQbTKPInyJfhPSGrlo6h9mwzDmCkstwF+RUkrfBMnzawVLeIPnluw+
         EqIS7WLv0QomOS7DDeHVJykCwfBvtuRP8/h1qZ3yd2OFeVZs69m9+beta7zE+/mMNQY/
         8OFD+KEIm7JKyIedRneBGuo6YE+z2m9b+FexXA3PYkmW69s6Y3QISNxDNRp/6RNZ9NUa
         1hPSVu5YO+hE28QSZkYZVa0pgdE1194KEzmky9Asidz+MZY12/Ze/4u20nh7SJskSSuL
         BYHXDqGmTUzcCoFbnlLZTyOtAcXUL4cAR0wluhs7yzTiPSQnljvx6mzotLMiqq9ea5BY
         mJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516729; x=1798121529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEFjSFJ1LajOiMLRgOMZq6w3YSLqqNpZDLq4ahXFaU0=;
        b=HB/LDWWSH9vd2z0VMA1Jjs+cI31JkvoepkCYyF+qtECH36ZdWIZa8odz22PK6Q7opm
         nGqjGZ3VsS93l7bOE5Rxt6bVi4Qi5jdP40NDBFr0ZU2138ek3REzw+AYLWzc+5J1F+23
         aKoHTb/whSIpcxfyZ/Sf59g723Hp4I18rR4/pAcuJMf2k3+6JrbmxzoxHSI5yXkBzuWP
         pDathCW3QaSVI4IUtV1KemxsiUorE6k0WmJVswAPwQR2La0OLMx4FlTURxSO4eK27B26
         GuelbylhlRrMbg3zxlEsmSi8XRix3cDxpCk3i0K7+a8MeAiJd860/x6GO788/6dRI26o
         mphg==
X-Forwarded-Encrypted: i=1; AL+hErG+qxwGI3fIClgvwn8U8yUPx32ahoe+bJ+z/Xc9ogo+o2vjzVwz7kcZcwSxvsvrRnNKh+74xqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwgfx0LOqMX3LqTrMCAzKibcdr+ERyWI4wKvNu1K1T16P/LmFk
	Jy6c3UHUqaWXnB1dYb8PyffFcBG2ZLWIBhLqsrVRVqSJJ/k/Pb4KZSSPmuM8+g==
X-Gm-Gg: AZFdTZexLv9Z11BwrQ2F4UP2mQh+3aRmcrKsKNYK70c7SkbW6O6pyAl18/xZq68EWMT
	3uWU4FmzTU82VFc7LyBcDs0CCXUWZHJ7Snrg4Ly6RjYkPkCuzsgD2UeWb2p7+vzTtTcC/+CRc1E
	M5sllo6SkS14Eib0/0vLU6QV4aohkx3iguMChJSXhL36eHfCx98IUvEwRLu1WHtbrv4TWRBbzot
	VuVawCOPgUI6W5IbrgBLo4RQD0XHY8p5bxx8XwrZnBHPQwNFjF+8GcGX7F+ttPAnGDp0SEDQr22
	payq6VQeO7zX/L30mSaRmOxh6oqaTMIEMB9eQ5qTdoHTiYnSgbM8jayJSDiqeumSNcxKLJlmKZv
	rPPSR+xeRHUfsAISYj4yxUcu+8n+zSDPtk96/gnNyWpCPdsBDh7no4WkVBYi0E7AdH3/TxTIdgK
	fZwOJOqSifXu7zeDk6OsD/x8qOU7eSYRhu3oZAc7kiAvH5lIyDusAz4vCRCa+r6WcMCkvaKOOaf
	8cQHqd2sk3IzLNcVAjGNgZ8OgRAhogru50bJqSxpWddBVuQg2s0pvxZIkKc3AqVwJsq74r3cLkB
	Q8BuV6WjIrJxLCtX8doekOnDmp1/ZyGkoMCGrRik3ckVhdP8e77Z1fd6dP57AyQCORbBaG4sp3J
	PUzqM8oE=
X-Received: by 2002:a17:902:db0f:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f549028758mr22505505ad.36.1797516728372;
        Thu, 17 Dec 2026 06:12:08 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm75739195ad.26.2026.12.17.06.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:12:07 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
Date: Thu, 17 Dec 2026 14:11:15 +0000
Message-ID: <20261217141116.191004-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217141116.191004-1-vineet789thakran@gmail.com>
References: <20261217141116.191004-1-vineet789thakran@gmail.com>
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

The scan buffer used by gp2ap020a00f_trigger_handler() is allocated at
the end of the postenable callback and freed at the end of the
predisable callback. This has several problems:

- predisable returns early if disabling the trigger mode of a channel
  fails, so the buffer is leaked, and the next buffer enable allocates
  a new one.
- predisable runs before the IIO core detaches the poll function, so a
  trigger handler that runs before the detach writes to the freed
  buffer. The driver does not restrict which trigger is used, so with
  an hrtimer trigger, for example, the handler can run at any time
  while the poll function is attached.
- postenable runs after the poll function is attached, so a trigger
  handler that runs before the allocation writes through the pointer
  left over from the previous buffer disable, which was freed.
- the buffer is not zeroed, so the padding bytes in a scan expose
  uninitialized heap memory to user space.

The buffer needs at most 24 bytes, so there is no reason to allocate it
at runtime. Embed it in struct gp2ap020a00f_data, which is zeroed when
it is allocated and outlives the poll function.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Fixes: a305b0c9edd2 ("iio: light: gp2ap020a00f: fix iio_triggered_buffer_{predisable,postenable} positions")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.
    
    v2: embed the buffer in the driver data instead of moving the allocation
        to preenable/postdisable (Jonathan); mention the uninitialized
        padding.

 drivers/iio/light/gp2ap020a00f.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 773bd751c4fa3..170356f800b49 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -44,7 +44,6 @@
 #include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
-#include <linux/slab.h>
 #include <linux/unaligned.h>
 
 #include <linux/iio/buffer.h>
@@ -254,7 +253,6 @@ struct gp2ap020a00f_data {
 	const struct gp2ap020a00f_chip_info *chip_info;
 	struct i2c_client *client;
 	struct mutex lock;
-	char *buffer;
 	struct regulator *vled_reg;
 	unsigned long flags;
 	enum gp2ap020a00f_opmode cur_opmode;
@@ -262,6 +260,8 @@ struct gp2ap020a00f_data {
 	struct regmap *regmap;
 	unsigned int thresh_val[4];
 	wait_queue_head_t data_ready_queue;
+	/* Two 32-bit light channels, one 16-bit proximity channel, timestamp */
+	IIO_DECLARE_BUFFER_WITH_TS(u8, buffer, 10);
 };
 
 static const u8 gp2ap020a00f_reg_init_tab[] = {
@@ -1451,10 +1451,6 @@ static int gp2ap020a00f_buffer_postenable(struct iio_dev *indio_dev)
 			return err;
 	}
 
-	data->buffer = kmalloc(indio_dev->scan_bytes, GFP_KERNEL);
-	if (!data->buffer)
-		return -ENOMEM;
-
 	return 0;
 }
 
@@ -1487,7 +1483,6 @@ static int gp2ap020a00f_buffer_predisable(struct iio_dev *indio_dev)
 			return err;
 	}
 
-	kfree(data->buffer);
 	return 0;
 }
 
-- 
2.43.0


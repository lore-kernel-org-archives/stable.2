Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159138;
	b=O55ZwaR6dXpBHWyqGDyNhTeFOvA3ZKPwUUJJ2HQarSRQDUIPeXSpZkkCiErEVZ5mYoSR
	 kvbde/B+BAJ3Zj/thAlPeHx1MUZX7sHc9PGVvxvQHdbmGZF8fZzFjjXlBEKpCJEbVVD3L
	 0Qp2qh/Mn1bWUi3EpgJi6MmsP98NEtfrtxntQRJtIdTqdYmEPQo79M9T5mW1KIvtpWYCb
	 yIQrGHIm0Ax94aAqjk7RfaAMzhgAazQUeuIc50E9aNMMogeGEgbGi+xhPKi51Im9aGuVB
	 MMKPhbs7Me3wT3Jon8XPBQiNJA9qa9l525TRC1KihnnqUc0Yh9P86H+qV+EQ1VrVI9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrSib3g5EpghayappJjS8QjrukZljeYl4wwOpSpAhyU=;
	b=LOShJ7/JGOgH2bcvUZWMUcpSL82kVI0+Ch9OVrs4WQutWTUBifAc1kvR7N7evE0VizhA
	 CEIeusFlLteKC+ShvhsORc3qwDRqxHacyrkTPAGXtjDsLcPIFMSijNVueMi6eKMinhV4X
	 MyWEtmELYmVoLW8DxmADG0DoS+QYZD60xAX3KedczUhyQ2luWfkQZDW4dl8HbLpELotzW
	 oAAjW6qKrScXzXiYNRtCU0OWi+nc/yZ/SRQSZt+R3Bz+8qQiuvlpT0QFFwiMiXp78ZZhd
	 QwcOgdFyQJGItuROLW5nbQIrTdggDYd+8uWvR/1Sqjz3O9PJ1mcBzxYWR8xKAfMvX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsowCoDj;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8937606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8937606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsowCoDj
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so3610102eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159137; x=1797763937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrSib3g5EpghayappJjS8QjrukZljeYl4wwOpSpAhyU=;
        b=bsowCoDjZYmIiQJvQFbvebzeBcuZWHMe3Fo33Z23kGeWz9L3qWrfLHHlmvkj3Z6ADe
         dE1sYMgTDxG9Rliz0ztOLJl+JacwA7KFvLRWpNA0+JvpWfYbW5Pf2d9Jz2r6z4R8Gqm5
         +vHQgGCgLv8rvxzf9S/6w005vpajnKMlQBctCDiZBm+xJTcoHaKJCcCuUT/nvnTnKlQy
         Dw+mtxMTHzh3dBmi5sC4AM01HvMPH+sQ2YInJxy3id5IOqscANocjS88pT+S7rqa48oh
         vRPhXaOr/oofFI+M4vbyEo6BXovfMUGeBMBbot8x6zbCrTK5/2aRE/Q4BaBZbmfEk7qS
         KXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159137; x=1797763937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrSib3g5EpghayappJjS8QjrukZljeYl4wwOpSpAhyU=;
        b=Hmpj75hYfLF9yLNL25AOPPy0XmdslsvpFej4hTWPeH0Z8g4yjjZBLTTk2BYpbtZXCg
         rPU0o5bgQ9o/bkB3q4vYTbgW4rzLb9gbqtGe6efaygnM/ytBaeqCpo/PrKig3yLpZqNB
         Luv5fTfVqCOduyntM16uSuGLUDITzpytxsAHCoL3GyrNH6CNlRt0FEZyI9xDyqcCYh3H
         zFNX2FqARyzOmkHNenLIYVCkyPqDZcb2MDwZyCm8tAZo0i16imZyjykj2jIgMefpxzZy
         +e38rn3ZthfAiKqV+6oAsrK7a+RZaADqPVzNCRit72N7KVN90tKPjgxGzkqcUS/XLilx
         Izfg==
X-Forwarded-Encrypted: i=1; AL+hErGLQEzAl8eKRcMxNCk47B63VrzRHGh4IVqeccDrMnZXAXHDLNMRv75dolvyhCq7KMa7zVKXwhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaP9TvoAn0dJwmLW+V4PifE+7e5eqWgadKsJXArrTdLfzXZJ43
	DzFl97oeOv4o0PPY93LP+X67UEO5AA/VR+z8TYmugu48RzAXS5v7jgNe
X-Gm-Gg: AZFdTZcyxyfka8JkzU29s3JBrU/0S5OGlHb6Rg/c65dL5Yp+O0Jcnv0FylZ/7r/2gW2
	cnRCvMRZmo/sTSm5eTKs5a34LEn8XBx204g/XwmvSQM/jrFbgI9TCZfovyLNKK5wxgqTLzx1XXV
	THQnnUE/IE4UOJhGhkcLLPZecgNLS1zTUeGBCFxTjl+7ASqrAiyVqrK0yXcUrHlrnKbdsPep6nn
	tyisj4Zdxoek1p3jZsk0XxhkMzPOfCPl/KKzMbWYMYPURH9Z7eInThzHkMoNGrvF4VrUF+hKgwM
	DU0j9sdMf+ulqiENXbNlTiniLTR6IsUqdBwtJ86d677zDl3etBwGVFZ3xD8+lX9uUVob26bg521
	wttYAuKPRGVZ7Fh+Pf/lDR2cV0p9sF7+BehBKMZB4YCb1DnyBSRiuQ/jKjAJtH2unrYw108fXgq
	7sWo4cONGql/rCcokun99gtc7o/2MUkL8znR0H/H3idACoirMkpORYcCfmb3fpHgffroyRnnJq0
	bi8U9FxIFieIu2/JflIhYNVX7Fvmv2mqh3cwbIxVq+/Jk5Jqd5GJL2K4XlCQmY1NplMsgH8Q3ZP
	dzeQX5pDmjvxhTZBiZeXrV9NTCLcDnZUz98W7pv2
X-Received: by 2002:a05:7300:8188:b0:389:e4cf:5cf with SMTP id 5a478bee46e88-389f63e89acmr5620962eec.19.1797159137015;
        Sun, 13 Dec 2026 02:52:17 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm16620173eec.20.2026.12.13.02.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:52:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
Date: Sun, 13 Dec 2026 10:51:47 +0000
Message-ID: <20261213105148.236017-2-vineet789thakran@gmail.com>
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

The scan buffer used by gp2ap020a00f_trigger_handler() is allocated at
the end of the postenable callback and freed at the end of the
predisable callback. This has three problems:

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

Allocate the buffer in a preenable callback, which runs before the poll
function is attached, and free it in a postdisable callback, which runs
after it is detached. The IIO core calls postdisable even if predisable
fails, and also if enabling the buffer fails after preenable succeeded,
so clear the pointer after freeing it to avoid a double free.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Fixes: a305b0c9edd2 ("iio: light: gp2ap020a00f: fix iio_triggered_buffer_{predisable,postenable} positions")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.

 drivers/iio/light/gp2ap020a00f.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 773bd751c4fa..5654bfef11c2 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -1414,6 +1414,17 @@ static const struct iio_info gp2ap020a00f_info = {
 	.write_event_config = &gp2ap020a00f_write_event_config,
 };
 
+static int gp2ap020a00f_buffer_preenable(struct iio_dev *indio_dev)
+{
+	struct gp2ap020a00f_data *data = iio_priv(indio_dev);
+
+	data->buffer = kmalloc(indio_dev->scan_bytes, GFP_KERNEL);
+	if (!data->buffer)
+		return -ENOMEM;
+
+	return 0;
+}
+
 static int gp2ap020a00f_buffer_postenable(struct iio_dev *indio_dev)
 {
 	struct gp2ap020a00f_data *data = iio_priv(indio_dev);
@@ -1451,10 +1462,6 @@ static int gp2ap020a00f_buffer_postenable(struct iio_dev *indio_dev)
 			return err;
 	}
 
-	data->buffer = kmalloc(indio_dev->scan_bytes, GFP_KERNEL);
-	if (!data->buffer)
-		return -ENOMEM;
-
 	return 0;
 }
 
@@ -1487,13 +1494,24 @@ static int gp2ap020a00f_buffer_predisable(struct iio_dev *indio_dev)
 			return err;
 	}
 
+	return 0;
+}
+
+static int gp2ap020a00f_buffer_postdisable(struct iio_dev *indio_dev)
+{
+	struct gp2ap020a00f_data *data = iio_priv(indio_dev);
+
 	kfree(data->buffer);
+	data->buffer = NULL;
+
 	return 0;
 }
 
 static const struct iio_buffer_setup_ops gp2ap020a00f_buffer_setup_ops = {
+	.preenable = &gp2ap020a00f_buffer_preenable,
 	.postenable = &gp2ap020a00f_buffer_postenable,
 	.predisable = &gp2ap020a00f_buffer_predisable,
+	.postdisable = &gp2ap020a00f_buffer_postdisable,
 };
 
 static int gp2ap020a00f_probe(struct i2c_client *client)
-- 
2.43.0


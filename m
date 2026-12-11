Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950754;
	b=zjdniRMq71tmGOi7fNMWcr9Bo7xRQb0q0mtYT9DFpCFOnvyfBo0DddJzY8YwizI3kSfb
	 hFXIlE83PhamXtGhW/sheLmb4gR8N+18da1ZAP06e4q0iBdLoDMYMqcWuiWvhoBkW72Sg
	 +J4R49bmifR4ogvwo7lz5r2I0dfbdZseK6Y74m/fMEdtGykDDvrJs2kqLGccOwxn1vq2L
	 1Ufb1enoOcG2UK1niCyj8MHlniBs3Xpsfpy9b+4/9svnw9BKv5ejSVi4LyHq5MDRuI9jH
	 a4+Rz9bhfOO4e1FFjw9r+mdXHArimpEAWGZEbc6RzeTztgrOe/qRciTf2Ffj9gPXi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
	b=niQUTk1KZmvOlOPBiuc6a/0MfdZb5Q6NCmamUvbdjTK1kS8UIwd6jZiRfvhC3J8NZOQw
	 MLP3M7A66Cllujy/J9Zajyjp36Ki+BhcalY6Ri1x7Hf2ctW9CL4RrYQNp9vGcWklr9sWa
	 6OI1uXdPanApTDT+s+q66BhOEuY3zIBkTjiELKx8ZtgTimTLwRNB/0nZ5gFUiZYYWrbrF
	 3VRM98xyZ7HovQ1ULTIYqjlnV6RLvQVixnQXuv9dIrC4+E71EwKFKoZT57eB7el/IRzBA
	 M9L4jSzxQ6MU/oH2Ii7fzmCZUpHexytfo/69XShYaAckM/JOyB0aezjmPYWr9/N2iEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peDqtUHN;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F125606A33C
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F125606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peDqtUHN
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so667627c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950753; x=1797555553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
        b=peDqtUHNDDnvMAUXNeZvO3LbCUryCpGn480+S7useQ7zLE0cXKNoajAiCKDYeVBbk/
         BKraLWr+FK8H+5W4rLQK1sGJ6ZXU0beQrpX2vFr2jj97pxua271oEcvyNnvxChb97q+p
         ML1ocD7J3/zrfUTVToH6sR7X71d9Lgi6yyHnv849xm1h7oFSW9rfFWcKFIeYEIUbaBwX
         Yv/ue3Rzo3DhuGsGcsV1bXQ/jNoj9MwtbJLxIHZuAgslEdwtRqYJ7fZcM94nfZOBNRs2
         EschA9zV2g8Jqfier2oOM342d8I7kATOZ5RxEjXcjybJ1E6YbEUJThrWL7fxeFMFveCk
         vSzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950753; x=1797555553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=No6EtTxtUtu2ZEZYkGDdw94nbYAdLGerFuOFe2pkfPs=;
        b=zwEN2v0pUnsIb8YyDwGBOuh95akthhBMECuep0Cyvc1nlQrP1r2oBPlb1NhXmT88n4
         V36dmJFkKVrRYU90pXGBiFAcMeUNMxCSauOV+Ch9UC2PwwWBzrh4JvFTThx0EtJyFJkP
         E9+4EGJDcVcHgrM33Cb/BTPWeCI3N0AzAoRcV/+UmBjK3ErCVip6y7dk5fNWdKyFP7OJ
         RJrgjD5MBiQnhhMQ3L3DrYeRIX7oBQ85/DL/66isd7US0o07GYgeUpgUusVzzFYo/YU/
         qPk7157r16Wsl9gymOcP5f+R10saBDeaOOgF+TvcLMFHQS2rhoE2m+JIcOjjlM2Vo4ju
         GMKg==
X-Forwarded-Encrypted: i=1; AL+hErFUbMOAZIqUgqE+MiCtY8QkepA9WR4NhWMGjxqsSMczW4rZPb66gEBAephAuufBjyZZ6N5pBEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZqeK/YH+TrbUe+DWNxYk9SCaVHO2uZ7kWsUbsyXH5EBXHGiND
	v+6r86D07creagGlpIoTrPwJH3jNITxkebfpBgHsRZiKT9m8E2e7k2g4
X-Gm-Gg: AZFdTZe/80x543U4IY9X8QeBbkafYifozqEnjMl4TsNMKffKaXNFV2cLkwXEaASKbYx
	q7+EMMo5dO3ImhvPJDdUhzLlzSD6tUyScdppK1zaUYICbNpg7ss+6/joIG25zJlr8NOkE+o8TbX
	mmMOXASYQamjdXUSaCeaOLg0Umr1bQLC9jcSKd+Xp43dldiOkFOb3zDQJdQSwwq5k1fo2UmBafV
	PwMo1eduPG645Vx5sBAMlRsDPaDSp6UIXDdNC/1Ag38dpWPqkqLTbTXUP/hZVUzK2J/6BdNM8vg
	ssk4PSojciUF0mATomZ+TKiyahVxDqfyvzn7y3C09egQTPCwHhDxXBwbMHWQ8TuSFREfI0PLDdI
	SbKSm6T+Ndd7rcWxGi108m7mmDgilZSc46cQSHwewcxlljx4VFkUYDrS4sxujbC2T6ECDCoIqew
	SavjpMiPRCrTVxR5OdSQQHez9uXtIQWZeI1h2v4Ik6PScIH8El/jEKFZRElReIliwt/JP4IIv3P
	trX0gfV9dHlYoYc1FuHaHoBCxlxFWgmNWCbT1wTbnh6apGb9ySMxO5uXezA46YDJj170D1HftUj
	qqsvjcQZJ1EcOtW04ZoXzrKX0zke/jpELVtFhR+pPixucxY5dX8VjSBUNRJDkZHNryR4PQrKPt4
	Pi+U7KK4iYZkyfG/M095HUrYpetgXuqs=
X-Received: by 2002:a05:7023:e52:10b0:137:5b9d:cf87 with SMTP id a92af1059eb24-1b614c19e38mr1033347c88.0.1796950753316;
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Thu, 10 Dec 2026 16:59:04 -0800
Message-ID: <20261211005908.1162868-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

mcu_property_out() marks an orphan reply whenever the command returns an
error. A reply that arrives with an error status from the MCU has
already been consumed. Marking it as an orphan makes the next command
wait 25 ms for a reply that will never arrive.

Mark an orphan only when the wait expired or was interrupted. That is
the case where a reply can still land after the completion has been
reinitialised.

Fixes: 6224755416e627badf69b330afec9ac6b85e5098 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c33cdf71926d..8363ad726633 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,15 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
-	ret = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
-							msecs_to_jiffies(timeout));
-	ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
+								msecs_to_jiffies(timeout));
+	if (t_remaining > 0)
+		return drvdata->cmd_status;
 
-	if (ret)
-		drvdata->orphan_ack_pending = true;
+	/* A reply to this command may still be in flight. */
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1


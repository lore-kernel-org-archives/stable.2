Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792838;
	b=J7XDB1A0QoASpEeewJTVs8fGIPUWvqb0PnGiy3Ob4aA2V8WMmWYi4diBKtTHTO+63LGK
	 OjlroeI1RvGurzxF59LDpOh1J++0Kw43e1vDcrXuFBgu4GaF4yUC6DQGVYnvspikcZxyW
	 C5uMQVxsM+OZwgOMKMoS453eqeUGDUx2b2adfrT7QwpQu1Z9G4mEnzymJf8FfpMLn1uDz
	 61W1dORCeIAlkv9uHzHJz/4eK/StxRZ+zAt7ZxevsQMYPl4eCseULC412oS/S8kF1Ju7N
	 yQRm24ZZWELKp7jrP+JQS+/zgm3J6lgra9xy22EUKuDd3EL8dJxRdcQWRioM2U/A4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
	b=S1O6bVvMZLD4NPodOvTh/rTB9QhBuBu7ha3O2GEEJ4CB06f9boOBdOQgEiDhS53i7uVk
	 EMC7mKcJzwdVsqjcA39xhdIFKNFQYWtmEnbab48nln12uDOQOQR0Qn5sLtwE7r+AFcMUk
	 olPIr0+n0aUGqBLTxSdhSiXekwsVXS2+VIlJyhylSboN7KQontIS4gQlPZUNjCZ9LTnJj
	 x8g2/obXsqXsAEpm4vsIggrPXyQ73Jcd9O2STwtbh5/bUqE2MDX2X3aXdQ0EJG1MWGSvo
	 6VbYaEXWtcyJpnEgcJLWi+FCwiaEPowW0vk//MJZPGJZ9QtEDmO/hSSpSOAy1PD8q2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDJp1ie;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3570E606A696
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3570E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDJp1ie
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso16460462eec.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792837; x=1799397637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
        b=yvDJp1ieQutjAkJLV4LET2m5PlR6VfsklvXOpIM1sL9p5FQynkEbG7Td8CkHOTi1Ay
         4BVv2GQBOxSOeLFsMyMgzMD9xPjFwCxFJMgNge2lGAF+1hR/CaCJ2Dubu63jkk3Q/wwp
         T6uCQYOdGfMCQpiczsaz9S95x6et1PT7EsLqgI9L+po+4A8adzXvbWx908oOAnCVttbA
         WBDimNWTyEkXSe2VPg/JXNwPZqDJeXbGwtMzSEc3bcGkubaOIHiWATSJlBWyHNc7YrYu
         6jArEMesvi3cQry4Of9XvWDWk0XPSctS0X+YVqtQ42SXo5DnV9qz2J5eE6LqK3qOkrY4
         OMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792837; x=1799397637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
        b=mT7hCKnES45eVO0URWH743rmdTF5bmn6oJV0QkM/Mpuu/F1pgJzCMJjXpsOVGZoxU2
         6Ng/EZKm+chCow+zONfEifimaaSkgmyop6TwNNDztcnZ7Yc8zuY1YkYCCWk61K5ur18u
         AJDZ7+6O7otQKoISs28cT9fQ66C42sitLjcFHua3C2Cg/nmWulT/r7bDtmnMLyVKvkn3
         W+lbrMBPa0VgHGESsO43+mfF1Lf+EAYXZ2VWrrer7qCkuR0WoTmfQWDwhfjtGzbHBXis
         aTjInYtsD0ITYYoqDtZO4s4AO/nqrs9RkYbqz/flgPN4PBtkGVSd1iGp/quuxyjbCqx0
         WQkw==
X-Forwarded-Encrypted: i=1; AL+hErH2elT0i6tla8zLtddtIDL9w0DeEeOviZE4eyQoG/4+ZwQR3tDwsizcCAUCRF6/OaOXgRgEPew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkqySGzXdWC+TkGQDonNhZpM7qOKY+/5stzCL0RzXgSTiG9/dZ
	DGnL2pK8jkao++jmeaUXMsEt+hemX8WNZt0MVI7hH/K4HOTaRDguHgyl
X-Gm-Gg: AZFdTZdDQmzekC09Lgq0SFV5/gQ/mIA9Ur+hyr/34KgTKnTD9KKsl6rrsaeOf21GbP5
	bmesgiUbYWpaAQGi4soQYbvECzs6A4tgPMtTmyN+yHwGyuwBWVz0PqkPRu6+9FNksl3sRzPdvWr
	76O3phFi4HbU61YNDi6dvQhr923igrLL1JzVW3G/EyUkPCIFL7jkGziHk2m7Qmjt7HEFEpWEKJD
	0og7nLrW5j3w7nBlNTq+rOYqJjfKWvrsGrVeh4dLLT86ItHEi9yV/zYA+EY8bfUqzB9kf31F08m
	bVinbn34o9bXSMv2CY1Wn/NrkYl4zGWrcf+QGey+iSxmnbi6SoOoxKBdH+ETz05eGd0MglzlXW/
	+HEfCZ/1okqee0JC4h35tDKbdax8DJrOci+ilgxAy6vZKb0p3gY32w7kq3F6ydhe62LqzUZ4MUB
	xA7Fk12QF4mtI+TezbQyaA2Cvh2pDzRlxym7FiNyf43Wub4L0dS8mfgJ/u0Ovq5GSrZT08i/eKd
	61juPCJgqF3aFXJL0fI0uX9depnmtgpIZ/yWdX2Ld/7eA0xZDetDrhSmqXVqnIVqvyTivdZCLbg
	A/cRW8Hcv8/m7joAs+CrMDFYoXI3BCfAmenmY4LuS2MPKQQTG93m4O5NDLA8EypugZTYb4UKBVM
	UgzQQlLqsB2coI4jwEWtl3xTTwjaYpCO2x1Tf/7F9+dHwdVTWDRRAeA==
X-Received: by 2002:a05:693c:8806:10b0:38d:6618:3a with SMTP id 5a478bee46e88-38d661800a0mr11510599eec.13.1798792837400;
        Fri, 01 Jan 2027 00:40:37 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 2/8] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Fri,  1 Jan 2027 00:40:26 -0800
Message-ID: <20270101084032.2345285-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

Fixes: 6224755416e6 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22ddd..612f994d9ecdc 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,14 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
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
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1


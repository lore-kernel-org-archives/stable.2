Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377802;
	b=c8aB9nsOsjXLC8uoRlk8t8bpiaGd3iDZa5MXvRiXSGqVfEFtCzcOXd6XCjD57s0ZVGBh
	 R5l4AcIiCtNg6QSIn3ftutMEwowAc+NByv/oX6PS83+CLObSkCRPaaVOSQoY0kZ26v1aU
	 oixpS0dS2px5lw9oZfveQeWIAiPzqVmirxmSbXcEpBuO6GuP+HGsvJCOsUQ2DLOU9uT6u
	 bErI9k8CgjCIC/sd0+30tAT6l1M9ulkutuxUzQK09PzFc3EiAimSRMJFgOuNoq9avExMm
	 3fpvhiG4pAe1v+sCBkyx1OG+etMYVQG41PqJFSSemnxawU1UtuShUVVon6+62oXv0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
	b=d5a/9H6/RDTfkL3YB1If31UXV+ODtqHfK2Cm47CBJnGV6umdHpG183tk/xYHGn9rn3oj
	 rkeGymH3OyDOIt35brc/vF0891DYlcfUxjhq8vYBbuEy/gEDHzRFYqYM782oN+AYPcWR8
	 C2COUGyT1M/7cKPXTrTRvUpS1wepXofdXVht96YTsLfaLbFkrwbu8SNOxQGdt+4jtqy2h
	 45lz5uh4oTRWhcIOS5geYPAIo6+mXlBAulqOgRYNeFOTg2zgOoBeOvKZBG0bsxQimo1vH
	 WbYh+1y+Br6/Z/SfCWYb2tbTLxHj6kKQnyq/VTO27Svjx38MatdNjy4SH5jUywi1KZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhyCLJWN;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42C1606A33D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42C1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhyCLJWN
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387609bc451so1622459eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377801; x=1797982601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
        b=GhyCLJWNI43byxQcil9+GsYZ09U2ilH12AKPhACh9IT+mbBCg+5eeKPxvV3t6ke2kN
         9MyZ+ruEZ2Vw96UeX+U2JSb4ek1viPnhxKaOCYBfxVQBPiLtKHwnR9Lg6kH1LjRlcIQP
         S+9MGIHpkp6sOXjleqUVeI3SWiPEXVxfcAczyTqsH583iEpSgdXuymQo6Nx02ywvlPyK
         7Vwrk1kMsdIWc3kKagsKQcREiPZR9f+68X8QQ4TlESRRv1g+vdqxYEVZdC8/ae7iYu3l
         52gpNQ9+GS7nvFajWoCvKXJVGqYtwNDm2k1g7z/0RvLBtO+teh5cTX8y0WLSIP7uE8mq
         vBgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377801; x=1797982601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
        b=w1DR16o0o/Qs4BkHq+RzOONcyGrB2w0L+SIFVjk0lqXC0juCu2y1vLdeOl3pvrQV0n
         Wwnj4boICdDQ/eXlX0Umi56duC+Y2nNJHkncSeV0cR8/BsWC7VQ4Tx6wxbJfucO6S8Df
         VdNQlvkbpcdeeP8rCzl1xPA+0tpXegHLlFBXLO1oK2Aa7ewu0Gb8kKx2lmaizSLCYzBI
         HVz2ZLqp6b5vLQlSAOy9YYZAeVhiQcdPNcxMKoxhvdHUSDUlYO52CugS+YfOVoA8PT7I
         Swukqnu+xPFXBRVgqmv5rqhzuNYbGqit5hrwifl1dValwNG5Xd9wVhgFthxTCxnHa2Aq
         zQtQ==
X-Forwarded-Encrypted: i=1; AL+hErFc+brxnbcPf34wsZlQbIWgVQ1k61hQzzMQR6ZnSBfBowC3JZqQ2sOH6JPFfL+LHEdRQBwsjYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcpAYtxhDQaUqXiIvMbFbtrHQZtgIBSV0EWFfk2wFt+07PZR61
	hgH0OpusWxb/wHqBCYcH9xvFDzaBtUsM48Uij9sAi3Z2721keX6UNrKFKYqiuXJB
X-Gm-Gg: AZFdTZcla0o3QtqmulLWSmWDdXP7YnQuxvoSOBBVIbeRypZyd6YmwdXsReRhqmgEfK8
	iczWr9i1v0UnaWMfX5OCLPLFowmuY9/YuGfU2rsBIuNlqkX6sAJduzB27Fxlzt1E8i3TxjNV7ZL
	KkwokJgPXfNvM4d9CT2tkZKsY61fvRgyvyvx3pDFNw4IU8lfRUmOPvPADQrSS0jRBq7/9rkj25e
	tpCF/I8SKug4l/cUXOSdK0hk8OhZpaMHAOCcM5ZNK5m+AteII5NXeKOJqiJlF6xCkGdIF8DSM5L
	ZYrhvf4iJJGjefDpx9lPh6RLKtaLJ0SsZTJP8XpqWDeYCLILRhW4QKNXtCqgMj7H4FYbO3KZtVY
	9YbBmoomSR8VtJYhURNfaJpLVhtNn7pbvlCTUdz+r49Mwp0Aq57CPPy1BIkc9MU0NI65GrdK5+r
	dQsCkRorbNUT/ht9Cuabj8LsTMuuEvQWVr4tNnl3kG19ERrEQJhbKy8PIvdlnlIryCVqDqf+rio
	hanwLCruzjTnULpdGcj35DN4LJx19AEgzD4epke/AfpHX60wuxaf8GTmBb0ElWUXFTGVNsXG/+p
	kZf+SwQpvYY03WpxkmdMm42NYXZx28UC2SQhMt19uovVByUG+olancvL/YLYsG8sWRjnDxBVfde
	R7fAuQViOIczefhxZB+16usL7VGpu1w==
X-Received: by 2002:a05:701a:815a:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b8eee7fb0cmr300890c88.12.1797377800622;
        Tue, 15 Dec 2026 15:36:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Tue, 15 Dec 2026 15:36:30 -0800
Message-ID: <20261215233634.1433248-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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
index e77c55fb22dd..cbcd3c7622b5 100644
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


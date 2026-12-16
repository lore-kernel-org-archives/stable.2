Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447043;
	b=g31HvNQO0SF0eorqTN+WOzP3FnKM9lA0qLwBDKDFia66kVrs4ohdOFnBH2+oDAjmAXSA
	 1a6UWoat8iBUTc3qcbaLvr2UNswEwOiXAIyAblCaSkQNXVVsE2sW3f1f/dh5n+DUAew5S
	 ObCjc1/TDG4BWb03MfPRarF44c1QdFZvTmwB08Br4gGyUAqSBeyOSSJe31XKE8J0MQC6X
	 6j8+GBdBq9/FTwMsAT0ATEE+1FJIu7nuGsjrajJ94WeimA1YROiLmcL5V6D3tD2b+5Gnd
	 YIVN5GZX2zYmQnrJwy49nK7ZFmTp05wevXaCPJAi1Badezpx5s1lV0jJun4KQdGAXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
	b=LhLjnhpBr+obLeTt72l69+x7+L3vypF6IKkBC0sjXv2A3oKMbdRT/UFiXf/br9La6/nI
	 xC3mW0+B4aSw7m7CT7p752dnKM8/S+ZFaqt+qD0PuoHSBOpBqieFDdUW/UnZST39by8Bv
	 uQnX/MR0QoqP8YOvAKxxKL1DpPfPuPHY6JKv9EvriBto57USgu4QDzd5JNUer6xytz0lA
	 0FRskJNcXPayGIV8/ul7KCL6CZYQcxfz3+PAQ51TAkv5NqqKa57TQVVkzlf4aFiZX/ZFU
	 SsaZmhdS43J4iRlZ1HadnfEIG/HHxHyIlLmnOit/UvpMxV8JogSBIp4wlqTDFzdVGCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOzdwrQY;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EE7606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EE7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jOzdwrQY
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3101807c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447042; x=1798051842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
        b=jOzdwrQYwRrQAuq2X90joKJrXt6IFX2CXF4DhVxYtG/kD/nlyfcnb/bTFELjRVifc5
         HsasFf7lDQyciPHaEYLB+9Cf7U5604yuYL1aUnQyiq4+nV5/LCsSwuQhDxRfx6G55QSk
         c6f2QX9mtJjs2WHZ+2CLdu9Cc5Iivr2IEcgbDGYlJH1mgMR7DARnLgFa6T6sHf3U5s30
         6P2APVM0U9rLgpEisTT3xJRKwLSF0VJocOhdgqcqhJoQcZu80YFYeHA4hZCgao9M0oCe
         XUnHdj+8zVtYT1+YXFLRKtmFEzDLjrCqNjeneEaWdDGZWv62Ldvl0mqMcI8C+icxwdAU
         Pnjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447042; x=1798051842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiP4jPBZGt7dsewqbw6mnaJP7RdH4t0NMY7TXQ1kCYA=;
        b=nDcuvRyVWC1KHU4fVsb98KCaNhJYOJDpIUTVUBhX4HOqKu/1e3Ee36P6GhkhJgKuci
         iJnWSwFmNBjY0sMmZy1bsDUp7kaSqq+rH0EHHA2/EIoHlmkUGtS64bdmhYSUgTtnRk2J
         09VlovdUgsp7Ei7zm2/j1Fm7n96e80kF2pDScdr0VZ3gtIkxVA6kzxakXdeiJLM3cvvF
         Y98L0cKfhZkPp2njkD1/dzKuktJC7vdX4A5ANm2I1XM9K/1B96NZs/Yias5MI0hrnB4l
         2ASHnenCtrZ6k7XObPLHOJw4Ue3OrebWX+S8dGPwy6hto8cStZ/pIU9jEXz5Mnex86f1
         cyog==
X-Forwarded-Encrypted: i=1; AL+hErHabSuEdMJjQsbYNPMczcwUdAFQNrmbKKhzuq3DB6Or6w6L0Xwa1yF7c3BB62gmho4NyIh0eX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjWJGdCB+WdtFMxjyTTpjzs9xQoLa5qOshcGmhtGc4LGhR51it
	3UWHkh/Sm3pVODWvHMSo3jFwSR/oj3XjpPu72FoUtg/rn4znCXRcnS8v9wrLpjBe
X-Gm-Gg: AZFdTZcUbAVx0tGQjC8K22Q+8edhZxIfB4gpND56Fp3PZL3USvxprDx/Xgd3H+OFzt/
	GSIFXPnugnEvpciey670QtCvvwg+Jatk3YLwoDznxnEOmceAMQpcHqbxJ3aeUM2Pik+5stzvjUY
	CP+W37Y0YmArU9EOJYZ5YL2Vguq030gqwhbkfUo185Z/lnXptRXLZv5eGtPI9YL6JxlP6EgHZko
	F7RSv3oIp6mQoNYqznBdh0Pck85BHRWvCi/fW9fdoKeSAdM5tSPxC3SMyrSP4Ob0LR11SlEFuHe
	f2XeoHHOBacjawQwEC7xJNjTprfje3oaZEsFQAmRSybj8Wrn/070hAQcySQ9ysyFOTrQNVwaVEx
	elIrXw5K0BYcThBPHtVE9lgoNvumX6eFymPVtWjfEFx+wua1CXk6HVmVyBibwMKvIoVR4o73D2Q
	OddN9UPx+ZbWRWBCs82I9Ts3csE2nNwxbILoM2ucY0MqHRa6jUszGpgEHXLuXKVjcDV0KaSmGk0
	300x9W9nXDCC94fh4gozkDj1jTZpe9mn+8BEK4Zzbr4jx0ylXyW+ykfID9VY/PGSa+Lthc2WU5Q
	2bCw5XDeguIATbEFjowNA8Qyb3WuNbfrsKftD+AFQ5OMso+6TpnqnijWjmPg0/fUFSc1rAbTxGk
	YMEyxacjd8DCvn2vm2+ugsGCGzoCNkq3mQvSBVXRbD4F6SkoHrnQ=
X-Received: by 2002:a05:7300:b50d:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a542d910dmr4783577eec.17.1797447041856;
        Wed, 16 Dec 2026 10:50:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Wed, 16 Dec 2026 10:50:32 -0800
Message-ID: <20261216185036.4054918-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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
 drivers/hid/hid-lenovo-go-s.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22dd..612f994d9ecd 100644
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


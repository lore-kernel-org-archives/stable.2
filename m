Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048046;
	b=e1bPeu0j/+MBjgph3Z+Ma/SaF1Zsq837dMAmdZvF6H2n8Q/f763YtvCojuGTrOiDQDXN
	 E+SGYBG6WZLEvwm87aBDYy1bKlpwwE07y8YAPdS28qRYYhSGFuhUoWCJj87Uq6kfRCyz0
	 +hMR7Mv9nF2ZOK7YnjEBDBErdcHwEl37NepOSAH1x7Um/3LtqGfob+QjqRLdLc1Og+xA+
	 5Z1O7lrzjUXh9tKlI6nGXVsqLZiOsG37beazL3gnGMwAxEsz3tB0ziPuqXyXa29eYZkkx
	 oPG9oJAOQNCb/fq2zFxDQzTzF12QilcIOU8A/suimu8XUdlezPKbuYWwSwXmhWW268A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+TJOqiainl1LYHbG7uw1rOc7zGzNkCSpMzSxb6aT9U8=;
	b=pFxpkd+6R+a94A9TiJqPxZ4ksKlNoFlBRvPOH12rxWIDP9Oi8nknnTIs9UhjFwUPDU2Y
	 c9Eaa/elkKBh0UPj5I57XJLMKxpYbOhyFXw3exokO5V02SPMLx9Z82UARmDItrled45/Y
	 rOoOAKIuB7l08nlFuuXhND39bQ2o9xURW2gokyEqtMrRXUSNnwqCWVCvS9pDPeLlgqX1s
	 Ps4drNZkIgp5T1vG002VZ5+d7Sh9DYlrKF1QlzwFbicIJ+0mxa4MYxj0hh40qSNpSbwnL
	 6oKVu6yaBPnHumz2e0nC+CupFojIUcsux0+LFxIGkvCZwsyluwXWSjpoxlRAh4/iimg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+stL+hc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138AE606A333
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138AE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+stL+hc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso896179f8f.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048044; x=1796652844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TJOqiainl1LYHbG7uw1rOc7zGzNkCSpMzSxb6aT9U8=;
        b=Y+stL+hctvJP5lhc0eh/ke+OBKgZzdqZ0qgLgULEviO9Jkik7ZE/QxlUCYxIOVL8MB
         EWaWIAqenTEpQPyhTKMOlpIYJ/T44WBNBjNrJdm7KhPa4SLqT6PlOa9sCmhW1d0G9r8h
         MuY/I/f3MLWbvVHA5uOtL+VxlHIj/+w8SygN0Hn5JqU5QenaXQTIluw+5ZqmOwrI+kFg
         Wourp5ziHGoWPY77LDlwYvshLaB+IhxSXu9ruk7/XD3dgZ8Udka/HMEm5LHTfYo3ATOB
         2F6t+X0YinvaFa6Hz1DR7XwDwbH+Q3z687TfVnoBmebQ5E867MS34yOjteQwAF02GI1P
         MeQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048044; x=1796652844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TJOqiainl1LYHbG7uw1rOc7zGzNkCSpMzSxb6aT9U8=;
        b=Ouzg83Szp9WGY+XFm5PpXPKQeQUnW3kAaRgj/btG8ZwdX5ZFIgqqwpeznAmlzr7e7S
         eTXleMnJQ3PFywB0KHfeJHapQ9xH4d+z3v2JxSkSS90l+D4tLqCd4zf4t9Q+SzHF6r1k
         +5/OBuWkjoD+9mSurxkYsxhwReyWnajsCUx39l5klIzU6IeS14CwJf6Owot3Z1YLO1DY
         MPKBcPdBA62diTDWMNqadtHSOCbVqhMvQiUqM2oiIq6/qjHOxp1k4t+ov163iSJIJmG8
         kP2dLYMpXvCLlSRr1WDZgA6gFdn13SSz5plQ5SGOhNk9Odxyf43GUMLRM0g6+n1oqchB
         HBWA==
X-Forwarded-Encrypted: i=1; AL+hErGjcgU0/gJ0W8Xesf/jvyOmq0kZfGgZBseuiZjJ0hp8KVwE4P9GVZzeoaLZXB5MlE5oznzGZAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tugY5trc9sclEQ7+iC7Q/TteNFfw6yB+MkF1hFjYD09ZnLu/J
	qKSGdSgdWhGsXd90URLiXiqMIkuV+IDagNm2Oxnsw2BmsywuxjXNYUnK
X-Gm-Gg: AZFdTZc9CLI3lXVaJqmRJpa3UsMBaxF+86JObIENjxbvmaaqrxWBwh2VA29G5lJIAaF
	gvlsd8+Anob9rq1Om4Dc8HjLJud+sClGgrjgBlz/3KvU68/QsOiZwKxT72O/gDsFXkuDWd/7pbf
	p3sVVYcjLZ0NgefL/qAcK+rSenH0P+f/gGa8xgIxUfPnf0W/VnTiuU/O6hhjsnj2aZdPcBB3rrl
	jjtz+ELiwMSudmxsgGeRfZBbMYCVDFeDZE04vnNcp/VZdXRVZveHGCW67wAtYj44ww1ukenuso9
	RGymIOSN50/F68lAMANUiw0zKwFy4vCCGbA9QhlYFUHIyiJ5szLKhYhUWYWS0Aw5m4FK55UxD1R
	gwmtCq6N8VBVQ9XdMUSxI8oGl/RdtHcNmYwyTqMuiF3c9Y9/5AQR31IWezimA3psez2ju1AJO+d
	8Z6dQAhBUG47l0nKNZsc/P7s97iDvLK1bEMifeH94Sz7aATwq9/9fpolTQx0HKoUzcnxvsBFk9c
	18dHnKL0727NxOlrMnZM24EgejcdoTetXknAeqVZsE5X3wiMarKrHVZ80okPZV8aSajSRZROLmx
	SnFzB2jbqh4o2bxQEik41zsPb/iQVwGd/8c55T2zwRU1GMztH7RBia4i+0+WuPwICpdvuc1f8WX
	odS07fFAvI7rwyo8BQMJOz4jRS/ohi+xzBFy+4XdAOUbjkkQRYDvKd2dOGhgsiCqK9zDD5fMkGc
	rWRIoSUnw9XZuG5CNhcTe0xPPHZKDkUlKwg+PEvZ4laueY3W76zQW3oW6+XrPgKEHbeYSwQYMGr
	tQQ6+KUe+eS3SxS4e0rL+g=
X-Received: by 2002:adf:e014:0:10b0:4a7:7bec:e159 with SMTP id ffacd0b85a97d-4abb400bb4fmr48104116f8f.15.1796048044053;
        Mon, 30 Nov 2026 06:14:04 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-80-180-247-220.retail.telecomitalia.it. [80.180.247.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm64716248f8f.10.2026.11.30.06.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:14:03 -0800 (PST)
From: Andrea Spitaleri <spita90@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Andrea Spitaleri <spita90@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	=?UTF-8?q?Filipe=20La=C3=ADns?= <lains@riseup.net>,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HID: logitech-hidpp: fix G920 force feedback init timing out
Date: Mon, 30 Nov 2026 15:13:06 +0100
Message-ID: <20261130141337.14283-1-spita90@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit 544315e40172 ("HID: logitech-hidpp: move FF initialization
to .input_configured()"), the force feedback of the G920 (and of the
G923 for Xbox, which shares its class) no longer initializes:

  logitech-hidpp-device 0003:046D:C262.000A: Unable to initialize force feedback support, errno -110

hidpp_input_configured() runs from hid_connect(), which hidpp_probe()
calls right after hid_device_io_stop(). While IO is stopped,
__hid_input_report() cannot take driver_input_lock and drops every
incoming report, so the answer to the first HID++ request of
g920_get_config() never reaches hidpp_raw_event().
hidpp_send_message_sync() waits 5 seconds for it, gets an empty response,
tries twice more and returns -ETIMEDOUT: the probe takes 15 seconds
longer and the wheel is left without force feedback.

Start IO for the duration of the force feedback initialization.
hdev->claimed is still empty at that point, so the incoming reports only
reach the driver's raw_event, not hid-input, hiddev or hidraw, which are
not connected yet.

Tested on a G920 (046d:c262) with 7.3.4: the wheel probes at once and
has its force feedback again, as on 7.2.

Fixes: 544315e40172 ("HID: logitech-hidpp: move FF initialization to .input_configured()")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrea Spitaleri <spita90@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 60fc6b8..6abf07b 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -4092,13 +4092,25 @@ static int hidpp_input_configured(struct hid_device *hdev, struct hid_input *hid
 
 	if (hidpp->quirks & HIDPP_QUIRK_CLASS_G920) {
 		struct hidpp_ff_private_data data;
+		bool io_stopped;
 
 		if (!list_is_first(&hidinput->list, &hdev->inputs))
 			return 0;
 
+		/*
+		 * hidpp_probe() stops IO before hid_connect(), which calls us,
+		 * so the answers to the HID++ requests below would be dropped.
+		 * Allow incoming packets meanwhile: hdev->claimed is not set
+		 * yet, so they only reach hidpp_raw_event().
+		 */
+		io_stopped = !hdev->io_started;
+		if (io_stopped)
+			hid_device_io_start(hdev);
 		ret = g920_get_config(hidpp, &data);
 		if (!ret)
 			ret = hidpp_ff_init(hidpp, &data);
+		if (io_stopped)
+			hid_device_io_stop(hdev);
 
 		if (ret) {
 			hid_warn(hidpp->hid_dev,
-- 
2.56.1


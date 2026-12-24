Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148104;
	b=OGLGeVEuRDCJWdu09g6zYlVrz8E/gUQ55UuIQ9H/2Mw1XGqCnmggULRw1fY3UYr91BJj
	 xDkd6l9K0AaAiY685lTDBGgLSAHNmc2a+FhB6QNVa9YzZa+Kl0yND7VSnhOSRTc0alCfq
	 hY9iOe6EO4ygWxMMZFgk7/gUd1YV7m95Z+iuYVaRDptAYMuoRBCrNZ2Snf/vNHcllbz8L
	 5CUswTsa8UemwQHBmXwWG1eLuB+C3fUOCdDsvxr5rU2cIYrlhTFw1PKU+HXgu0+iI5ZNS
	 Xd+5VuMfoADgWNyiMcD7Km/s4czX5omj9pkhr0NUPxCGMAe0SBVXNgv80X9zOOfhQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a/nWwg2JqlgzduHygadi8mJYghyqCOdHMg5PExNKYoU=;
	b=2X+mFCjt+1yiJIP2vgUKiHl7Cs8OT75ERst3K7XlK/wLusluZOQMjcrEjw41YnBKOZa8
	 JuzWGF3bpg7ghnH2svhN6/Y6hpAV21ghGiN0o0Dwff437IlBLHI7PAfiiNeGgGghx9DEQ
	 otQQbZbtNL+fbO/b2gAyaIERUv4X3YouJsnh+ulTN2stV3h7LjlK7kJU72MXWET1yUKfu
	 xRKBBQWXYaYJ0bTiSRygmeu7984VOFWeVaAla/LG8xDQ7FBwVj3UxeOb1t8oFGYve7r61
	 sYonCJ3pS+atPoJk0hUhJdnBuLMMz7RChlWbYCEMrXrFMt+5NTthdCHdFhQsjtIr2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaV+riwj;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98E6606A693
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98E6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaV+riwj
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c1897e69so1603630e87.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148102; x=1798752902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a/nWwg2JqlgzduHygadi8mJYghyqCOdHMg5PExNKYoU=;
        b=gaV+riwj3oiAc7wMJUpcEvoeuEOtTYd8HOFo4KOTatF/ywoBFOAl8SIBYP0FV3KVUF
         6dk8y8nyD5bWSk1zISB0qzXrjMIQBmqUqQWSWOiVgCac1LwU7B8S+6cQbWHNnzBRZN/S
         /baTq27ctRHyJ6QvLmSflmelRtYKZgzvlXeDc7NIf3iuBj7J7YJJUqzshXLZbLBbZ8WD
         wu8aHXF899lYDuNL7C/Sl753AeQkJ9lPU3ofHUapcZ30E1weCEE3LbZDCyrFRGUiV0Uf
         ErF4JhW4uztr6rnVXOdOnGymYD06CjtkCBVrCAizBP7jykSvNEfkeDv0s9BjCbx77plL
         jaBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148102; x=1798752902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a/nWwg2JqlgzduHygadi8mJYghyqCOdHMg5PExNKYoU=;
        b=SUwr8DSeRekt/mzTBtuBKn6/fR9m+fvzwcPX20JdMR8gJ/QKMth07CeUujnRhP0UZm
         0P0HvWl9bJJ9VEXfZXjRoxaTZUxIKvaBHEKz/YPlRyAelyTQVmRI8eHHpC0C1DMAC54z
         IIaLrmoRaYlgftanB6TYZMRzG2wPH5kzM/e1GIJFVFy1aWjJRL526+NTY3I+3cCgj8yj
         JAhi2XCBF0ql/vZZ1KX739jpGrUPdO6fCYZwTzahBkKcuspcMDU9K1EWUEWvohz3Wn3J
         601Aw/ErAXwXYbJe078WA2abJ+QByjpwuY+jVhLtsl9XSvCd/h8NaBpvEOxjpG3rkc3d
         TAYw==
X-Gm-Message-State: AB4q+uGqotpHP6R8AbO3xotyfgaKhkE7awLkbHNQ6Fvx+IxpuOA5NXXy
	eeD12aq5FOTtWohW6cU25jFlfWyYc3nRC2P0yiwRMw46r8V7K4a4x9mExbLk2eEc
X-Gm-Gg: AZFdTZfDCc49DGYy3rktbw0s+KEFpkpeGlrdtyOGc4AT5Apn/1rncL+eF9qORX3Riih
	U/lNinx73tGQJqhWmQG/szr467TwzJjBSQ/go0JKA982aYzBylze9z03z8tP2jzL0e5HkuRocjF
	i3FX8YcO8nPQckRE6m5nB6ujVLoSzP/88QYtaCZ3Ms+gW32T9f1VZ9m97AZ+OxdDx74dXX08z15
	fxBOICN27bKJDOWfwG/ZtbMIOYiVsUDDdPoimg64AohVhqu0m3AlYd46yoJiehbuLNfn74JAy/x
	75mA8Bi2JzHOHrrS+j0lmaJA+3m7AS/CVQxYr2Y9ERDNGLqr5SSWALXydM9ACpgpr7iyomJp2fv
	+7g/b04Wbf2B/lTntYRTTcgO6Qs0HxXmr7d5/rG47qYIwzy3yI7USn7S6SDnfihv6MfkDsGl1oP
	j4rxLWBq2cs44mqSvYSzY63YD3YyWdUDjyTejpGPdDnR/qYIf1L54oFKfGxZOsdLECU5alijIuJ
	347jUdL8+CXWCnr4mb2OPst2iW+dt4mR/6yI4xw8pfxJW9UQ2Pm1ni8iBxjSTdLM6UHw41EDYAw
	hbzY4hGQBg6jyg3f5Sx/S1ZI+ADnZxpc4k7iv/koLlRQNOsffx1bqaw8hTfczfnz0QrD1ndiWJ6
	RFhwlcO+OtqJB
X-Received: by 2002:a05:6512:2510:b0:5c5:cc28:6d4e with SMTP id 2adb3069b0e04-5c5cc2877a2mr1110851e87.44.1798148101752;
        Thu, 24 Dec 2026 13:35:01 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b4asm3250974e87.22.2026.12.24.13.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:35:01 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: lvc-patches@linuxtesting.org,
	linux-media@vger.kernel.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.1] media: saa7134: Specify rc type at rc_allocate_type()
Date: Fri, 25 Dec 2026 00:34:57 +0300
Message-ID: <20261224213459.11960-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Sean Young <sean@mess.org>

[ Upstream commit 33154da9f78041edd93f0895a7d697c67994d75b ]

Changing the type of the rc device after allocation is ugly and this
will also break in a future commit. Ensure that the allocation happens
with the correct type in the first place.

Signed-off-by: Sean Young <sean@mess.org>
Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[Dmitry: replace kzalloc_obj() with kzalloc() as this function does not 
 exist in the 6.1 kernel release.]
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/media/pci/saa7134/saa7134-input.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/pci/saa7134/saa7134-input.c b/drivers/media/pci/saa7134/saa7134-input.c
index 8610eb473b39..7316e8c2695a 100644
--- a/drivers/media/pci/saa7134/saa7134-input.c
+++ b/drivers/media/pci/saa7134/saa7134-input.c
@@ -769,7 +769,8 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 	}
 
 	ir = kzalloc(sizeof(*ir), GFP_KERNEL);
-	rc = rc_allocate_device(RC_DRIVER_SCANCODE);
+	rc = rc_allocate_device(raw_decode ?
+				RC_DRIVER_IR_RAW : RC_DRIVER_SCANCODE);
 	if (!ir || !rc) {
 		err = -ENOMEM;
 		goto err_out_free;
@@ -792,10 +793,8 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 	rc->priv = dev;
 	rc->open = saa7134_ir_open;
 	rc->close = saa7134_ir_close;
-	if (raw_decode) {
-		rc->driver_type = RC_DRIVER_IR_RAW;
+	if (raw_decode)
 		rc->allowed_protocols = RC_PROTO_BIT_ALL_IR_DECODER;
-	}
 
 	rc->device_name = saa7134_boards[dev->board].name;
 	rc->input_phys = ir->phys;
-- 
2.54.0


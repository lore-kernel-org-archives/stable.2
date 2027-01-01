Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801012;
	b=ielDfrid7K3PCjK1NKFzIEtII8Px0jV9uO1ts9zol0lncGhfZXk5zjWaGEMSEdWBWjdj
	 6BFbDybsqg0Xd6VTSVpBY4brYIn4QiUkYLv3yRc6I+ndSxsJ2zaa91hBxcyO7hWK4uFN7
	 twoDN6pGs3drFUOJpTnD3YF9oj3z/aVsxgbBtz4yRUfwxwWFX1SB7sZhM+/yuxpbYIyUH
	 XcKZ/YMfjJxkZxZWc9GfXwv++oyVAoJfdcUsPiIPJZUyPLGR0EPzrH6XcWhs+xX8oY/Dj
	 +WdVXiS9zQnzJLlDoM0dTJoxw0hD0AB6qS84e63mdNYweJdCah6c2KEicZilMM+fFGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
	b=0EjpTmmzyKjKIdkbLis2Y5SlNF1ZwSLd3j21aqkV2ivXCBgs4xEuzXbJK3P5ZYIZvTd5
	 qgUiR+acFIqJt+oRPopO+IJurNK8/oYjdDN7F43zCU4QYdVCe36oVallXzJYfR0xJhO6M
	 ja/zOROFD10xR7qlVBwhSC9E/AG4b5ZOo5h5CuEsioa51gzLYY+KnMd2yOk7xp6TClfKt
	 cxkxZ2e4F0BhBkgoKLihOOKTtILOMMlAYMtVXcq/D4s2MsD64UyYVvQ8l5JT/gcon2Arc
	 QIDcsEK+Pz6a3Xiga87asrE7sT4K2hjMEgc2JdWT6jcd+pcDgibyilzNQuIQ3Rl/jPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYJ5HSK7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19946606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19946606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYJ5HSK7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so5565005e9.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 02:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801010; x=1799405810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
        b=RYJ5HSK7brH6+dQhqUk8o1Rhdlp4uAUXAxVI/uJ6XKRY3PrZkLzBgVudZjqgjU6t9J
         vfKBe/Sd3HUndTIjzalbeEw0I0EWwBJgW+VEH9XA5XTA8Dq1OjeG9wKtQuqzgs4VYOFI
         hACgHywJEqfJ8p5t9VleV2xoRqaiNTF4dywwBVuuVQm0Z7DExG6fjusBgn5tutyefIgK
         isOU2NColm6eYbH67i9T/Dq8EfOWe0INsdF8myMUfliZZZLbZHdQeE5EyoNy900Lo76b
         jYvZi8rDjq+LAEdXn8+NtH1kAlZv8ol5vfBtkSchEpgfenhhAJrPBI+lrxd4LZtvM0hK
         ckWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801010; x=1799405810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
        b=B6+2DusU6r1SchvdT+d+IyKzhE30em0HlZxZE7oCr7Npqvd8iVD9OM0yvb0Hr1BWbh
         xflayal+LvImYU82T6Y88ABeTaGDbt8EnrhCKqZR5TuIGSbGhTUobD3L6gi4zm7vmaB2
         LAW+c+/v1uT4uw02uP2JLIk5e3BrY8ev0k2SBQgoJ8xbzaziB0nPHKfzgF/Gg4pfEgSY
         2Yo14Zde3dSmVTc3yPvZ9DJ/ZfObYWREu0FjjwFBd+bqArObKHt487H2FKMd4rhVQ9Qb
         xRjuVgRdMABAmbzqBhXs6XT2ejVxqlsNnvVlLYkfzEDgegZrj58Y1z83j2vsjiTwRcV1
         IIjA==
X-Forwarded-Encrypted: i=1; AL+hErHuRt2zF3JDayl8SIlIYj1iK+jii010AuFtGHqS5khpj1o+ai+xWJNh5HOLHS697/mx6qq5OnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv8AnkIgoIHyyCwO1jKjtsM64eoncQBNudeUD0BCUI4LD6NxQG
	1ULnz20oyVcUfZANOaEddVTkybcYKU4qupn3KfP2BwrPexQlmlkl5vpJ
X-Gm-Gg: AZFdTZcR21aqJ9lFuuvqVfsEO4UqvBKTg1WT9Y3ljPyeLs4n4SvyhUrd/iPL+TrFNrA
	3f8LMYZ7r7egCVVcsMO85yJ81mTZPLPJDyQjbv/CJzU/zUwMJ+TrBRQfUfyiwLyseRiIYcm+xSG
	kZYL9sW8JXt1f7d7/RflZikI1xzyd+dwWkl5vEyihPFQmpRK6Lla7Jk5G+7oKqSJu2G8GX09+SB
	7/xEu3xFJepi+7ydQMVhufJFEdMhlq2JRnkA0H2V30j/6NQgt1HGib30x0Pay1gokzBZszZWDz2
	sIkhWcGtX50ekczx6jePsDi36P80aXJZS4apVgaltktZbQTqyPdclRZLZjk6iF1ImJur8IOZWWr
	ky2x9gtBVEhR/3j1VNcGHv0BRlcptrEvtZDVkMCHyuODR3LhzLbnroXCMl+JjwH1zw0LPtqdSzx
	kYVS1mIhEkmyfRrEhCTKQkxUAhlylicLOvR4aaNh9WDbG5oGWn5ZcaaEuEoMn0YdHpHKBBMru0m
	ruOq9Rvncz348oNQ+sX1JiUg0CdFn3GJ+4J6+V1EXxWILmVCOQ43a/Yah5llz0CQXTOx35bwk3l
	BupU0D0ppBRAfvJjL1sa/ZnTAiBJZiRkoz4Z24kqAGz307KPsPoQjxqwZgd9pHjcUewmq23pnwJ
	nlE2dhP2z3UbAmp9xVZ8WPMxC584xvxtU+I99Bu9RgASaI06+IFNygLeSExW6mWPuZI/lmF+ehM
	JfYWQAekbX4O+eUTuiqr48ijI=
X-Received: by 2002:a05:600c:34c9:b0:4bf:4d6e:52ac with SMTP id 5b1f17b1804b1-4bf4d6e5336mr17775445e9.22.1798801010244;
        Fri, 01 Jan 2027 02:56:50 -0800 (PST)
Received: from lentagoniste ([2a01:e0a:d30:80d0:d4d7:dcd6:d4aa:c385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm985594475e9.11.2027.01.01.02.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:56:49 -0800 (PST)
From: Julien Barbot <julien.barbot@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Julien Barbot <julien.barbot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: core: quirks: Add RESET_RESUME quirk for SCUF Valor
Date: Fri,  1 Jan 2027 11:56:03 +0100
Message-ID: <20270101105603.9975-1-julien.barbot@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Corsair SCUF Valor Wired Controller (1b1c:3a35) does not respond
after a system resume. A USB reset makes it work again, so add
USB_QUIRK_RESET_RESUME.

Tested on Fedora 44 (7.3.11) with usbcore.quirks=1b1c:3a35:b. Buttons
and rumble work after resume.

An AI assistant (Claude) helped to write this patch. I reviewed it and
tested the quirk on the hardware.

Link: https://lore.kernel.org/r/fc41db3e6f8c500bfb72379fef5e91e0@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Julien Barbot <julien.barbot@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 20669ade1..dd2200a00 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -594,6 +594,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x1b1c, 0x1b38), .driver_info = USB_QUIRK_DELAY_INIT |
 	  USB_QUIRK_DELAY_CTRL_MSG },
 
+	/* Corsair SCUF Valor does not respond after resume without a reset */
+	{ USB_DEVICE(0x1b1c, 0x3a35), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* START BP-850k Printer */
 	{ USB_DEVICE(0x1bc3, 0x0003), .driver_info = USB_QUIRK_NO_SET_INTF },
 

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0


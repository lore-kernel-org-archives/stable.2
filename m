Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659170;
	b=EJ1KqrMfFQN0+FUsLT2D7lor1l1PfAoX4c9nOIB7M+wI3Cl2YhlK/cVQcis6kLuIsTZl
	 9Hvzvy+w0e4EXKKDFPKAIfPLg7iEQX0yvcS14eKM2eNc240PejrXq6rkf7zHXJPLDYxy2
	 sgLqW2fZ8L04bmo+0tmBnSeUIyGl9D9LKQiRi+ZBsgJvOpQjCkeOlMvjtQj79batYNpll
	 EtyniXZEb9TOO+8x+qcJR0zOgsTAXgXLO+HwgOQlwuxx8Epdjl+x03OdO7Pd/2Iwu9m84
	 o60kbYhpkn0D71A60sgGsH817NB2rcgeJs0vdEaInNQThTfcJ/WpyDbYtlfva3Pr3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
	b=FVNJqfXwitVYwfr5DSq9G49oVbY3VGMuoVzniVdokSOfkEpMQPEhrhGq6DGoDrglP3QI
	 wGulNvNpa3JJVXL0gdIRdV1UIjg/JdRvnWGDnlhwRYypzmyQV3PBFqP0B/bQhbCM3X75K
	 QRbMUC3sOpYonIMHi4mIyxqoacVjpUCSYUAILIS1aVlWGkhOgX8v2v07X76a8n1IBa8/q
	 RSFzkLxVcCdTkREomqpiaKo/iMpF43fGU2+oXvrIIRrTO9Xnre7y7oCeG7K42ajZq7NsX
	 fSN6nG9C8V9Go9s4pWLtnz4hKUQAHWJprMNIKJmtDnoqZGQOogNqEl9Ye0GclfjeUiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+eJmF6l;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE78606A332
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+eJmF6l
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2957690f8f.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 07:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659168; x=1797263968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
        b=i+eJmF6lmt8pu1y2Aqs+lYzCxsCXFeqSuHClqMQbO4YN7qxvzLQ6d/oFkIYxVQ2LMn
         /sZbOFkqeNq0tQzoUVVETT8y697cjf/Q3vCIYEZdvWTYjZ6dRcWUngDTeNODSOPVbMDI
         PQWGCbvoFYj9F6rGzFp2E3s856JxbcL6GShyeEWdxI403hXSbCBXo5GTFgzgIu0+OR8Q
         Y3IHJQLm22/8AwiNn058IvoSZy0tUnjTjlys6FQb9FFK78wY159NiOPxyXE6GrEmGGcP
         NrtFtjQF6DrMx+b3ziKIl2Z8vXWJ5WjPXUKB5cND8mH3ds85tvx3lObxJPojIxU4eH+B
         EpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659168; x=1797263968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
        b=pJe3ij2Z1pXj94D1C9Bf7/oeC+zfEbbGoh0qk/bhRtrJ+JFDym0PWb85/vzPCS0sSp
         7DzPPKWMEFB7PPMs4T3Q6ab2ebHJik7fjgFFuhzpY6iNQ2/s26EIMFXX/EX4jDIcK6FT
         4HJ60DmCc7fjyzUPAQevRGlVyP6TOHOUHb6Zvp4Nyiah2ibrwxfn9rWy9RAfDJAzBiCV
         IoyPyrd6L943cKBdtlqMN7OBEB1UH7v4mTXCdFzT9vVr+EB1WhzRxKaERdUUnUs/1e1J
         zcvqVGAdZ45W5HZjj2oY3rG+8QOaruclVSFh/DJMvx6dL/8U7jJnynevg/F8OrcvMqGb
         nv9Q==
X-Forwarded-Encrypted: i=1; AL+hErE9eCdE3zKwi8e5+E19OpvXZG5Giuy2lSFqdTAMqXbb0Y8/beipS/l6K+8LCAXpRHfm82Lxry4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/hRl5UFMKt1DhVjdNO/xSsQyBHUFCyrNHrDPStVBqoCH3XpfL
	B188OEEnLzR2J9425gtYaZ2vzVsjEac+zpLU1gxijIsY5IZW8kSTA71A
X-Gm-Gg: AZFdTZd3XW3Y600Cj4nEkk+sBuTzSdN1Z9VlaxownFpgmgR+1BYr1SFVauUjNkiTPtt
	IWp6yUjsBXNcRwl4NhCD3XGLCTaU1nmF4F8Wn11jdWs5sjf7qvRF/ZxQlwDXlQsg4Bey0DXWZcp
	jbQcayTqhHpLm7Gl+76SR+a80YGk2U3hvvhE0hvY3L/0/XmV8yntGfVv7dqqARW/ErHlv5wLqHl
	atGgpK6opAjwK5OXcJLEvBf88C/1xyJijMqUn78d4N9x2rCZ4EcfmaPPw2XyHQvy1aoQygpxhy0
	U0Xu6BkGOYW/8YVoYIi1etDQ0FTlThFcmR0x4py25T3z77Pu3RWP7Xg1+k3zPkOgKgm/qko1Xtq
	vztGfskWuswr+FwWHLUz8E54I2e4+xFcy7qTzgcdB4M3eLTmLLs770Y9D/6fNGgd1HVn9/85MOi
	8f1RLKW405Z2K1j+Ji1xZLqWcMS+2uVpxB6FNWXEAhWvBArijgFLAwAR09ke3BFlzpq7/xNp6oF
	6H3SbFyffP+PP0A7QAhiXR+h+J8seRt7fldhkgXZRJ6J5464uQURUZTfw/FYBca7bRUiUht+nRa
	ox9yGku3I67vgmo8Y/xqSFPRY8noqtZNPt+qm5yWKSwW2Gyj8m69s2WUPRyMNmi4rPKpgx9YD9h
	heHKaLq/md8sd06RI421p9Ci2NknJSRTvXcxfb+T+c6mH0Z4GZiBiiIUvxifsUQtBGxGzOYpR4X
	Vuog==
X-Received: by 2002:a05:600c:3f0c:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bbeb8ecc6bmr221765755e9.27.1796659167871;
        Mon, 07 Dec 2026 07:59:27 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm391112145e9.12.2026.12.07.07.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:59:27 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: [PATCH v3] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Mon,  7 Dec 2026 16:59:24 +0100
Message-Id: <20261207155924.1192573-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 0c11b88883db ("tty: 8250_of: Use software emulated RS485
direction control"), 8250_of uses the software RS485 emulation (em485).
At the end of a transmission, em485 releases the direction line only
once the transmitter is empty (TEMT). A 16550 has no interrupt on TEMT,
so when the last THRE interrupt comes before the shift register is
empty, __stop_tx() returns and nothing releases the direction line
later: it stays asserted and the board cannot receive the answer from
the other RS485 node.

8250_dw solves the same problem by setting UART_CAP_NOTEMT, which makes
__stop_tx() release the line one frame time later instead. Do the same
in 8250_of.

Set it after serial8250_register_8250_port(): serial8250_set_defaults()
applies the default capabilities of the port type only when
capabilities is 0, so setting it before would drop UART_CAP_FIFO on
ports without a fifo-size property.

UART_CAP_NOTEMT is only used by the em485 stop path, so ports without
RS485 are not affected.

Tested on a QCA9531 board (ns16550a UART, no fifo-size property) with a
CA-IS2092A RS485 transceiver whose DE/RE pins are driven by a GPIO
(rts-gpios, linux,rs485-enabled-at-boot-time). Without this patch the
GPIO stays high after the first transmission and no answer is received.
With it, the GPIO goes low after each transmission, the answers are
received, and rx_trig_bytes still shows the FIFO trigger level.

The problem was analysed and this patch written with the help of an AI
coding assistant (Claude, Anthropic); the tests were run on hardware.

Fixes: 0c11b88883db ("tty: 8250_of: Use software emulated RS485 direction control")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

v3:
- Set UART_CAP_NOTEMT after serial8250_register_8250_port(), so that
  UART_CAP_FIFO from the port type defaults is kept on ports without a
  fifo-size property (reported by the Sashiko review).
- Set it for all ports, not only with rts-gpios: em485 also drives the
  native RTS signal (reported by the Sashiko review).

v2:
- Rewrite the commit message.
- Drop the code comment.
- Put Signed-off-by last.

 drivers/tty/serial/8250/8250_of.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index b41ca604083f..bc7c19f92db8 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -298,6 +298,9 @@ static int of_platform_serial_probe(struct platform_device *ofdev)
 		goto err_dispose;
 	}
 
+	/* Set after registration, so that the port type defaults are kept */
+	info->uport->capabilities |= UART_CAP_NOTEMT;
+
 	info->type = port_type;
 	platform_set_drvdata(ofdev, info);
 
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946575;
	b=O+kPDSbO4grZPZvE7Xcz3YNJczqddV/tPowtq1fazg0DHasGfUkAm6Ds0cQLM9AP3PYE
	 dH01sSAaKP760YF2VHk5pJg+uqcBx9TiiorQ6QJWAlfOMlNA8xdmtW0MMpLu+ajJKPeE9
	 m9hUTbL5tiZBC16WZ3O5F7cXzM1DSS5/gQ6iy2I7CLCkPhn6LbT3bE1Ys8l1Xpv2daR95
	 B3hyS6c+2tCdE0Bqu5dRs2FLbM+XARAj0KBVe6j2QVRkNykv8piZm5hjjDZb+GQwDTnvb
	 v+I1sXLr6gsuAjhRb/lWfz9fMFYMjrUCPYYqFkhPCz9OCJqvxHaRbhtxfiaDp5AEs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
	b=F1NsCOGfvzafBDiVgBGACMdonsFL1MXgKG4ekELPvTwIia6EdqVt1xplaSWXlBNiWJz5
	 w/anxRFzSnBFUQ3KeNsxuFMB1BqZXiG8wr9QRmrnwCQoF3aFrjxa/N7Tykb4nfWE2xXli
	 1YblyX38Hc3seuZ7aGjdPmSxE5xQXoZaJyzUOxEsN2Guk2qXokP61wYkyezaR0tQa2Xdk
	 h4FPPnPG2eKtAetKAVnmiUEH+OpCyW0I1R1fcpsO5836D+UmOkarZeNdCngPeUOk8c8q6
	 q2j8wLBC4OjUXoldqHoPCI/Q6TGTGPiN/ODxkemnydo6lBND3j/NR82FS6DcUPSm4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFWkB9kf;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E017606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFWkB9kf
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8470d7d430fso217722a34.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946574; x=1797551374; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
        b=MFWkB9kfj7dB9QydTUXVeH2G3rD3Ge2JX85Mu1XEdDLwOkYPjQVOi2yPBcetWj3TOT
         DIHXq8d/zoqDLh0u4kmDZ0dlrjEoeDqAIoMJnFtY3quWbHTILza1diJxA7Xb2Nf0apYh
         NfqmXMXdPfJ75SuM3jZcpdmBlNyIR+AGRVSyTcSlUOuxtugT3l5k3tTGWnK9uKZ9Z+F7
         OGHdxZcc8pHw5I+DZaiCN6WJftwN2npOU8jvxGcTHFMM3F6ZoXBKZFnxgKOpwjncYLz3
         yITDyOnyGTl+1B244AbHI5lj8czHe02QR/iB3O7FO6P4Dvs2XrrWCbERhH/n3J1APaYN
         EzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946574; x=1797551374;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
        b=scdxPlX73ct525+9ZpEsh6+iOGTLPWZNsHFUT/N+wyCv8jIDkFkxWWb0FVA6+hARBO
         O9JYR5Bopg2eV6jznNbgC7GHbOrG2+MTL6PF9cvp+LVMJFd4bP7cuWsPYgRYlvTVq9ka
         g4dh+faB2jrKdc8nOFe+L6e0g0SrHGhGu4MhkbC2BcIUEl3CXKp0fd0VHh8TOj2tVP6u
         mgtCU0JquzirZf+bvPBWilE4/o7WNkrYnr1xBcNaMrcAuWV3txbvJVsqohw1cFpBayhM
         T2ddMryx7uQuSv2ZawabYwmCchs9213kndZQOnbHArVAdJKHwygLpBJE0TH6WyLv121g
         uyCw==
X-Forwarded-Encrypted: i=1; AL+hErH4GhMyIR6uwcFV7hhx1Uw1tnphUX3JjUezBWVhOZ79KW9N6NgO84PizMs3InlOzJNE/PLsly4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UmjgKHC4PB7Q61n7gw8CjakdH5St4rJuDsOlTgnK6SxoEUVwL
	motov5RFlTFbD3d0rCPUKDF3wB9vQ/bqGK+lYo8wqqTq5KQD2bB56vSb6QEaTuYcmzs=
X-Gm-Gg: AZFdTZemfdo7EVzWMl/lkawhpwCrjaosx95SkM/wzOk5l8AjmO08KBor6kK+Kka7uVt
	6eOpa0b+umNPAy0jZXRHtlS/dAWU6ztfyCgXUaLJPiEXWgphsEYGHmLWOUbD7Q/H5JdOgdJVKSm
	X7240YlwzMGiGl18e8LsLR1xEOsVbx6a+FTjQg6BosR9zkvzETsnC9g8j/hNNLgDihYXcz8l1j9
	nvRIYcpXcY76zkSORibKWNXrlwVNT7az1ZNWDT5Z+U0RjvFxyUgEJ1e+MGLJXrXDH6U21OOVnkm
	kvQo5hHwlOhEJKSbwNKragi8xPLndjx+7yrXUktdc5Iyi+kx6011fk0uXGbNUjwKTpz/e+0fsBX
	94CNEWhjyRfQ3H17rLLqbcYlYnl9DxDux9S9otEqYFP/8G5zucSSkRKtZkyU/rOjOfpvuXucpWb
	/SNCwOSIPCFYmgKxnX1f002jr0TvQJPoeWRtjI2xI05rqsuEl0FD7JT6xtB2cdXIT8NwWadR8Tx
	wcaxWdGEoIHAU0LpKzsZFOiibL+hQHL6G56Mkzcwnz3YgXqt3+wDChIAmwkZa9MLk/79mocDtpx
	JPr0h1ZYy4/ZEX7UjYtjLf2BG8iitXCIZ1b9YUtR1lGE31oG6yWbSoSdkrYuMQHid5J5Al8ot2A
	KTX5PFtNIsjOZ4PQOdlzUPfLORUROkv7le+inpvVUJPjtpUKfTNCVgZ35tFhcIh4+8mIF02tUWg
	4ZMz/kIRw7XXkTaCqkx6UNBIfek9fA7GUL7fP+P8eW7XUe6x4snSQG1iQhP+wMx4qu4rP2anbUs
	24=
X-Received: by 2002:a05:6830:3e03:b0:85e:f43c:48ac with SMTP id 46e09a7af769-8645bf51cf7mr1350707a34.17.1796946574141;
        Thu, 10 Dec 2026 15:49:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/2] serial: 8250: match peripheral-controlled TX DMA to
 the UART block
Date: Thu, 10 Dec 2026 16:49:04 -0700
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRwXKDIBCGX8XhXETX1GhOfY9ODogr0igmsDpmM
 nn3QpxpMz2lAxx+dvfjn58b8+gMenZIbszhYryZbBC7t4SpXlqN3LRBM8igzDMA7udmNMTjmBx
 4Be8Zb0fJaeUDWk09X3LedCXsYV/lUEsWSGeHnVkfr3weNx0wX6goomNHIz3yxkmr+nhFdBXhc
 IsrxXJvPE3u+nC55BHzP0Nhh1UpVKqqZVbXH3qUZkjVNLJoaIFnZvEaEwJTFXlWYrdroe3+Mot
 fJmS715hFYO5lGYp1DU1bPjPvW3IOL3P4Jtri3JIjh3hIeqKzPwihDaUndBaHdHJanOdGeDWKw
 dh5FVsh9gjtUJ/6GHQaZPIT+PF+/wbUortSGAIAAA==
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 UART supplies the end-of-block handshake for TX DMA.
Program it with the length of the transfer about to start, and split a
wrapped FIFO into transfers that each fit a single DMA block.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

---
James Hilliard (2):
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block

 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


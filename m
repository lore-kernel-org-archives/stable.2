Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619601;
	b=3s7JjAGhu1wJ2jF/nEcUvGqUCQNxcW2ryyRu07gEj+VOSN3hir1PFi3Bn/Mvxm+9BU+P
	 vJyDKfsSEbogejBQ4lwjU2bcFlyXehNVEX74CX/4mZU3URv2O4At9W182OkC8YTuvb2xK
	 O/L7Bs58gJ0NgVWYiHHAW6kYhnq7rify81jeDLyvRVevV9ZbiFja4ihXxSe60d/RQcy9q
	 pO73Xw+6yH3n1ex8V87P8p0W1T2AZDQPE8WGpQpcDbqlJlLtiypMcxWQHRKNOtUIGDsMd
	 Vt6+u/3CLqxMyp4mIw0Er4odVenDmtILtqkUQofdfquurPR7PxsSkEwDaIwE8BZhpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
	b=RM/rNd8NCzYpA2o61vwdabMu3GWEzvda/xz7JILqtaN24NXqlvR/E6vRa5MsUzgLFI8E
	 s0CWhHO5bUzndQFZehhKt5hEtVy9PpoEt5r6SgsYYNZyo0XnA/Ym8Kll+Y02+tAFptK/a
	 OlYTnsplNPfNGhGo+Liw+1YlvuvXQhG2JWbD5vxjCps0+jjsgDj+qraA7SGyYmY2SC2hh
	 Uyu8+7sV5qMo272QcuESZxGXDFZLFmdSsxrTr0DhGb8WIgH3Ej2TgorUJucX3VxUXFlru
	 HrIP/lVkhYNTHFt2FBVDHkY9iSe3k2b4o0sNp/yM0tcYzfaVJUDXYVkCBEP7V41L6nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF1LNpLt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C28606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C28606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF1LNpLt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd84544573so46055205e9.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619600; x=1799224400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
        b=wF1LNpLtYnlqHvteeKuR/91TArqMY4RrV3SxQ5bwHHl0ZnlwYbLLTOjRUEodI39Dv+
         gAJmmkApj8NPwt8MMvr6Rql5MhluvqTs8ZcYDjrzGh6k1SE1Fn2rRccukTIfHuD/T5KT
         EMeXzHmoU12Qm/ng4yUYQBzm2Rvlh31XuxEHbDyHEt39u7dePhOq6BIOO6ZdHBiXc9Av
         +EjU3aOnNZh+XuB5AnQAvzB3YRgUXX+Uej9/q2SFsKaD4mOGupBMRrlLcMvOyxmKXxhR
         N0nG36sCm9OLMljbQdmqfeM/1Tnrhnwmm9oNqWZLLjCPtaHHob/dA8ppEGxDHNY3mKLU
         xg+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619600; x=1799224400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
        b=JVUOFs5bB/mhoAhmGiSygrUm/oQfhJDwv46Ja+y8gILLFYerbwdQLsrjXh+zOZdUkS
         C29GYW1PWsDMIBr2b+y9AHlTwoJyyUgXFw4choNOGutfYabhvSNlcyHgaGfQ6NMrvfnG
         zvMzm7oldtcQaomPsJzg/cxN/Fcu9Y4n8CAhKPk4Ip4P+OnrPt14KNhmYd9ovWEDgsvn
         Ja4lLKliZDv9a0k9IpChpLzdVmhfeQgLdMBP0kfURKM26HwQ5lhs++awmyXzaysIWZMT
         WOUy2DGa2CPgmFcEvX9Xwk1Pqi1k01jaak7Gc45IHsdNfJNJ/CgaH7U16w4fHOmG0p3X
         +39Q==
X-Forwarded-Encrypted: i=1; AL+hErEecIs7hEsQIvi4l0oW4QeYze+a6K10nTTXc5DaCRdp5DNW7TbEsRw49V0qk8xotLTuyO+ivkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKxm8GBhcgLmZcsgI4POpaUtdqOjAUKCCctjtgwIbVJnEIIpLY
	aRJCsGw6krVVwONNGlcLhHCxOIioKYCyBwAE3XL+GVy6Mn4bLX4r+6UA
X-Gm-Gg: AZFdTZcqvoLfTkdPBoruDlWDTLJ0VwRIYZFZTMSTAny+PKgcxmz4fT3bUwtCBk1fo/0
	QVOJaausCjzeDGF5ILH3fj/ETok995ix4uvO3rL+dyHfNDxkTgHwNFNcA4dkEzsMitwjSnKDbcP
	A8TOnyDZtUsCQ6IcpJJJjnSO2Bp5L9ZrDvyFM/DMTy6l6jP9EMRD2dUK5VZkqLt6qO1S/XjSeQn
	9Y8+PBbv5ZDU+qVLpQUM0osD4o0p/lgjs4oR2OC1r2PaEXTG/E+hV6xa5lG77eT4aF2f+2cyUCR
	PezSVvxFhpoRhYVu9jk4C1nUkGCHsoPvwLeRqnx2Ak+chXCpwlsy8Ps/CAh29H1bPkU74QPz1fD
	VFSU8l2ebt42TkRvXZJvvvekdGWLcdrAr2oWjkxoHMg/jL1s6UBOc3n0VIJMxoG/p/yT7rq/etn
	LyOWu24V7Fru0Q/OXoS6QeaG0AOFNPtiu8OfAKhZa3bgjHvu3gPW0Mv39pKsfzTBHZ3k0paLHfk
	sex0JvCTtIS/t6AxVdCG/SMP4Q3KdaFuHOxLiIgRboktANxtvAfVsn02zzqvLOx66auORjDQ0Dj
	nCAGJTM5NqU5iyoKbIdsJj5Np+mOCESQQ1BwimTYj5Z05+G5xWL32NQ1eUMbwKDtFs6t+iCjdIw
	AsprBhc3rdx8oxJdOOo+COfhJF880t3qoQ9g0Xp631OJyiqilJhjPfZuFB+gPcDFFwtccd30RSQ
	05Z9XaUj+lWek8Kjb0LeV60L0=
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr376269655e9.2.1798619599859;
        Wed, 30 Dec 2026 00:33:19 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm843782205e9.5.2026.12.30.00.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:33:18 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Michael Uray <code@uray.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Wed, 30 Dec 2026 09:33:04 +0100
Message-Id: <20261230083304.1393-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179856777125.3973996.965430780445936474@uray.io>
References: <20261229141946.941129-1-nithibert@gmail.com> <179856777125.3973996.965430780445936474@uray.io>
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

Hi Michael,

Thank you for testing v5 on two kernels.

On the extra bytes after re-enabling RS485: when RS485 is disabled with
TIOCSRS485, uart_set_rs485_config() restores the modem control lines
with set_mctrl(port, port->mctrl). With the port open, RTS is set in
mctrl, so the direction GPIO goes high and stays high while RS485 is
disabled: the transceiver drives the bus. Enabling RS485 again drops it.
On my board I see exactly that (GPIO low, high after disabling, low
after enabling), but no extra bytes, even without tcflush() before the
requests: 300/300 with RS485 disabled and enabled every ten requests.
There, DE and /RE are tied together, so the receiver is off while the
driver is on. If /RE is tied low on your board, your receiver stays on
while DE toggles, and the edges on the bus may be read as one or two
bytes in front of the next reply. Could you check how /RE is wired, and
what the extra bytes are? A tcflush(TCIFLUSH) after enabling RS485
should remove them. Either way, this path does not depend on
UART_CAP_NOTEMT, so it should be the same without this series.

On the missed deadlines: I could not reproduce them here. With v5 on
6.12 at 9600 8N1, 3000 requests out of 3000 were answered within 180 ms
without tcflush(), write() took at most 0.2 ms and tcdrain() at most
29 ms, and 1000 out of 1000 with flash writes running in the background
(tcdrain() at most 27 ms). As your passive receiver saw the request and
the full reply on time, the direction line was released, and the time
was lost on the board before tcdrain() returned. Running the test with
chrt -f 50 would tell whether it is scheduling latency.

Thanks,
Nicolas

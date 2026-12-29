Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510441;
	b=vZS1WnmgJTB9KrVWWFhuXmEdyhUaxYprwWB+AM8PbzYh97JfnQquY0CtHwLeGI4Fspiv
	 45Ihz3brnfi+9BTAS6mE3fn7Ok1x7Id0yC9skMYmvtoljQP6xFxFU2JvQbfbfry6xKxmo
	 rpIOFx/gwqs1JGqxuTyA1O+Sg4YtYZOgBULJPah1rnbxTSO5lYCoj4/ajNIyDLZkSxAVn
	 wuNoTqagXvfsxFxJzmyKbqZk0A9Iv33uub2I4yrLYbNYO5G8JPOkACKzHxow21DgfgZ98
	 uiILom/WD0Bugk+X4bhNcr4ZKNLlw4PjULEkhKRErx+DI6A7Dygmr8u2+A0wRmADxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RHd5n8CIqZvWAFbllAmykR5YCKw9OOpRwmsMp2lOLow=;
	b=KMNBIXlMU44yy9d5dU9YYZaG8GTuxAiCcXPXR68aWpsu0a29CftlvhvK3XKHPguAribt
	 cTbFbnWSSfhsuIF/2ZVAxR8aboKYhjrTQAgQwNQdrTzxIkdMbQsDvP5q8xR9hKx1hTR5S
	 1qU1n9GICPqMmWqSjdhdAsNm05vBrqbRrVDx67jCQIG2wuIIORndCwEkUtYpKxfOmT4uS
	 lX545Ay1HRennC5GBx9XZZAiOQyzhw7sntx5mV3yNxNGUfH8lFtI87nMgpzQPzybOjJFN
	 pW5fS02v5hYOKUytZV5KQWy0bdHMQ+FyQii4NADu7mRp/CaLp40E+RdFUgHJZnTYLDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e87kf28w;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B470D606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B470D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e87kf28w
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8685a472b9bso1119400a34.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510440; x=1799115240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHd5n8CIqZvWAFbllAmykR5YCKw9OOpRwmsMp2lOLow=;
        b=e87kf28wlO73irPh3yprDKSaxWmAGGHgrcKcCVZHo6Qsyogq9JN7yeliG8VEk1/IvW
         1m0NOhmmcGNF3edovSst4hHGQ4bSaXeEBAubNZdkrhsceNwixL7RzPohwTLlJx0b2s1v
         yrFQ6V6NlX8xuDDAnjjET99rBauQmWaMrF/i9c0BYXlMIujAH6zfnxBJrN71eGl5KjbR
         Fqsw//QsQ7mUquI0lMRkrSx/NyrkBCfs3HuEF2wcRJi7pWBjdsDgwFJfF8xiXmrQz8Cz
         AcgDvSc8R13uHSbAqOvhUMs0tvSUCSCqGbraSdvM7B+GCNwHRBmmWvmLLaPIoQEI5egE
         Af5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510440; x=1799115240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHd5n8CIqZvWAFbllAmykR5YCKw9OOpRwmsMp2lOLow=;
        b=HZ09w4rMHfgchA+5LGCNseHnTOKnC+9tIogKsJzJ/DpwykjozD/CFCPEkhVsvqRnbb
         fIMmZf8TNQtZf7eL6Bog+4t25ZIoZZ49GwoSKmKhP9wWpYvoRDVgxs55ewtMQh6wA47z
         STJ+DOEaaRlkRAwML7IObOGbRNN3T37879AZYOlQwwlB3q7zSq+71anNIuwulQv7wvPt
         C618U1SELMuIa2a02DCDK9DVwSXLOS3tQQb7Vg2Hroq4e5EjMlsTbg1yjN+UCUl30hbt
         hwY20OilRbrLRsqIlVE/12gBwKyzVA5VwfXnNWGF2LQjEFfth5O0rSLL9Tu4DAJv7d21
         IAyg==
X-Gm-Message-State: AB4q+uFa+Cnu1eaJDMjOQPW8Y+QOcDkOTP2XsdGEVbWhUwnityoTLWsd
	1SP7G5y8fDEGHUzufl7gpAi8EzjbArjX4iHQyWQUf7m7Jn86HYtbrSfzhZyCdFyyW4lUfA==
X-Gm-Gg: AZFdTZekM85UwJpewDaCz9XLtgGrD8WRKViJnpESC6OrMNeaeI9ZcruXnMNqZJoAa7E
	eDOch7oDBRb3C0hDvloMvP4rV2PwvugjZj5rrlItj06UcMKwue+BgJ1Dd9omupbxJaWC61Cjqt4
	iRjGOTpmT81dZ9lE3npelKyiSgrQJbEbgFDePOSv7V7ZqJsTWZeuHyeA1ST7SK5l+2MH7bAoyrX
	cgRaRXr2JZK6YIEdh/lKkUHekzW1SvAgqe9PiZd19idZfEFRy+XzLZ6T5LYXjTwG/KUyZPRPSr8
	uE2i1EksuG7B7hGojIFzYYFdAxYvytxLED8JLkSj17xGEyzng0U2Cp3Hrtbv7LlRwVZgZptBYZW
	n7kPH7BagFD/r+Yse0ORE564+PUTJ8F0A3PY8pdA1gblxqFvM8epnJwZVJ8mvHIxl0RWy6nrE99
	Owog8R9T/PpPOvSsHbfZIcN/O2xh0+3M6RW11x2/UlmD5llTzFZFP7DYIDxHqwskZf/JhJ/F4f7
	axMuIWr4fyItDWhU4hkI9zI3HIdAqaJfMKgP6qJtuc60U7XJXiWfOwwgOhseVU8gpqzk0bXZG0Q
	Bo2k3moRHNEJT1936T8lrsWVFiYJeGlREZ9bQCjvy8E3xFjetkyUQJj+Jw6rm8PAB7IOcW9VDI3
	FupT/JD0IOMWsJhEkevrpDNLxkcuYDdgcdnVZMvKt1VeGFWFILX+SJsLo9cE/2jJiF60lN1RWDU
	5x+J8MJDMeyJ1T3GPwiDPlt0YJIADhMMDm975O38Y=
X-Received: by 2002:a05:6808:5088:b0:587:ee90:1984 with SMTP id 5614622812f47-589a2727fbbmr19527160b6e.21.1798510439721;
        Mon, 28 Dec 2026 18:13:59 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm15945986b6e.10.2026.12.28.18.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:13:59 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [7.4.y, 7.3.y] Please pick three ublk fixes
Date: Tue, 29 Dec 2026 10:13:43 +0800
Message-ID: <20261229021343.391232-1-tom.leiming@gmail.com>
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

Hi Greg and Sasha,

Please pick these mainline commits, in the order given.

For 7.4.y:

  6e20d7392e86ea14c6a3e20a83cce9c2220106ec
  ("ublk: don't wait for a completed flush data request in STOP_DEV")

  a302f0c1a03d626d07a5058f6493350ad47f563e
  ("ublk: don't skip a completed flush data request in ublk_cancel_cmd()")

For 7.3.y:

  7bf71ecab1c225d4f7d0717ec482638a03527be2
  ("ublk: refuse to go live after an io command was canceled")

  6e20d7392e86ea14c6a3e20a83cce9c2220106ec
  ("ublk: don't wait for a completed flush data request in STOP_DEV")

  a302f0c1a03d626d07a5058f6493350ad47f563e
  ("ublk: don't skip a completed flush data request in ublk_cancel_cmd()")

Why they are needed:

- Without 6e20d7392e86, stopping a recoverable ublk device during FUA
  writes can hang forever, if the device has a volatile cache but no FUA.

- Without a302f0c1a03d, killing the ublk server during such writes can
  hang forever too.

- Without 7bf71ecab1c2, a device can go live after its io commands were
  canceled, and then all of its I/O fails.

They all apply cleanly. On 7.3.11 I reproduced the STOP_DEV hang and the
I/O failure with the ublk selftests test_recover_06 and test_generic_18.
Both tests pass with the three commits applied.

If there is no further 7.3.y release, please just take the two for
7.4.y. I will send the 6.18.y backports after that.

Thanks,
Ming

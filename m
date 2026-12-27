Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332106;
	b=DMw1uzOh9W8wA+w3SU6KayOmmGk/383eoieCdHwBX99oMZ5NfKYa4xybISV/Kp8THUDM
	 h3eHWXKfUWzQuPEI9x/vLZESUkUs58WzAg97l5xkrkb9XWwqg1Y9RiYS1C9A2MWuWHZEI
	 k1xwpb9sFqXYdroYDe1keWP5uIyEjESLpe916X1M0HOEu6hvgOLE2TayRS7nyllZ7gV0V
	 h1dfXy5foD/HXQdEtppVFU4NzEDkLpC2pPmVQWO9TuGFHV+ybarod9QH2QR0k4QRZc2cG
	 R3a56yf8WUfCUflDnu2cEOWK9QLg3rRAoYrcqDXBe6IbpKCZ/7F3BWEAqlUZE6gg6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lg26QfwjS/Nit/5DqAY7v12RyGGulcHBeKl+0At0D6o=;
	b=kU8XS9lvuHLrhuVKDKQp4Iin/sQDNuQ90xTaZwrpe2ZYtRbA4jtuZ27h5v8UIALBHKxz
	 qfbtx0hDzQSgoPHqLOhJ4wkBDkB7d0nDRWHaW1YOeN1eM7yi+lAfuSNXIiuRVZPvBLaSA
	 LQhCDSK/Nj43R+xN64nnipb9M9lQnQuXQlGS3uJvOxlUih94gVS7Z2tmUvods7f6oSL/L
	 ZxmgWwz7P1yCb+vMeD7RXinMTARwMqX7IZOHGB9g624I5wSfW35U4I0BGi8n4SNq48GyY
	 72S5BUVzRURHGr6EJNetB5EgYye3aRKwg1VsnNqiKohU/bnn6pDKGeqEGyZ2zIRbOiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUBGmtz5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB11606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUBGmtz5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f157907a7dso675441f8f.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332104; x=1798936904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lg26QfwjS/Nit/5DqAY7v12RyGGulcHBeKl+0At0D6o=;
        b=yUBGmtz5hpkIGjHP6EKCtQthKBptIZONw4Jypl38xqEdZgEA0yVfnHhdkd5Ai1GoYh
         ZCKecVPjCqwXoiKigdFhZg55he2qEDGkxijOGYzWvH9NAeOg/st+Zp2+x+GeHGic8alX
         vnc3XT4poLj7ZTszo8mdFULv9ldmILxxo34cageQDSq30Ip8yWmv0tRr41xXT9E6kLyF
         hZUogLoOFbxIAoYlCvQFNQ07kBWARxI7Nt5s6iyzmMy3/4A8ot5yZfAL/1Za9TD4B7/Q
         FxKmRh95h4Bx+QyQJ3ZQzU3wYiN9D4ImCumOprr7uLivlNC8GRFy+n2Zcf47CWDEyeoY
         bARw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332104; x=1798936904;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lg26QfwjS/Nit/5DqAY7v12RyGGulcHBeKl+0At0D6o=;
        b=HICuwCCfZDRckMSYAjBdnsnYeN//LiR1jjc/vrCykB7QStnnRCYuE4wIlma51XJHQJ
         OHf3a608l7TKi3vNgRYbtvNCUsi0ciLIno6DCiWngyGWDdBvAV4+b5MSUBm4jne0/AxX
         dmGws2MF1lmlE43ggXIsB7W0cu7z9nrbwBZezN3ro5cZBvyHEwvdLN9q5AOQD41kjqUs
         qp7PwlvfEXwP5Y+FgUnlyvu6cVvuygIExB0if8qaHSsTX6kOtch5uZXToM4xTRW2Fk7a
         idJm++sRTUH/dQbhGMl280dorIoEPU9JIo7qfeNKkdR7SxHbIF3aaqPWCU6kmBF8lDek
         0yLQ==
X-Gm-Message-State: AB4q+uEsFevF9EJ4MvUi6cPN+7ieY8/opeGqBAwIMfVZFHN95wV52Ww3
	yYcb09Xz5XsaZzkhP9ScXBPVOLirgw3biGfuZT3hapTlyUq5GRNdNag6wLL5M/8CnEU=
X-Gm-Gg: AZFdTZdjUrP9S29QnqhPuv4O+TbsES8jqwLfhfzajonTewrF1SBHtu/cTwpJxeVKk8U
	KAryG3Qe7UyoHHWqlqwiQXh9GyRrLqQEbcR1CY55jNjQ7woSyfqRRG0kY5dXX4+Njem26Nc0ERA
	56+8Qrr9EaXXYzZIwNOUw1nFHq7iysg0WPXx0GC+AI/tUpoREAbN69DtgNbwEx1DbEQXPav9cdS
	dlJSco2DLnPX/pjRKlqPLPqs2aGOZwQPJIP/uf1rw8R/w6gSwM7wWhMo8iWG0QtuSDEgudfhpOl
	O93KIfmeBMmvIddMCnMjgKBLz4Jg0HxfqriwvFfSyGtCOsEHmygAVO6hUOCPbXtRhzp6rXkJtG5
	y10r6dYKumNvINvzmwIrscS5N6n7wOUsw8fpJm9zTZ7oGCSxvSCmWxZivzY6E9B7sfP4mTNqdrJ
	/3K7hzdYD0/tNlAepiG3ivU3/oJGKUVLOFwYfb8Z6GwzUAOZ3AAUD+gY1fH9sjUQD+/RG44x+10
	8WAxrV7IS+vOY1nOZJk885fpudOrNlvDCPZXpB1Bnmn8Kr0rFvW3FHmPgWznIN6RJ3Ck7Y1WZ3X
	o73Epn/hmZ2FTtz7dantoH3r5TQg+GTyYL/p2DwSyobWABroDU7223DjGwO5MumroGRJMDAIAwv
	k99NoYAph0tlvclrVwFl5duTtV5yT+TtqCRqm5e/oPaSVM9zBhmfQR1VTsInUcafRmRV0w5ngWm
	PsGg4O5RBWZGn4rWAP+eTIRjJaWob4Y6IlRSLOC+d5dDHu3WbhVTHByoSK0XXRTM0u2MyUSOmpB
	Y1J
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr229115565e9.15.1798332104262;
        Sat, 26 Dec 2026 16:41:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-bcec-8e5f-47e5-7dd6.ipv6.o2.cz. [2a00:1028:8388:a84e:bcec:8e5f:47e5:7dd6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm47375628f8f.21.2026.12.26.16.41.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 16:41:44 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	Rafael Beims <rafael.beims@toradex.com>,
	linux-wireless@vger.kernel.org
Subject: 6.12.y: wifi: mwifiex: enable host mlme on sdio W8997 chipsets
Date: Sun, 27 Dec 2026 01:41:43 +0100
Message-ID: <20261227004143.36619-1-pepe.schlehofer@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

please consider this commit for 6.12.y:

  659e43fd37e8 ("wifi: mwifiex: enable host mlme on sdio W8997 chipsets")

Without it the 88W8997 on SDIO has no WPA3 in 6.12, neither as a client
nor as an access point. The driver has had the code for it since 6.12,
but only the IW416 has it enabled there. The commit changes one line and
applies cleanly to 6.12.123.

The later fixes for host MLME are already in 6.12.y (d51cafee5d5f,
1bc55db2d347 and 25c45a2075cc), and 6.18.y and newer have the commit from
mainline. If the firmware does not have key API v2, the driver keeps host
MLME disabled.

A Turris MOX user tested WPA3 access points on two of these routers, with
the driver from 6.12.96 and only this change [1].

The commit also moves client mode on this chip to host MLME, so it
affects WPA2 networks too. Two series with more fixes for host MLME are
on the list and not merged yet [2][3]. Brian, Francesco, Rafael, are you
fine with this commit in 6.12.y now, or should it wait for them?

[1] https://forum.turris.cz/t/turris-mox-unresolved-issues/12571/34
[2] https://lore.kernel.org/linux-wireless/20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com/
[3] https://lore.kernel.org/linux-wireless/20261221074510.27297-1-antoine.pichot@gmail.com/

Thanks,
Josef

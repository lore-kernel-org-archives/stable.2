Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544140;
	b=jEk73QMeVH8e3Lr2TPVDuepBAfLm0zijbC4XZh7w0t+H67gqFwT8njM7fUtP7fLGvyez
	 zARjAtXZKPW1Ot9qNDToMyDYPLlKqYTPej6xtS2RQcexwC5qHRrLsCDCWww9TEFi67NYr
	 tZk0TrXPRbX+/LHuS2nQKIA82VWB1e161Cn3IuI8j838Fb4gi9TbfoH3fiWRccvBdj13K
	 AgqAVUsnyzLK9xM8VgEojcOTKLWoVgN5VvFNeb3szhtygp0Xxd7IlgRCuGUQxKkHd+Gau
	 G0ttNcclTucciLRdGYuQ+FqSzHoukGlf0Z7QiX1tlHTxfiPIz0QMnVXj40Nn1pO3NTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zxYCJSptGp/WXFvzOtSRTZFZNWjw9S9/clEVirW1JLA=;
	b=qNJiLkCR4/eY2cWUC5XKemwdRVzPRWl2IWjOKcoOdFSOKgkxhgVJi7ERIHkDms9R+AVy
	 uiwf/c/QB7uBfV3vgnD8+CGjNkJ1g6MOHfNL4CQWZ8txTE7iiS/GZQT52qEU33w9smsaU
	 8ZIhe518khZJF5WTR+sOHwmFi7Ns7YhvosdR0KT6HUOTMUwc5E9IKZBTEd8heWpvYo4y3
	 P9yZO02IxTzH9oxztEOEpL359NJSBF/3klnxwAeozuiwE8q7C72au0M1tucWA+hbT6iF0
	 fTmUgk2CDE6g068OfxfN2j9W/NX0xDUEfPYu6Tf78Mu6zxzE9c5cAJ42MbkDhExIdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQxnO8n4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58B9606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 08:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQxnO8n4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so17590045e9.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 00:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796544138; x=1797148938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxYCJSptGp/WXFvzOtSRTZFZNWjw9S9/clEVirW1JLA=;
        b=aQxnO8n4SDx69aggz9L7p2Po8SCwodcuqZjMHP56utrqTrljy/mbs//zZzlMtOX9S5
         S4FnqsXdcFO+9PRNoC5VkGjODkjpjR59R9wC4HfM1nq+GMrZ3hi/MTjNfAVmaT4FhOVy
         ofow3bD7nXRyYDIfnilE//ye7TdZB+QQCpbCfu7JN0h5/tUGMRNwLksKSHVvI7W0N4He
         Q2pJ5N60tumTMpXr5tLc+gsfQAvklY0n/mWt0ERTUla5m3CPOMn4YSPaeNwmqWVgePPa
         SnuuwNrmV80azTn+28NB4QyGZK+eZxpOeIamf7aGaDJpIqUJrCQuj751RTiUuLXA2H9c
         2KJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544138; x=1797148938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxYCJSptGp/WXFvzOtSRTZFZNWjw9S9/clEVirW1JLA=;
        b=HSOdKep3cGcrBtPNX4uaRz39R5oaOhFkcsaM0izby1deKm+6MmYPL++0nBvgFcQtMD
         sVzH14nqBHWTchExx0EZmb/+hq1Oqyj15rdMzhRGA7UGOQ+mBU1sua07EPWHZGTAmNAC
         GI/g4Uyw/kbZ5SZhSdTaHLrG2GenBLeAaOr54+rqUezy7epwKwOqd8YTx9etCR8F/sFA
         9YWkRGCy5V6Hi7V+uv+KjhqPRe5O01J9p8WR1yDYR6CHW6RyOT0fMwT0j5JCxhZgAgdA
         EFiDbyzCe7GM8rcrmcHHkoEIDRaxyJBeXngHmwc7uyYfyyB0+CHGHNefqPMnUSvXinIQ
         DErw==
X-Gm-Message-State: APuU4Z8Q3WbpmP+E48xhuIUaEF0GM6QU/P1iyqqL/IyG9sqB/TCMKQRw
	mYuE3FCioQY9I05OXCzHgwoTVP/JWQhEme8NVgGxkp6qMyeDI20Wag36LSx4gaPF
X-Gm-Gg: AZFdTZeDKIJLxDcz4quePR5zw5KAXyMhz70tqYmI0NURlpsovZdhvMvMgE0jk+SWjiw
	/+L0jNLrJRKbqyWpNpIg68bIecmGqoTjYEfPNitgZhxRIGwnnQaKjlsghMJTcoXa8Lt0zvYPdYg
	20VTJ4QiNalHwY7hh6hq61u3anK/YZHz5Y1s0q0UaWppjuGOkQNksBJFajQtboiGPUV+6lGEsY+
	vtW6Tv7YX6wBfhaQ9FvG8tICHEhlAAoxJUTKEDvcEeMneL45tJtYK81wJPDcXJn0IJJlZA/qpHF
	US/Xx0aYbnGmQ3JsbQVaI/UKkGsHCrKuzVbs34rfS4ETM4tAx9eAmlNp80TVxzqHGvQNgLtOP/p
	EvGIE2HddWs5cL+Vn/YKU7ML2vE0VNX32QuPiEkWn8zCad1dmCpLQLfQcR+lg1G6kBI3ZIQdzr8
	nNyULPgWwT4ojPINPRsiQ2zzXs2u7lNEcrn5KNZpXrcINn3OVQ6H7xCBVetu3a60nPsXfeuvt5m
	uuFvedcFaBSCe34lKu4H31e3VouOs4R0HnmjIRWxclpUjV4XCf6367UAT3a3K1wMckj120Qx77i
	8TmhpyvlDhjGDNrn/4yo+FNiUuyY06DyvGM/hsbEENk358V0i6LYuFVItbf0rp85f0Rz1CrUyp/
	mJEDiBhHqwOvKwUAsUKQn0oD4WhlI0wOAEV4rfo6bIkzU6Y5Fvo7jpdr7lzlT0PJKxDSYXHVVP8
	8Gsh5RI6Ots89PJ1bKJxgbUoXOvmOnTWiMPoYZ+xE+pEdefT71Hq66fg==
X-Received: by 2002:a05:600c:1f8d:b0:4bb:f0eb:cfe with SMTP id 5b1f17b1804b1-4bbf0eb0d1cmr96094015e9.29.1796544137754;
        Sun, 06 Dec 2026 00:02:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-2d0b-e46f-9c83-5136.ipv6.o2.cz. [2a00:1028:8388:a84e:2d0b:e46f:9c83:5136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm167029245e9.13.2026.12.06.00.02.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:02:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: Please apply four rtw88 commits to 6.18.y
Date: Sun,  6 Dec 2026 09:02:16 +0100
Message-ID: <20261206080216.41371-1-pepe.schlehofer@gmail.com>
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

Hi,

please consider these four commits, in this order, for the 6.18.y stable
tree:

  bf14367719fa ("wifi: rtw88: validate RX rate to prevent out-of-bound")
  aa7d92e83811 ("wifi: rtw88: Add more validation for the RX descriptor")
  658e3c836969 ("wifi: rtw88: coex: Ignore BT info byte 5 from RTL8821A")
  8adb609f645b ("wifi: rtw88: Add BUFFALO WI-U3-866DHP to the USB ID list")

They are in mainline since 7.1, 7.2, 7.1 and 6.19. The second one
needs the first to apply. All four apply to v6.18.66 in this order with
offsets only, and rtw88 builds without a warning (arm64 defconfig with
every rtw88 driver enabled, W=1). This is build-tested only.

Some RTL8821CE cards return bursts of garbage RX data
(https://bugzilla.kernel.org/show_bug.cgi?id=221286). 6.18.y passes it
on to mac80211 and to the C2H handler, which gives the "Rate marked as
a VHT rate but data is invalid" WARN in ieee80211_rx_list(). The NULL
pointer crash from that report is already fixed in 6.18.53 by
d5e6f353ce1e. Together the first two commits drop such frames.

The third fixes Bluetooth audio dropouts on RTL8821AU, which 6.18
supports. The last one adds a device ID.

AUTOSEL picked the first and the third for 7.0-6.18 in April, but they
did not make it into a release.

I only ask for 6.18.y. RTL8821A support starts with 6.13, and the two RX
patches would need a real backport for 6.12 and older. I noticed the gap
because OpenWrt 25.12 takes its wireless drivers from 6.18.y through
backports.

Thanks,
Josef

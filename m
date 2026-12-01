Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093514;
	b=A3kdoStgb+BXeXMYmRsFjKJF4qifnFTmAfp1kNf1412s1ds3p/YPyVgvcW0MJTDZCKtV
	 RrMvWA7LEKPCVtela28XgnvJ9kiY3qOEwaig7WvFLafY5O/xhMdftBXAnEYTwesG8wQfM
	 8cIbhyV3k+OQ9I7g8DK3f8d1aahEIzFOtRRR/2zIuhivl4Qvf5DdWptETB5oYzruwZb0v
	 ab+WQhP2F09foavmk41tlfteNXTWbo556RQCMikAvSgdYVoescyuLqDbmYFeFfusAV3//
	 sQ8QMYR0DMA0s1ZAdtdf2/l/7jsMILa11mRUruvU1FUZm6rqS9S5L+2jZ79pNv/Jf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
	b=Ow7vktvOENSSbzmmXr/X2wGR59axXVVZbH1GkbnbzDtK/Lw5nMimaX4TWKnRF1nUFEQO
	 3eDaF+MMdJHbA5D58nKT7QewSBpCUinuaaaRKvaodiZAt9Xx6FbFR3mAWBlNzuoShCkIm
	 FOxwlZYk+LvGTUYZOnA1CrUigTYGwnFxlZZMCy28dtv++25G0/WdjUrPAMVDJWz9iOLzS
	 +2MVFcRqiqMBcjDRZdKuG+kM1BkAoC3ZbGjhl3k+u1Vo1PpBpP0+m8mi4HvU2x+Zuqb+I
	 4qpfyfwejTOKu5DYZP6cE/4L9DFXnnL5qkrJl33Pdt5/AIecclKTqnrz/saz2dCPTPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QMRSvfQ8;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1C8606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QMRSvfQ8
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id D55F73F2C4
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796093511;
	bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=QMRSvfQ8VJ834/EGQN2SKK6slaEkqFDoWQOaY3rsUjvaF9qRCDS3cFjjd/c60vRJ6
	 ag6HZA5Lqkw8g/IJwFm3iatDg8txDLyI15gS7fO4SNL5HcmzGUkmib+c3K9FdFf8Zg
	 kSe3KYxu0sUNOaEoBt98uvIpbnU2V7EdVMomZXXpJaYiwOzPFdn6SQZ0PYiXBakoAJ
	 AlyNgghdQs/BQKkdnUaLT3ZsATcq6Dq2w6mSTSm6JWSsiaoNA1LyBB2JsC2O7o7lkO
	 ENv7soudq4UD+n3yOCFjwt1UZCgXWomF4EZsgXAGKVq0jgGRAij6Ymj+tyYIbaz6LJ
	 wsZuMovgzk1TpQbnRNHvdgFRuR+wyq8fyW+KilO4aF7ZdmHsmtnInQjCAFux5lA9+w
	 X0iF6MwTCL7z9WGFTrh6JN20V/cr3CFftSpGGyw4gVN4hmAxdYMwLF4bFPenXIKT5a
	 8g7J0JQGfLcPTVwbnlZ4GFFYTk+S1j2oeH54c6psG4H6oeBAudqfTLvCQSpvnCJ7yM
	 FAG3QepBvN1JI/XPZsGAOPXQFqXajAcV59qhgKdSzbSFmblEbEn1J713EudozGZm/m
	 3VAiiFz+tSt17G5NORQ3aCQrXX4GXYnBnOsdVbQZe5dTxZtH7iheE4XPR1DRpTQfKr
	 fzcsYtD0JIYMaZeBh7pGHbMg=
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bd9c977081so668490b3a.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:51:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093510; x=1796698310;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jwpAu1pqIcNq56a/EXP/iZq1drYqTSaR/x/muRdV848=;
        b=kFgWuo1yFaQ65TGkzoTolMIa2RWTtgoIxJxucKvsRGc8BOPRm/XFCfzWpH+M3xu/xy
         v385BNcuZcCoDJFIZjr5a21yXzQu8AGv0Qceha9pn9uPgCDKpjpUm5WvVHpRmyfh92YP
         Vt7S/X0AkaKfjC78ARnrHf7kgejUjMNHgS9qNr9kR++UfWU9i8/hSuUIVytjCruiSlnf
         r1WZHHdPzgYr7/xEVM3/o6nOPjL3HdgbA9U2t1lsb4redh3ywrbZk9F5RmF1BO+6rjuX
         qJk65Lo8ezGNOBKKeKAp5JClzO7KRrMKcOI1jaSD6MyQateRYWZoG5evK/BP0r1rOmmB
         4A3Q==
X-Forwarded-Encrypted: i=1; AL+hErEYoxG7dj7IANMU8XARs63rFMA/DiAFejXD78Ar8EFjT88QSF+3CaFFQ5vQaz9uSAD/goe/eEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S5DuToPL8a6NSMMo3NwXC6ndBk4Vl/VMrrxDSiqi+FmVqDC6a
	WWTddQwxyo6fELVvvQwhwaMcfTJCJEfxYOSqkqvUqtmsD4iWe+lQAJC8fQvBIursVl0pvNrFMMJ
	NJb6mdAllApv5SKQAybJJRmPfriXYjv+scJhEHWJKdI+0cF/CJZm+lDrgn3GkAeNl8fH1ljwd8g
	==
X-Gm-Gg: AZFdTZdcFigj0B/hL7ZQ1vGYIo2tAdyO8ENPatW3TIlpLBZd4NOHspDjgvlbdoDUqyN
	WV5/vN5KveMFoqFjURKTSsaraVXtfKd8/znuay3V2xsfUUckN0HzalXcgVP+M/58XGXybUtDze7
	NI/8nukdh6XFaW4mVW1TD3/xHZ0n6jHKdcNS5paCyo8nfFdPjvHHVJj2cEsEUUilft9gAzfMXYj
	ns57IlicHyaG+xUf7karZW6fn87QszeYh2F+jx5bjos3S+pvaf3bROQBwrb1LiZvm31T593cAK6
	tUyeqVPJZiPY/kTol2Ckin/ghJutaEg43h3IPE9zEJg53ZrTrwnnXIr6pHuAENYzV1XWbLvaDAC
	gApFEf2y/HaiFRDa505yvLG2cixrvGNuj4NpxFYPEX23bM78u+5qoDEr8mgYGEaFrfqfad6eBcq
	WynoomcVsR4j80AfkqNdaQ3wxQUimhzQtVHcZNvwhYWBE7OtxcD7okjKJxBch3pAeAXF9lIZ/lD
	kxwoFmVohzzJrutLC3xZPG5scRmuPizESvGzJZJZpkJFVceEgIHiWXyR5RSyaqwynk/8ieWG1Y=
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr586039835ad.1.1796093509859;
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr586039535ad.1.1796093509508;
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-1baa-88e6-1509-5771.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:1baa:88e6:1509:5771])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f06c02a92esm155076765ad.40.2026.11.30.18.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:51:49 -0800 (PST)
Date: Tue, 1 Dec 2026 10:51:47 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Daniel Baker <dan@djacu.dev>
Cc: chandrashekar.devegowda@intel.com, kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com, marcel@holtmann.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] Bluetooth: btintel_pcie: guard debug dump before hdev
 setup
Message-ID: <aw42Q0adEhZIrCAl@an-XPS-15-9520>
References: <20261013125241.1230408-1-an.wu@canonical.com>
 <20261130030710.1124364-1-dan@djacu.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130030710.1124364-1-dan@djacu.dev>

Hi Daniel
    Thanks for the thorough testing, much appreciated.

BR
    An

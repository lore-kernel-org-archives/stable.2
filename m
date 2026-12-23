Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015540;
	b=ZOv+D/BlT9fXV3Fn0GXweGA/6YMZ3ZFDhx7TKo0ioCEXUjiz71l7809LW7S5XHbwiC6P
	 TU/hDlN+5StDFnZRonF2A8zrR7ciWCnKaWSeas0zCZeK1TS6GM90JRBv7xIFhBG/DKdaM
	 +A0m+9gor+suIfQR78RYbsGAOyE09CPn8I4S6bo3UbRhcQrv3QKs8LW4lotyvqQprr6Ni
	 Y7BLTkEg30cmfaucJgkHg+M+Aiflt3GcWOn/iAxRTzXgrJYnHAff7YTJngyaIB37mjXDz
	 HXLiOM4BEIdgjvvRYMI5f/BPHJs9Q9hsimOhO9RU136MbG4G6slt70+HODvpk0UYfxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015540;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z9+bCbNcJQHjB0neV4xHf1E4BU+VaVO8BYau4wzjS7Q=;
	b=clu3iojhH1dVlkPN8K+/pBr3DlE8hOi/mMPkbAaZ0IxlSAA4sqNtcdd6RFbRdRUHE0YA
	 i3Jajnq1hKz3iRWCLIbnolYHRHXSgIm1jwyzlOHrXy/jSIbaG1YCnEOIeXLZh4z6luh8e
	 EhLpgU/SJcIyuZJVMGNkWHVwrux6FOEblOOTtXwnTyoFPl0peuVgy+IxlWN2eZbs88k1J
	 8n0bHfq0iHOo3eTKTRBm82BULC2hJj9kJjr5/v+zuqgpDfKhZx/BtVh5Aq/rnPCQxGQIL
	 X7loRewOKWka3x6exS8FXx336l8lvGLjQdRAY2C3nnwqQdLknVENI6VVYtHmj5b1iZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Yp1XZanu;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA77606A31A;
	Wed, 23 Dec 2026 08:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Yp1XZanu
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:f043:7ab6:32e9:2cc3])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 9A9166013B;
	Wed, 23 Dec 2026 09:45:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1798015538;
	bh=q1zEIxJpdLGiHvRACVcTzWWb3Vq4y/fui/kF7pgIBI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Yp1XZanuKLJQKTyD9/WReK2yZKsSaIPIH8IlORxDr6CrfpphD+w8RmrWZXJwAURVn
	 Dds/VB5soGuNPHIQEGlh5DfTUHcO0e3dBx8mQF4OBRAX9FVpoyCmkSh4d1oegqJ7YN
	 vaSORPwuXBMKLW8EBh8T7FQrQclfZVGX3+uyXSiBwDgIre+5jPbZvQsnBIG9cwVdyT
	 mU9ej/kWKIY6XJ7P2FPCD50MrsJy0VXotNOKTVqysguqhGOYfkxCVZj5CcpVH3Wrgq
	 VHPLG/vNK5aYp4Ro2Mz+wScybTASVx9zCZ7+4yAgWNdbEJVVUFwBg352ad0CvV3MNt
	 OpIuwJDN4ZPkA==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>,
	Wolfgang Grandegger <wg@grandegger.com>,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	Dan Carpenter <error27@gmail.com>,
	Lukas Magel <lukas.magel@posteo.net>,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristmd@gmail.com>,
	Tristan Madani <tristan@talencesecurity.com>,
	=?UTF-8?q?Stefan=20G=C3=BCnther?= <stefangun@pm.me>,
	Joas Antonio dos Santos <joasantonio108@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v12 00/15] can: peak_usb: fixes and input validation hardening
Date: Wed, 23 Dec 2026 09:44:14 +0100
Message-ID: <20261223084415.23738-5-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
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

Hi Marc,

Sashiko and the netdev AI bot have both reviewed v12, and I've answered
all their reports in the patch threads. No code change is needed: the
remaining points are either repeats already answered on v11, or issues
that predate the series and will be addressed in separate patches.

Only two commit messages need fixing:

1) 07/15 "can: peak_usb: reject records for unset channels in PCAN-USB
   Pro": the prerequisite patch is earlier in the series, not later, and
   it is 05/15, not 08/15, that stops RX before dev_free() on disconnect
   [1].

   In the paragraph on a standalone backport, replace:

     "harden channel handling in PCAN-USB FD", later in this series,
     closes it by stopping the RX URBs of all the channels before
     dev_free().

   with:

     "harden channel handling in PCAN-USB FD", earlier in this series,
     closes it by stopping the RX URBs of all the channels before
     dev_free(), on probe failure as on disconnect.

   In the next paragraph, replace:

     (and so can be opened) only after every channel has been set up, and
     peak_usb_disconnect() poisons the RX URBs of all the channels before
     dev_free() clears any slot.

   with:

     (and so can be opened) only after every channel has been set up.

   and add to the tags:

     Link: https://lore.kernel.org/r/sashiko-outbox-275456@kernel.org

2) 05/15 "can: peak_usb: harden channel handling in PCAN-USB FD": it
   carries a Fixes: tag but relies on 04/15, which should be said [2].
   Add before the tags:

     This patch depends on the previous one, "replace open-coded bitmask
     operations with bitops", which turns the PCAN_USB_STATE_* flags into
     bit numbers for set_bit(), clear_bit() and test_bit(): a backport
     needs both patches.

Would you prefer a v13 with only these two changes, or to fix them
yourself when applying the series? Either is fine with me.

[1] https://lore.kernel.org/r/sashiko-outbox-275456@kernel.org
[2] https://lore.kernel.org/r/179765422900.3144.7385708276606322830@kernel.org

Thanks,
Stéphane

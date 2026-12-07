Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652599;
	b=ntvgY85hR9ZbuyYuEA3l+P1gx9W5uYzAyA1jtIhVjrpij2dnW4g1UT+POzyV4teA1UOp
	 yWuvyK78/9poVyAqGPhFDOwi79RrejlqgDfLDJPm8HHnUJxe+qRJr9SigzT1gk5SR0Kz2
	 dRk5iLwAf4CA/gZe5fqP16lbeqIhOkKYKHEK6CbsSMZyc+wJl9fhcTFVzKD1GF9jjkIKC
	 /7Cz4Sdm62ybzj4IM8HEf8x80tbqvpbnoU+z6W9X4NrDIbF5onTuUerOxC9mzAEZXCdbH
	 mt8Ka92N716RFFZ43Ujr1a8sqI1qL1W8BcBMAILEOzSAHZUIxwE2I7tyNKetzuZoiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1pDwZjyVxlzFzv0Kb27SbNXIh8RIYNu9ucjoi7pQtbc=;
	b=jlD9752D9Ycd68Wcbf+owQqWDwpHurhXBJNgobgAj8QCmO8SiQHqrjhgvlmqgHdAsmCB
	 YZeUMmZjpPScsmvnbDUh6UiAfqTKkGRN6kmpOVoeK5u5b7As6M1KYdYcKvju9wwoW/MRY
	 F3ByCRTLWCEH9Hk2pPBoIxgal1By0YUjKMtenCbF3Ew/Y98ya4X39ns1480q8w4I3OYS8
	 wnZn1DdqVyd4o+B6DqmoZwRLEFQ4hxGSA9/jxw/e84Jtfv3d5Y5QY/n/+k1w9Rcj26Kpo
	 HTrkgDFo73rmEt2uEz9WFh3j71obKPVyQ/9+SDaZn3Wg6/ObphaHEaXFCNdixqCH2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaHexnVH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1083606A682
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1083606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaHexnVH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so2245349f8f.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652597; x=1797257397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pDwZjyVxlzFzv0Kb27SbNXIh8RIYNu9ucjoi7pQtbc=;
        b=EaHexnVHu+33A8xkO0ULA9H0GiwCVFZNPH+eZud70MHbEsWqhbuI/RW0DABIUcqZo/
         am2rMlF+CU2d2M4EuoH5RvmW+gFKB0kVRmHgeqSMkc5nIQNJZLfCDbcptSH4Gowr7I4U
         HVKP5k/xtDESO0WgOerdnaTYhYRfrLazzi95W14ETmrubY0ys7N1H6giT6Uk3WTvTqeR
         26VpkT5iluE4PLWgnaKkc3SueLumayiDKxBVCC2EYs2QMvIFsNnIy5s55U/Io5WxowsQ
         SfmD1Cinep1EOMS/Cev4ZjuUcFnJ80M3RRSHvSGsDyvGJ1NbH0h5zfP0BuzhTnWStFON
         +IFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652597; x=1797257397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pDwZjyVxlzFzv0Kb27SbNXIh8RIYNu9ucjoi7pQtbc=;
        b=x5SDVApS70NVsK+K3TmLoBtjlpmiilEfOBt4Crsf1A5YoqVzqBCB/lQdsFbcYcewnu
         NqtQyvj2Nusrqo8/V1tt/GZA/M4bhYiIrDUDyZ44KhZ9IC4nX7UlZC1xJjXlH2vJ7tFj
         OktszGgJRLwEo4xY9viyzI0sdjR1lio7AbKeKpwCyyFGswHO/N0BQ5/4BGy8j0ruPkB+
         b3QN64e5vjm/7Jv58cniMpc+3Ra68f/GbLEz+/aD8Bo1xNWvPUlESymyfcI2whbKF25P
         Amyy9KLKSxbt1DKZoLTe+nal5dpTL2vhqIclzwZsFcHpSSoURc2O8GAKOqFaH2YRaBuL
         lCGw==
X-Forwarded-Encrypted: i=1; AL+hErGLYYyRUINGF2vLIGF09eixQMi/3gSFAWTAdq3PD2JZE6Y2NnqsIrqQ/0k9riwML58mchEZYlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEILi4Jbe71Roeo4wQE97EtacROwStLoN4FYiHNyNIDJ2m807P7
	9wZMdQLpi17LDiXaBIfBoLTDaY2BmHNom0sVKkySxydqJ0K/SnjBgUWS
X-Gm-Gg: AZFdTZerdsS+6TP6TC9vZI0ELXAHFSanKl/zmlVO6uH0cgk6+4ztOTE4TZOpMltgPxY
	E52WsOucAy7yn9vqj1fnaVzrHZM1Cn78cKUA2Wh0bJ0KBC5ME4b9K0CIhSsIxozimc9WhRb9Om5
	zqKff1jzd45xDiFNyV8kwu/f+rklelNJpLEZfwRrGC76P/g7sy4ZbI/VsmL6Xf4o2R+xoceySF8
	6SwFGY7Nt9Ibexyz8YLjxLr+Q/artX9uTqLofGu7QpRYKOoXsCVlT63+ADX4D4LhFSDl/gVd174
	pidWTwjtmkwGtY01n4uWZ/PEGcHxkbdoOAIr5ZUwmJ/cgqsFbGu42PSO/QXnka9t5inty+WWkmX
	hYdt4uSsRV6P1Eemy/nxveS/psDmvmQ59rgIsPGO+Ynv2+4vUHyU2O9LV//RM5ZqMFOgT5A7Cqp
	KTuz2ZPe95OHx4MfpCDKBWAnn9Y4P5X5TVaYB4tw8nuFNBIEQKJbtf6VEMwj4W9Ix9LxJrVnlq5
	r8fY2l+ycZdVry0oaiA7yFZJFsLokXO3Nvb/lM2MigWQbPeb4Xvwh3S6gQ2JNzMg7LaAphGNl27
	vdbZvXX2aLwPmzS3CPEF7pPotK8AkFK2N8A=
X-Received: by 2002:a05:6000:29c6:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4d1e9c15164mr16099356f8f.36.1796652597108;
        Mon, 07 Dec 2026 06:09:57 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm26865163f8f.57.2026.12.07.06.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:09:56 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Kalle Valo <kvalo@kernel.org>,
	Navid Emamdoost <navid.emamdoost@gmail.com>,
	Qiujun Huang <hqjagain@gmail.com>,
	linux-wireless@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] wifi: ath9k: fix memory leak in ath9k_wmi_cmd() again
Date: Mon,  7 Dec 2026 15:09:55 +0100
Message-ID: <20261207140955.3570885-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <db330161-a4cc-49a6-8bac-9ffbb2203219@yandex.ru>
References: 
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

Tested on an AR9271 with WMI commands sent to the bulk TX pipe, as a
device can request in its connect response: hif_usb_send_tx() drops
them without sending or freeing, and kmemleak reports the skbs from
ath9k_wmi_cmd(). With your change both are gone, and the real device
(AP, station, power save, CSA, scan, unbind) behaves as before.

Tested-by: Mehmet Fide <mehmet.fide@gmail.com>

Mehmet

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667373;
	b=FoM36iOFFQAUFFn2AA4MsO/7SkBEuxONd+VPrLKW3vLc2/q8NvBeldQD+fD4UwWvQfry
	 Dk8OY7gSKnpW5cx1en+mglPhmAYmNA2sHAcCfmTf20atfRB1AEjXEXjK/G04/a/ouB2up
	 em+FzBy9NZZSZ40FGS3plQDPGeR4qSDuQKfTcelYo9eHoDsaZc96IwaQMlWriP9XS4BuC
	 AcxsWkFRK1s95GlZ4K0VymjWhyvxk9tC3E7Hr9nx70P0OuR/NpDjFyOFPp3uWzmjtgfMm
	 f57rwIJBQsRgqDFGNqsVJB/mkV1araE2634ion5cTimwCW6IHDekSGdczav9ErlI3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
	b=cRMDF+a15y7wAyCydh6hzqB61gSx7AR7BvnIWw9guxmKLqEnMe7anN4+PSi4/cP914yz
	 mFQ+PkgHtWVQAewlNZzq3FoNup7sB2HgtTOaTdjvgVWV94W3ec6vwRPWa1/5zImIVINQu
	 KbVLXlAifm2THzxcmMDFrj+okRiAnRWdWSGHOOFxBiY4I6ooS/qpXWbl0A5sBA3TqvGl7
	 U1ySBluBUgDZ+ZL6yG5O+TF9aHcMqjSSNLjocWG0i+AgvhvBLvZ/Gi/N0bnrxobxawrD6
	 5bX2/8PDNlw/BooRC/IySpHWmFRGtiI9kDu4My810TpX4pwPNvm6WteKYvOOyfLpfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvcmHkaq;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00955606A334
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00955606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvcmHkaq
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so4753300eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667372; x=1797272172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=DvcmHkaqjODjHMv0mNX4endHSMxkeFLYfEwiLEtO5K/mN8I7L29QATRox/HTQAerhO
         iUrYPmPYMqdtna9XV6maDYVzPGyTImt330SGArcEU8l59l8wpESZYFoUs/aIFrHIrRW/
         /nJ5t36Jp505lY1W3OwATNb0iHunRcNZ+SCPaRRgwJy/23biHtjqBoBEoz+3eYZvKQcK
         wCmfPqLIIapcN/tGWSZwSYBSbS3u4dbUJOaxNFwfk2ASbU7+4Ad/1dgK+iL82wp8CwZ1
         0XU7R4Qq9YN62vLlgNrAc6y34JvHT+gNF65S4MmPJB0J32v0TVmwf+VWNpDuwTSjYxbt
         Rjyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667372; x=1797272172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=Q4XNbfhhymMttydSs3veXc4rRQDMjcO4aMd+YiBYbUbU4jxaygHTRYm5YrKf9dC28w
         YCon/GeFTK891p2uz7se8mq/Qa1jyOWsFAZS+WrAHHNb29wY5rcBy0g3r/2DEyKLibDi
         PHpCzNMAML++HJZ4W+6CubfbkhEtintA1h4fw/C3OujJXtpFIXdW6u4ooXl9n6MM4o7n
         QKIiY5xM7oMG71laiH+qpz5b9I9bIpAJkKGfREmkqswLMk9RseyVDhxLBQBFpyKOn8N0
         R2N5TR7R6hy7F0Sv+J+MNGOn3KPxZkFy+hRrw5figlsmtp6xL7WWuNGq8aSvMxID4sIO
         KcuQ==
X-Forwarded-Encrypted: i=1; AL+hErG5mLi84pJFNbhoRPoUNUXJjINAQfOGiokjQCnCWd+sZBnxS25MmCq5VTJwdXB4wQBiuyOCdN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVnBUO+YHfxJ3csYSEpmBzFApLyJVuroxoLnnR2J9sAPlZWG5R
	REIwz99QVBzqJftftaOqXtRSL0W7ykPsovTL6FrWHbI9qMnNCG6Mta6g
X-Gm-Gg: AZFdTZfWpGGev6gUbmlZKQIUhpPkt0i4LV8Wp/Qbcv5HVi+QEw5+iMaOHkEKyFf5cP3
	Gvu+aeGMKKTATIvllBb3PeL7Q6LFobsvFcOsV7JaCe0ptPyq9B8LLt9zy8mhvTpZLEgoRdrL1rh
	GUTUAz/40yx6BilwEB+xwJc9PWOUMXtFiK43HjJy6mVSGdS7+Feljc/RQjy6OilukdgB3VKZl0n
	hvxOvfTJPqaI9+Ss58gCJmYKiT94kBkB3hTc9nULMGIRJQCqn0jan7QIIGGODIFKTH63s6Jof8J
	PYqXghb1+GDhFz6DPIEOwOSTKHoc4oJFzSJ+eZeGfVWGhDgER7PZyXwn6MzUWmHjsHGCsqLeXBJ
	itRhazd/u1DkpvuY5KRfsWYRYqdI4/jUb6WV24ln6Dm9t+D8l82G8Guml1VZbVWAeeZHXCrZKuU
	yemJKxcq708jOtj7NqWpsYQ7FhTLQNvTVfKWH1EUBXcFZjiecHDh0lUbILt6Xw2vp3Et3XLpmwt
	DbK/IwQu0rG2K3ombUIGgHK36hfPugYGYmP7IaaqLuE+kpugri51dzunsWrPx3V9n04LqaiAzA7
	4pVVd8xuhqC8dXxansTvrVW/wyqgj128C3hQM0zR1czvcKZjlSX/fxGpj1dDVhjz88c=
X-Received: by 2002:a05:7301:fe94:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-387521ec3b9mr11497501eec.32.1796667372011;
        Mon, 07 Dec 2026 10:16:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm51612174eec.21.2026.12.07.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
Date: Mon,  7 Dec 2026 10:16:02 -0800
Message-Id: <20261207181602.3668550-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204185017.1687516-1-praneethb2002@gmail.com>
References: <20261204185017.1687516-1-praneethb2002@gmail.com>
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

Please drop this series, both patches. It relies on the kernel-doc of
usb_enable_autosuspend() and usb_disable_autosuspend(), which asks for
the udev device lock. But both only call pm_runtime_allow() and
pm_runtime_forbid(), which do their own locking. Hans de Goede pointed
this out on the related CSR RFC:

https://lore.kernel.org/all/3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org/

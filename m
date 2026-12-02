Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219363;
	b=PO5DaNYaltUmVU9CW2YjhtS6NWSK8Gd7QRhqWzRXJy4uoxwARp+bXWvNUzicmNLPiq9E
	 GBnmq22prOVpRFyV6h4y6vIgdS2EsWhGuEvJbXLuQ4tedLsecvpGu0misRPDXfQvIZOWE
	 tBtRKpJbVj6U8so1HrSU9qUFFPoyR5N4Y9ENmlPK3TMt8tJpoaB043RiFKrlPqkw1ROd7
	 N1n86JwwsBjLKgZnKP+dJqSobhMHE+3I59TopjkMhmdVE9W5D9tyI2OBGRzix4NpqtVnD
	 /drQBYKBoGmZH91lblJ78nGeqVNf/I0ijIpIV1Ottn8cXdDvjvaXb27iuuQhVk3xGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ITSUWvZrWRgdvxVt7Evr5dCIUxOgjIh40dQjV2qeUU4=;
	b=thL+OjkkzHrinGd6GiUAZHsdEmWdAvBUAG6voUHSqE3XHFjh5qX3tWwLaZFGXumxalVN
	 14XmWc/t5qNe1m+PAmnaiFAzKptBQvMh1f0fTBrFAf1IyofssD/iPT+IDcrveNcOo7puk
	 CKhZtwuXs9sbvqhPiIPchnvjRcauWC2uYKWF1SO5CnUujANrBjLoG26ByOzFVlbpaUlvK
	 5/tipYMLpLWz3fLXmXF4NWqHh4vtBenTsWtVFY0vJndylQumOLnC+o4tz1xidv3bNw7w1
	 asAqKnOpRli2/BWta6j51QesPh7YhlcC9I96lcLaomcdW5zeth39zEw8vOZDahFKdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m393mL2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3189D606A685;
	Wed,  2 Dec 2026 13:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m393mL2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B7D1F00897;
	Wed,  2 Dec 2026 13:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219362;
	bh=ITSUWvZrWRgdvxVt7Evr5dCIUxOgjIh40dQjV2qeUU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m393mL2f0E1Ad86eVnj2RjSVg7L8Qn/FDQFDAZAfeQqAMle2xF520jyJ4lGMLAUoF
	 zrTlcYBxWCdLvV6IC+rpQ1273BSinJ/w3OXxuq1AfkljhSbzSSFTw46Ftm87p1krey
	 FOz10Jv3ktQnvKtn7zsLGq6M0FOKnwS608WnRx+kBVc39OeDhnZyISw/jyS3bqjOcd
	 LdbNPcZl67o296yPtwr/+YwT3WJJ7f/ddpmqmyrnMk218LLTPjwatiFw1AwYyWfLkW
	 r4//RC8ihqXq8LBA0gqkLO3OMsrd8XjSeroebAjDAw6KFIN2AKhjYT+n3xbi4eZyza
	 vffTJ0jVwMsnw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org,
	kai.vehmanen@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	broonie@kernel.org,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Subject: Re: [PATCH stable 6.12.y backport v2] ASoC: SOF: Intel: lnl: Enable offload for UAOL link
Date: Wed,  2 Dec 2026 08:48:34 -0500
Message-ID: <2026-12-01-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130071705.32639-1-peter.ujfalusi@linux.intel.com>
References: <20261130071705.32639-1-peter.ujfalusi@linux.intel.com>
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

> [ Peter: Adjusted to the int returning hdac_bus_eml_enable_offload() as
>   commit 978152b2cab5 ("ASoC: SOF: Intel: hda-mlink/lnl: Convert offload
>   enable functions to void") is not backported.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

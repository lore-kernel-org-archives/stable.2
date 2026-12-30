Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663529;
	b=vGEqKsV0DlhAtYcNZgrLx9zU2Eqbu/wGvaGex3bGlKhGrENA/+fWZiJbFR0yuPOGDJHe
	 eNqrudediy8hxwYl72at1za3dRltM9bJpJaIcILZDailhvQO3/RkB7VlkGxvzwP/QqRDA
	 cyru4yISozXDcyujYDBW6Bd8psDfh3F9d61UnkEvQ+EeEz7iOvqYGiNmNRgjuFxmuuMx9
	 UwUiFsoex2a6YKCnkmsY62xeNYY+uFlvz3AHkQaZb5+vq1SOvX1pBrk59ySKrj08i84YO
	 CSbdLtyS/oKwgZOL0d8uwbxpPHNiD+4tQGrqkpVwlh6NnqKEELfRx/9uoOObCr3Cr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hMcCYZs5GZvEkv0oJHus7E+PM9BLcstajtC9ENrR1TE=;
	b=YqpBL3whQjA8NUutaBc4EFj/7MkPGmaicjBfrizWVzDsSW8ZbxQcv9y4xsL7t4Mi8m4a
	 ZmeWfKuS3BckmiWf8r7/XAlvYE8XMu0KPdTm3MzlbOq6y7827CNJMn4iOwr04v5kQitbP
	 gFXtqZ4bi+hrGK5Z4MVP3zUmSmji7Z1PsmlF+Ig90sGEyjLQ2lhieNoRvh2GwA+ojNGz+
	 6+eXjDdL/9HtpjjAhdXzRaFaNSBLRpGXv3aQAzdfGXncWzU/cjfgq1DSDZiER9kysgqCy
	 iYGxV7uHCTl7TvN5PSnU2OpHQcafdqHVoQT/VTyXhakKMfOvS6xu4qkhDtiGS+NaeQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHuGe8Cl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBEB606A691;
	Wed, 30 Dec 2026 20:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHuGe8Cl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E0E1F000DB;
	Wed, 30 Dec 2026 20:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663529;
	bh=hMcCYZs5GZvEkv0oJHus7E+PM9BLcstajtC9ENrR1TE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gHuGe8ClWifvm56q4QwfJ9fZWWt/kss1olqSln8PbNHDeBk5BJVJuoTioRmJa8lU9
	 UpYDMg6DBHk21cZARJoQsP70G/wojVrkL7R7cqsz3La1X9H8aNfTHjoe5kMqr+9xH2
	 1lOTixDFaNyfXe1fdqOtyooWKPKSuFIqDj/4v20F6gyoWNrJVUkKNiuW1l8A2KRf77
	 8CyF6KqYQtBedlbjUfbt99FqZvvMyKJ/nk6HA+aATl3RmyUX69U7eOvk2m0SY2WeCA
	 vu3+L3t+UVKcjyInjWeEcv+zkgJK+JXhOdo3lggQybcVGCDm7lyWwEstQOwAIoARJ/
	 m0lqVO9qPBBag==
From: Sasha Levin <sashal@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: Re: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Wed, 30 Dec 2026 15:44:54 -0500
Message-ID: <2026-12-30-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
References: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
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

On Fri, Dec 25, 2026 at 03:38:09PM +0100, Josef Schlehofer wrote:
> please consider these four mainline commits for 6.12.y.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883753;
	b=Td9j64lsWXlRnUpda5R8ZyyWNGp5vnpkVzNvDp1XF4muJ48ZthGrRM/xcoPaPNVmOLP/
	 mX8HdI+cpdLPe+bm9aJx3YSijh/lM/A6omFjmfuKKEyEiqaWczLq0eiyi0Vx7lX3OlM20
	 J+MfKmbdm6Oe2QvRtKG9UKMZHRHo64B1Tu27ULitKCydtDViKiKiqNUatYHgPp1TpS1F5
	 58rgJVdd0JUmmc7euS1tIz/hsnf+1Kpnj+4lXoEO5nYaGJWlf2YWvqAqc0tURYfQkwJJ5
	 CKGXDpfqKpt4VJk5i2bujEYVeATwoGm0c82xCLC13tMc8l84TyOvJSpDualKFAjkKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883753;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	b=xBO55iz8q3JMLkjDqvWT6rW//XhjxGzaqp2QSLprGQOAMncsoZ5ACohahozCF3jzBl98
	 SMmgb2Jw55JQWHVuSZ2rVXqqT/mAvtZr52LsyDqtaSnfvFjq+OVVNUvPSe5zVCSjOl3Jn
	 0UFHaxSlrhr6fFgYEje9cdpLpZroem0hb0+q1Q/Zwj7MXqMPY4zWNbOxqKVSZaGekOPCN
	 XQ2AAJlPIHNipb6ps3faaBzuvM1V+u5XNo1foBSd9JoxKkH6rz1cjvRa7E/OALOx6/MIu
	 DbWzdcO705+8LUVHBvvcfVtGp5WFObvRGw2nJSNPMgctAqKfQSYW263oDuHgj7AgfEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=o5+oNAv8;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21395606A330;
	Mon, 21 Dec 2026 20:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21395606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=o5+oNAv8
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id C2D33FCD84;
	Mon, 21 Dec 2026 20:09:04 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XuEVh8RWQ9hT; Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B8622FCD83
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797883742;
	bh=fruK/wqopYGX1pkSeHVsQ6ypVo7SA2ytaw4ufPUbL+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o5+oNAv89h6PsxvgPb6CcfrS0Qdb9j1Qq6VwU5e0eCyLZzVDJSpwVbOks+sVCJkjk
	 +ltlJjs2sYPObFE9SJY4+cPVBR6ur147eRpOSb9b3Iwqbhu/9PCIPEs0qtUOeyTtxH
	 QyjH2ahQP+PFZgPEOmVIrXAAfqRfOgOtkmkOmO+SvfcE6jZa4b3hMhGNSO89bM9G/T
	 7tzXEMps4Ig+hllYFoWV2Vm6MB0EIB3MPQIV6jtOC0NX0yGHDs8Cdy2F0OBVht3Jj3
	 aWW/KKXFtkgfs68Ir9A5KxhTDscWGtDdfwx9bBi3SkpUZ5AwIE3xmm0POBY4GwZVgr
	 xgK2lfUycf02A==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Sasha Levin <sashal@kernel.org>
Cc: Denis Yakovlev <mfthesun@vivaldi.net>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable bass speakers on HONOR MagicBook Pro 16 2024
Date: Mon, 21 Dec 2026 23:08:57 +0300
Message-ID: <20261221200857.70700-1-mfthesun@vivaldi.net>
In-Reply-To: <20261221171316.1184659-701-sashal@kernel.org>
References: <20261221171316.1184659-701-sashal@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Hi Sasha,

Please take 5cc1749b5f154 ("ALSA: hda/realtek: Drop unneeded DAC override for HONOR MagicBook Pro 16 2024") together with this backport. It drops the unneeded DAC override and corrects the speaker descriptions in the original commit.

af53cdc10cdea is optional and only needed for headset microphone support.

Thanks,
Denis

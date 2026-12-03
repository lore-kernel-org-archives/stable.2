Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305697;
	b=2o4ZfHPFggiB86TGtGsGOK4ZHAPOmsBNrpiraiGwsidXpln6HcJBbxTozs2e0M6/asN1
	 rbCtIyn1SeqXdhaQCxDwLq2aHRBLFgB9Ecq5TKHk2R03Sra29vkPjdmtiQaDgxkOHp9y8
	 6nYP52p78i9PB1cdbZw4vQoHU6EdQUxtGsLm1ORxuaDShyw4lpnkcLzMl4hpx6iDEYAfM
	 JdJJa6ZoSyUwngN7vgw/fliZFA9uWzH++j27M9KXm7lthjQoe0yt0/1l88KKahIAFcDyY
	 x6EkafhWalCMSDmZ3Pj1gsV9Vu7XiVJNIiFgnFijP1vjVvVjljPo2nS4o39DNNvytCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f+PsAFwe/LV7WSw9+PWzHyV2IBOgDoQQ13WAgNs+WUc=;
	b=CwNQfFTc+5lFk/NFefSb8jbVWwc+Jn9Ihada9nN0EH+ifHb5LvdAeFd5hDQtdIXK0pMV
	 3jURD4/IoPKW1BeujBYF05YX/Nb0leYx1nTPJEXjx8ZFKZenLGcYEpcswJn06AbaxvMt3
	 RrI4N/G40S+NV50nhQwcqm8jyeeUI5pN31ntI3qdlBopdis7w2TftgqFaXATSTPkmLN9L
	 NpI6xU9BiEH9av6pU78yq2YNkiuu1UBDilgCvGbfAkoBGUT+m7GTf48DJ99UwTRzYNhnu
	 +WxV1LIXhV9zT2vQFw31CL2TRuVwtTwY2GEnsGbFJB8OYBNtfDPdjHcffMdVChA/grw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOLnV0JS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDEB606A681
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOLnV0JS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F74F1F00896;
	Thu,  3 Dec 2026 13:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305697;
	bh=f+PsAFwe/LV7WSw9+PWzHyV2IBOgDoQQ13WAgNs+WUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOLnV0JSCDbh0kQGw9wIXUxzJSAWgkvOJaq/8M5SHpNJXqQxCTDdAg0jw+/qeNoa1
	 br3fSHYaJK+Q/JuyhaZ+UxwqUo7XwoI3lKSpQ4a8nChsH7C2PGtAZ/iYiWRInGINmy
	 4gKpyhhajLIQG82Y4XNsF0d9P1fojaIscLJfDuN3SA6c0cSNDiRLYuEJ1bHagiNzvI
	 krH1de6Qyg3TtZJ+j6v6ShF4GACq22wiGpzPBO1mDvySIpxSY9Of+J7qH8HRmwwoUb
	 vnpxNy67V0mBJBvqs94GyhxfwoHBCcGFEZ7BAZhWDOauCpoCC9IsBrC2WpliVC7xMX
	 gSLZJOMyt49/A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Harry Wentland <harry.wentland@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Cooper Morgan <ext-github@cwooper.dev>
Subject: Re: [PATCH 7.3.y] drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets
Date: Thu,  3 Dec 2026 08:47:46 -0500
Message-ID: <2026-12-03-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202221148.1120643-1-ext-github@cwooper.dev>
References: <20261202221148.1120643-1-ext-github@cwooper.dev>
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

> Saturate the fields at 255 Hz instead of wrapping.

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

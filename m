Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626236;
	b=ShZG9/xiccpMqQDhWH58yshfoDAdCkdpn3onN/O6PMRZdyTn8KbqO576cIyUwX8vLt86
	 SqPpEVlAf5upvhvXSXcwU6brALOHzxTar3byxCCfBEQ1XR7S6SMDFigTzu5kqNmSrCYEq
	 bw/7Y1xbxnbgWJno985HqHWVVsJQSA9Oeo5KiAkkPrgIc6ZAEM8FCw1nmU8NCdkDK6txx
	 qFeOFWrqEaCSIJDv3WtTo91doieNbMNInI+pKIY+F1qu+w5j50RtssIMrcL7e6iNxYuNR
	 ukB8T+S9CAzweAwegAJ1PQx6eGrYEGtAnebCMy4XtSXz3PIWrtSJRvtSLr+xxu5Bm9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626236;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aqEtSi8kd5mxWojFxXr+T420TZbIkU9Oo1xzXMKOqbg=;
	b=fZD0+1aq0jirSRGGufzLazB6tnO7X/MMdHpInohvXxEy4dJsb0zgfH29bxsLNsINo7LB
	 O90grrEKutl8V6Aom1SBGhyvSgXh4cCxvLnnb93sNZ6AndttHpnS9IIzm42D1a5VAiMNv
	 wqOU2Sl+iKrHm6z0f4wBSt5OwM0Sl5WM6ylBKMFDVVxJ3Y2oEg4WYsEFKGZOrut+Xl1Iu
	 ca3zXwecaq9aVSkdSH9yuDqfuJ7bwk9rErcbFTVkZEn/b3LNpgcUjqCqVrZdQpWaPgHE/
	 Zi7XUxIr/rpYA2/tA28x3CMXGFVP35L5royBpEQcy6vJj6OUr4b2RyMwU0voCpPJ5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jEnytOqY;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC50606A335;
	Wed, 30 Dec 2026 10:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC50606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jEnytOqY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=aqEtSi8kd5mxWojFxXr+T420TZbIkU9Oo1xzXMKOqbg=;
	b=jEnytOqYfHcSZhJlRNOkGzFXE0Nz0JkXX2neCExCccNtigUVdBRsalz0iupxbl
	U4NRxLr3BOaEUDnyVr8UizbA7RDj4r9IE0bBiWWq7wSbidvXu5c2I9OMOzi8eDYE
	EeKNaqWFsz/KhUsWjUPcqwYgW/bGHKlKQlGHsE48zrIDo=
Received: from NUCI9.lan (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDX1RyM2zRrENHQNw--.62503S2;
	Wed, 30 Dec 2026 18:23:09 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, i@seaslug.moe
Subject: Re: [PATCH v2 0/1] drm/panel: Novatek NT36523 support for Lenovo Y700
Date: Wed, 30 Dec 2026 18:23:08 +0800
Message-ID: <179862618836.11132.4988650397676175413@163.com>
In-Reply-To: <river-v2-02-drm-panel-cover-20261228@163.com>
References: <river-v2-02-drm-panel-cover-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PSgvCgDX1RyM2zRrENHQNw--.62503S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOeHqDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w0CBms02401QQAA3f

Hi all,

I am withdrawing this v2 series from upstream review. The patch depends on
the unmerged Novatek NT36523 panel base support authored by Jiekai He
(ShioUmiusi), who will handle the upstream submission of that base work
himself. I will not submit, re-author, or take over those base patches.

I will hold this follow-up and rework and validate it against the
appropriate upstream baseline once the base panel support is available.
Sorry for the noise.

Thanks,
River Zhou


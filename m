Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620785;
	b=J4jp9G35TlCw3n9kAKcHcCMNhw7bQFcajvHLrTL72MTqJ4jl/114FKFXU2uT0oCysz6h
	 IsCPMXWJwoCkgkbQ1m6k8igwJxjriH9acUpqy18JeZRf0Iwh+6JflhXQiW0V7e5Qm+iOH
	 x6/UTyfY0OM9RtvtvMNOkOPVvt2QBxnj4ZhJyvNoZTs05UagzPeoTMyiUcP+fnGEt0e5v
	 GWeww/Q+tg6MeKcmF7xDpVJNJyHw4KScSMbqEAPSsAbZ3NvkKtThJ7B6+KK5yzY+MPN0e
	 uHrHAKAYcaHnDybr7snUmmjcIeDh54fFyjuc3HeKVfXJ+yqTO4qjyzoeiuLKOrKqTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620785;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=B1efq6mlSEjZFeulWO5Y/peMAEOtrq6+X29uLvJ4BaI=;
	b=3Mjms8o20xDf9HXUCyezkoiMa+4aFkS9Q0UvCbbTDeCmE22r7v4GZAdHHYvxKxx0DysE
	 RImTIBOSLRT2AgX2BQWrG+FaH7IJfjlSfoENh4Sk69kcPZ8LYOF8Ddph8NyQU9wr0TZ16
	 iS0GA9c2Re8/KFqfYh6yvs6HcalYhmuJRO/aOtYl1sJ0yNpmEhmB0JpzYlGX54xYRvvre
	 CCCauayp61PQtJGOnWD3VptDnw06F03RDMhBcrPKQaOYwMCfelOVIbFI7qEzykFb1Y4SZ
	 KJ1y8eykpT0SYtp3j3AEuTdCW3yI8zCJtkqgYj1mtdi1CHNQjPeQ/h7spci94B00qPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N3oikWLo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4D4606A335;
	Wed, 30 Dec 2026 08:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N3oikWLo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=B1efq6mlSEjZFeulWO5Y/peMAEOtrq6+X29uLvJ4BaI=;
	b=N3oikWLonPDtTywt3XtC2IigWOg76G/70YYQsZElMjorg59SWi42amxYIHTqSs
	lVgtfrftBm+jIRP9hOTsMdq6HWuVvn4KJ+/AOxUc6L/EUE8IubO+LePKwaLbR0Tb
	0QBRwAVTMiaFXLuYZJSOsB53ySHBS299tqXLEBNPhnPbQ=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33yEWxjRrkA9hSQ--.8569S2;
	Wed, 30 Dec 2026 16:51:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca,
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, jun.nie@linaro.org,
 dmitry.baryshkov@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v3 1/2] drm/msm/dpu: delete timeout timer when encoder is not busy
Date: Wed, 30 Dec 2026 16:51:34 +0800
Message-ID: <179862069431.4840.2544611014450683415@163.com>
In-Reply-To: <179861973820.18696.1014062924003890661@163.com>
References: <179861973820.18696.1014062924003890661@163.com>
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
X-CM-TRANSID:_____wD33yEWxjRrkA9hSQ--.8569S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUzFApUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xeeoms0xheJPwAA34

Hi all,

I'm withdrawing this v3 1/2 patch. It duplicates Jun Nie's patch
"drm/msm/dpu: delete timeout timer when encoder is not busy" posted in
September 2026. Dmitry's review of that patch already explained why the
non-atomic timer_delete approach is not correct and suggested always
deleting the timer in dpu_encoder_virt_atomic_disable() and removing
frame_done_timeout_ms. I'll leave that fix to Jun Nie and Dmitry.

The independent drm_atomic_helper patch from this series is being resent
separately as v4 1/1.

Thanks,
River


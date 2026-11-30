Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030306;
	b=5FCVPlM0pNDrQJrbsYZjLGQNy6ys0PHAlJ6Zfe+80tx00RR9I/fGG4j7AV3+9kiZerrV
	 yi/H048tD9JHyx0Z8FQs4doVywFKPSt04O7xOgU8aacQINkALEe4iLMBTwE9Qu0gv/22N
	 imT+qLO7FgD539tYvxM+hdzFOZBokxj0dCjODdW7CCThgGqT1HCz/TmCndgVPNb3GXvYc
	 1Ot0mrh9yKA8uRcDekQ6FE/CJSHFaGqve6nby91RW6QwyXbXrb4TmbBwtFWncfJONGtP+
	 edkmwOzENfiheJ/iRaK+zsPcwSGk+Cd/OlVy6fgQjyLcIFFGjPrK2G6196ByN+Bxo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030306;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 Message-ID:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lBq7CCkGuhRR9pTyl4HZhP0WIZTabrxp7Y3uK+bFH/A=;
	b=AksHoy21+pOilJQjyhZ7jUoBLi7ZpLnx69XKP0H6FTK7sKdj265D/z9hMNghK6y9mVDS
	 7c2aStF61KjTzHUe2jim+Eg0E/yM+WU+6UscEVEj2IZYoaIdeHxFZr5H7H5iQHGB8cxmY
	 cw60r3kSd6Sws8t/+fBi6nZr+4kE9peWg4mxzPna5atT+CpBojOHwdFFogwRdqSAZ8ldc
	 SLg2VhFYxQeop/YDS9N03p8zPGqwTBxSELUm4Wr4A08YSbUqutiLtJvNDRrB1MpJdvSQT
	 dOez5EtGK6nky+LOavGeqC4p8XenglKzdVe8TpmG1aQjN7H9mQ/N4tgCOpcLOsYpnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QLKl0cwE;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB8F606A320;
	Mon, 30 Nov 2026 09:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB8F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QLKl0cwE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:MIME-Version:Content-Type:Date:
	Message-ID; bh=lBq7CCkGuhRR9pTyl4HZhP0WIZTabrxp7Y3uK+bFH/A=; b=Q
	LKl0cwECuYni5EmosKgq1D4zSGtxnvAxDbEamAChFE1Z0gyHcLfRgm1JyM+I0iA9
	kjYvNWxa4nbZ+292UfkAjF/k8jy8HFJksF7YppZ1TaLI/ced2dqOZ+KpwrXZ5MW8
	Z9r0JpSA+FkiOf8nFKWWm4ymbdoQISIAcDgwCmCcbk=
Received: from linux-media-reply-to-sakari.eml (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDXn1BHPw1rPbU9MA--.51637S2;
	Mon, 30 Nov 2026 17:17:59 +0800 (CST)
From: Sun Xiaoyi <sunxiaoyinjust@163.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
    Michael Riesch <michael.riesch@collabora.com>,
    Gerald Loacker <gerald.loacker@wolfvision.net>,
    Mauro Carvalho Chehab <mchehab@kernel.org>,
    stable@vger.kernel.org
Subject: Re: [PATCH] media: i2c: imx415: Report the supported frame size in
 set_fmt
In-Reply-To: <aw0yXtaPyib4Y3D9@kekkonen.localdomain>
References: <20261128151301.e2e2826046a249b1-1-sunxiaoyinjust@163.com>
 <aw0yXtaPyib4Y3D9@kekkonen.localdomain>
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
Content-Transfer-Encoding: 7bit
Date: Mon, 30 Nov 2026 17:17:06 +0800
Message-ID: <20261130091706.6c07c5e5c66c4e70-sunxiaoyinjust@163.com>
X-CM-TRANSID:_____wDXn1BHPw1rPbU9MA--.51637S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUYEfoUUUUU
X-CM-SenderInfo: xvxq5xpdr1x0hmxv3qqrwthudrp/xtbC7wf+QWsNP0fGQQAA3O

Hi Sakari,

Thanks for the review. In 7cd8495c0f16, probe selects an entry from
supported_modes[] based on the lane rate. The entries don't specify
an output width or height, and the common init table selects all-pixel
readout. imx415_enum_frame_size() also advertises only 3864x2192.

I couldn't see where the selected mode changes the output dimensions
in this revision. Could you point me to the mode or register setting
you had in mind?

Thanks,
Sun Xiaoyi


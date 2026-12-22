Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899690;
	b=BJIaJfnxAoQmn16YL9cx1zHuFT1idHOKJBx8z1YS3aBcTbA0hXuT21F5bqok0H+hjAPa
	 rI+fc+QBYLB/meoMw2JWkK0oN/Os+joVpoTdNT7920UChVOiANcytYHvA3p+kXNXyfh1w
	 Gt+9O2NRiqoWBKDWHhXHb3JGfC/MdoqAdyWuMq/SDbSv9hbW4w5VH9hVCyx7GHvwX8d0X
	 B5WkzM0hL3urgBjdxHyLKa5uX7j6l9dCi2BWiioJJv4ewCo5uhIXdn+flV6jj2RJsuf6j
	 tG6lUNZv4XY4OnH5o/7Mu9QMNa6IME94bmkF1SwiErJ1RGyjKaxImoVeyv+TnXESdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899690;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pKwTabZC04XXeeJ1g/k9t3Vqlpd1ysTNuqePFJbdLI0=;
	b=wTbgU4SeEzSxscQqq0fsXiGYc/5n3DbMOJS4G4QCgSUFCSujwVz0W9m6l6bKedDSau+J
	 ZVvfqVsdQfLMq0ZFUuTl5D0HIqV4ud1Gy+zCmJb18n3Oy+4DWRGybwKf6mjvBYRFPRjC0
	 Aq1DM1XCAWb4uoJVUe+MG0IUIgFbIVKZbeZWE6JgoUKrNpsEvd1lhr52ZOJoPUdwhjtdd
	 vyNDcI6282BNxKE0eG3HpN9It+rTTD9T4hzB/4OY6jIHjAr9GFd6AFRSXzZR6eAoMUmox
	 0rtxK2MEAE7+nYt13fpLFiMeXvdn2GG6YP6KAd+Ai1C4wBpaYDE/u2AN8JjLmYp1nSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nDGi34CE;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AFA606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nDGi34CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Date:From:To:Message-ID:Subject:MIME-Version:
	Content-Type; bh=pKwTabZC04XXeeJ1g/k9t3Vqlpd1ysTNuqePFJbdLI0=;
	b=nDGi34CEj4sN9HJldFTB+AlNqd2tgbM5MfZh0ZF1bQ6nihkOTnHcd7ji1qCE6q
	u88uBwBE4Hyw/QaCAeyjhsCuUh2geenTYADlGgpuBt9nJHYcaDJwFvnlKvc5UwwT
	appD7FYJxiwIx7jH8F7mTyOhT8RZiGilM3YF0akrbE9SE=
Received: from f3a653e1a15d (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H8WjxSlrtTb2FQ--.7648S2;
	Tue, 22 Dec 2026 08:34:44 +0800 (CST)
Date: Tue, 22 Dec 2026 08:34:43 +0800 (CST)
From: cloudriver5821@126.com
To: stable@vger.kernel.org
Message-ID: <358055990.6116.1797899683824@f3a653e1a15d>
Subject: Communication on adding multi-language support to project
 documentation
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
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3H8WjxSlrtTb2FQ--.7648S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw17tr13Zw1fZrWUKw1rZwb_yoWDurgEkF
	WfGF1DJr47Aw1xArWxKrsrK395WrW8Cryjvrykt3yjkry7XrZ8ArWDZFyavrs8Za4FvF15
	KrnrGrW8trya9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUQJ57UUUUU==
X-CM-SenderInfo: pfor3vpulyv2ivysiqqrswhudrp/xtbBpAS-uGspxaSliQAA3o

Rock 5B+ Mainline Kernel Hello.

 I recently paid attention to the Rock 5B+ Mainline Kernel project you maintain on GitHub, which implements complete hardware decoding support for the RK3588 chip under mainline Linux. The progress is very solid and is of great value to the developer community.

 translate.js  It is an MIT open source multi-language translation plug-in. It only requires two lines of JS code to add fully automatic multi-language switching capabilities to web pages or management backends. It supports HTML source code level translation and privatized deployment. It is especially suitable for embedding in developers' self-developed systems or document display pages. It's completely free and you can see it by searching xnx3/translate directly in GitHub.

 If you subsequently consider adding multi-language support to the project documentation or supporting web interface, I will be happy to provide access guidance or demonstrations.


----------
Email management powered by https://github.com/xnx3/bizbot


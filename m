Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598406;
	b=lEPIADkzZoyCt2Gm3vJ0BCY3LBL824IyHNW67vaeCJWkgogx1y8D7FtUzm2TbEEgWA0D
	 KaptGKv7DaC8of3bMQKCWvqvSYQZVLpKw2UDi7p+SfCaFmXrAnyogxYupu2aCzQa8l4EJ
	 IrD6oxaVYWN6/UZn8i88SFn1nhsf994jtac/LdDbXaqZWpbN0lXcErF1HcihKTDaeQXRE
	 sJXqR6kqIzeg6ky7q+x74YwZjJv8rnkZ0K6ChFVpoMvPfefo+XO6ASkJYwXYIwaLNtAtP
	 s5gm6nXMmV9qYxs30Ro+D99y3esP886UuP3h2QLAdvFq3dTNg3i76laxS7LaHuBNofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VjreUg5TvKwkD5jolHBmdkzpW5eXuPLGzAkGmuRRnV0=;
	b=k118yN7kWmW06bzIPvwkbMELjT+l+I86l14XXVz9UFcHNt9nqnJOwQ0bH0lqYCKBWVOO
	 V3irNgCkhsudxRR8zes1rb+W8Qo4ziWNc6w38aKqxpfcO2wWXKzNSud6Szttyuv4gbIk0
	 ThPrhZ6DXcNgFBoTD4laSl9U5QRfsVgANqQjhYAJWvvAmTsP2DEtShS7DO8sd/zAM+kYC
	 nTqytqYWarsC0TiZb3xHjhuM5gOB8rqKKj471YWMfEA7KJ2wYd53/KQ/fD0bQRVM9gTfQ
	 swrMgu/M0wPnh/CLwYL4TKu2Ynkun8Ry98ZaELmfFiKCh1uz+U8iE5dpRkp4Hrv9F4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NicGYDyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A2E60A260B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NicGYDyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798061F000DA;
	Fri, 18 Dec 2026 12:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598406;
	bh=VjreUg5TvKwkD5jolHBmdkzpW5eXuPLGzAkGmuRRnV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NicGYDyMY0D2i06v5+eVIJnwSPZhArYRB68TSrTnmVGr9xZPfH+fgI4bNRiqTGHww
	 IpE73pbCPWO6p9fsR/7aglriJ2jUi2n+jlZeYtg9H588mal+4qisVINRDWabGjJ0F8
	 dQkivFpdFz0Y4G6EtRPgNb1I22k0ANeS0fIHunmHhNk8jO1sZuoOYMimn3TGW8faRx
	 ERNjkfN7UJvzA+6QFIv9NwLqE6FJd9uK4OOnc8s4d5BtR+oS16UOpk9AtY7Tm0IrbL
	 OU0LM78rWze/7fY9/bEvlBTqdTeL//C/U7B60qh3tUvHanXRRoIbjI7WozgXJGedkh
	 E7N9H1Dr88J2w==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	hang.zhengyang1010@gmail.com,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: Re: [PATCH 7.3.y] sched_ext: Don't enable a task twice when it migrates during fork
Date: Fri, 18 Dec 2026 07:52:41 -0500
Message-ID: <2026-12-17-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154525.20828-1-cheng-yang.chou@linux.dev>
References: <20261216154525.20828-1-cheng-yang.chou@linux.dev>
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

> [PATCH 7.3.y] sched_ext: Don't enable a task twice when it migrates during fork

Queued for 7.3, thanks.

-- 
Thanks,
Sasha

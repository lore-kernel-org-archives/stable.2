Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105742;
	b=eklS3ls8UqXvxAPgPbQo5Vj9hZ1k50KCT70bPU/jqpObVCtTnu52r+awCgptvRoNwHEG
	 retu7XnVdWr/EHRP9uXkhHqCXzsMD8ZfhssNDChyYGjG9aPDJODRp/AxR54MGjX9FEKE9
	 wLxbGot4d/0RDv85SM6QBE5oozc5+a4aeLSRgcFgWSxuQGKDyH+qwBSD7ClqdF6AbegOg
	 I17Y487NciPrTj8IAqTXL8mzM+oABoa6TePEV75Zg/rJjpv6uqNLooPH7ZRS50+CJZSqd
	 /hV1HUOhVKpTtiIo7NAXYbRLxlziDmBGy3v6/OkB7qeGpJXjC0X59ZUMwwPluz1N6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dFUZ+N3/Ffkf+0bDi5OglLk0uaiOOgV5IjRU/2zT72A=;
	b=RolXukJa6YMgQphWY4xHH3mFhMvbSriqg9s5qI32bhl+Vuxr5RsXbEBXyumqDpfgTGVh
	 hhxtdOikG98TvGT7nwYlIvkI3rtn0Qn6K1QujXZY4/yUXTgpxVJGUp0nn22HM4SaCoy9o
	 EPdPi5jQIWD55/cnlXpjUk7mkdoBqzsXHYn6TcUZK+MoFg4oNPMqcs+t3gwtA36nGuruj
	 jvGu26czemYC+XtAhyDXQ7d8dTfhAi2sp/n4N0GjXmrZbaMwGQ6o8yo7baymQ87lq4tim
	 u6HrFBQQLM0GUycHGwyYq9SyOZxzxkFBbboC/0cWqCU5udGQzxjwzorCorhiX8VF96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOJUDXvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5B5606A31A;
	Sat, 12 Dec 2026 20:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOJUDXvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD12D1F01562;
	Sat, 12 Dec 2026 20:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105741;
	bh=dFUZ+N3/Ffkf+0bDi5OglLk0uaiOOgV5IjRU/2zT72A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MOJUDXvLi40NiuN1v6jgKlnp9J42QuWq1Woz2XvFYrbUOTfy0g+kINJNrw5CPvVKg
	 Iurc/iph4mEDhjAuASCDKwYjBDJDf9cyAjS78dIy2EDT9vdk15bCQoanXbSwenc4Xy
	 /kiNc6MkWCnKVmZXE+CX2zctXMcXEaT/YjHDYt8yZjORyFP0Re5xWR/0udwSxw8cx6
	 XgOzmZ/e/06Jn5lebjoEuVnVSb5kLJloURedRZ2Aiuh1eLHGrCARWJEDEcIrm6JSKJ
	 DN4NzBn5mFYqKE9xh0NfloKlaicbA5orocoHyoQCEJU5bmf7Kx7hms/8Q3pRUKYX19
	 8lOEYPQO+lzaA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] hwmon: (pmbus/core) honor vrm_version in pmbus_data2reg_vid()
Date: Sat, 12 Dec 2026 15:01:54 -0500
Message-ID: <2026-12-12-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-pmbus-618-v1-1-61745785de37@certik.com>
References: <20261212-pmbus-618-v1-1-61745785de37@certik.com>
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

> [PATCH 6.18.y] hwmon: (pmbus/core) honor vrm_version in pmbus_data2reg_vid()
>
> commit 828cd614e2af053ca5e1d6da767bbd8a1b5cabfb upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

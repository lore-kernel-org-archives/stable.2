Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592265;
	b=I7mzwQl5rIKgEOnWFHN5PYUoQ02Etc7kjfwlr4JZlYlW9ZJTawABefbEjZIuQVDR2TuL
	 hZjCzcXIf9NXSwXKVDvtbL4B7qBnx/yFRFtfMFiQmJAfl3sAL3Fb6XA1VVQtWEcHY9Gth
	 twU2b43YO5EICdshKNjQyxw3mqLPMGhUtAerMAWTJMwCCmt4TImfTUp69s1V4iE4xWpb2
	 14gOcVPTXzKo5934pWwz63X5w4+MG6hq30ACpPJSkzkZnTwMKdUQAq4LLXEXd9uhA1JFZ
	 YjoP+spsqRtcLS01kh9amf6AX6mOfD4yklAxQliJtRTt8Md4CLerotKxlp0eTldLV6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pEikZta99kKeVvvw7Iw/ryOIBcno8cNKKn1ZneW/M0U=;
	b=l+cVMORejhTJbaaW5UXX01NMZl/8iHQhec2ooyz+mYE/m13dn4sNM2NdPIvLHYXOoBbz
	 R7udmATfCI392vAy/0lI95LTOeC84sr7Fu7ksT3aD5fqlBxfwMgGqLIK91wsJN9EOpwjF
	 ahkvTNO2b4JdhHGsufdUjYfJhZNQx2Zsk1HBq+EP6oTRYYMq/s9deo54MQDysR5kdbsDQ
	 /vXAtCM4LLafy6Piqgk3oKSZXOy+aLp2Mn0SIgset+Buc7HlMMAmgxrGaqxiyZ+bZXhY7
	 Yvs+UgCBhPmU5s2zFttq3JSIoS/JkH8cPW4tgbeG5Z7uQyyi2NOz1l8KFHI5TReBzRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3Em4V1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218D8606A321;
	Sun,  6 Dec 2026 21:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3Em4V1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484151F0093B;
	Sun,  6 Dec 2026 21:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592265;
	bh=pEikZta99kKeVvvw7Iw/ryOIBcno8cNKKn1ZneW/M0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M3Em4V1drW9sxEvHeEyNroMtHlP4ARw6PsKACjbvRenir6f8Z5D7iHxyihT4nG0pm
	 H2R6asTVsJIzN+nVnyWPDel83CGnXQJeD+q2qnBvSRSX64kqIHBcbKbXr7jkoEiyr9
	 hsb6YiyRvJ3by4rvutt3PgRaKrfjL5bQdBhfZkLxKj/JLg+zM1oX9BzgAkmlO86OIX
	 OmbuKAlYUxI9bm332LMgNCVDKYR7Me96YOFTjMGm7bNfVwoi0iTkrkaIo5OOH7i2Ff
	 QV7zHmflA9ehjOveAAH8VTD9H9B/yxp+JFkZEJSxVbQRKh/kSYXWUxXNfEepG8YvUq
	 pTSv8g0ZXBbsA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: Re: Please apply four rtw88 commits to 6.18.y
Date: Sun,  6 Dec 2026 16:24:02 -0500
Message-ID: <2026-12-06-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206080216.41371-1-pepe.schlehofer@gmail.com>
References: <20261206080216.41371-1-pepe.schlehofer@gmail.com>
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

> please consider these four commits, in this order, for the 6.18.y stable
> tree:

Queued all four for 6.18, thanks.

-- 
Thanks,
Sasha

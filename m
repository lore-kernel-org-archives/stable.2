Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105742;
	b=Dh3OAsm1iucfFdnHcPWkGWHyi4GaXiDQFd548KNCN49t37cLQER8h4KfW381Uk7FVw+r
	 gorbv+iUKp5e389NGqPsOlQ2w9IBgOoTVXVnf55K0ayNClheAQe4lTxiLIrmwPwSsLKkT
	 HGvkHf3Neo4+fTFOanEK7HCFRyUTTyuJvLxX9zwDc+DJUZNW6phmQyW6pJ/RGvyMoqRY8
	 gvTkpmn/A6U5o8sOkub9mnqT+ujkdYVMuY/fgRzpHhlBF0D/v3Dp0At9hGxNjsMSdUaH+
	 wZaZOMtbf6jNmFxUngqNkR/fzGOP7ofY15yHsyeZL1phaEF2ZWgBkjarPi6+JeSDeWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MQLSzyc6y7ttla7Tfk1Dy+Msp60uuo8LLj7tNsQrzAc=;
	b=qFxbohvvWLqFyJPjkOHGQ9a+IzY9i4jDec8UKxbR16ewq+8doGfSnki4V/S7nUA56g8z
	 lKPkm2+GCZWJYbDR+p+hPmF5RTasneYx5McrF1m1usxsrsxkFlclFfkNVlsT2DBYRv46S
	 798bFjHXqZ0U9JYF4l+36EkLqpcL0PWyUCaOH+tXe4WYIr451DwfuJGUDyd9iudhP3SnJ
	 syODksPpSqt1MPoF4Ev44MrrF0MDlqRHz3oLffyMtygZpYmtH3JHL7J3O3I1cxi4tEbun
	 3ByFouzlK063letcUdgaCC/M/qLTKTSFA6+eeAS8M2LtO3F9NjtQQEPgYlkwfWUhxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OV373LAp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71FF606A31A;
	Sat, 12 Dec 2026 20:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OV373LAp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1E61F01568;
	Sat, 12 Dec 2026 20:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105742;
	bh=MQLSzyc6y7ttla7Tfk1Dy+Msp60uuo8LLj7tNsQrzAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OV373LApdtN8RH+SOs788Jlu0hXJMuaW8oloze5HQQeZr4ai1ZhYgHcPv4qyk4kZu
	 2/hIsaLylW5yME/IR9DZ0oo6q74FQeGYfdsU2tNM/ZNWd0QU+MpruJFfGoLH0zN+Kt
	 X/NPMouonMHsRznQZzwpx7o0d0BOxCxE78WDKjwQqgODMVpGRRIV8vPT+8JoAnNiLF
	 lsDEFb16Ro4q1rwbuSRtRU73f7RjoTUXVpBffHAJ1SjL8YlzRtWUKF8iwbNZTUkm4s
	 PPf0Wok8rnQISWldIz7BwQwAl6Rb3ptsmRDEe0hNuYTSBevBpFk0sEKj/Jtgz5wM5H
	 YXGZ2mh4dcI9w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] net: restrict SO_RESERVE_MEM to TCP sockets and cap max value
Date: Sat, 12 Dec 2026 15:01:55 -0500
Message-ID: <2026-12-12-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-sockmem-66-v1-1-44a48d4470fc@certik.com>
References: <20261211-sockmem-66-v1-1-44a48d4470fc@certik.com>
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

> [PATCH 6.6.y] net: restrict SO_RESERVE_MEM to TCP sockets and cap max value
>
> commit 37e02c42a00be692c06343e11779aadc45f45971 upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

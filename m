Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978843;
	b=0Sl13Ps5Kga2kh0NAWpaMdtohTJaJvfd+9dZ62H6Wbsi6KP89ZN6+wbZ18R9E59dIsVb
	 W7OQvu+mhk+k7l/GnaSAD0f9KMTrs4HCirT247B+uYKL6q3D835lroHimZzti/4iCsKgl
	 1xXRzNwgFruADC844ZXGeLw5kLWbyWMrCM5TOxesreD3q2mXP8eJ/AccxJqFBAuHjOoSq
	 w76QgYzKzHO7sMphbDv6tRKBK1lEe+gmdC0G0jkTBFYuc9+B9XMIlRN83ETKeTRidTgdO
	 vD8BAarOE70oK+s65axHX4Yfg/5pU5Cy2jyvN0bquUc8iBUtP/6A68KCQxy7970C7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tnVh1IOtIOh2kmVLld3TK8OBY3FiuDQzBLeqbdXqZPA=;
	b=lOLACrZsQIrcPeo3/0isPowtpNDVh82/YDlxLhJUW0Ex/TlNv9DvJ8KiVpAT84JvUfWG
	 AoBL3HvLJin0WMXIGpwYQrNVhkxOS2/ZZ94nZSh/+EIjp+zh4OwYMydOchtliedZMi8VG
	 DhSRugFm9bzgqoRhsfKIO2J71sMfYyDaScWTRTUwUpUPWj/0lOWeCuJcNd7Y2AaFmbdiA
	 nB7r40X9dOD976P96JfzExz6ncQVlIInTCnjy5pwTU7l+pltlQfP/zUa0mGWVWDC0L/MI
	 7up35Oj6hvJPa229Ghi7lDh05phovKpXivaPuvNMzpVUDYXqZxl3TYDNzTvP8RU4RgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnSdHHgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34EA606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnSdHHgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5701F000C1;
	Sun, 29 Nov 2026 19:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978843;
	bh=tnVh1IOtIOh2kmVLld3TK8OBY3FiuDQzBLeqbdXqZPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PnSdHHgl8jSK+SGWfLBvJp7IaDjqe8gGW8fKuS60UDJovbY8+yYDIJp+Mpo2Y4qch
	 9VeH6tjg+s+uCp7YSwrRiCdOHnI3vuwJiw4PdvV4OsozTQkVI0NPWEKJQvRmQf9FEy
	 NdW/1ZjhYqiXbCJef7lw0qlh0+SwZy9wlSZ5DzwiQ+r+0sN44kFN0dY8PqH7Xz6iiZ
	 /VsNplDDFp2EPcccufUhY5MNuzB1qfiKm+8dO1lZcSh9xOzZteWFhfFfTA0S57u/y0
	 TNyBhmuCYEzHrEcYbG6EaP6pvuZM5MzeRBqEVL6m52LGZQbrj5saGvFHx/JiTV568c
	 HWzjnsxOTBQXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	Shang XiaoJing <shangxiaojing@huawei.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>
Subject: Re: [PATCH 5.10.y, 5.15.y] power: supply: cw2015: Fix potential null-ptr-deref in cw_bat_probe()
Date: Sun, 29 Nov 2026 13:59:57 -0500
Message-ID: <2026-11-28-1-daily-reply-0030@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1795737174-18670-1-git-send-email-nobuhiro.iwamatsu.x90@mail.toshiba>
References: <1795737174-18670-1-git-send-email-nobuhiro.iwamatsu.x90@mail.toshiba>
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

> commit 97f2b4ddb0aa700d673691a7d5e44d226d22bab7 u pstream.

Queued for 5.15 and 5.10, thanks. I fixed the "u pstream" typo in the
upstream tag line while applying it.

-- 
Thanks,
Sasha

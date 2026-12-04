Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413818;
	b=KUepekizcRBI/NB/ykWCKz4BBT2KD4x/eF2iNniP84FDX92hRf9KoudCpNTHXB6d1ER4
	 tr5c8KpXhYOmscvQEt3BNwspO/KH/MpKKS1FQ1igD02jCLUQy/i0ZZ2n2vtkwxMYfMbdF
	 V13mjXDHSsY/yR1HNMBCYh/dP3p15agRdd25uThzq24hyBfIcX4gi6dhOZVBTF+iEdQPm
	 tEilHysX4XEmzySKMBIrlZFP2vPW6J/frO3zzj7QTlnAw8J2y+TaHFNuS5hEdLldAQ6qs
	 C0+XxjemU9KcMWz2+S2NU+5Ya+kkzKVhC1xgXigEM3SM0NRwj2jU/NaQZG/ViuH08dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EAhGd4YVXt40to8hKLNy7hNa+dt6iLFG/vDomoxRCrY=;
	b=rFOZEQT+BCzXOagjSFRyv+1p8/b3Gf6paH4b7cySlQ1Um+FU+/R5hDZ0QIXkYJ1kWdnB
	 hgLWbznYnK8NOPoqJqkNcW4x2RpZOmcLrdWdidPJjEgdSNBplu2j9/7xlbX48S50LlXXQ
	 OZx73LIpQfH0DdTWGz/9w6vk8hdM6HhZAAMFTon6X087huBuHRnKJVRfGSkyzZgrb1Ug0
	 poxXDBsjRm91iZ/bAT8XPZIh5G+iBE/BgnvBkdFA0vHZoOMA+D08XiooaI+vz7e+h7PdM
	 lGqVeByHquVEAyIfaY88zj9MQ9Q8ZdlYkqajcUptT056GfOM+HFfNrJ3UVGdYlh2KPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eds0SRG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75539606A32C;
	Fri,  4 Dec 2026 19:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eds0SRG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DA81F00A10;
	Fri,  4 Dec 2026 19:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413817;
	bh=EAhGd4YVXt40to8hKLNy7hNa+dt6iLFG/vDomoxRCrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eds0SRG8JLR9SVWvz7LMghmRXZiJ0qu7iBr/w99NpagNzo9sh0tCWqdjfmTn+4AWJ
	 PCtvhPVJwXQWrVq7kXMWHCQdi+8ok70A0ksQtKVZfN9Y5Klk+T3CoJmBlw374c3iwS
	 c7OXcI0HgLqIu03+hz9xSo9obwsQ1BCifyN/BJZTJ0myvxv8QozIqO6pKyOCArV7Y+
	 FKFBV2ICLta6qSQAqzOygRMRhf8z7mkEboKfsepwwCwM9z7m6MjfHRA9UXnetCwmH9
	 3ZC8V1tjTLtFkLowIRSBcmd5KGRDqCMfMAsV7SD4duoGKeMRS6jQ30gomy1FT+6vTV
	 K3O2WN3nW3ZkA==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	kuba@kernel.org,
	linux-hams@vger.kernel.org,
	Bernard Pidoux <bernard.f6bvp@gmail.com>
Subject: Re: [stable request] ROSE memory-safety fixes for 7.0.y and earlier (merged out-of-tree in linux-netdev/mod-orphan)
Date: Fri,  4 Dec 2026 14:49:54 -0500
Message-ID: <2026-12-04-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFAa3YDu=Qy8CL9BoGKo=ed=bF5j8G367vYzDVq+-f+25nSnnQ@mail.gmail.com>
References: <CAFAa3YDu=Qy8CL9BoGKo=ed=bF5j8G367vYzDVq+-f+25nSnnQ@mail.gmail.com>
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

> Here is v2 of 2, 11, 13 and 15 for 6.12.y and 6.18.y, numbered 1/4 to
> 4/4 in the same order.

Queued 1/4 for 6.18 and 6.12.

> 11, 13 and 15: a listening socket keeps returning -ENOTCONN, so recv()
> on a listener can no longer take a pending connection off its queue.

2/4, 3/4 and 4/4 still have a hole: the guard only tests sk_state ==
TCP_LISTEN, and a socket that was listening can leave TCP_LISTEN with its
pending connections still on sk_receive_queue. A connect() on the listening
socket does that (ax25_connect(), nr_connect() and rose_connect() set TCP_CLOSE
without checking for a listener, and any local user can call it, even one that
fails right away), and so does the bound device going down through the
*_kill_by_device() paths.  recv() then dequeues a pending connection's skb, and
that child socket is never accepted or freed.

Could you do a v3 whose guard looks at the queued skb (refuse when skb->sk !=
sk, the test the *_destroy_socket() functions already use), or that refuses
connect() on a listening socket? Fixing it in mod-orphan first would be best.

-- 
Thanks,
Sasha

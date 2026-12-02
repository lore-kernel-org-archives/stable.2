Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219365;
	b=ACK1dLf58+zqUlQP5+yJ3vlVsK40RZ3qGtvXYioyrKCVVc/T884wdyHiq+jap6mNj1Ub
	 FGKZEmzTeZKKEhE6xVbeB2gZwon6w9fGgB5qzXiEv7eLmZymwxNFsGdAWRwtb15gshxNy
	 lH869QkfQnh5II2keX3Vij9NyQcUvyo/JshpfVrRynumPfNC5MOTXIU9cUTQ6lm6JPzVb
	 5CerdbvfUxXhmFdXIdd/azLqG/C8g1lyIPP6MS0pAdCCJQNMcRV3QtzxDumOLaXT9cqj4
	 rLsZ34aMveUOLeHysSdiwPDJKT0Qye4pstz1DEQe3cPBFnY499reCIyNdCvLCgrpUww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=chABDNkwdk8EUrbYOTKzaFG6MO+rbH8DpHT3b/Jykes=;
	b=t5IzaGbCWihJ2ZdI1hUqjxBZr7Skt0LtNyaUnFn21296pJLNRm9aeqrHQm+Z3durOWfq
	 /BZIwRCdx18zA6T3yNV91FJWcG3Z5E8hHAebFkxay9KwQ+zq3cq4XHvreth07KvONDcMS
	 EQfJSGp6M45NrYFt2G30n0HZ1tqAa9fGhi4CCPFqtTVN7/is6a2Tan9UWjk/HXpiRtjD1
	 OVZAu5Aj/yj/STrmMceXvf3yPJ+21G/QPJwNRDEuqGIW1WQwzAeHa+h2KEZlykdToMC01
	 gFO5ycY++73uiO8ZXmTWlMppYxmIjc5an29mAhLOwBz4xXKp0zF8J0XMtYlMeZRrYnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMgNWs82;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F369B606A327;
	Wed,  2 Dec 2026 13:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMgNWs82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C795A1F00A1B;
	Wed,  2 Dec 2026 13:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219364;
	bh=chABDNkwdk8EUrbYOTKzaFG6MO+rbH8DpHT3b/Jykes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMgNWs82FiNNdq5PKSOwNJs/cEv4WOfi3mF2fne1dPkI8Io5QkbnjyJhe++mwPxCT
	 fdScJGecGqeSeUfJwwd0iZ2NL7Tjd53vxzGZtZiwn3FUUpGKvL6BqJOJcGRBzIlflf
	 erJV7yEGWn7ahbIgkksQLat1GvoxQRdYAZPWTp2UWexkXMqDMy5YvRoq/XtMBbAZH4
	 /JIXjrdCftwRPmlhQGTIJ1Ezo+OieyJHNtK5Vts6A4qh8Enbti/0bMCa/i7h6nQ3Aj
	 kIdAyOOh9WoLiN1EVe64sU+K7KGkGpKgdm8N8L2AHZFiOMT1f70DfAJhORvCVNA8Ts
	 5r2u1kR1X8n8Q==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	kuba@kernel.org,
	linux-hams@vger.kernel.org,
	Bernard Pidoux <bernard.f6bvp@gmail.com>
Subject: Re: [stable request] ROSE memory-safety fixes for 7.0.y and earlier (merged out-of-tree in linux-netdev/mod-orphan)
Date: Wed,  2 Dec 2026 08:48:35 -0500
Message-ID: <2026-12-01-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFAa3YCiJUBSSoNNEBfRVu=SyqMYWHFe3dRLC_amtYGQnGpvJA@mail.gmail.com>
References: <CAFAa3YCiJUBSSoNNEBfRVu=SyqMYWHFe3dRLC_amtYGQnGpvJA@mail.gmail.com>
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

> 1. netrom: clear the choke flag on frames sent again
> 2. rose: answer a packet on a logical channel we do not know
> 3. netrom: bound the resequencing queue while we are busy
> 4. netrom: leave the busy state when the application reads
> 5. mkiss: leave the escaped state on any byte after FESC
> 6. ax25: drop data from a KISS port other than 0
> 7. ax25: leave the busy state when the application reads
> 8. rose: acknowledge delivered data before resetting a call
> 9. rose: say when we are busy, and leave the busy state on read
> 10. ax25: send the data already written before closing a connection
> 11. ax25: let the application read data that arrived before DISC
> 12. netrom: send the data already written before closing a circuit
> 13. netrom: let the application read data that arrived before DISC
> 14. rose: send the data already written before clearing a call
> 15. rose: let the application read data that arrived before CLEAR

Queued 1, 3, 4, 5, 7, 8 and 9 for 6.18 and 6.12. 6, 10, 12 and 14 stay
out, as you offered.

11, 13 and 15 need a respin: the relaxed -ENOTCONN check in recvmsg also
lets a listening socket through, so recv() on a listener with a
connection pending dequeues that connection's skb. The child socket and
its backlog slot leak, and an unprivileged local user can trigger it.
Keeping -ENOTCONN for TCP_LISTEN fixes it.

2 needs a respin too: answering a Clear Request on an unknown logical
channel with a Clear Confirmation loops without end against an
unpatched Linux ROSE neighbour that runs net.rose.routing_control=0,
because that neighbour answers every Clear Confirmation on an unknown
channel with a Clear Request.

-- 
Thanks,
Sasha

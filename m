Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656987;
	b=UVDvBumSZupTdE0BEjT8ak3uO2bbFKgn5MxvQ5Ap3BeYaaMAhyyM5yA6WUdSvThTlbmB
	 FPdYZmaUJvdK6HTauWjyGF+e0Cx9J/CdIzEpfy6uolgroYqTltkfOwLW3/FOtvCn6pBzA
	 yB35tblR7p21GWyPMH9Z4bPWlASSHHGsvz+RGzNoPz6qBFrJ+r7dqichtx3JfNqc8fZ71
	 EgjDDL16w53AZ0Ngkw7BT4w7TaV+qxqAdpu5wBZRsW98dNYTD/S1sCRxNIbsaujy3tVWM
	 Uj1YmhOKtxz8GWRqyso8KxhYXlf41mn+jzHQK7lM0uY6yZVMmA7ovae2FPlpmT6VVDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656987;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2LGr/BGkWcfZaWEHM6L/8Cd1KMWuhDQieADjYr7JFWE=;
	b=zxuLjh+SU5bIpFTBoBHxexXXkD7F4Bm1lsPJggGUZMQmo5QRcKsuzuojEawyKTH+4i5P
	 L32PjUZ4lCxtRDYa1G40eMRLm8g3D1CHqDzsvJRoI+FPmQ4+cJ243tBUGkJW0rijngwA4
	 359Pu6zbBtben7dTcQ7QdifVaRPXCvPNyFAtSAEwPbqn04dYVKQNeQ+3GPih6KpVWSubJ
	 zgojcYwIfKxXK90LgmVO/MVQTEhKHsgWYZOo42PzZprVOlpze7drrp9VO/OaIpu1/L1kP
	 hQUPsPhzdFrvYKMiFljvB+CtC4pCzBQ8rtMNLMMk9nnN/FhYEmHaI5/FA8qPZIVs06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8cl9hye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F41606A31F;
	Wed, 30 Dec 2026 18:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8cl9hye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269FF1F000DA;
	Wed, 30 Dec 2026 18:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656987;
	bh=2LGr/BGkWcfZaWEHM6L/8Cd1KMWuhDQieADjYr7JFWE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=K8cl9hyecZHF1xlHLZHAq5JlIJIyC1TQ0934LH8h3NWCrV60X+WsbdCkl7KEwjSMh
	 VOO5CJUAsjGh/nN0bmksnyw7pq3mCwz90M/aAZ74BWBfAsEGjPfUPITtpsCvtJaspa
	 GWmBve9yBOvz0Pxs71EvJBJkbMfwmG3MpHzBeMnl7lZgRXKRL0KKCRUj32Jnfg49Jk
	 aHok7otDpNHtEbn75RboR3ePATJmmTHKOJnWuajGlKnI1DIqP4S9s3ekWT4oJAiTo8
	 XzaebUe2MmUZCQj+NLOF4a3xsV8u9lV3y/knPRWnhCzKrycRRagGM/wDFlYMrgp9Av
	 E966NtkzPnuPw==
Date: Wed, 30 Dec 2026 10:56:26 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jingyi Li <jinli@everpuredata.com>, olteanv@gmail.com,
 netdev@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, klaus.kudielka@gmail.com, f.fainelli@gmail.com,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: remove MDIO bus from list when
 unregistering
Message-ID: <20261230105626.75105607@kernel.org>
In-Reply-To: <5f911a98-fba6-43b9-b92f-c5852cb9529e@lunn.ch>
References: <20261230001434.1608545-1-jinli@everpuredata.com>
	<5f911a98-fba6-43b9-b92f-c5852cb9529e@lunn.ch>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 16:38:36 +0100 Andrew Lunn wrote:
> However, do you have a real use case for unbinding a switch? There has
> been push back on patches like this, since unbinding is normally a
> developers tool and not used in production. So it does not actually
> bother any users. So the patch should go via net-next.

At the same time, if it crashes and the submitter has a HW to fix - why
would we delay this after the merge window and have to look at this
patch twice?

I'd prefer we didn't ask noobs to route the fixes to net-next. 
The routing depends on where we are in the release cycle. 
Let the person applying the patch push it to the right tree. 

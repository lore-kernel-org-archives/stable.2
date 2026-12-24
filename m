Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083690;
	b=RK4fcWVf4czg99SgHHPL11Zj1uUvHxuyUJQyisB6l3CkA/Iw3k4jHTHeCm4hxHWMorKv
	 BwRYWBhEr9wIE8o3GEALyP3aWONq5EThL7+ZSvMTXrXfqAaSBOgHOdAvIPTcBMZ6taANF
	 g9EjYOiRfiKn2H0zMULZBmBs3mFjGS1uS62vYkT1nGfbBhdxXYal9aTbl7bwb1aIkOEt+
	 FiFf2Yt4sudNLkQoE6tcejkybnmokfxTYssMtOIBbo/U29coIpfAhw6pRKvBnOsX23I8d
	 xRuk9uX2a0kj9i6lgRsDONfMiLGXxA3SLiMRx0T8CAEw9HA1UfBIptOGfGttrGNy1Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qgcs1PRudZAO31KQqHHc8yktlrc24DsKU4+8js1g/qg=;
	b=Qev+lSD3si+LKiRUa0HzUDQiyh3lo/uZS9pyJDO44Ghh3KnMv+vLaPQx/XpBV24cEVVk
	 JY/ous1NumlwJSQaIiNzu7XQafMrAeGusGwD/yEncG+DLc2ZhSVUyvhA4rDbSjr5I8HhV
	 0/KZUl9aojJDVZDrHIGlmZ55UMb+WRf6asnURTk6IjeG50w/cuDDKG0NDxHdC8gqAJSEB
	 AaycZ/O5XCyNvmDAGfnsEvXkhuhnMuMweXsAn/k3fIPdc58ko1ESCOlQYdnqLB0DsYH0x
	 Td2O0l3ChAB+BJNWarff5gpaWo8vqBptv+cKBEH1MJoDeJBaVQ7CkKVBXJT0cGlw0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQitp8Le;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8E5606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQitp8Le
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A9F1F000D9;
	Thu, 24 Dec 2026 03:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083689;
	bh=Qgcs1PRudZAO31KQqHHc8yktlrc24DsKU4+8js1g/qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MQitp8LeGfk3sY9CgUP4tsP97x7ZWlCQhE2jFxwq+RRAyByYBvLUdG0el2jaSfy7H
	 Sxvav7CHAYZ4caWlYyAoOAzJ82H6dap+YaNENabD/rjEnFdE/WC42p2aszQkvr3rDT
	 I1Kn57D7bf/w5XRfS4tk+uguZkxyGFW+2QM0dThXI8lpIp01e46mwZEmV4RCy5oee+
	 2an0ZWPZei6e6UJwM7tK4ky9gY4ljc1sTGsRza3Nq3iD8ASnQb0Zav9jIwvk3HLfCd
	 A3B5u1aZ0bxEK5SnbT25X1wZ5NYKcBe8r9R54GN7XjAbvHqM8FA487UuxPiNzuYVzB
	 5avIBkTcPstiQ==
From: Sasha Levin <sashal@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: 6.6.167-rc1 / 6.1.197-rc1: UAF in inet_put_port() due to "tcp: Link bhash2 to bhash."
Date: Wed, 23 Dec 2026 22:41:20 -0500
Message-ID: <2026-12-23-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d4fc8332-58f2-4c9f-96a7-d7a22ccfd7a8@kernel.org>
References: <d4fc8332-58f2-4c9f-96a7-d7a22ccfd7a8@kernel.org>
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

On Tue, Dec 22, 2026 at 11:05:12AM +0000, Matthieu Baerts wrote:
> So could you please either backport the two patches above, or drop these
> patches from **both** 6.6 and 6.1?
>
>   tcp-rearrange-tests-in-inet_bind2_bucket_-addr_match.patch
>   tcp-save-v4-address-as-v4-mapped-v6-in-inet_bind2_bu.patch
>   tcp-save-address-type-in-inet_bind2_bucket.patch
>   tcp-rename-tb-in-inet_bind2_bucket_-init-create.patch
>   tcp-link-bhash2-to-bhash.patch
>   tcp-use-icsk_bind_hash-l3mdev-in-__inet_bhash2_updat.patch

Thanks for the report. I dropped all six from the 6.6 and 6.1 queues.

Could you send the patch you offered in your follow-up, c104c8e6afc3
("tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and
__inet_inherit_port().") with the l3mdev adaptation, for 6.6.y and 6.1.y?
The fix goes back in once you send it.

-- 
Thanks,
Sasha

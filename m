Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053832;
	b=Iu68V7zQ6rw+66U5OcESN5uL4YncznZ1hT9KQjPe/+9BtUTKxIzmmIb0VSiADE4zvrcm
	 1emYbYCojZAcLs9msnSVLQtId5LKfqGwiWhPfIOAB1Ov0hs8S9Sb92DJg2NaNg2DhpwkH
	 83oPbk8q10WpIfdX+ElwgHgdepfZO5HSDYMnJ6CNXhl+T8jR6K0L8w04SNLLdhgosEZ00
	 Y5fUve2t6VDn7AMxkW07brBOzdgsApmcAX9lcj4TMoDnQ8OTsNgpJDazvq/EVl2plIqJD
	 Pmje5W3RAikPqle0eRrGSAPGvOKeWUIPHXe+eBo+aR4mfJNpGofZj6OOCeVBEOf5SgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=cWR+SZl7JzRhW3wf8yq+9a9SgdPnO/D/oM8qKNWRulqVJdJ6IKcMYc8FFYhuSBppLjS0
	 xKWJ4gL1YgvoIr1Dn0kRgpBZLD3YhUhlaJTQLJ03rgxh9zwil0awwqBAkdyqkdb7jCzBU
	 cpqh1+QGZv8qszMotp3Rt3UbRJ0izcKRrikUf30Z4ir/YZ6vW5B8D+TjzC1Y0JRf4uO0B
	 JIH9/rRVsIge9Tl3/WVJW/BovYkIs+UF6viEpd4/rinB+PqoIm4Q/PjakSOfFPz29WGb6
	 Tu8kMyRu428kzM5y3qnshHYPjTfPacO0SeXR2tTnRalFhAt+eSFXdu3EBB0rnk4ucSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZquMC2BQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98168606A31A;
	Wed, 23 Dec 2026 19:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZquMC2BQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBEE91F000D9;
	Wed, 23 Dec 2026 19:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053832;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZquMC2BQVi760f0rF2Kq6zpEMLVSSmMtepqDGqFCB+dQ1aeIRsmJ/fjjF7gFTGTBA
	 ekupgkq4BKOugusiW6ChYBMRdI3xjbripF3DogJ0g3pIiMiG6V3ECrZ9a+oF1MyPC6
	 3NpQnIzO0lVz0hvpBEp9P+pbSmWyWdwdU5nWFxuuQT9ajcz6NNr6M1mRBsQUGkU0AA
	 /YVqKeiYznWs5cuFU1pmtcntne5eE8mZPH5rh0TO3uM2Ppcu8uhAK/RZBTtCXXeWSu
	 CrlENcoBRCw0xipkrTzfJIAmT/olH5uj8prz/IS5YIHYnTafgh7b0neVq44bUIV0pD
	 1ulHQofo1fHGA==
From: netdev-bot+sinfo@kernel.org
To: Weiming Shi <bestswngs@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+b3e1928dd33a1bd6@bugs.sh, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
Date: Wed, 23 Dec 2026 19:23:51 +0000
Message-ID: <179805383129.3287.10813347224467306489@kernel.org>
In-Reply-To: <20261223191903.2113888-3-bestswngs@gmail.com>
References: <20261223191903.2113888-3-bestswngs@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

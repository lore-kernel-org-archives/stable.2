Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749296;
	b=TyiaxhPmLIb/2RDXIJUKkAg3w4glDYjHl56ZHuiJXXLNYeHigr3ENsOiZpVVvkXJ1eoQ
	 ooVRYtrl25m6ng82pbbZhP7mCwjyJpSUntN5xhzP2fIs6AGWLcFGWG6vzx5D8Qpq8njQS
	 RG7FzpSZp5WyYGOE0GLK4s59nSdm8QvllkdUL9Vr7y5I/AT1qYSDKRIa5kJNErzK6RHGm
	 /Wiko8dQNRCofAEadHjSPzwihNloeORfB4v8J+I9jtyLrzh1XUZcrIDvOvuyl7pkT3Ipj
	 XkBa7C5D0fTGcFcJuyd7OjcxuQcx4rbWSIWbxkxBXiK7OWhjQtrFA8YKGmEGje28CUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=lS3uzPpjaMQQvnLkPZ9woZ2+2M5jLd2oC1ZSIM+Bcc7RGCLBRsABAx7Rc9n5LMypo6Lv
	 hqAvQ7/0JLn8YPK2zGmCcvzX4dRqe3Kg9xzwWhgF+Be+Nqnkix1yfxT89aLWdU1h/cdUB
	 Lh5kyV9L3ezIHoP5XMXSulZV+USjd5A7F61odGjfaZpwVxtcLLi0dx8nnOOARJ6+fvjbR
	 XRdHM1AFbHh1Wj7ZIqYiNyEHnChCECwnOTwMgYPxMoDIe1bSr2ZvZqCc0dkr9ozH1Hk0M
	 nYxoyFi3wEJluAnmml/jwJhi8safRJyZS36xJC+mdOqjhBwnJgJqPZBsKDBRBkmqR+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djfVdQHI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE23606A31F;
	Thu, 31 Dec 2026 20:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=djfVdQHI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56CF21F000C4;
	Thu, 31 Dec 2026 20:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749296;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=djfVdQHIuirv4AO5QR+gmVgL7ZqPubVU1r3Pcir6kKHUuU3jSupV3DMFRMpMXkxRr
	 uB3bj8QRte00hP7uscuWIp05lYxrWZPIEmRkGNYKgrK7LnxrgJ0JvX5Ts5Y+SBNhSX
	 UsaB3d6cwkhXLeLPct3dcgtM8EPyzHmUNJyzaKgzGAxfaXDwcMqDTax+wkDMxYeEXi
	 BqUwMPgm/JTyfW0eDo7dsTqQuRxuayQ+A4p2zNyTx6O8kh7nV4UoVebHIIJVdVsaFK
	 eUpuqMYbaZN3v7g3v+XDhHW6Y0NBkuzwxLFG5bdzqyL7n+eh9Y0m3Z/haZLA0/MJA3
	 dR5XNmfTGQAXg==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] xfrm: policy: keep held skb alive across xfrm_lookup()
Date: Thu, 31 Dec 2026 20:34:54 +0000
Message-ID: <179874929486.3287.9770984235715274446@kernel.org>
In-Reply-To: <20261231202859.3225436-1-0xbeac@gmail.com>
References: <20261231202859.3225436-1-0xbeac@gmail.com>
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

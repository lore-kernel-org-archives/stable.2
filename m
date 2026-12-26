Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281335;
	b=hE0mJEkjasOXFpikXpCghqX3sWYBRJ1BA/2/YQumzhAjpxlSU5jsJzhcIoR67KN1P518
	 UFJB6uN3mfhII4IDmoyPQH1TQrCjCSCbvi9ZrHGOg8SRth0GGf4PypdeL0qe+84UEgEge
	 fVU9FG2NYwn30XaFpcwbpDp64jRAYHiiLZkaIQe4dminXOsZVLPldsCglTtY2WUOiYca1
	 JxqRh3OeG+5qDTQGIGSnpc0SCuVusNpz7Y1O/F9CWr6xrvntMKDnXxA0j/jXQ+SnzpPzU
	 Y/bsdALWNYYG7DymNdiBPFDlg05E7Ls1a2s42wPyxH+7tQCMmZ2+U13ZzjVMcCpVp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=zZnUN9uvcjkp5kccXu0SN7gcj8/OLNWFcMhxLFxn5EgTapCz+zoo4z0Vlu/9o8tRK49V
	 6dfR+xlyVTom7KoYPfCe6TVX2b5HRZnbzI3ewHs9oy55XXaVyq9YR/EB7Vn8FH2RFmeQI
	 tqdQlDmEcR3jzW9kW+sQQvT9Pq1kidSG3J2qU339zYas6x4PIkvNYE97NIAIdwGdWkOJJ
	 2Vz7tdY+0qmkDXPajyj30WPacY9qUH0fZD3ryVXtrmu3An/hQyr9e3Eh6Fi6sNAhgnkdB
	 UxdAjlM5p2GZe4Yd8OFFMWyzQatS2RU/MLhjxQ3KuemdVEQJGpVBq5lMz4r/F5WuPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8IrdhIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77BD606A31A;
	Sat, 26 Dec 2026 10:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8IrdhIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2961F000DA;
	Sat, 26 Dec 2026 10:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281335;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X8IrdhIxkLCJjziyZ3nQt8fk1uVbVJ5Sc/0E1CJnrZhgyNM6e30slKZkVNtQpIzVn
	 AxN2unO2RBy1WUjv6H7cEIEdVaRTa+SziU3/07uP07WsOURlu+ZtAbm+CJAj/06JsO
	 nXSAvu9Br+uZKR/aiVdSmZG+eerlUZOXeDOTZQP96T9uYj6OmqUdr03I6LgCWpe3JX
	 /kvNy3LV+kf2BVZCIDcaSPVjWcGw13uhU1zGLD0aCSMNOKthIGDZ/ixDo19xQep34Y
	 BzN5cxEXYhOtVGEU/5vCb/Nvby3zop0Nv4CzaJx24xCCBwBHgAY9SHgNZsT6fhOvdC
	 ksteLAY/oHxjQ==
From: netdev-bot+sinfo@kernel.org
To: Weiming Shi <bestswngs@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+c09f7e87f6209a56@bugs.sh, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net RESEND] rxrpc: rxgk: Initialize challenge control message
Date: Sat, 26 Dec 2026 10:35:34 +0000
Message-ID: <179828133440.3287.5930307156512671041@kernel.org>
In-Reply-To: <20261226102304.261699-2-bestswngs@gmail.com>
References: <20261226102304.261699-2-bestswngs@gmail.com>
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

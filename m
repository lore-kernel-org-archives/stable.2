Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197586;
	b=n6PbQbK65kF5Rk8o/ForF23P455NKKK/qkEHnEY2Swb0l1OffoVzqgm7ek8ZW5JIO3w0
	 rsX7tiqVFZUr5Q0eTNj9ECabgAXIVlOCBQqp3bGW7PgRZR2uaDxDSmt/K4oDhuoSL5The
	 sQQHxiTtOV9pOsL09OUBu4cV0EFRJGEfIpg3v8a4wj+0tnGhyMI12F3bJYeOGKeoXqE1o
	 JNg6NUZVaIeQdH+jpp/4h/ucIMo0kUO8lc+ssZjL5PMxLpNTzi8E++GTgXlTaKOPWDZnx
	 jMO3q28CkEbGin+AIHLKzS0I0z81qdxdqTuUV37r3ctsWRHbvK4Df7c2OYJKfPOmdeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=n/krWGF+9rUQ6iDz3s7AJ+aT1UO4i00f7dqn14hx1bKVgzFMrZNDqloirnc6ZrqCoxJI
	 PJfDEtANe4qJB/YwDitax88vcVNM/WkXEQw8yy9EmXfzWA7Un5tcXojin67YerYf9BEbn
	 dZgy63cK8H/mMuHYgJ/tt8qNCqQM+tBe4lb/6KloiV7kZ2CpKnMinn4q6KZdWal7Oqfyk
	 V69fL8d6tuQBgb6m7OyqZvaECOtCGNgtXwc7X+LqcAKjpAEnBEhQW8+hj+FECFIeamivY
	 6jobCN5L9J+5V+ZZ7aPs+Xfiu7VIHmiOiVO89kh0BnEHwCGJl+4dkjSPwLpSFKao4xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GIQqszK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C36F606A31D;
	Sun, 13 Dec 2026 21:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIQqszK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC5E1F01563;
	Sun, 13 Dec 2026 21:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197586;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GIQqszK/SwvSF7nfuDH7vQa7WZ+OPo0oqcOio5Se9ncQOQX/XJx/jCNvJOffMhA+U
	 TZGtIHon64Mzv56YCDRKGDK+Sd+k0vL71PHdOHJzrOlAdW7fvhrjAZCdTFdfdfHly6
	 9bq7zPQ1l2KbyEVGzzncC0DtBGN0Bo9GShBrsywTtVeX0cX/b1gOo/8fk8PhzfgX2I
	 fYoRjmL/HXQB/H/R69rBF5fPWO6+0ZuTBN1oQTdQ78Qmt7uMf5Pp/lYoV1rb64tMxN
	 GbWhDYb0m8WtvewNqfnUHCkFlaOtgqZiv1ta4M9lUyVtFIpqLL64nukfJ0AOZwxhhB
	 1EXwSssBID9Gg==
From: netdev-bot+sinfo@kernel.org
To: =?utf-8?q?J=C3=A9r=C3=A9my?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 stable@vger.kernel.org
Subject: Re: [PATCH net] tipc: reject plaintext packets while crypto is active
Date: Sun, 13 Dec 2026 21:33:05 +0000
Message-ID: <179719758543.3294.16153675523286468236@kernel.org>
In-Reply-To: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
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

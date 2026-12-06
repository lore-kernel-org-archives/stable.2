Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554638;
	b=SR3+lnHVdq4uXocB7I8aNoDSFL5/21RsCu4ftVtIrV22FLgtGa6RymnzQOSZkm6epN2h
	 yyHxPSzGnqI97Mqh62hq/yWq7MvRxSoq4OtXG84N6OpPU1LmnhMho+Fehb3KFGE8GrHMI
	 /WkVnb8onwE8zufwX5YB9kgQA/2P6tOqA9LmwMtSFGLuYOIemlxxtN1PwAScQZAnsEJho
	 PxKsp6AH+AgBk2Oy5e9TpNYV26ovi8av+mIAemjBe4xRTxfZokcUwk3tj7nHYGwNNt9Y7
	 zkL7eaW1rrInlil7UmI8V7N2c2uPaa0OlTSXOJRb0/0GAwSHiRxNd3m/ChMCUJK8smA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=lmRVs/IGs3rUgJgrimn1mYvtoOD1s5HGkX0Y3dmh2IhZM7UheXvlFBoJtk/Pt7BPXV5J
	 tQwYaPfK1PgRd9PjRMo9SOlvliC5VU7JMlEopZMng9x/eIcEjjIS5/g1R+WvTzjumjV4q
	 lUSEUh4di6toHYl6+Q2YYT18xQNK31t/mLd4iny0QsbXnjpWMvjoa+DZ+aICMlnV1pxNO
	 VXky23ZDpafZqQgp6Ncv7IJiJDwJLCBeA4liG27avOSHF7adcPYYwHAfNVNSA33Vd3NS2
	 ue1n054Wno2EYPyw3+Ur7Z+P7DQ6EP3pdaqgo0mw/DZANWR1Xg1SOdHLWtVeEfMMi5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mhyg/aRV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92067606A31F;
	Sun,  6 Dec 2026 10:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhyg/aRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5B21F00A07;
	Sun,  6 Dec 2026 10:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554638;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhyg/aRVU1IggGcUUTypd6TfBQkruwah6y7/0EhcqVSPYfl5ELNeULqTSLv93EIg0
	 hQDqICM6IHOGgn5KV82XnjtbY8F5c0LF3c9W8VbLhrDGTnWG9jYBOTIMUbpOhAHmUr
	 j6Qn9V0eULxHAPOGz7E1+gcPkJYIjHSDsj7Q7rb+oPXdiFMjyMhqUuW8u1/XP6/Ezn
	 A8vexhIarpD6XSdu6+WmIfvlmgtFp7sKQ5Q2QlbIyfy1v80MA99q2W1eWbpubx0MN5
	 yxoJxbncbMeFQN7E0pRSoCaGR7SZVvVNj3dCLx1nNgC9ZaFeKXms7PgfahbxTQCanq
	 HlpvBmy1IsW7g==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
Date: Sun, 06 Dec 2026 10:57:17 +0000
Message-ID: <179655463739.3307.8964647663655164670@kernel.org>
In-Reply-To: <20261206105211.379-1-luob87709@gmail.com>
References: <20261206105211.379-1-luob87709@gmail.com>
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

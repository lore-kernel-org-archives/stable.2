Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273983;
	b=Im4NKtKzaV8ruE53LJHvVu2bQAYZV0LYheo2/qrD2ZKyZgY19UQo5HmISxAeoY6YbyS0
	 Usm/zx8BOF88HsfEThCT6rV4YXt3v07FrwqDa6b7tcXV1JMt04L8knqmgP56Ky6yuRAnx
	 NmAcTgHKm6NWx1OSaED6lCp2wFuTl3neoFHQ5PY3Vx9aIIc+8JVDH74/1gya/uVjp0fZb
	 MpO2eSMO4vINV5N8Dm83Ay0gvMax5r4i9evflXrCdLcG9s2jGtFKXnwjsDDe7z+q0Ntwr
	 OatQ60SpyWz0jAR+PGm4Hoo3gBX5svmzoW6PL0MR+P4G+9Lo45wPFictXSKFdiuuFYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=VGqyyiPqfpOqOp+wXPGqtvPqz34UnjvYtX0djcSpjaMXVJ6Z1njICNxSjG1FokrosowH
	 2GBYoP0TgP4CJzyklixFuPs550JVO8AvRoz1pELZWBAHDVBhXn9QqbsXj9Qzt/hxT1SWS
	 HisLfakY7GzgEW4MmwQzfZ2DrIdHRxYCvIVpCyeSxLrKLT4CLB0kL+nhIwG1xvhHHbD5p
	 xI/5fRaky9lD2KmbpsE1oZAx2HrlF4VnG1ZnX8AUqViOIuOLkKbYQh/1ieE2cccl4qnoW
	 oV4BbSCz+kHgg9kjMwgOdoCnBMkn3THnrwFHyO49LR4JztCOcO7UkBFGGyri601SN8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsmEYN8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5132C606A31D;
	Mon, 14 Dec 2026 18:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsmEYN8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760F11F0156B;
	Mon, 14 Dec 2026 18:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273983;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nsmEYN8mNKJOEwkArySHj3z2zgVOI/Bl3NngvZB+Pi8dQMzv5m4ZFRvSxsKyc/SL3
	 Au9oVsxkXVPUKDiZgzs3cRlZYdMqP+Zcs+J/Vib5FV+O/FreFq3bPRxcWwFBH2Sq1b
	 zO6f58OlgAhteb53BNGbdH1o3ymt9rqJs6C3HaDxjfqiea2IYaV6dG+YbBTa33+Nvy
	 6ZDCBxqph3vSq/TXff+f/K4JjWF74aQPagC1RV2i/lXpPiCDxMnO5V0y0aY8T++eYO
	 cr6nxWF/lSOjBQZs/OFE7oYJH4JbSRiKrwkH7cicZJ8DzwITKyI49ZhRoZU8zJoUw4
	 LEN0RtosANiAg==
From: netdev-bot+sinfo@kernel.org
To: Tobias Wiesing <tobias@hueske.digital>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net 0/2] tcp: TSecr of ACKs sent by a request socket
Date: Mon, 14 Dec 2026 18:46:22 +0000
Message-ID: <179727398202.3294.6896413585056627462@kernel.org>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

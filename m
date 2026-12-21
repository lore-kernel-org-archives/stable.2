Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848640;
	b=w6dyIg2TA45iIMAjfnhG9aWGWr4LPW/ImdrKlb9bj48EqLSjDlwcOBNkavRXhdnKPabD
	 W+QHpJV+PSQjhO6TLzR7EIqaD3197JGlMgXVibSszAtI5ssKBiUL6z0vJAJ8/rZqEyahm
	 emmC7NnbxLeSdksOBItIkg9dh+iLgSDtj5fdQ0EjrlnNAP5U9NS1/3IfOJJl9LGhHNQr+
	 We/yjPK6hUOtDZGNnGeJIGC9u6SAhN7yrkz5MiFk2eQQpLVuHqdhaW40ikKTFR9nZGPFT
	 EnTGV8pEPSW5CzTmJZHW2zEx7/WXVoXWhe/wlUiG7wEg2n21XfFCgZzkDpMV2KUM6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=uX2cgSX/ZIDeFXxGZi1YOwpAfKiiEDbsWMLv9jaW6Ji5mbsLhelY45gf+G5V3rjhIptt
	 Ck6MkE/X4hKuV4x3uinBYGtqfYjqme+SjgvjBSrS8wlcGNshIQKgiZgP4b76Q6mTHLGcc
	 QWgWWeAEsCutzlGR0HNu/+hB8PUggzMDH2KWwmTvqCnm7EKStPY0/3Z6f9rR0uShSVUP0
	 Wyl1Xqqm0TXAGlegl+z5zJRpNkZmUiDEUEg4rGTQVT2rkdVtRt9Jqn1kPbkImJ0E5fY65
	 Khx3HnDRiy89yxqZzH1TcbnhyX4peK/7SbI0W+cE7/npzxjrXqrZ9cZlkvicpRcU7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKYdIaOX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A86B606A31A;
	Mon, 21 Dec 2026 10:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKYdIaOX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C711F000D9;
	Mon, 21 Dec 2026 10:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848640;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VKYdIaOXFXOk37BZMkcwF+UTCWlrzjkF0woFW2HqaNevvf/6kz/4yJ8ANnF9Fj4Ke
	 6vDFmFBvf4weTxYClrm8f4xIxemu1CIvk8YHyKD4RSBi51aVjyIK+YTZnN4F/yAoGz
	 9GeL3NvlmCN3sc/k6NbidzL69yupLt+t49HAUd48aQkECgAW8i8biCdQvqtwOEpxIM
	 Dp63H8z4UaHOgFpPb0cSpkJbOHLQVLj1Xy+NMgqr+T+PlxvTJsPWdibI9XCc+t4n6m
	 +jcaYMscV4okd2CtW2PJtToMjyT/MT9y6WglnlAPSlKdrFJehcGAVobY3P/tWrevMQ
	 WQllLTrqkDwng==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: slicoss: reject transmit completions that
 name an invalid buffer
Date: Mon, 21 Dec 2026 10:23:58 +0000
Message-ID: <179784863898.382735.18049297856046460551@kernel.org>
In-Reply-To: <20261221102054.757760-1-guozh23@xiaopeng.com>
References: <20261221102054.757760-1-guozh23@xiaopeng.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

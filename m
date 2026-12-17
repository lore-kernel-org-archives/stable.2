Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492440;
	b=VfyXB4KBY6yxqmcNS/6YcCtidIkrxAWq6vJbsY/+OjbciKPMmWYsR9+uAMdWSLiQxDhX
	 /QeC0YEhqj3fpZcqgiZxlslZ0QYWOFyVY592pmUKX/aYXzweS1K9qvlD1nvoS6rzIxKG/
	 TbRedkn3Ul6xgh2UIyGEnO4bmfqLrEQmN4LsBg0oj1KvO7YGxDIP9KmUjS/hzo9PBYMuX
	 odyA15zWzH1Hv7ay71BNKPhJoEXk7YU8GHiexnBRXMDf2Ihtj9OlmsOUvtsIqRfF7gzXb
	 A74AGBxAsc8OGVTFPSl9bekLmc9BY1nArEvt9r6E2Thext/yJ558JbYk89KVLCJacLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=cVuUkCelsR4FVst4VIYUqxdIprQjDMfE6emQ3Q29zOHI+KQBX//KLRo/9UMD5UcuSg9X
	 va/8hXnECf5uJhhsxJ3XZF4QaFAUM/7OEmj9hIduQIp2WJiIyIvqpXw8qpCbpQnNSTGuS
	 Hxw4nB29ul7Va1oQ0z6pvXaNwzAQTdKMfKhOBCB6Gn6nI5oEd284txWZtEECVdPWuWeUs
	 VwphMImyqZf421OGPIxf9ljwyg7HiuXmdFO81ABk6Gpsyb4odvCifwXE69epxgso9GnjY
	 oZ7mPnUDEXzfLqkprJfPukABRzXN9fw6jcKeUdoVSYIH1SlZYn0ILRe6q5R4TXbarMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsDP+5mP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9ED606A332;
	Thu, 17 Dec 2026 07:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsDP+5mP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DF291F01565;
	Thu, 17 Dec 2026 07:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492440;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AsDP+5mPQc0boaG/CyufcKxOsOMRWA7w+t9WERSukSnVhJSBpdM+Hu4BpDDsgKMMb
	 qT5g/UPsPnErQjjvtxDyON4EO+kPHRzNV3OnQcnmMq5ZWEdAUZcrIgwWZByuN5xCOk
	 Wv2kC0i5QF8LoA/Avf3Eq5SJctmJOcPiyDB1AXcuDsntfAvJ0sslJ6CICtS+z+HJF/
	 8ju4zM9SP67AyFTE8IHHoLZbg5rtwThhQ7CKjklmFQGa0tJkPbDLk4rwV52F5WD4RO
	 4xiNV/hISsJScmuogniyX+mRQtiWT079DD3x6cnfLT37fOcsSeYdgizJ2Mh92a/Ffk
	 2s7VFRF4YTfCg==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
 Keyur Chudgar <keyur@os.amperecomputing.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: xgene-v2: drop RX descriptors whose length
 exceeds the buffer
Date: Thu, 17 Dec 2026 07:27:19 +0000
Message-ID: <179749243918.3303.10609848965754912891@kernel.org>
In-Reply-To: <20261217072121.2322695-1-guozh23@xiaopeng.com>
References: <20261217072121.2322695-1-guozh23@xiaopeng.com>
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

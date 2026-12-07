Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613720;
	b=V/qzKCVBO4++mgQFi8FfZ+U1e5f6+CKiXVj9VcYLh3ct0/HImU99Css2NL2X9H6Zgd2H
	 q+8goxUJdatSAWyqbdNlDjLQ5mH14MSOhCO1nUgPCGcNyZL7DqvPQ3pjdXtcU1e7KLeD/
	 9tZby2DAtyALxxnnH3Oh/5zFJCMLpyNfkrEwMycGPbseYe7tQZbgAFb459ITwTKTtAHyK
	 HL8QfAo6hPwTx+g2NjR9jkenPq7aQXhjKBlcxmE5388U+y5kNFAZvYVP5dL+8rghdeZds
	 zkGyr4nxpu8rOyORFScroRWwAhI1u6IS84CN7XLYl6ZAjcAuo9Mqct0h42y/+kObR6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=FUcntyYHYaUrnBceYA5CVpzKx43Bb+GQ81ar6HgpHyrbkV1nhWoCO9c9t71PVNFA530Y
	 kMe5OltRom1dwaYYFm36Zw+Bgwy5y+/E0fkq0BMu2JbTNCdGR+vpoRNm9tMAdULIxK9Oc
	 eFPR61txdKqHAdOVQh2JWt+nDPJNO2bXQYCsesO49UkFTYgQBZvAB6AUgm9jiJya78ocW
	 vn2umDGYu/Ey7qQ4rrz8kjNJtZraG4yVTtLfJf5ErlziqysQLYY9O0NZmfE/bBFNIl8ds
	 2wtWmgoxJQjGeLg4ixZ4HupKNqveDuD7BgZFwuQzOAwX9NCmKP1Mb98Fll2C9CDNxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUiky1d4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFA1606A31D;
	Mon,  7 Dec 2026 03:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUiky1d4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC59B1F00936;
	Mon,  7 Dec 2026 03:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613720;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DUiky1d40eVxYHfM0ccCWVfp9QiLPqL9y484VFknB577BzjUnVnpHLTkW89KcMIrc
	 VWBSltG1kyz9PTdbAot+7V2dg1hZ1rsnbW9qZcYGfy2Aes++oWkzOJal2b/UuAUHVG
	 ZKfQcj2e3KMfUjwBPGmZh6/cAGQ0cNFSBw49f/ix2Ed8fObFncl3+S3hhuc5VpxXWX
	 4heqftT51O23b9EA2ZrlmMvBDkgt8g7tsQYUxSs+REQUlLvgbPD9jOmHB1LPRnSVA4
	 YRPmv1Mt4hEK2V1Rsj69A9qVVBoprBTNzEACwevDz/zktjOpOKSZgwD+oqEjZs5Crw
	 8M7OYzMv7mklw==
From: netdev-bot+sinfo@kernel.org
To: guohongyu <guohongyu@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, xuanzhuo@linux.alibaba.com,
 guwen@linux.alibaba.com, lulie@linux.alibaba.com, 13057616121@163.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] eea: do not credit TX completions without a matching
 descriptor
Date: Mon, 07 Dec 2026 03:21:59 +0000
Message-ID: <179661371923.3307.75502293691813201@kernel.org>
In-Reply-To: <20261207030832.363137-1-guohongyu@cmss.chinamobile.com>
References: <20261207030832.363137-1-guohongyu@cmss.chinamobile.com>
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

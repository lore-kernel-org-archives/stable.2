Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233864;
	b=5E7JbRXsMeZno9DMRYHlPYBi7DLu1ObNcOdAEXhITKDfCeuPTixk4uLwEPgfyflsM7gW
	 VLFchjGtygpDtQkR9AKMj3u1lu657kqdoAcV2GfnP+EcJDHxSIhNAX0nLIZNs/Go86pzf
	 XCmGyYggjZI7g979wNo/Z9fBLRgaobxy3hMivFl3PeQ161M9IEVPpBCkx+UpkmP34KeDb
	 5M0/x9QSoc6aduRJRv1jQLUDaWJbrVgsFCy+ovJh3UZfRmKJhWkaxmm+9c08C9HL7lhA+
	 AGCKJyXVmIiXmpld7KdTUgPU0cbmdy/Z60vg1BoXEJds2nrUEAIUe2q2hwzIioSSS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=I8Q8O+Xpcfq+gl18EEJJzttCDmpshW3L6pOJdQwxerpM6GM7ph9dSkjji3ZEexTpeOo8
	 3bgbZE07NXia044NlXmx8YZPXlyTN0QljL+0M5G/OMfC6QVph7YpXEuvutlfdNCVhP9ex
	 mEf80Nh0mz618Ocg1ptZN3Hd932xJFbm9vAcFE36Wk7J8E2NOffsbAB/AmOof5nJKaoMP
	 cqeahW8ulhz/vZqQXi1mOgvi/tDn/mfZ6yK9KSri1duzq8FRjbjBaOsbp865zanR+MuPM
	 F956VwjEwSJpsTTuJupOXMSRIm5ZaTXKDjZ2xJHS5Flj2NA+CJlnLXUnbcBy8Vso80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/sYe4LX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D65606A31D;
	Mon, 14 Dec 2026 07:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/sYe4LX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE371F01563;
	Mon, 14 Dec 2026 07:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233864;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L/sYe4LXIyKtDoHKOLqalGxOoRynHbQ6hzbTdbSgUMjuZmSIE2C6co4l7NJXUMz6z
	 hMpntGq86MyPBqgaDaMQKII3iu2usdN9lHYh2Punz+7UOxCCltfXk56QNRopNzB7tU
	 Ja0rfXNRvGjL6wFfdAU+W7jM3y4s7ttiG6lrVs6gg9YMRhPX3Ry1Xt/+StX+CdJLBS
	 OArsVPwq/JzuJ8uC+gzke/vrPlWfDdPWENYzrq/mVOvO+OgoFxWMNlINioXVZhoGMg
	 3jolx9bHkjOR22BXjDttunP2FbJ2IvsrDuDxwqn+Jhx1927Vc5/yWngB59hRbLlgos
	 v1J5+Hkc/gxFg==
From: netdev-bot+sinfo@kernel.org
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Niklas =?utf-8?q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 Paul Barker <paul@pbarker.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
 Sergey Shtylyov <s.shtylyov@omp.ru>, Jacob Keller <jacob.e.keller@intel.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net v3] net: ravb: request the IRQ after driver state is ready
Date: Mon, 14 Dec 2026 07:37:42 +0000
Message-ID: <179723386284.3294.7945701601118423206@kernel.org>
In-Reply-To: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
References: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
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

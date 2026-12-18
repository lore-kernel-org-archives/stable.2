Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611106;
	b=24DJDSZahsijEzGYntFN7d60JiNjYPEWG1bAVK8OqBrYq1gUNUrZTZMWE7BvlLzY/IQF
	 KWKZBfy5dfU01tv2hGjfRn79UBpICRWqFodax3yTWRyOuzXS3FzO7CcxWxzyOBuKGqDBt
	 y5YaY++cNAJg73wRZ584Van7lRV/QOK+hGbkMsy5HgbEKreeZlO0p78nmk1uN9dqf32i0
	 OYr/hqIoCz193YCfxri5/TI53uZfdWsa36bBQZNn7AFeZYDIaan5/4ITnSG+SrcfpzfA4
	 XTRZ7TFs6f5L5jPDaK568RCIdsGd1vmurItWWkoMHMp2dYtIsj9x4xOX0FdgBqHE+NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=o4C1CJLdEZfAhdRYQIj4sABckEgCrePngjFwNKq4cFK+Xw3xHfyPIaTk0QiPgJupXsko
	 9GSMDEw6KmO6Q6E/g/lHDVMcelC+gsG0PORaYwkTKh08DlnaXpXVA27HG1Xk3Bhw9xobL
	 kIH64edZ9l/5RmBA9PJWSN3Fu3m1cJIj7ur6KztoR64CqKrqil3MaaBw9NAoeW2+dJj9T
	 A1jb00mQGXHG8X+e0JxsXrO+cwMaj+hADXnPNS+M3/APyWLBVnn9N4x71a4OrLEu86vw1
	 v9Ney2x2A1QRSCcVampvTjMMxs05SoI47QCUHPJ7p8E2owPAbPiobrQt5LpTB22JnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7KMRphT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8025606A33C;
	Fri, 18 Dec 2026 16:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7KMRphT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBEE71F000DD;
	Fri, 18 Dec 2026 16:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611106;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J7KMRphTyixQcA4gM91OWF+CWlGa1xogWEHAiTeKjfKROaDJQKdPpc5aCqMETj3XF
	 hEInavbcsiIBa+av2E7kxnkCr1KEpDKWw+E6wnNLodT4OH4fERSdWPgYEaQEUptTai
	 JcRh9WVFgDlpiSSjUAYIr9HTqHE5QyLmKG/ZcQ3+ktB+PLFsYY+UhAywJ8yQKUN/aJ
	 3RvvY8FnF081bpH0ImvD1n1UA556gkbX+xQ3Aclp6QOlYozeQqM5yh4MOXgS/BnKbD
	 3QpN0VRKJwgBl89Wf5MDDcfMpyM3rt0szjishiduC+FQ3OrLsbi4jDdyW/G+PidZ9G
	 zz92bIz9BDwNw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
 stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
Date: Fri, 18 Dec 2026 16:25:05 +0000
Message-ID: <179761110537.382735.413853240680488253@kernel.org>
In-Reply-To: <20261218143146.824403-2-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
 <20261218143146.824403-2-mkl@pengutronix.de>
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

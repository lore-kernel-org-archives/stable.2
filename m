Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611027;
	b=J4qShIvxBNVLXR0fnZ5CVz/iCZtDz1Y3STXSOvMsUVCJ8xV/nbev1G51Pt6wRfDMzEFn
	 qlyKWd16n2A3ijz1V8Oaw7opELPOoGBVA1gL05oGC2WoLiK0IM9GtPABiWJwGa13dcyqE
	 pCUXxb5pV/9l6a4YiV1cBvEuvDdgogKLuUrVE6+fdDp04h5RqUB+6NhHjM/H8qWt1COuI
	 gFO7wHiQdY0VnZubqd4+lYX+pBcDbG7e9ETDD5faIh1fnYlSmHZ3zACJj46FxK0QnKDai
	 ZBr7lVDDb/rA39IkFO7zrk/3AmlemWZILRO/zzQuPMHVHAJR8/Bsj19Skxf8OeaSRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=gqknYfuQbqUR79oA/eccrpWwBF1Grdcbj+cucK/Wd+q6fyQPk9sGOvnYaBAim4PIHkFN
	 RRh73gsi453WreHF0toejkGNZHzlB6IfXgAqF2AeBlGGwZHvNMspW66kZnnfP6qURkwwu
	 q3ExKLA/H6VWfq1E46e/LD5CNDEfTHzB7h4iuhrfiNKrsQTRLafzoFeSI2miN7SlkZ/Xm
	 nkBSKadYhEkr5Bf44qYrbO2XCqEjqc7+YVTfBhYYLK8E9h40zrDS3Ke7FHmlDG/7esRGE
	 dpG5rjNbomzgz7//1I74KR4KRbkanbbLMB1sabfBGzN82lJhLNDblJgmQvTocMvoAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlgvbKYE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C4606A696;
	Fri, 18 Dec 2026 16:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlgvbKYE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB61E1F000DB;
	Fri, 18 Dec 2026 16:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611027;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OlgvbKYEHNxLPKwYNxc5h2Ou5/wUSXl6utX4wLQ3BU/LiQar09Jgvbs3jm9GX54k8
	 LYbEl0yOs/qIxtb1cPupqdfBd/KHIdJMCp0twIbnPAWzqEo4BdmG54/Ni7cIFZZs0l
	 t0Icvu2O8dBY7qXHXJuMW4oTPt+m8a5AaCiqzAia8k1WTce+/RG4I4QaiVwuXOohAJ
	 dFoAozXOq9ToCGGCYY6ICEhwVi7KIXzC4wklNI3Pf2iCUw5acQXzOI+aRsJkaPcCRa
	 6EcvVA+HJu0barNPcEZaBuLcJekcdiIgxNAHdKd1ILHnnBCAaPMIhSXcTlsC99h3ux
	 WIKoDqIOyUYkA==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
 stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
Date: Fri, 18 Dec 2026 16:23:46 +0000
Message-ID: <179761102637.382735.18258776849428041243@kernel.org>
In-Reply-To: <20261218111320.787409-2-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
 <20261218111320.787409-2-mkl@pengutronix.de>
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

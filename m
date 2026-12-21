Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852836;
	b=M3zED7h2Ejmf+W3ni4InD1QyKmG/Zm0j3CrmcVdrsKZOemj/Q0NUr59snP12mwUWFDlq
	 RlWDnFfI9wWU907ctkG0cvtR63ovIEgk2mlw9B+Src6V8crOiWDrRXUFJsFXbQT8n1QEc
	 mrMTNj/JvaJZZQuCvdg8ab6BNxyH1T4DJWgzTOHpQiIuz+BCc5V+AJRm/Q1esxZjlwbdj
	 dXNCoT01omAAN0Cti3mcZxn6C13mOsp8NTKYOYzvdAK6UyWflgzDceiCjeYvHeDT94jiE
	 p1VQSUsxK8d1Ie4O2Xqg1V3nuGAfTBQazzdVCw9ajayiP1V3zbnfGmO5pzDVmZGIoDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=jlHt4fgqShAgFFqX8QDQL+dwtDOUgreA1jk57rkdqck+KO6LPx7Ad+0pxZV5JwDaQRUi
	 TNLfEVgbTvdwM9XA8BfG699OEASvamcuJ2mv55HpFvaXeZhHaLKlzQI4i9Axf/n2IUMQS
	 c2oaNtXMLJF4raxnEKfHCrOnzi9gDr7CW6q02++TdialpYE3a2+VXUXpGhbrCvtDu0ALQ
	 7AHwHBS4F5nIvXOZqIPi7VWD7YDOQIQslAK1+vVbylUpYimib0vxjTgUABgM+WK/1Tvdz
	 bpaYNH/oBGmdwp62F7O90t604NIa0fTef6Ub/bd2Mi6k8izIjyVDGp8kCo14FnNepyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJeiDdiU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86033606A69B;
	Mon, 21 Dec 2026 11:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJeiDdiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75CA81F000DE;
	Mon, 21 Dec 2026 11:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852836;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DJeiDdiUlz6jNWfBZ3glLnlaGa/XQN4NRrTQqyWK+S3hNIlk79ZymlSp2ej67JSTJ
	 pXgTKGdKZPBSJfGMtoQd/x9FMpVdnyHOsn7GpfGxDlUC5ZuG8a+J3V1rAcL0Z9R8w0
	 4in6lMQjnz4ancvEENgt9mzbinuL5dKKtQS9smw5UaZKRR1qWzKx68Mi2oSEdAmIRa
	 lVrCvnmuW28ELq8SMIqGSN/+LngzD3LDAJaLkHNcxDYJWb071W/ysTkhlllKt0u+wU
	 IBSvyIg4kTEmbMQusDuTXlWkUKeqGKfLPYsRV0uWVGUJdHbZcaXoSwKMn5PiLyGLGi
	 sMSC8BV0yK40Q==
From: netdev-bot+sinfo@kernel.org
To: l1za0.sec@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH v2] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Mon, 21 Dec 2026 11:33:54 +0000
Message-ID: <179785283498.382735.3126917876145801492@kernel.org>
In-Reply-To: <20261221112817.585657-1-l1za0.sec@gmail.com>
References: <20261221112817.585657-1-l1za0.sec@gmail.com>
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

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724073;
	b=ipHTN9Z9yLGPEbi3eHYJ9xNNGV5TZnFHujB7Yu2GUQ4GeY5HQUOJLX/w8FTMQHIgBFcY
	 TKorHXsYZ7MBBO5c6jKAX9BzZXQuBSPv2DxA2z6Kw5U8xLsrH7t3dm6L/Hquaq1NTP9Mp
	 x+DmLsuPIuJAPVlfih88dM20ZMskgoBQaBrV7nrIu4PGjaREh9Q6CyRnZI94MDIbiyZ3y
	 c5eLHvYERiD33Sod+F+iR8rTCL+HqDa809kwiokGl3NucfwLgMHXbPxoBGAmFx4hEz+3g
	 I3J7X2XzYddg4cONcUPOOO+//5BRkuq3TN4iwF73qTWVLnIKuzF88EYQaqIm7HT527w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=itRO6GPYXsuu2o+hk1pK/P3tkVsuZFA8v+a7ZmyS09GZJELmwwDg3myjTLh2h8jUYcnG
	 Ai7Ekh9bV7yfE4Ua+mkCWNLgcS/E3CVHQw0Y301PB03L5HIn3Vb10j0DfPC2CRoslxoja
	 RnnsFT65SmPIsZrek3rg6/3H4R9QUfANkoZJaTt+8eOV4Dn+++r4L58idxRhP4qgeotpo
	 v8qacW8DArBewzv6CN2RgoI+MgQNjJJ3AQ3GpRysLJF0G4UDGCZe139K98rWFlVFDvb0j
	 DfJAOkNv7LahuO9EKMtHx2hCgv/bGriz3lGPY0g65f20Xds+z3ZhBZH/U/SAz8VNzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VXq61F/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC43606A683;
	Thu, 31 Dec 2026 13:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXq61F/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C761F000DB;
	Thu, 31 Dec 2026 13:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798724072;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VXq61F/ge2aiHfHEjJZx0+i0wzSqoI6RzzDGdJzePPSyP3z20FNkMweJmOGjk5w41
	 k/jMTQDRcaLJPO3u0Ov8lcwLEBXmBCaY1e/9PyLyf2+2vEJTjcCZwRxrMOtdQEeRXM
	 n8Tr0B1AdHd0de8AvESET/52Qe3t657aFqGGtntFFImxxbiL9ltUUc8+9zBmymcEDy
	 vSUTXrshffwEWR/SkwBKCeNEEAqvmvCxlqCj71u2l26mPMtpO7ksUk+osmXnnIPF9K
	 0hwF2rFGlbI35fADVmmNUrvNghW8xY3TLLnZJCvYF+dim0FDSy8ZjKl0Q5u7HxjdyZ
	 uGegEypogatGg==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: osmocom-net-gprs@lists.osmocom.org, netdev@vger.kernel.org,
 pablo@netfilter.org, laforge@gnumonks.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net v1] gtp: Take RCU read lock in gtp_genl_send_echo_req()
Date: Thu, 31 Dec 2026 13:34:31 +0000
Message-ID: <179872407165.3287.11683317508155371633@kernel.org>
In-Reply-To: <20261231133024.745436-1-18983559317@163.com>
References: <20261231133024.745436-1-18983559317@163.com>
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

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797586;
	b=P1k0eMyG1KoD41TR8CfMKSFaY+NHiMDxf8SSsFj5atAIIDa6rCZ+QmGeP7FzW9D+hyMW
	 onUu+zbKdbH9RII0jd5aUFQv8ox0JLI1PHssin05wdCkdQz4RZQ+f3YHjS/k55rWJOI44
	 qjEjikCaWEeIKY/BN+Vi8Gahlp0Ee7ShNxqI0jEx1L/JVhk3u4IYTCbKOCNBquTLDOnBt
	 C3N12r5OwBgezT01SnQrUggmc8D7FWeJjIlj5sJBcKjjH7uvCli2L8I1ThaziT0SJ2DLl
	 hZEwL7XvmPhLaKWjUs3hL2xM0NshuTs0NIivOWNlek8IgxhyS0ucBKrqqUZqv7zu1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Kloi72mZxgqhuDeKtLRd/MgEsypE9tBU2mXw+7CGoBxKB2qhwLlGS2/EslTvukGAbPS8
	 w29FFzSvmpKyIuwb8LtmuLGwBWEHLsJe0yg2u4CPCufh8ryook0qHD1O2brYD5vrPgD/w
	 YcisLt7nTRff9CHJp48D/Ugauj/nLZSzcTte6VjgPKMDtrELJnb87/S62T6FSB7PX/pN/
	 79ldtVl6zj3P2f/R0FFs96UnNRiF+zGBcGXmr7Avllduw0vwyr2V/kzQvfxN9wAGi7OCR
	 oov/EKYxi4stib7rz9kXPdZQc70d9dp7o3dmt3w69DVYslO2SzIXaWu96WC6sP+hU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo0p55m+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC22606A31F;
	Fri,  1 Jan 2027 09:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo0p55m+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69A71F000CA;
	Fri,  1 Jan 2027 09:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797586;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lo0p55m+Am6pzDiVzksz1UIpsauRQMMpsPBeEDY05ClLJ51Nax48frH14QcbgoMER
	 /vqr07/EnYXw1wrLvmPcm7LXXijfpzXSYqIs296P+VjeqswB4X/UxJXBp82mdkzree
	 8j6uGOQVz/eRFmTNVoAheZHRbDHYA4ZxlQWh21FqsQEMKmhZM1dafBOi0mov//eD9C
	 mIfXxYYdsVNTAkMcxFPQUrZFUDyE4iNNjbDHyRNqEHkWEUETXKrIcjBpAV7cIlbqxM
	 58m4ZvhEkQuCUB6rp1LMsreEMKv9cFHAa/KpUp2jq8Es8uyqjmMFK8/mGuzy/bqedS
	 85d+Kk0A3j2sw==
From: netdev-bot+sinfo@kernel.org
To: Minxi Hou <houminxi@gmail.com>
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com, jhs@mojatatu.com,
 kuba@kernel.org, linux-kselftest@vger.kernel.org, matttbe@kernel.org,
 pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org, stable@vger.kernel.org,
 tgraf@suug.ch, willemb@google.com, zoltan.kiss@citrix.com
Subject: Re: [PATCH net v10 0/3] net: openvswitch: fix a feature leak on a
 failed change
Date: Fri, 01 Jan 2027 09:59:44 +0000
Message-ID: <179879758440.3287.789604633420568133@kernel.org>
In-Reply-To: <cover.1798727565.git.houminxi@gmail.com>
References: <cover.1798727565.git.houminxi@gmail.com>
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

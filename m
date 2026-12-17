Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529435;
	b=f8kEJHUDHsfXwA082N+GzJGydBRwgZRr/7nTNQpcX0SNHVow3F/bpMXTBpq3sLuzgsVD
	 A6oam4OFQLDKCbKL4MVR4mx5k4896bjgRCGotc/0304mRhkoTMysFHHQOPqZkyBej/+NZ
	 IPB2i883+MFIGgbb1ZLrXk88yj0cne0JX5iC0b8RERFDQ9nAN/twA4q37Hn2Avbj6VuvP
	 G9Tko7oAsWXx9Yy1S8aEdFEWLOMrJva/atbvJC9mo9rVx77Hq9DLKAxmaOHO+wvsmY6j8
	 A5+R9nkzzS4zAlA59IFuOLcd5a//AW4AfApjcd9FaCLvvzPJAeQTUxY3XotcEm881Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529435;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CvZ9pR8r29JmL12gYNSuddm9MDtaJlsL5XtzJjvFoII=;
	b=yJCpe2CTE3io43aJeUfGzVn0Ld7I1Ibv06174+QxV+KDpPvzcSRO3T/m58FPZ2tEzvO9
	 B+eleA1hDI3yM66PbDClspUDFVgP4WLq41IPFaZP1R3MQHeOqr4eU9sT+JZX9gezK1ow3
	 lnwVTAskPAz4ZolMRTsO5T1LfauNadTdhyckYfvHH/uNTvF4iI5TrV3KL+YlosBo93adn
	 gq1aExgJbiXIk0lhzuRZNsPnzDTRMQSnAn18E5hfnXKW/q1k59JsufxiBm3STB6vSJFgT
	 I/X21t9zt3SKqap1ionMSFiEB6Wl4F6e8ipv0X5/g0rYPscmTEmmzY59jtuCyGx7M8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmAP2dIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBF1606A323;
	Thu, 17 Dec 2026 17:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmAP2dIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77F91F000D9;
	Thu, 17 Dec 2026 17:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529435;
	bh=CvZ9pR8r29JmL12gYNSuddm9MDtaJlsL5XtzJjvFoII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZmAP2dIsufhkZUox9OZDJxdHBiCkwtZLICQxQnQeniSYc4qCkaRtdneZDkG2+LXM6
	 32z4spTsPIYDU0iXOCE/eJS7/zKuuAw5itF/iqS05O8XHM2rVAdIVMhkcDcjFmzG2x
	 EI2WEHEf5cILoZhvKUfvYg/X6yy+HUpIaag24Iy6HVZT6PYGei5Mfz3XbY8TrX+SOQ
	 O9tpCIAOjVhz60b+xK+fUi0BCIqIeyVSANwn+GoQb1VNg/OVIw9ijPKpjBlIxVV9Qi
	 jnvq6waf+B4rKXbJQQG45Lr42d2aF3RvvIx8pIe0YEAz5FJlWNYuq1c7a979z2BDmD
	 UIKxSHH8fPkAw==
Subject: Re: [PATCH net] tcp: reject connect() of a former listener before
 TCP_SYN_SENT
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org,
 netdev@vger.kernel.org, manas@hacktron.ai, stable@vger.kernel.org
Date: Thu, 17 Dec 2026 17:43:54 +0000
Message-ID: <179752943432.3147.7122516827929843395@kernel.org>
In-Reply-To: <20261216174200.447232-1-edumazet@kernel.org>
References: <20261216174200.447232-1-edumazet@kernel.org>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] tcp: missing Signed-off-by trailer in commit message

--

[Severity: High]
The trailer block ends at the Cc: stable line, and there is no
Signed-off-by: from the author. Per
Documentation/process/submitting-patches.rst, every patch must carry
a Signed-off-by certifying the Developer Certificate of Origin. As
posted, this cannot be applied to net or picked up for stable.

The changelog says the fix was prepared with the help of an AI
coding assistant. The sign-off still has to come from you as the
human submitter, since only a person can certify the DCO. Could you
resend with your Signed-off-by added to the trailer block?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216174200.447232-1-edumazet%40kernel.org

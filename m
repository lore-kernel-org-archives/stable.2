Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732384;
	b=LLzziyEo4IgU4zmrFwZ+X8erQ8dpzackXhi4YekzEInMhH+ZMhdlpottORgQU7+iAdE1
	 j2+CHAk+vO+i7zOszeJileqXJEvewKpqSZQyvGEaLrwOAj72H4TVhESRKApc0jJo1pTtJ
	 bxBIhgAzicXbvfmqMGVAZ9s/qi7omAYWkr2UAEF6H8aphqoKU3Sp/yTd060upgEBKTKy8
	 Zafr/KKYJ80AAO7jxAi3NUbywjjETbe0DfjdJ8kQ02qUS3z/kokoawzMQ5Xmt1hlIK+5M
	 AV91OpriG9El/HVCU/xggqo631oVoS40kwTF4wLYVhInELYzU67zJoYbOMpYUZK+D8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h52dkqlo+7CKSibbSkICK9nUiE2jioyJYq+nLg4na1I=;
	b=Iq47ZEBjIfrGbEmv04I1ug6O1oXnbns2xHR88F82tMjNSFrwxINJfDnUTezw45GJvvSn
	 gkZrpbNpiTKRuDtbDm8PgsXTcPf1lMl8iGj+PDCRPs0CzYg+sjuYY0t9eWcZnzblegMQC
	 BONMuhPlV5j74CQL60H6UQBZ1ZjTlEGGWjflKVqm51+FAsYD0Iwwi/pYyexJBfTvw0/r3
	 oRB8jzJWyrSIYDbAAckKFCSPPZjyyEfgtVGiL63d/iOhPKVVQRKCoGPL9rLs1pmKqz6Py
	 XdRevzpmbwRnLqqxA5hnvD7MIVPuSjGmc0ntmmWEX0ifYwohn3tF1AU6ZuBDtJSESIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QkFY5RY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22626606A685;
	Thu, 31 Dec 2026 15:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkFY5RY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6E61F000CA;
	Thu, 31 Dec 2026 15:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732383;
	bh=h52dkqlo+7CKSibbSkICK9nUiE2jioyJYq+nLg4na1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QkFY5RY/e9l3L/PWtDL3ZNSWJz97kRX4WNQbe5ctczDNn8tnlh6G7vyTjyMXiqogt
	 wm4ugh+giRyu27n+T8xmynogE9tAJG4811H7htU2G1hn3P9E0bHSVrwyoxfyvtEJLI
	 h0fA1uBYRv9g+NmtmGKZWehNiEuU8h0sGMbfpBEWdPPT+skgREEVrfd4hRPOpVSCh9
	 1JOrWyZwLXl5NPhx/XXLmXGttpRVOCTPgovaHAIxFuP1CSJS/544NdSbuNQYtUnME+
	 uX1CB3PbKMtVK9i7xbA6FbiaYj55chou7ITbKXeqSf20EPV7y+aGDQ8dzoaCyrhOtG
	 6eZvlnRsB6wRw==
Date: Thu, 31 Dec 2026 09:53:01 -0600
From: Rob Herring <robh@kernel.org>
To: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
Cc: tomeu@tomeuvizoso.net, ogabbay@kernel.org, Frank.Li@nxp.com,
	tzimmermann@suse.de, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] accel: ethosu: Read the NPU ID before configuring AXI
Message-ID: <20261231155301.GA410846-robh@kernel.org>
References: <20261231065259.266496-1-congthanh.ml.2509@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231065259.266496-1-congthanh.ml.2509@gmail.com>

On Thu, Dec 31, 2026 at 01:52:58PM +0700, Nguyen Cong Thanh wrote:
> ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
> ethosu_init() can read the ID only after ethosu_device_resume() has
> enabled the clocks, and that call already runs ethosu_reset(). A U65 is
> then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
> MEM_ATTR0 and MEM_ATTR2.
> 
> They stay wrong until the next reset, normally the first runtime resume.
> On i.MX93, inferences that read their weights from SRAM hung at the first
> convolution when submitted before that:
> 
>   NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2
> 
> By default, jobs can hit this before the first runtime suspend. The
> driver sets a 50 ms autosuspend delay. With power/control set to "on"
> before probe, the settings stay wrong until something else resets the
> NPU.
> 
> Set npu_info.id and npu_info.config in ethosu_reset(), before the ID is
> used there, instead of in ethosu_init(). ethosu_reset() also runs on
> every resume, so read the two registers only if npu_info is not filled in
> yet.
> 
> Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

Applied, thanks.

Rob


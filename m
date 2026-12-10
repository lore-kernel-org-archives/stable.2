Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889798;
	b=12qp1iPH+URSi8272o2LLjDRmi8yK0tulhIzQ6SeXhhyt+zWAQm1/wJORcX0V4YVDCt8
	 NjNiD0J+MVf0i3JMrN1G52zhbfgPiiCRNliRMhCskAz6SBPo7dNRSDMlDr7OyuieyRsfG
	 t+Wx6c2ORo2Q5KITwmfOvwykkv2jG8Oj1itsZGVDestGYVsuTerDmflRfiJGvpzjv5mq5
	 Ed7KXXOZR+wJN07X956xTuY+idgEE88Ai24jnwrVglplF+D2SFXpt8yEDnEcBti7BYYI7
	 KuZxQRVirElWKYtyaK+IBUSgYJS7d3+Z7Pj3DtCz0fZoB9lc7cSHkb7MQdTjX9TVFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889798;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=8ckh8R3NKtA/a4MQFS47ia52R7YGLJdJIsU239nraRE=;
	b=1vk/SOH168Ef+IPfgSBA8cHa390qwefEiFekpsfnCPOiHwglfFbrcx62RcR9ZiU6GvHX
	 7UTkhNYXA3qp2f7jWoR0N/Tx8lCpiyk5PZBGECvdi7h6A0sQWtw0Z+Bt0rX+HCsIZ4/bk
	 ATuP/z4wwzkMy7450ZOU/e3pkAw0t/QmBQllRoI05pSMxSlU144k+BH6bH5Qf8wAhwuoa
	 p30m/9MKDvmM/MaY39Bd1N6fUkH8GoChPuHqnMkItbrNjm9O6Q1HtJsWI3HnTd3Y4CW66
	 8l3JEWERExdgBqOKHtT11kEnhNKUR0Szo3rYT2BCqnHPAF+X6J+ZiVXU1VXMdHiUCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CN9h14xS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE79606A31A;
	Thu, 10 Dec 2026 08:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CN9h14xS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1359E1F00A06;
	Thu, 10 Dec 2026 08:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889797;
	bh=8ckh8R3NKtA/a4MQFS47ia52R7YGLJdJIsU239nraRE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=CN9h14xSiKA8B51AnIfWQ5hrfI5DBOo9xoJ4oyM1okgF5WB3PSAxoUUH559wE6trD
	 sUbRUuiZmFQmdcCFIbhgH5W0FBgaLsLC9KLxq1SZfMBbS3+ppDsJL3pwP+71nZOdxt
	 Qpr1XpfpG4VErxW44ceHOkLJGuJ1pNJ91XyhyvU4HfK9zwM2c5hOGJ/u4OORFkFEQW
	 hNkT4Tt7VgfK+9JXqOWioryI8lgsBrgqZXTAvRaLuqgrZebLoxnWp82m8Zvoco2Gu9
	 3sJ6+AddSy1msuDYqPtzO3mmVL4Xxk4Mj+Zv6vhSilcpeSnt3zGxNY1k5TqgpSvh+a
	 KaGumr20nJxyA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 479E1198004A;
	Thu, 10 Dec 2026 03:03:15 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 03:03:15 -0500
X-ME-Sender: <xms:wVwaa52TK_3GUr0yedsiiCZWEhoruDpfWg8NBnXz2bl30C_FHjG_Tw>
    <xme:wVwaa667dwjFGS0_BVksRBkFuu3bQvYVH3v4yHpeu5kdFjH4XWMLTWYBMw80_-d-I
    JAni0YzHw5se3AwXMWttIjIT8fHSKOfxMcxStSgZJObiqXa5U9wHiUV>
X-ME-Proxy-Cause: dmFkZTEyvN6hmsmuvr8Wd4MgqglOGebIUMEnhbxJZs3A8jPTp/SdqOx46VX75M1ad8d4/W
    vTpgkYnfvcEMGfoOQiakMLKF+dcRIgQebImJGg9qzf/06rVD4e6xCvysy7WVHQO8KH2yhn
    db6GKGO6FXLFZ9+dQSrm1OOvKxV0E+gAqavVAsB+7oqaDYFKGgXgyMFfcZLHugKgpx1Qmj
    Q7FWYq4NB90vm2fgH+Acty9uwbzUiDcAVtORXJhLNUdrDlKYuuz+isl9LcHy9+DH0GhqW8
    prB8G5DDabpYNYX0gEaBOggQlD+HeImfb3p0durs3UJDK41lNmbU8sqXvghIt5NNyNsebh
    8fqp/lnS52WnuUBGFP8ARjsRBL2pjFumusKdUGhn8IVAG8lNoki2MBuCBI9+ohPmSyQRvr
    aEEkGT2tiyZfyvHMhOTtXF0PR+7kk34Vn42hqwxOUCwNyfobFpCshGqFmV8LFjk1M1KJwU
    tPt1AUwt5eILaXUzNu/TgSP8umqTU4380lWh2JFdI8YeYVIfMqPDqgnLjiAHdAc5VY6b52
    NI1+WL5vV3FwJjPeqZTnYfX9pp1oaogBxydEkGiBNu52FIvsLJum4nmDNlLUV20OVv1Vsp
    pWNgP8TpbLwmnr1n5TKTa0ijbNhLRWJgDl8dQfDoHRvGb1VFq2f7SHVfIhKw
X-ME-Proxy: <xmx:w1waa-UKqCfsgBm1DxxpBdYfNN3qRIUS5ZNz8Fp_lB1VHw0jD9Ca4A>
    <xmx:w1waa1iAogzpd5OqNvcqH1spNe1Maqwjjz00OMetSe4NuWa5887aKw>
    <xmx:w1waaxYsqA8b6y6p7Gh6sbfkPGRMAcOZP6M61ksdlMhjH-7LfBIqXQ>
    <xmx:w1waa6qNTHl11RWO-DNMxL5vG00EBrci8STFwRH1Fq5yywlImQ4SFg>
    <xmx:w1waa2Pp2lwAl1JNDXPHGOS9KGbZxWzI_sxMvJ1_XGvd0WHbVknWzhBT>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A5703F8009A; Thu, 10 Dec 2026 03:03:13 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AL_orBqoQfoc
Date: Thu, 10 Dec 2026 09:02:52 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Nathan Chancellor" <nathan@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Eric Biggers" <ebiggers@kernel.org>, stable-commits@vger.kernel.org,
 stable@vger.kernel.org
Message-Id: <40109afd-5267-4d5c-8c23-1738790b0c09@app.fastmail.com>
In-Reply-To: <20261210045923.GA796661@ax162>
References: <2026120251-scarce-wrongdoer-3631@gregkh>
 <20261202201303.GA3614410@ax162> <20261202212459.GA2007483@ax162>
 <10739acc-5c60-45a0-9e01-cedea43c1080@app.fastmail.com>
 <20261210045923.GA796661@ax162>
Subject: Re: Patch "arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h" has
 been added to the 6.18-stable tree
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Thu, 10 Dec 2026, at 05:59, Nathan Chancellor wrote:
> On Wed, Dec 09, 2026 at 08:54:47PM +0100, Ard Biesheuvel wrote:
>> Yeah that looks like it should work: the intrinsics calls are separated from
>> the module init code that integrates with the kernel APIs, so that the former
>> can omit <linux/types.h>
>
> Great, thanks a lot for taking a look.
>
>> Can you send it out as a patch please? I guess it is still a backport of
>> said commit, only applied to a previous incarnation of that driver.
>
> Sure thing. I have sent out backports for review/acceptance now:
>
>   6.18: https://lore.kernel.org/20261210044320.639565-1-nathan@kernel.org/
>   6.12: https://lore.kernel.org/20261210044422.704206-1-nathan@kernel.org/
>   6.6:  https://lore.kernel.org/20261210044450.729391-1-nathan@kernel.org/
>   6.1:  https://lore.kernel.org/20261210044534.765167-1-nathan@kernel.org/
>

These all look fine to me. Thanks for taking the time.

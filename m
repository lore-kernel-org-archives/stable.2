Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032787;
	b=m08NyMqIkmvLnyshGtOG2eVufR2uL72xw7uXvft0mKKs9Fkli+0vzbNthaWMP3MX7T8y
	 gzFdu86KELbeo8E5nKXCno17L5+cs1CFJK8/iG5X/nK1iE+asBQDjoNw5VT6qTWkhGtuV
	 aofVbiyQualOz5Nn3UcWlMi/Y2nDaDLvqL3iDtJi8bymEWbqZl2QNh8L92C/FLv5078lh
	 wRY5sxa1LIXPwlaRobKImwkKFTfHEFjhSbBfyhL4GMR9jf8tAkQ3qHOqu9f1u70Z7RtPZ
	 XTrs6SAfG0v+mYVlBHZyYJOJWKibirrrrSA7xRj1aWIwIctnx+jZf17PuMn9rDmEfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032787;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=NxkO1EuZVIPPLP/hCNMi5HJGlHM7jvqkk7veYz6tLEc=;
	b=Ks1alG3UFSUSM12XMOBCYKFQZ6TDFHTcIXT23VK+XI8jq+92kMA31qeZqOEVP4skFPUs
	 KePkXTNqEZPUM3hrtEL4ZZXNpP2Yiqz1CLNFbpVPbqBXso3HH1zNMBSGJqNIYleN8cVEL
	 HhfvV4LNlvUa7jbVvBbKesWvm2D2ozvHH5r/gIj9I42O2jcKItG1AiR7i1whJLLQygwbX
	 +KQ8ChJF5KfBf4BxRDA+lZI+uCNF6ExygZxhUMSwFQDqsfhYzWD1V8eNN02lbHJyuxW+m
	 efJEDnU6a0EmoE+WRtG4d0dOXAl1DmYDxr8DJNlS4V6j8/ZG0gsMQlWIqoC504498AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=GyMtcf6p;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RJKsSQzu;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E60606A336
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E60606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=GyMtcf6p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RJKsSQzu
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 1FA321303372
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:59:46 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 04:59:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796032776;
	 x=1796036376; bh=NxkO1EuZVIPPLP/hCNMi5HJGlHM7jvqkk7veYz6tLEc=; b=
	GyMtcf6pHfzcwGKaecvQvbxhnjtL//oBsXrP6I1M01PpHBVD2m2/YzQZYHP73zGk
	nEEteCPM2fWsdr2JiVX6MFpm870fligGXPEG5X6ulTmRgTP2PUs/6Y5KIr3Ftv3z
	Ozj2a/BMAL3+tgjBPRbq9KlUGSUpm9nY0JweJqKZd53ZLQ2oU5zMDS+n/5EU7jfM
	w92VN2ZgfsuPnuwe6ix8d8qXqdiSLYoi43bUfYiTSDbc8we/24K/cunEN8INFLhg
	kdqmRzr+Q0HRIC1tUwavdNZuDpXe51afUWi/Am4ed45KhO6fOGZ8UmIusgYXx7j1
	eoYG/jMcEdqx0f0HwCLJLg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796032776; x=
	1796036376; bh=NxkO1EuZVIPPLP/hCNMi5HJGlHM7jvqkk7veYz6tLEc=; b=R
	JKsSQzuC+r6tLv6TjMcxVl13Ip+lPwcZIq5hmb3nkEDWORqZOCu18/emo+fHOV6r
	x2xEqdjdxioG4A3Ee2P+ggYXHwDFQIg+ln+StU+7FpYKPTUArtzI2dm6H29tSjPi
	GK8T4wjeZ7ojPNXbaMjRuoUv8k5QHJH1/MeVwAhqAaREOtqPz1u59Axrjdsu+GVV
	7o0hqITZTm98pUKY/CSgV1YXpezDbhwC3uaM2WG5C9BW/4eZ8YUCEsWCah7uS9MH
	UyWiimGA6xjBaLQXz+v7ckVc4RmIiy3RWKtc5fwZsycIzKSNxPaUf0MxAJlsijgV
	AHIAPKzPUhwx519G/BUqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796032776; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ln/2x1I72jAwquqg13cWwDnQGPwUOdtnYdeaqX2EUcuqJUe
	HBz876CcTtoeul2ujwGUn73GUfsPVuWvGwvHi8gr3mWd51uwp56yaWUbxzb+D7tF
	IEPCvMsjcJswRPCKzUwJI/8EQrpRCjjTWV2qiLDTRx5TvqPek5aFO8tqviM6Elmn
	KaXRHXcnAnCmi5UIGVY67Eijdoo6JAqNPFCAf1eWm3oW5rk8GhE1ZbY0sepVOEmg
	HEAfILuBDKLHZf7ikgoNmx7FyvSshUaouX+rHOw73ljG8Gkap78dfn2y9pS4rG40
	gNQx9eupWbOMnX/ogGC3+L3Ew/hSrKUjQAzbf/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:A9h9qRSqwL2oj7DZc1RXXAlyAIyaRnhwST69XIIpGrM=:XG+ZNwwVONmI7vDxfYGwFNGWuB8zsW94Xmgc0O2CGr4=;
X-ME-Sender: <xms:A0kNa9Yf_a0IwDev6s-pErd33rGffFELY5030n8I0ofUIZfICp-xhQ>
    <xme:A0kNa_OlN0iIJX_FlXP21r0jnd6DpU06neWNR3HjFEyeuvOceO2MYlotMF8CVFie-
    wyTrCeM16KrwRjxaytZ1nPrrDQK5L6uFu--kGVRei-cTJPvTdSDpEc>
X-ME-Proxy-Cause: dmFkZTF+xlKuuAsalQmiVruvvMLHOBHUC7g8U18QNXONU0rPx2dqNG0xsfiWwOAeZQRcGM
    Vf/vPtSO/MMWf89bYh2aSncke/toO3PfTv3K0zZ2ihh0OlQLcO4/mUdPvrBwzritpOwY99
    HwyPjLgMLAUYocwaYCsq+Wlfxec1QvbfzVLn1oeB5hECRFeOY4cnODQq8dAa6X5Fei57mF
    Fv4UoaMKpanqn7K/lvsKHKJ3Ge5WfyA90ebycidTBlqgaBpq3v1Cv21Eukh7+RbWI4EMa5
    /zjAQ3MRWjeZVzudcEnosm5L1KlQyGLknmWAZfO4HqyAVHf4JO/o2YqtNNsogA3T8nRwKs
    v3+I0+80ZICC/pjtR2JqwMbCC4AyI/kjzTRop4f3QBjTXCnMJ40b5igbW7Mzo2N+SP9wJu
    28kbJwLKwIavRlbYfNuWpHNMfqb+NfwCBVcym5JAIKkR3Vx712dgUB9AdxEFYs10TpFfcq
    CDYiZNrWvlKpOiKaph24B918xY5hRHzhNuHpMWk5O7mIfozicLd29E3j2cge8E6sx386Ao
    wuVChaqyHw/rITkFShI6049xAFUVdprgYCaqumjQ/FZko0ZttIHiaHDh1ScKf9BfLYsKQG
    4RG/7aAKcN+NRUBjPKA7lKzMzbLTUJXc0kO2S31EnYO0sdp6D9KrMGIZH7Ew
X-ME-Proxy: <xmx:BkkNa3GlhIiIt_q1CBplgZUCesqk9llKmiRQUIAePGk8A51p6lBetw>
    <xmx:BkkNay010K6eFh4JVTlKNDc9jvaLMaErzdEO2lT54D6-SGCrQTH4AA>
    <xmx:BkkNa_8t5f8JSINYuvoJXNBXjDlhMfe-EwpBtXo5i0dpI-WaNuW8Jw>
    <xmx:BkkNa1H7YTaTxw5UCISTGjxi8A_QyZ3L2uhbjGElOLQztYhrceCulA>
    <xmx:CEkNa1Jg4Hv4fYIRnFFR9nWLmZRaP_NW_NLQRgpcxqeSwDccULh5yQxZ>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 793D3F8009E; Mon, 30 Nov 2026 04:59:31 -0500 (EST)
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
X-ThreadId: AXa3aoVbMWWF
Date: Mon, 30 Nov 2026 10:59:11 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Manivannan Sadhasivam" <mani@kernel.org>,
 "Claudiu Beznea" <claudiu.beznea@kernel.org>
Cc: "Lorenzo Pieralisi" <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 "Rob Herring" <robh@kernel.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Magnus Damm" <magnus.damm@gmail.com>, claudiu.beznea@tuxon.dev,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org,
 "Claudiu Beznea" <claudiu.beznea.uj@bp.renesas.com>, stable@vger.kernel.org,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>
Message-Id: <30b8a78e-6c0a-4c82-9992-82db173fda1b@app.fastmail.com>
In-Reply-To: <aw0ilS-KC-QhAx9T@debian>
References: <20261019065025.2146539-1-claudiu.beznea@kernel.org>
 <20261019065025.2146539-3-claudiu.beznea@kernel.org>
 <179562477303.5580.355686478965853081.b4-reply@b4>
 <f4805e08-06ac-4668-a081-668b180422f2@kernel.org> <aw0ilS-KC-QhAx9T@debian>
Subject: Re: [PATCH v7 02/14] PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ
 suspend/resume phase
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Mani,

On Mon, Nov 30, 2026, at 08:18, Manivannan Sadhasivam wrote:
> On Thu, Nov 26, 2026 at 07:04:28PM +0200, Claudiu Beznea wrote:
>> Genpd should also enable the power domain before this driver's probe().
>> Genpd calls genpd_power_on() through platform_probe() but the clock power
>> domains implemented for the devices that uses this driver [1], [2], don't
>> implement genpd .power_on()/.power_off().
>> 
>> On platform drivers probe:
>> 
>> platform_probe() ->
>>   dev_pm_domain_attach() ->
>>     genpd_dev_pm_attach() ->
>>       __genpd_dev_pm_attach(dev, dev, 0, 1, true) ->
>>         if (power_on) {
>>           genpd_lock(pd);
>>           ret = genpd_power_on(pd, dev, 0);
>>           genpd_unlock(pd);
>>         }
>> 
>> 
>> pm_runtime_resume_and_get() calls genpd_start_dev(), which is, for [1] and [2]:
>> 
>> genpd->dev_ops.start = pm_clk_resume;
>> 
>> This enable the clocks for us and is what genpd calls on its own though resume.
>
> Ah, this looks like a broken design. A genpd power domain must power on all
> resources required for the consumers to work in its power_on callback.

You are talking about powering the domain, through the

    generic_pm_domain.power_o{ff,n})(struct generic_pm_domain *domain)

callbacks.

Claudiu is talking about starting the device, through the

    generic_pm_domain.gpd_dev_ops.st{art,op}(struct device *dev)

callbacks, which are called from Runtime PM.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

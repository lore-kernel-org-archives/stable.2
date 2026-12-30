Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.110
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798604837;
	b=uz9a0tHpT8HfaXEFIq/C4aSNqo5ULVtV07GQjh3FU/oEVCDgPgcluV+SxVuvneFVYYK/
	 yu5fUTOG90iaIWA5VmQlvQuZshe8DSfW1bFz5/DTYfPNRPJv8e5C2WjjDdIO3ycNnnn59
	 xGGh4JhCa1e8WLLowWQ/rJxuFCkPP9MLxHM38cjnIjZfgYtsr6tebnmvgzOdsPznaH//J
	 18qAsFSW+6PkruQJT9xa/72w6KVMW7G77Km3Xw1Dd37ghJoiH13tVgWTakV01gBSFGdeH
	 2w88rsX5K/fAz6jaKON2nd7Sb3cR+HqZeOj6eph0DqiaH6iAL/0sudmdnDFjgsjuj8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604837;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GG5uJyi2PsvOB65KJxnuab0qoKpz5UE6KaZL2VkWzQk=;
	b=x9qzo3dYiE/H3mFOMNlWGRILMGQAc1Oem60KJ6FyIeFGwaRj/puiEN5VFP+7kvXbFnDe
	 OePXpDXGtC34FM4JNPIdpRpFd2lslvUW+0lV+WaOqhoLf7kZlD5kOWg1Eba+WwTRk+agO
	 paD2xoIHMNm8Vdq8dtnHmJMnss0TmTVJGWsT9dAvDMNJna0arn5khhVRRVldijmWcJ2/R
	 2Fa+XUujvbY9SXx/ZLcYJZNx2g5sYETovfLQIZPoD/SXtAghlTlo7ipp64U0viWo91sj7
	 PF9iH2HWBY60dE2jgbGnHkhinaeG2b90iKCF+qkKv/ZkyCB54Lhi5fVNfsWUMzZi9zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b="d/t5PKKU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.110
Received: from sender-pp-f110.zoho.eu (sender-pp-f110.zoho.eu [136.143.169.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87395606A31F;
	Wed, 30 Dec 2026 04:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87395606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=d/t5PKKU
ARC-Seal: i=1; a=rsa-sha256; t=1798604803; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=JM8LOKd8WShgnwJehSJIQiz6B5YliQlJw6Yrh21sZRLW3wn5twe+Yir9Ciyfp0rl+AqIwMrAr18X5Kcl/ClZgRed6Ta68ASKGGuw8XhN2y2Xcu7exlBG1gUvtWpf1gwHMZOVaQQJRLXP0m0Tb4zmrKJqvpZpxevfS07l92lVaiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798604803; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GG5uJyi2PsvOB65KJxnuab0qoKpz5UE6KaZL2VkWzQk=; 
	b=eaz28imtqp/+DBGiywSDbTo+HJ3F8jBPYmnHq7527OI8siBi1JPHRa5L8lFuU5obdIk8MCg2/PZ7AKEdRfNuB6JwVxW8P5K8x3ilwt1+w5HR0LdKV7AyoLhOcrXU+yHQ706JCO7j3/2DVF4ZMfevk2u+egcZGWucbPaifong1mU=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=d/t5PKKUm5u9Dt4SGPRyBhVOLvvFeoocFGAAcRgIC+BvbXMavQvNuVsx1XghRBgga+wRylk9K6K0sXS8mcEYr5D/mlPwpzAIL5PWXNMrbUJzdttT4KfGTzdvxkk+F/uKJm4D+zwn/yvRaYYbDvu3OfeZq3S1dUQKbs0ylwLbaCA=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=GG5uJyi2PsvOB65KJxnuab0qoKpz5UE6KaZL2VkWzQk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798604801800911.5579633221145;
	Wed, 30 Dec 2026 05:26:41 +0100 (CET)
Date: Wed, 30 Dec 2026 06:26:40 +0200
From: Igor Velkov <iav@iav.lv>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, Igor Velkov <iav@iav.lv>, Detlev Casanova <detlev.casanova@collabora.com>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, Hans Verkuil <hverkuil+cisco@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Diederik de Haas <diederik@cknow-tech.com>, Jonas Karlman <jonas@kwiboo.se>, Francesco Saverio Pavone <pavone.lawyer@gmail.com>, linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from probe
Message-ID: <20261230-062009-re-ef6aebf6@iav.lv>
In-Reply-To: <20261230041724.3140293-1-gahing@gahingwoo.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv> <179606297701.348956.13811482124364500509.b4-ty@collabora.com> <20261230041724.3140293-1-gahing@gahingwoo.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
> The patch itself is fine, but it uncovers a missing clock: vdec_mmu in
> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.

Thanks for tracking this down. Please send the DTS and binding change, and
mark the DTS part for stable too.

> Since this is marked for stable,
> could you hold it until that is in, or keep the clocks on from probe for
> the RK3576?

Holding it is fine with me: it should not reach a release or stable before
the DTS change.

Igor

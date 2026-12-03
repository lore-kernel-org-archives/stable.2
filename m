Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311261;
	b=vmstNWu2nf2Mcn+bi3oMc2X5fcxJIrlGPjjD0qr5bY6rbCvfhuLdfLmSgCLHrga0/YS7
	 eE4EZYiXgoxcei3NoEip7l5mof+JL/jfe9Mb9YI0SwYHjcZo0GNEwRoilYPxKqgI/Vgsv
	 gpv519g15/2F3C4o1GrKpKXfVnD1M3bnh7fbFJYThll38g78ujhSbCoRZqa8FsiDIxF5b
	 PsQmk9FS2b461N2Rk5gdyioqWX5j6rg4nxrFGRbIKvnV9qZpZfcjj99YihqV3vuZwWZqt
	 yp1KC+VHG1fqRTI3ag9VHKvY2rMS1jjajnjClJC/Y7a2M5OqkY6lCEEiMoBy/aEToDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=STArO6ogGzbMPlZ1pMAQt65zzpcmFlyFDlvYjrilMAk=;
	b=x4SSIEkXfmnWEfpufme5K4ChXTiryB8InEc4eVTcA7PFRKaD1nmN2uX+r+qV3pwOzl5t
	 ULT7el0RgkTjS6WXJ2xr3yMZLS5iJSfywZrTNEJe3/GlNypJdpiQDSyLIt9s31qxYdGIy
	 3Vrgke3TQIpxZwZl/xVcU/b1RNN1q6y9w9qpaQATewt3od7kvjBxU7No+ycClTZRCpzM5
	 3IPtXHszQE7d8epcJZhS16uCDmjY8so9lKtgJMBcMc2rmIjC4kgmNob3T3W+tiPFHh5/B
	 EXo4PYeKGQ9XNx1SxbIhueAdjnmDRybRpMkHz1KbD8YZqpizC33Ww19mP+YU5ewpSlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVI09QzT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E0260A6F56
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 15:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E0260A6F56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVI09QzT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so76825255e9.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 07:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311259; x=1796916059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STArO6ogGzbMPlZ1pMAQt65zzpcmFlyFDlvYjrilMAk=;
        b=DVI09QzTc6SDCIKZNOsmdAxzNW5vPvBxm+S57NJY0bIsDxuGoV1K0nWSGEKrqWVHcF
         /Slj9POR60gYcJvCkgvW9ndudXJQnFJ4i3XxoLHCF4oR/3ZCvJabK7MfMfQvKBpVAaEA
         sXnwFWMuOgryfyAUpbu0hOVIZ5Vr4xVGs6+oetv0ITLax3cp1EuUd2uP+vNYqBk1taOh
         L43kcLB/1rI2dBdd9JAHiP2sfTMLpX9Rov7Jj2u4kz9Xt5kd0Pr2b9GM2I98gXd+oZLs
         NSnxk8SdvOLW1mgc93z+dIEubu1qmrFVLIEBZHxtOsT5hRfIubVrVxBbzj4EqXQIAKmJ
         FfKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311259; x=1796916059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=STArO6ogGzbMPlZ1pMAQt65zzpcmFlyFDlvYjrilMAk=;
        b=XgaFjfHDQ+VtSQjPvLXjGuDXFgmjfkLYLuNdJsUy9kqWfGOAST28mLiLnMxu/txiYa
         GuqMydVTv+204xs9PG7Tu/7JVJFEGBK5np7wWXrsEeLFvYgne+yFaxI4uR7MdZ7nFwdi
         qSB97kvBJ+yYE5qryVDEbiSSYiPoqF+uMFvurywGKhGyiH2NEQQxPHsZknK+wWXsOCfP
         KY4PRsgxGwnTqqZw3oDCz17PCNVTYvzec0sOpvDc5n/Oie3jCEwLWV+y39fvFfIidLc9
         Lfqt3Ogreb2lmmfsEVXuuokN6esSdQN22bYMnwu9g0aEVI4O8MVQom9QK4c7ejqxlMHO
         6ALQ==
X-Forwarded-Encrypted: i=1; AL+hErEo4i7EbYTeQD7xzaM4lPBnQfq8PFrBU8WuYX6Z6CXgEoJTSNKMl3XtknLIFc11uPBXKqT3BHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hafj5LibU9gK4jZnCVXRVZn7NEyz4ZobMvYkwPs0WwfJl4GIm
	uTDUA8aLTc/U6Pe2x4tkRJUE9xKE1cnOQB42WD12yhcVQR0N/p6I+Cp7
X-Gm-Gg: AZFdTZf2EjgjAfkZNusThs9pPnSU6qfSeawflaQ58SD3CkH2yfB9tmRblZnVswTMMed
	Pj1ZSzO6mGVRUUYoD+rv+tvwa6aPj3fEcXMGyp1wI3e3W6QbtrIGgDiausCvl2Z7SuCrLBEGA6p
	BAsxSgzfIkx9VMhDKXnT5b0MWyYedoXNo57L1w+hsNayNriN5vk/TQJ13sxekGdTBwbnngIonzK
	k+jHlLqgnwzLWr6DXjL02YkMCdKXrg6e9TV0wHPByMrT3shfHP6iN6NNIeDkc/0y/8ubQ6dJmvA
	yy/LQ7Ls9xIYXPH860078booJ8ig/EUY3Sw4z3WClH8jlDbnB+mpuJXx/2fN3Un0xZ54UTp4UEB
	AQfCw/xGXZLnD+TyDBGhlNzhDTGp1XTDw+mRMHOYFRQsLGKdTsdFA5d+QdGSa9MwFxLfkQ2KCpl
	2ucKQyzbYAoZjhuakaVzAK8jOY3iIMXbITbb4AZIK06Zch5Qb2qvLCCoA5y67CMWoIKe+iEemPp
	m06aa3L8tUVIYtbeok4beElGZfGxPnioLdjspOLf7hg+E9Cfyb/V+6q5ujyDg7BAARbVMJIXqRs
	MyP9blyvngJiZPEh29KuWO+nqNI2JafKVMxUCi2Vgld4nFfV4pSgkpZyyhRPzmNHqnSSoFRl
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr870058555e9.2.1796311259413;
        Thu, 03 Dec 2026 07:20:59 -0800 (PST)
Received: from localhost-live.home.vlan10 (053da82f.dynamic.tele-ag.de. [5.61.168.47])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00daf7fsm87839515e9.13.2026.12.03.07.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:20:58 -0800 (PST)
From: Joshua Covington <joshuacov@gmail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joshua Covington <joshuacov@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <masneyb@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again after unregistering it
Date: Thu,  3 Dec 2026 15:19:54 +0000
Message-ID: <20261203151954.139565-1-joshuacov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179629359981.3767986.8254684000680163977.b4-review@b4>
References: <20261124231751.83938-1-joshuacov@gmail.com> <20261124231751.83938-2-joshuacov@gmail.com> <179629359981.3767986.8254684000680163977.b4-review@b4>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jerome,

Thanks for the review.

On Thu, Dec 03, 2026 at 11:26:39AM +0100, Jerome Brunet wrote:
> IMO, the short term solution to the problem explained in this series is to
> stop poisoning the init data in clk_hw. The framework did not allocate the
> data, arguably it should not be wrecking it on purpose or otherwise touch it.
> Just leave it be.
>
> We should however put clear comment/warning that provider driver should NOT
> be using that or count on it being valid.

That works for me, and it will remove the new clk_core member and the
object_is_on_stack() check. So far I have tried it on top of v3, with
__clk_register() no longer clearing hw->init. The tests for registering
again after unregistration and after a failed registration pass. In v4
I will also add to the clk_hw kernel-doc that providers must not use
@init after registration, as it may point to init data that is gone.

The other half of the patch still needs to stay, though. clk_unregister()
leaves hw->core and hw->clk pointing to the clk_core and clk it
releases. Without clearing them, a clk_parent_data.hw reference to an
unregistered clk_hw resolves to the freed clk_core, and KASAN reports a
slab-use-after-free in __clk_register() in the parent test. That part
costs no memory, so I would keep it.

Stephen, the hw->init poisoning was added by 0214f33c4e0e. Are you fine
with dropping it? If so, I will send a v4 that does the above, with the
test for init data on the stack removed.

> The longer term solution would be stop it storing altogther. I think that
> would mean adding a new registration API that takes the init data as parameter
> and provide the clk_hw in return ... them slowly convert everything, then drop it.

Agreed. That is beyond the scope of this fix, and the decision on it is
for you and Stephen.

Thanks,
Joshua

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322277;
	b=G7YDutDiRK8K3BhdGHdO48W1qY/SB6Tod8nb/zXPbDY+HP5HTHaNK3qybrXfUkY6O3Do
	 J2hfY8KV+QH1FNHFaH+VQ5b3+G6bK307zyoPTqZrERgAxRADbOAiwXMyZR/RcKt/3jlBA
	 aoUQqDoF+k+b30QzPx6j21XOj+fkCylkdBeKBSWI3Y/fEqme6RUTnDTES1G/X4jOtsueX
	 PZ1u5AMeXlbYtr9RFLX87AZJzhyvEj7GCldxEmHETe9sKa/DJAEjaRrRjW0yV5ANzPrrf
	 tUTO0ROp4g6XR6IXf/b3iiYBvMzOeDc/rC+MFvbOi0DVRbhzdvf/3EA4/udUjOpx40w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
	b=ziqY0I14WCWUDCNNxEMP/qb8ALLT0EdMTF/rnOEKstLWxLhKaI15KccRMVu3NMVGm7IK
	 c0obhsFKY57EEpIAZVhOQiToNIaJRoHyfIGmR9ixqlZmDU337GEQxWixLHCcDhSjkyxtU
	 asa1rWymUdb5cFxe71weWAWASXTpteeNYeWqeFVWi+eKsnkBav8Nx3l5NEDjhyzVSzR9Y
	 gLPTAR4SdNS5LcYx1i2/m1rBV8BBnhwP1zBvFft2ZOmyF4zQHnVhX/Hat96ENt1UDdpNI
	 MjNV1G4SyhckJOCwV08mcs67qamFS826jj+d5VDTOedcCabuj55O+Lj2L6hudnhRIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewZy1SsC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830F7606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 18:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ewZy1SsC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so582155e9.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322275; x=1796927075; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=ewZy1SsC9uQmogjxnG1MVHJweTuZlGHfyy3FaDL1oZ/HJC7UZCVOgBOb6sEmmitM0r
         CIg8tW8Kp5DDMJUe/97WNffqc4sZNSjRqDrjNlV8r/FSnCZ0gJpZzME3PLnzMzJwZBwR
         sOBJk35xuFYzqsSV9Ea3AHvWAnmBLaF1y1VvVuTWiklOMVLhNSoGyEBp6xFsqRyBBAFB
         cO0/yChs967hk/ShkAsOcua8t3iGtoFnduOzD5Mk1Q2Y2yUTqwhuVAlmJurW+L6oqHGB
         e+ELQaucxK+N4XR6fvA32pbJepGiU6b6cnA0EeAJiywH1oiyM1hw3shwKAIglgi6c6gU
         ViUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322275; x=1796927075;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=StElfCPdhaH7QzWTFOJmNVqWEdnQ9Si+UuLOPBeQCMWV+SK3N94jODPkyrSwmFecrv
         RYZa7GgeiuBcpvKo3VKyNscw6IoO+FKCtCm4Zj016p2WBdKqzh75vBfHBbsvEqq5uAr1
         UZ9uEwuNc2ImJMh0+/llT3zv9KFpM/v0oDBGf/NdlIlHtnOfO02xVqUSX50BTKHajPY5
         /pPwnblneBsOXEUuNfo6+i5fsAtE7E3OrdapD9hrFJFVW3y4+iHhp8mOUPwEZBM3qrTS
         eDj2gf48O5hYcXsdDzBmAACrIhopJYrWxy3Rpqwmbz22ro9X8EYp3NafrgkF1SIOBWdP
         uOXA==
X-Forwarded-Encrypted: i=1; AL+hErFWT+n1HiQqA0L7EJTzMRj3Gak6q5lk4XJcmagTZyoYRSBwVsjYQGqkN16/vUFcwcATr/Y56ck=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c/1AJy4Enf6AAdY/fQEN1SwgSIOTNV2BlYYhrOyAS6dwqJmWP
	wlpBbiYxmmOi7FOrsRJN+scVdzNW/OKUdefV9VKP80JaDqVVxu183fqxLjXDwbTD4yY+ftdyiAz
	xqucY
X-Gm-Gg: AZFdTZfTO0mDJ5dI4Og5sixnj93tPgNncuACEL8kFLFuu+z96Rmr5NwHtEBT8o3Dwqh
	qSyhgnLWRdsNQlkzK1DnsC6ysJcDLwMrxLcsBk4g08xiWzc3BMe++PkOJ9OW9F+FFxXt5L6CLQD
	hSYxtngV9l0XVJ7tjBfpnh1O0IJtqjQoLFBJWb56HkNMzA+ljFmE66fN8XKXiaeDkw+MPPvp3s4
	wddxounAt2I9+dlFBpDggosj87ywyJgeMfMlk/PORDudqRxdkvEXBm79AQOYKqk+YSHf7oiYxtt
	niBR/yQRlSur+6ZjC4DUDhEfLgefJdQG70bjgFK2D1250aHFgcgrk60KIX6kq1o9HALQGX3eviA
	Bb5rh+lxNMYzJTRrsxYq/gj8cM8mzFqM1/3QR2s0tqRwLUJ6DqtwVE29ypH70pte9CNow/RLzUV
	bBkEp3hkUa0dLppSEd9AulPppvz+6H3ury4wliiygiQvh8VJ3w7xd2dXm+Zxi5h5rnyTczXPxUq
	qmh39k1zRAXyFhMOQpeT+I8iLhpKMJlRUH2WS3fn3F4ldOuhLvQsPAS3Tv10zwY5ZH9L1ZCGWtN
	kKSFNCN0X51KHaORDKNemas5C18bH+1kAE/0LnZZBIpPYOJ/duUxbCkiErALYZXUIvBtzA==
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr895022635e9.6.1796322274976;
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm835867735e9.2.2026.12.03.10.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/10] clk: keystone: sci-clk: Check allocation failure
 before copying clock array
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Davis <afd@ti.com>
Cc: Lee Jones <lee@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-10-lee@kernel.org>
 <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
Date: Thu, 03 Dec 2026 19:24:33 +0100
Message-Id: <179632227333.3916230.7698020620975219390.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PJU5dz1rX1p3iqEttH8StjTu+gqZJrYKcdLqL2KGztk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCmx9+q+WMSYtSv6rPPv1nkGaahC3X+vNeN86/3//9x
 vo0N4m9HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZgI10JGhml7X4RO/uW15Ons
 mUXad4Pmp7rZ3kriTLzkdGVW1Jn9+6cwMmz5/XQS47etG0U/h7R9f/DomKzPhSPvrk94c1htguC
 fIl9eAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-03 10:21 -0600, Andrew Davis wrote:
> On 11/27/26 1:25 PM, Lee Jones wrote:
> > ti_sci_scan_clocks_from_fw() calls devm_kmalloc_objs() without checking
> > for NULL before passing tmp_clks into memcpy(), and invokes memcpy()
> > with a NULL source pointer on the initial iteration when max_clks is
> > zero.
> > 
> > Return -ENOMEM if devm_kmalloc_objs() fails, and only copy and free the
> > previous array when max_clks is non-zero.
> > 
> > Fixes: 3c13933c6033 ("clk: keystone: sci-clk: add support for dynamically probing clocks")
> > Closes: https://sashiko.dev/#/bug/linux-4e2ecf16-17f1-4188-880c-c714a1bf588c
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> LGTM,
> 
> Acked-by: Andrew Davis <afd@ti.com>
> 
> Side note though, this function `ti_sci_scan_clocks_from_fw()` is an unused
> legacy function that was kept around for possible debugging. Now that AI
> is finding bugs in it and causing churn, might be time to just delete the
> whole function..

Please submit this change. This is something we can't figure out without your
help. Thanks

-- 
Jerome


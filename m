Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529264;
	b=e8QAgFg//BExMtnQYGIrtGgPoPb5aJn8yy5ML61q9v5TLQ0z3Nt0B0hTC7WoIFxz3N7C
	 9WFVdrxUlY6Zu4/XH+wN9FKepk9Ebhw+RciBatulAu8EvN2/evabl1/UBrn/2qXSX1LME
	 Z7GQ6fe1GHw3XTLDNp9SFMb63iqLiOawKic1R+afHnkLWvmw4x9lTpmAXTo0HQ7adze1d
	 Je2DaRqELqLNEBwIEmL9qEGgrvdIogxswc1feKreaDwK2B6xheVheGESloEGDguTpl1C3
	 QReEBL4U89quOQ8zijsmq1waKNOsRpT0nv6g2jzc14vfN5zig4IQEFEYpaMpQRJVFWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529264;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BE3B92hria7rA9fEIEW4iZT74dmzwYUOBXdOCVjpdWw=;
	b=jXZ9N64YNn6+31arxVAlt6UXHDRGZUb1lZiaJCJ6PwQAusLgRqymtO1AIMBc2XmkJiVu
	 ke2C0w5f2YPi0riMuENYj/9pY3M1Uu33AgiEbO59/MPvw2dv6EDpmbcOufCBHJNuzMqVr
	 Dyh1b2ud6oPt4wZzJT/4Mh9t+F55i+8L2aYsnmAyK4n+ihfz97RJlkTIxuOczBQVtRr3a
	 pKJsX8npb/kuewdjnxk1J8hpgVkVuZoF+EY7dsNGtcfKNUwVvDF29YQOT5W+SgsjxOFo+
	 KU+PS4tvDihsHvqJw3t/DOiNVZz2bdB6gVc1g9vL7lebFeFjF0LSBW1kXrRsPYtzd0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=dSXfWZF8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9A6606A337;
	Thu, 17 Dec 2026 17:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9A6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=dSXfWZF8
ARC-Seal: i=1; a=rsa-sha256; t=1797529247; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=djtqfbjf33ARtdznFHxWv4lYxmfT9YT6DSf4N8Pslcv1kZ0eRFe2UrBcw0Q1Nn7x/dJKZ575wt1JIdC+nMLLZMPW4C3Lo+w2hYILHKWlZvJnF8kaXnloI9x+jNf6Cirur1sFMj3uOWhKpyOYuxc/iX85ctrRwhQM8CCHoMozhLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797529247; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BE3B92hria7rA9fEIEW4iZT74dmzwYUOBXdOCVjpdWw=; 
	b=g/X2DepJFFiRE4yCqKinrfE19hsior7p6VWAKFA2SlzIT6u/muYaT9EpFlqxx/079cYkuyRd/R4k5DqRwZcnQrS2aqvoMI7AWiJjZ+JqgdvPlcHk4WreGvhcH+jNcswKexCZBDQkre/MJNj1w0uJW4mwNRBn5zjCzeQtM0H1H6k=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=dSXfWZF81jlIBcoZUSH6NvLMKorirD3SF9z2UE/SuLajtdB6t2BxZm5aD8Z4xFPTanwxioMbIrTriBukikCK+9TTPUzUJb1XzgsI4SbmFH10Wo/DuXNC8KnY7XOpE/4NZlRUrLZVwAHBMGzY+adJTQMlPQd9VocNbEFACXrU1rU=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=BE3B92hria7rA9fEIEW4iZT74dmzwYUOBXdOCVjpdWw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797529244276109.49271329679175;
	Thu, 17 Dec 2026 18:40:44 +0100 (CET)
Date: Thu, 17 Dec 2026 19:40:41 +0200
From: Igor Velkov <iav@iav.lv>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Message-ID: <20261217-193907-re-3507d3bf@iav.lv>
In-Reply-To: <1jtskc2ssf.fsf@starbuckisacylon.baylibre.com>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv> <1jtskc2ssf.fsf@starbuckisacylon.baylibre.com>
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

On Thu, Dec 17, 2026 at 09:52 +0100, Jerome Brunet wrote:
> I'll eventually get around to do it unless someone else beats me to it.
> Let me know if you'd like work on this.

Hi Jerome,

That is too big a task for me, so I'll wait for your rework.

Igor

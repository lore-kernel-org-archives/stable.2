Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394638;
	b=xW65YP1WdjVmLB9VStEjnc61n3RreEt7GXKC8TJ1H8wUyh9Cc05gkh9e44NSTS6VSgBo
	 3T7aHU1ot7vVRwRcJGvHReGTcVm7nEYSbu9MqZPChSxMvN9MY3NjOE/jj5kmJ6XKVboBX
	 Gt+3H1yKuPPPn6jqx9VCtjt3bftdHKZd50F2aaZoG1OR+yVC+p44qaDqNfkjEoJtYE852
	 sA6tFzPp3Yi+lz9uYcD2ZmFZGe+DaEi430K3j3INfY5tHcR0vIZgNSn9kzYxKVDbdvfz0
	 GqhOvCNhamFBKl2BTlFHljuJlFaFw65FN28SAujgo3iYhXg59br7iW1G0z37l5iKWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
	b=yeKqAbl+IWOcAiklIn6G0fvaxG4hp6oNSlz+w0FkK5w2wNNcWBdHqwk+MXbu6EpVVAKX
	 m5/uiDDn3+iC9xFX4//b6WE/9qifTp1SSZ6dw0MQ+X3WkThPDCx1HLnirkHugqOq1lsoN
	 so0hfKU1LDLjE+aBmXmlwgWQPx9jMcjU3fuzLfRuLUinQfXM8Iv66EzGGhZRLRy0tJoz+
	 sX0qOFkw4VXqx0uTYtFrXHRfrsGMkuzRWp7ZH/E0aOSu1eoadyZvGUgZsd3wyZaAHKWlB
	 sGCxuprsfMuualDM9brXBiK9Z+b9F94W8/jXQ9zlA3Of6TtudVgtFUNC7fSgrjWhkbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B27606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 14:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cYFZmq9w
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so16031875e9.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 06:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796394636; x=1796999436; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=cYFZmq9w1INQCwdMvkeTeqXADxw2wGiITsv98ck9oBLcfFCs/c6UwseUlSFrQWSStj
         UvNtNhysoIsMy8lYeZEvQe6KV5DqDx2i1+T/hjBi2rmo92Yclcs4pbjUkwTlmXHZs3mN
         Se0fgx3uMEuA3AtyTTsu88JZwiY85oHb9eH85Zh9v9SVSlTYMYeguAS+RXlq+dGtj2bh
         iqdLrkaitMZfatLUq5jDa00vuQ80FtyXPN7cuBhKpkTel92oxTZixZls2q+0Me1a52ED
         7aai73xqtWxVNYdMzNfqC0klGI/LU5T6msZIlpsAwNiikNLnfUWJFKr+LvoYy/iixKzt
         rhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394636; x=1796999436;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nwzRZopQjNcnrsxUU3v27bo2BGFRqUXQTTifaVVwk5s=;
        b=NXCuE1zEKcL3zApXYuTKKwKdJyKZokKkgpD8aN9n0RdJIDVTxL91EbtplsTTj7XM1A
         AphHRjRBuGujMixQ3BoBcPcmD0Cnvozdzu7XbuQSn6D9hoXjOP3CPZ04HwjA70YsIVvS
         bhCxHE9pqo4uvV07emeqM8bMAlDQkw4rXFgYiuHdrIV4dGgMaQc2xvSQyxUZhsA7O+I5
         x+HHMgRyxcmFIo+DYZdPN6dUUXP831ryDQuLMwnbS4zBu1kZY5aNzjzMoN5dl19mSD6r
         AtYttwPIGud4hq9nSmIbnOXGlYhKm4bsfHbj2Sd8aLDN9x8Yoo5U5X0Nf72qxcIcXNUI
         vhPg==
X-Forwarded-Encrypted: i=1; AL+hErFPfma78BQXFJDmaLXQYtJtXXyMUXee0uVpd2QBp609n0eTtl5xHPHdzkYVM2415ADW4GVcNNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6htBR19aWg8si26CXnk1n6jUKTIGcTm7Xxaa4vjeMoxpE20f7
	RaVsttExOCqvFrlT7X6YZ+CGi7P1jEfoYGJyScNJpUPmQdRsJZ4k3XPWJhS62WEupY4=
X-Gm-Gg: AZFdTZemtP21MB9wk216vs6i3J3quyopJc3TopXcNUtpFsU84iKcEQtUQKD77YubURg
	6m3fLxsdV8SMXH0MUSEwumwMsgCITxRQWVSNyVZVqrTyLcIlB5hoifGnDJU/PuI5odUEc7b50Yz
	czq74yEXU817U/yU3OT7ciyh85Fp9pfmIru0AsPPbbSGLSLTLF5SGUTnmYO4uV7jbuD6FoGLc+F
	jYOJk5Xsx2o41l41Wyyjbbs4QbPPCCsB2hrlDmVnO3HdDJCQF5bBnLRD0/Z++nEHPSWSZXv/bKU
	aS53LmxZzRA7UZPXZz4Ov6/aJzYkA8r3p9bLtyGwu27o0K/aVvylwp/i5qOh2kVHNSkzfq9s/co
	z4snUkq/8SPlCta10X/CfmFBhT50O48inIXaBvtwALhEaao2aaZaFtQN5IJ1wHAXlMye6L0k/be
	ak6ulW6mxXT7BzPZXac0e0t7qhCeMVV6xzgP6YhhOdZAvoqyL2H9rVtM1icUqaSYjB5GlkdUESM
	AgdDzucKjgv4hc2io70vwu7nI83OYCjQ4FHzkxgZJe5Lwoeo1AmxMG+0fZNZXTRcr5EQ6rqlLGs
	PHu36qSRFfyEac1G+fGmgq41sHQHRhqyOd0i7BVdbAd/hIWD2g==
X-Received: by 2002:a05:600c:c4a8:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bbeb897287mr47963035e9.10.1796394636158;
        Fri, 04 Dec 2026 06:30:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm152800635e9.15.2026.12.04.06.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:30:35 -0800 (PST)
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
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister
 on provider failure
From: Jerome Brunet <jbrunet@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Rosen Penev <rosenp@gmail.com>, 
 linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <axK0ZvI1fnH-XuBL@orome>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-3-lee@kernel.org> <axK0ZvI1fnH-XuBL@orome>
Date: Fri, 04 Dec 2026 15:30:34 +0100
Message-Id: <179639463448.3916230.786064231456402771.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1397; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tkwp4Qic/ZQCAg9aNkqmuMgteLajRnB5AwWqCdn4Srg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlC57oMXO4uu2V59++cs+nW+7d9PvLHTGvmrImp/MY1z
 4/N+Kw1paOUhUGMi0FWTJGlhrta/J2k1pdZ03Vuw8xhZQIZwsDFKQAT2ZrK8M/c6XjKqXMu6S1/
 s91W70n5UmEz59JVZSV/ueMbE/nW8yxg+Mm46fiRN3UhHIc/z14m1fNC7uGO5KUX2HcqVp6deUb
 f7zQ3AA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-04 13:41 +0100, Thierry Reding wrote:
> On Fri, Nov 27, 2026 at 07:25:26PM +0000, Lee Jones wrote:
> > tegra_bpmp_clk_register() registers every clock with
> > devm_clk_hw_register(), and tegra_bpmp_register_clocks_one() records
> > ERR_PTR values in bpmp->clocks[i] whenever an individual clock fails to
> > register.  If of_clk_add_hw_provider() fails,
> > tegra_bpmp_unregister_clocks() unconditionally dereferences
> > bpmp->clocks[i] and calls clk_hw_unregister(), crashing on any error
> > pointer and double-unregistering clocks when devres subsequently unwinds
> > on probe failure.
> > 
> > Remove tegra_bpmp_unregister_clocks() and rely on devres to unregister
> > the clocks cleanly.
> > 
> > Fixes: ca6f2796eef7 ("clk: tegra: Add BPMP clock driver")
> 
> Not sure it's really worth porting this back to 10 years worth of stable
> trees since there's not been a single report of this ever happening. But
> it's also not a very big patch, so might as well leave it here.
> 
> Brian, do you want me to take this via the Tegra tree? I already have
> that "clk: tegra: bpmp: Do not cache the EMC clock rate" patch in that
> tree, and while I don't think it's going to cause any conflicts, seems
> reasonable to keep them all together.

Hi Thierry,

I already applied it. Send what you have. I'd deal with the conflict if
there is one.

-- 
Jerome


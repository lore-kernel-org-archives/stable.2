Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669856;
	b=q+9zgTg/mmYYpWBNoyVSg0GVsrqTRjJOErVJLAbPk4q/4itQuB40Zc16rOWmbEQGg5eW
	 xZLo1mi5uXXdC88127Cr5a7zX/8knw2UzZkh2t5bUwKbK+DAaK9UwlJt4Ji+nPE6KenfD
	 at+bpgkPmp5YdwWy4F12b1rs5ms41EgcNgAAjUl3u7Us2YehT4Zmz9k9ucuXMt0ShXFL2
	 lE0mvRxEBn8tJkoh87WjWI1TQY1WD6+CCZ9r7THiLimTvCOEqdt4+fADSrXVufTHUmDNg
	 tRWHKy9/WnJ0fFuXaXelTGWGhZU0x16CttLruiTyzxq2uilWkX234AqFOntnWcYVlkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
	b=sExrMvmg2puztRST9gmuaZjZbxETpTOZPzHAe3s6C6wOZBbqqeDU+PsS0ab2riso6KBy
	 P3YXho/4drJq3Hzua4mpj2vKJDAHL9QrGRsUfSeumBtEkVnghgvZ03cW+br+7jwvyrcBT
	 wmyrBFB5T11N9ecuRdB8FEaFnASrl6H3BGjpw2DuZHiU/qDlKbopBTlKqhUmIL+qc2XnY
	 qg//PTCarOUOIcv3/i8OP8YDFuSWueyjBs6ZzGbQzMFBFaziAIdlbMAZsv4y/VR3U/DoQ
	 EH+mTugLutbam1//7h9oeheqoARlPmeNovyJm8a4yfH24qKZKQ/Lb1JL4TBga/YdgFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pVRTGrG8;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80532606A68C
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80532606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pVRTGrG8
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so52460505e9.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669855; x=1799274655; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
        b=pVRTGrG8fUvEGA/GGx6aTngG+EB1cCEX63QdPF1R/ANXnOxu+Fc3VG5PZvjbO8rOLN
         CVIhDK2Y89PUxiJxfSEHQVdeD/KcCv9wl6Bhwxqfk8T4dR2BXLLyaG2zhj5HQRvBzHlt
         pmbDI5tKzJ7/E6jDeFGEIDHrNHgqhSVjpGqrlaLW14R45giuC55eZQkefclsmcfbrBib
         vA/M4fKiaGv4ktL5zI1jgNe1L3aAvoa/secLpW04decA1xauf4LBqzpzoaX9JWf2tGW2
         2MFT5VYVZ37DJ09fBnWJD2b0YE+gUmmmUmgoZiMSZgFx3EEVBQ5+PXgL4xvhB6Zlk8Vr
         hMMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669855; x=1799274655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
        b=BR3I9OhS/4JllTTXhqqTGJsyOaGiBs3wHsBH9jgSqS7q+FVOmd9d9jdrcm5ccyHJ7I
         1vO/6ZCtVqDRB2LPiRbMRlRfUDH7WlRRNwzkN3W5cuK88qk69qMDZYPZO4M6BgOdLqGO
         v85YBDElGcA8ohdh0gmS+K1hZbGQva6h+WKCVarsW05tWBciRMdRTcbOS0HQco+kyyyO
         mdb37nTaVPY9Uh+WF6ZOXKJ5aIJse5Q7szZ4oms5+8M0wdh8I5kdlNuUgln4nyy+gVS/
         prMYZcXKb9rtGkDlfmstAPELvkk4humPFl0QD7ONtwKq1s0sSdFuwgQ/ByRoREet56hQ
         8qqw==
X-Forwarded-Encrypted: i=1; AL+hErFMDiR9rXfLuxTh7DKl6MSeLCEkDExImoBsNAJo8reLAyge0DOEjWHmR7KXACR0Wi2VPKucbDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwYCwLt+nvJP3TSdYJtqw3Bp5jzeJkuI3/qeeTNjibUC09HU+A
	AnGdMyhDlenvmZ+gkpTNkMwqWwdHcaoHS/GtqONFU+Pgi4xUWYhsszxKyYp8AinoOQo=
X-Gm-Gg: AZFdTZef/Om0haO/pIoUFYuhg/9SE1y89Licc4H059E+ljjBRbqqQSXB4tnBF0v9quk
	U/BssKplctEHVncWSyqJTXYx54JpEdid521fmk0e+DS+9SMjZChc1E7Rw03qFkRMFdVGtzvoP6h
	zzrqtEtCkFYpoHX+Q2NGAXRXWGB6Sl6SKau/uacRtT6Qnsf1iwGI6iN+HpAisDbNnaUwyiBITD2
	mUygkUj5pRPRqf5+DOj6H09RGKqaMqsESv3/DESA9D5HuBf1U2dzBtkYrEBCIj0Ij9l1rQekYIh
	V/Zp3bvvg7IagpVwv/k1IOe4H077eRCmQkAB30YjnoyWmHvw+KBL2TkPgmF56zexLwv0fpNjrJY
	TVQDhCEJtiF3IVmzRTVRaySitDxLxRfqiK87cZkVYva/cZzKEEuoHi0QYLwKWBMLU/5ZFVGpXJr
	FT9nCVrbXt6Kd97aKv8BJ66CsNDEsKRErJoqOrE0w3gLCH4eZTBQeBUNj6wLsn+i/8/oNvVS8CT
	TfQnwc6xv8C2nBSqf2FLJz6+Pt2GjDdegBCgDTrDw16XgF0bYF4f3Nv423CsmpqgUg/fxp1pq4a
	iuu8r9JPAezios2Ebleiqt47Yd6YfpXZXcXY/rbEi5M6mMqXEpXSiRL4ss8sWwA3XK1lB1FHAMg
	+WRWDbuq6D6d54XM=
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr305706925e9.26.1798669854949;
        Wed, 30 Dec 2026 14:30:54 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm735553525e9.7.2026.12.30.14.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:53 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:36 +0100
Subject: [PATCH v2 01/15] clk: unlink the registered clk from the consumers
 in clk_unregister()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-1-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1293; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=fK0N6Ds4EqHERrrW/D883ORZ/CcQKKYJ38OZw4RSvqY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ1SZv3KnZ0i1UmVfROOH6mgUv3km9r9r0+tXc34
 9K86991lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLPzBn+ad3K/N2w9KDf2bei
 bAweb6wXnz++9C6T2x+BnDfnw1z0ihgZGk7IvOlpWdn03u4bj5Dk7VS3fZI59Z9zLmxcoBw7I/M
 KBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The core keeps a list of the consumers of each clock, to combine their rate
ranges. The clk created by clk_register() is also in this list.

clk_unregister() frees this clk without removing it from the list. This is
harmless if the clock has no other consumer, since the list goes away too.
Otherwise, the list remains until the last clk_put(), and the next access
to it is a use-after-free. KASAN reports it in __clk_put() and
clk_set_rate_range().

Remove the clk from the list before it is freed.

Fixes: 8247470772be ("clk: Fix memory leak in clk_unregister()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278501@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..9ed58c088d02 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4698,6 +4698,8 @@ void clk_unregister(struct clk *clk)
 	if (clk->core->protect_count)
 		pr_warn("%s: unregistering protected clock: %s\n",
 					__func__, clk->core->name);
+
+	clk_core_unlink_consumer(clk);
 	clk_prepare_unlock();
 
 	kref_put(&clk->core->ref, __clk_release);

-- 
2.53.0


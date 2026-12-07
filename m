Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631377;
	b=NbcdZW5ZuRGxmSBZ64vhkb6pOyVDNX2nDUXMz1HeVBCtlet/a3OZe5KkSwBFVeDT3Ozf
	 9fdQaZ/lzoNEQFu8+5wG6qNrL3J7paJJ3aaN0x4q+ntq+prU86WD4cLHoFAJUOwLZ6pXY
	 xOuHfydxSTdSQRASWBeYQz9wUh97+DASKkquKm9uIzPbx81Qm7KK3oAe5FPEPj+yVDeCZ
	 +UzjTEAwobgExGC2EQ+UXYKkD471bvGtWWFbQN46cWxiPBXrH2hK/j/sYWXcZqTFrCgnr
	 SBzZKbzprjnBVAKhwMgsgAuZGIPcjsYXkBnCzV2Idz9O0iGnYIlz88w6rVLw04gaI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
	b=Hi0OTcH2pMTqp65LiltLIqo2EJUJpHHrZp0NAp5vsyTrosTka4SrMmQH0jAmI2z89YjI
	 MFP02ce0T4KpX1dtR5U3kzDvXXBDxAmmTIWCTnJ4eed/ruq+LNyGiVUpoEfuDEqyILrvw
	 zlvU/UDdQE+Xl+VMG9j24FOSFSFU1TmhQ64fFVt6ImvoOJuvy5WXRCDU12lUEU+pkwRSE
	 +qtlUJ+eWHpCUZP1/KwXJvIS1fn6+9qnxvZA57Uw+e+/rtAWpMXBB9cvOxMe2M1LEcIk9
	 tUz6oab43kyFynPP/3V2tFjfysa8H1be+7p81Sgowf1TKff8eyLCR6JiuGe+gZurtCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z+7Sx+pZ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81A5606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z+7Sx+pZ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3326061c88.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796631376; x=1797236176; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
        b=Z+7Sx+pZyKZdj0QMrkY54UErMl0qo76wadIHBQSGWWDVmuobIr9P7p4c51EhmVwcF6
         Bvoi+Kr+JtPeJuHHojO6D/FqMX0QTZ5gh1c4cWodp6h3dP5xQlmtY48U3ALthVSLrGkN
         4Qr6p1ujtZocTBP78UuFclq0MdTt/YL8w7JcHgoqfQzeX1hU4mIsc6RHh0d4dW7A4PQA
         9zi55r7hjEsp9j2IC8Zpm3KjHiE+PczesFMW9OxU2m7aefwMktTl4aZ1afADgHWaKWQD
         O8q9XrPDxl4xcSmuO/nhSItHwvMs8Wzj7kkAw1M7chk5F/yqEQFqwyHRMAxaqHMCijCM
         UysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631376; x=1797236176;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cu8uZypWBK9PIau5/rVakp/htdS0BK1W/orKLCkrxEk=;
        b=217aLGQ/CzcvCxhhdc0OELIxd5vjuUKUc9EXbhlGXGk7QA+OPi28506QgrLwCrDyNy
         yU6ErsTOhdGm3ynB7WfbxRoCwR3+3k4KkBDKk1G3RoV2XCzsenXJ4/oFulPq3vT9rCPe
         yi3wXBcEL4wALf4O/ulox+J/QawvoR29KqQJLB9sUIn/0iRrEEz2y7r0npHhVe3LTrFz
         0qkkHBRSn9bl52ZRxCs0n9XzrPDSEQCiihkxIZiLDFp6bBfW+VWMQ0mqrR/DHvZqCv+M
         EsKgzoOx3x+U0WSZBFX5Qc90neSKcEtVmt5WP9YZZ6lqWt+XIcbLqOn3v0Dquyq6q0z4
         1jTw==
X-Forwarded-Encrypted: i=1; AL+hErG7FKlVfH6quDm0RX+rQ+kiJPDZSqfjza4tcgAnwnmKjZaK8+WG6317Zg7/OiyKvtzrpzipTbQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/8Tbxgt9o9OP0Yox3QqsLmlNW1lIUd7xfsZAl+sM4dOeY76jX
	xuOTw+vsYbrA+bf7xZrXplHHLemnSRWipdETjkCTVFgvQCMVeOQ/sleDiu96e5rKC7KRMPfi0y0
	MhZUj
X-Gm-Gg: AZFdTZeIyjHNao5DkpKGVkD/KuFmoTy+MZA1q+VoZvHJhIjl93Ecxil/DnA4wfJnGtj
	9VNNGBekBS3+QRpknbSBZm6podIGAia/TA2vey/hSHww5UbHSfK6KqH31ow9URo0MOMEMm3JJPk
	htHmIDTWQ1e5Ef1sUa4xMXz2gDXySjAkcL9MRXYHHgHrUC3jLVYlcdfIYAPQC+1f+Bu2DB13zQ8
	70hTXVgS2m34vHlyHJpLrQVF8q1nzwDq5e2WYudxycKpZDGkn70OynMISFMB0BZjn/DjtKqR2W9
	0p5XUdn0whVX7j0fIdidAM11aoTnT6RnReaZkYJa88nFglJ06bQJ4ajYmZhHZBr6VYCB0KR4DjO
	2SZvnPEDrrfHLO3OgOlnronrVVJ9WBPL7/V7o4J1VWjXKXm98XgnibXLZ/qgsUW+J4Kit7LjwxV
	LecLcM5Sq4eFYvg/l8Qc1FpG7qRLXjPiOVwyjJlkIxk3wR8Z52Uu6pt/J04xcX70cZKRDxozhgi
	OfbSKYPIOI2qRKyWa01ivkAmXez6azQL7ShZZDrlxiYLb28rOnW9Nw6Pidwa4guykiLgSOdYRop
	Op5aIvHP3BkJHhSQDBvjGcO6zShC
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr9390415c88.29.1796631375405;
        Mon, 07 Dec 2026 00:16:15 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm34010189c88.4.2026.12.07.00.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:16:14 -0800 (PST)
Date: Mon, 7 Dec 2026 13:46:11 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Ziheng Wei <zihengw03@163.com>, Viresh Kumar <vireshk@kernel.org>,
	Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] OPP: unlink opp_table from lazy_opp_tables before
 freeing required_opp_tables
Message-ID: <axZrS34NkK7YzeCd@vireshk-B250M-D3H>
References: <20261204031243.1758640-1-zihengw03@163.com>
 <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>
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
In-Reply-To: <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>

On 07-12-26, 12:36, Zhongqiu Han wrote:
> On 12/4/2026 11:12 AM, Ziheng Wei wrote:
> > In _opp_table_free_required_tables(), required_opp_tables is freed and
> > cleared before taking opp_table_lock and removing opp_table from
> > lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
> > opp_table_lock can still find opp_table on lazy_opp_tables and read or
> > write the freed required_opp_tables array (use-after-free).
> > 
> > Unlink opp_table->lazy under opp_table_lock before dropping references
> > and freeing required_opp_tables. Release opp_table_lock before calling
> > dev_pm_opp_put_opp_table() to avoid recursive locking.
> > 
> > Found by LLM-assisted static analysis. Compile-tested on x86_64.
> > 
> > Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ziheng Wei <zihengw03@163.com>
> 
> 
> I reproduced the UAF on QEMU (KASAN enabled) by adding
> a delay around the kfree(). It goes away with this patch applied.
> 
> AFAIK, The same window can also:
> 
>  - leak a reference, if the required table is linked after the put loop
>    but before the kfree();
>  - hit a NULL pointer dereference, as the count and the array pointer
>    are cleared without the lock, so a reader can see the old count and
>    then the NULL array.
> 
> This patch fixes both too.
> 
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh

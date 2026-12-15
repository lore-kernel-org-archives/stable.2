Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345718;
	b=KUoUb9zjS9uTepegrYulDFgwuao0MmP4GHC0oxzn2a7G2PpBAw8ZkQ7kltJALjs5R0ef
	 dkfu3fZ7aDica1jLBw34xnvHes48HIDZRsLa5xftGoYdc18oMlP9mNukuRnQrtj8yS2vD
	 /KKEdDX78fgt7lupHVKFkf15LuNKT4N6YDYr5D0lGSmgjnq8WHVlha1XBMDm2L8vJ1mHF
	 BpW7klyJMFPGDFF0SNY20AwJxmAMIN8M66AFxB6R4f16AveII129JgeRmc8NOhrhZiggu
	 ggaEfqgn/g5Ww5u3QStJKAJkXOf7WD7dxajLE2Sx24FkXC+1xlntNH4nuf2YqyIbigw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
	b=UHVsGfWtuh5yDiwU+9F7S0GjwwmNPg6rFXXK+gol58sUr3AM52XX6knzXygtkQNEGBNt
	 Nt4tue0jyVs4WtZfZcxB96/gc+9KxMPUFdQG+mJd3shk/dyGmBt4cicvtYtvMBiPKPOwQ
	 STi62eMxk0+M6DhMmbZCqafrGeKfJIZf+ablKgHqjT/zFnEQdB1T9GtxmqXbshmOVbP+L
	 O9fWUOQ/xggYPTprN65/G5pTIBc+yteU7Jx/idYecc/1SeZ0Nb01xeFccSJ2iLl3SHqrJ
	 +vreZuCbHfCorLHjG0V607ShmKr6H/WRz9vWB4eqhJUtzxkyNgMStSq6Gg16TMoFcUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnJAjSzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAIy2iNh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD215606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD215606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnJAjSzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAIy2iNh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UQF065260
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=; b=BnJAjSzsBSGNe2ws
	RE+M5ox+5hPNqyosUquBLpPipE4wkq6rdcahrtXR0VZijAzBleCRJnd9UP2pqi0k
	c7fZXIS0jY7QfzjRB4bJCCob2s/HewyD6TNiM7CyHoBYx981SAh6wb3KGmGYMM40
	fU7KAXvn9waYgOWRxsG1BBJNuXBcW4wKIGXSZwvWGtotiep7LkOtPDCvKNGZ8EFB
	Ze7huiPyFNmiWSzWBQvZjM1bLI09hbQ89dxlYMl1wv+BwZRi/cCvuIfc4B38w95c
	e8dxY5dU0bQUuE2NG6Rlu/y5ccbNqNE75bVKlnjeWZtFQclfxmPuKxg/7EPi/8hx
	6nAi7w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52snc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:41:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so8386485ad.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:41:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345715; cv=none;
        d=google.com; s=arc-20260327;
        b=q+jljYzNJi8WHW8DvXVE2fhR8TDEP+0oSsyRNWPaJH2W0vr5kaKkbB+hJJzWd8a2KS
         JzQSKOarXUErM1GRwqmF9w0ZakBF+C6ZFUJY0wqSn8w+FHGMe5mAvKXvNrlOm1+uZtGk
         Gim1WH9n3fVTgcykGl2hoV6Zkj7yfY7raqc7Urp/lmbaYRQPdkG9FOgCg3gPbanErD2Y
         5JBs9FKh9DFxs6kxrRr7jdgBCoxWvnTFCsPCJb8xBkrVGSQLy+3f4RdGlLl+43AszGB4
         5aGbQONCkk3rMap3mFaPd3nkK3ZkbtKZUJaeQNK98zuLrF+r00dn1W/ydWjJ2kbjc2eN
         LaBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        fh=/E3+U+PJxGKMs0C+XFhS4z0BOevnx2T+o2RelvyM8y0=;
        b=ev699qVOGEAPOXfTzYkf+2w7WeYbvfnjkUFaX7dbB6jtBBdQ4CZZ89T3cnP2YJXLOz
         0FpzW7lk0dxwHFtYqRlp0oGbQbNiIndrecqqrEHDDhmQP/fAC04KnVv+qf62zIEe/aAH
         8DjDqbxR5fbzXAH6K0TPjTBHQ104uVLfNskNRbsl1pv4AB3VYdfesPyoNZNh9lcw062V
         6bAUHJWxVVbVPS2R2EfwtA7RyBVGLi16lqT3ec1rQAzAgWcdJTNERFZOhhuJjqGY8Ma3
         0yKTTz2mJUz6w9QqjuJ9v+0hwxJAYZl/jHeNPgCQBA5PzTpmjXS/M+QuE2yVksDG5RPY
         kdBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345715; x=1797950515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        b=kAIy2iNhHtJxnseh3OUc7LoaTMUDmfz20CkzDLcoFdZXIWLmxTB0y9IuonJyqRVMpN
         j/jeg232Ru1KhcvmMq4VZKXAZOfn5TVWRGQRlxCTYylNGmVQH0jMVtmeJhIK3dpsV2ER
         thy5jeOJg+SWVjehOLs954o9jYu2dMgvqxqsZTlML6rtdNvdEE2XQ3Z458c4to4QBnuz
         ryrm6rwPfPzk7n7XLvWlzAtOsDMs1AkUi05LGHXPg8LuOcgtF8uZl0ItmnkYVRtST44E
         2HUTmhsFSIhGEOm8EIrFdBrVuadZ226M6oQhe8LH8wrRVQhV48kJSvsU9gKXFNFEDJ/W
         lBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345715; x=1797950515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YepTcvkHMroS527JrJbKXK1FQbxkGSmVC5MNF2B9WpY=;
        b=TVDOB6P8/y8SAsegOmDnn+w3w8Tol0tr7nfe5Aza6dljdAupMKH7i3FkleleYt9sDg
         LXb0x/IoWDrskbHHFbZEG4ME4g517HmE/zNVEBn0oS6VsbYU0+MPTlzl3GpSeep5RkPm
         KmFytpFKlQajTD33Hmk0cFTDiN0cuBi6Fz6rM+AFM0dBAX9oee1rQaeC3n/hAqHZGo4d
         ZrMR7Smhi+pDuF1wAgCzFhCUJNUEPliVPL+hAR8kbxXToxpBKpdgxvtjY9m3I/1Nya1b
         EulLE7E0aV/uf5UyrlNrWJm0eT6S0RtcboESA+RftYhhefBNcZbIaqoWfRS5/Fj+Ylul
         m+2g==
X-Forwarded-Encrypted: i=1; AL+hErFl/zyy14kv2+OYunENC9Yeguo1zoLId3GN2CWGHBOVnZ1sVjMdRJjzKHIB0ZmL5184saBBklI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbtdLDiXAb//YTSFdR7hX4gp8qEKNXEMSXkPzCqFZu06IZAO3h
	saeVMVLAfknSCO2aCoxoo7qUd4CqGffTTTvfGVjRcgzS+aaxwSAp6F9j0pwJs1po4ataNwrJ9HY
	Uu/WS7LJUtKmigzbrFtS8t5qYG109/O95VSiVMrMoSJRYyFiqlEOAaNrTcQRwO/uvLtERCr+av1
	OHg3Kba9fvZC/paEYIbSbmC96wF6hyTjai8g==
X-Gm-Gg: AZFdTZc9fWQCJNQQ8sYQ/FE4pdd+0JnYCa58m3lVMkoY62hHoSQCvFmyfwrymKyPwtn
	BzR8ax39ZMSJAedrj4tKqkiTV3Db9IR1RZ5H6I5kN57mgaXhH/Qw9XISSJLZkhAyZb4uKDjN4qZ
	9EGtYSRLlf615pb32Bawu6K7TCpAixWe3CVLrmkpZIqqdNWdDnnF8yTdVnUxlX4VWRkL1U
X-Received: by 2002:a17:902:d508:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f4a92d8bcdmr78073435ad.43.1797345715291;
        Tue, 15 Dec 2026 06:41:55 -0800 (PST)
X-Received: by 2002:a17:902:d508:b0:2df:9057:8bf4 with SMTP id
 d9443c01a7336-2f4a92d8bcdmr78073135ad.43.1797345714800; Tue, 15 Dec 2026
 06:41:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204093013.1769384-1-zihengw03@163.com>
In-Reply-To: <20261204093013.1769384-1-zihengw03@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:41:43 +0100
X-Gm-Features: Aa3M54pt1KRtsKfgUtD9v6FCqLMISgrlAe4CjT-uIzRxU9Qja_HT_ijp0ykWcVg
Message-ID: <CAPx+jO-Cy4U-SRSEBfdz5S+r197+Vd45saYfadwKUtiGcPqLng@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-dove: handle optional clock errors from devm_clk_get_optional_enabled()
To: Ziheng Wei <zihengw03@163.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        stable@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2151b4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8
 a=AT_PEDYTuQ3QSWNNinYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6JbPGQopNSu9
 ltqvyc91Zz9KFMogErrkeEYuGAEfxLnw8xnzFIXRyAph/aRnoYXSYIFmmrasvtjUE6NxE+AYc/K
 bGbZc7EBasgas1kK2SHHzFfPFbYxVXvIyK92HPFFbk1jD4hMigVc+L1c17ZMBKSZHUjXX3F51hg
 F3lPeH9yWVMxNA/gFUON8JtqusuMoR8+D9dyMDtRi8628veQzCOVo3HlDYPU1Zq9ulHkLk1Ayvb
 jrVJ6J5fEH400KcW1Zmht1euIA/4oyaude+9OPSYifwAFKLs8NFGgx0kAimBjQFPB6pKUF7lChZ
 ssnUACMSkm1KXWH5Cy61ZjqgeyuIljInOKuKRTDrAaL8ohEwFO50joB82lvsTHcn8JjZ1KJhp1T
 V/eGR3t4R2Ddrfagz/sW81NW71EDQrqvZ9c5/JMdv/23ZifEtiafuBMrRh3REajqXPnulMY0Qhq
 h9WSSHZQ0zw+/jKOyQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX3eqLseNW/vMJ
 u20g5bw8gtD9sb9+8Vgz5yvxonKYYv7MJP9XD7muylcScVp0w/7lQGIUP7nNb6XJzfK2y82IKDX
 UGIKc4JfwIXibe+5j9DPE18jaxlcmWc=
X-Proofpoint-ORIG-GUID: wij6NpwXfNuZhnrEWRq-j6mz51ic4Icn
X-Proofpoint-GUID: wij6NpwXfNuZhnrEWRq-j6mz51ic4Icn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

On Fri, Dec 4, 2026 at 10:30=E2=80=AFAM Ziheng Wei <zihengw03@163.com> wrot=
e:
>
> sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
> to pltfm_host->clk without checking IS_ERR(). If the clock is missing or
> fails to acquire, an ERR_PTR is stored in pltfm_host->clk while probe
> still returns 0.
>
> Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_resume()
> later passes pltfm_host->clk directly to clk_prepare_enable(). Unlike
> clk_disable_unprepare(), clk_prepare() and clk_enable() only guard
> against NULL and dereference clk->core on an ERR_PTR.
>
> Use devm_clk_get_optional_enabled() so an absent clock resolves to NULL
> (safely ignored by clk helpers) and return PTR_ERR() on genuine errors.
>
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm=
_suspend/resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> Changes in v2:
> - Point Fixes: to 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in
>   sdhci_pltfm_suspend/resume") and clarify that clk_prepare_enable() in
>   sdhci_pltfm_resume() (not clk_disable_unprepare() in suspend)
>   dereferences an ERR_PTR (reported by Sashiko AI review).
> - No code changes.
>
> v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
>
>  drivers/mmc/host/sdhci-dove.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-dove.c b/drivers/mmc/host/sdhci-dove.=
c
> index dbfaee4a5..76fb2b5a3 100644
> --- a/drivers/mmc/host/sdhci-dove.c
> +++ b/drivers/mmc/host/sdhci-dove.c
> @@ -75,7 +75,9 @@ static int sdhci_dove_probe(struct platform_device *pde=
v)
>                 return PTR_ERR(host);
>
>         pltfm_host =3D sdhci_priv(host);
> -       pltfm_host->clk =3D devm_clk_get_enabled(&pdev->dev, NULL);
> +       pltfm_host->clk =3D devm_clk_get_optional_enabled(&pdev->dev, NUL=
L);

I would argue that this clock isn't really optional, at least it's
been there since 2012. See commit 5b03df9ace68.

> +       if (IS_ERR(pltfm_host->clk))
> +               return PTR_ERR(pltfm_host->clk);
>
>         ret =3D mmc_of_parse(host->mmc);
>         if (ret)
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.43.0
>

That said, unless someone objects I suggest you update the DT doc to
make the clock required and fix the driver accordingly.

Kind regards
Uffe

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055330;
	b=Qly2/c8V/TqR85VTH/n4aEANEQRJgzA0O8mFxR32Chxv2UmdIop9J8VyncLEn8Sg9KAE
	 fcx6s/NCo2vv1tjx6OjZwQNzp1+NrRe1pjt13Bj6ySrIB+qwvcUDx840UJQbswbdjU4ZP
	 vohNyKi5lvAZBv1ENBcaVCe+xHxRC2R4QZbvuVQl1Z7ilMLdv+1w1bgRVm560o2oY3tE4
	 W3IEToVpW7VJ3Xi/J87UgdIiIci+OjDALdwDEMgdj1d2bFnQelPftZ76tWcUJpveo+evU
	 WufE6xWnTIVM4qOZBx2auA2Cji83GvRMi/8QP/S+6lIS+JfGKv2Duq5u517y7IEb94Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
	b=YuWILxxxg7iaPN4AZ38hhNjm4pmqDatJdRVihNugPlJXN5CdmqUEDEDGzM4GYedZwsaN
	 6C95rULCYsELEJp50QteUOXaUCb0fv9SA9RDGadONIqhUrsa/ld+ffUtPF7xcNXc+zumB
	 PzWdwOBl72N7puvOegtE/t71qlCEZ6IkUzOrI2ukxYBhv+S6qGz6H41Jeb10ZDHbJWiAf
	 MB3uPUxXdR+dN5kUp39Z1oAfo+iFN2ayVPICJ5mCsxwJnZCk4VkNzX2kHV8zyJDe+Vntk
	 wcD6VmGNUaA3+WAWWFLa2ZdMMjUXLoZD9MVDlVeYFAYO+r84nrLBtmFjuHnXBFnwfhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCtUyWXQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1446A606A681
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1446A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCtUyWXQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjpJ72190715
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=; b=AlvVUahlTfuwK7mx
	Y5wKWIQFPbRKMM+wdvcpWdj4K5VhI72DxyCepiPhdF4awcrtsDHa+JsL89qBvcL6
	wYs1pY+EcHGPHv1C/g8ERFgXrDFAbk+OIgTNql8dEMohhq8karMpvKUQSiiMXSao
	35PJY/ANzcmpHx4jnJS75MK0k0fs25GHljjEC29FpD3o3CO0Jngn6KsnK96QSowx
	PWQv55lnaB4RZOb4MIt6M4ufEfR2hV28tMrn8t3R84MUmpcdTVX0sZARq43MVLDQ
	Mc061JYPAQTicRX7iTT+OlkoowbHfocJJqaUki2aMPHjcs0TIqH+yaZJzBzIza1r
	rR8nQQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsfkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso9247495a91.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055329; cv=none;
        d=google.com; s=arc-20260327;
        b=AZMNFBK2o2PQiAVvrSgvemjZEXyOKf3dsZ+lVgFuns/4LcgfK8rz2nS0jlFo02+KZj
         +pt1vY18HyqgDhrFeF4opLNga6ybDulM7ChkJjeU+XkfTKtyit49mcQ6h75AJkadIrom
         lvVL/IA5Fv9z7oaO0ns1fTzc/PCvvctaoNgkHs9A5U7pEusEs6KzLDywoqI3ABExqBbj
         R5zN5PJqHSUwmWgQNRFwSu2gifweN3ahdD+SpB2zvOFv1I1wLKaQzdE8MQimYebwGwzk
         SZK4rruOZZIXe1HH8d4Sp8iPvURsAIkQ7YKUgnJRsVyW6twQSQd4444QkvgJu49ZOaCh
         ROzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        fh=hbter04Rf61yXWYR+eTQzD76d13EPNU7ATpG0HXNk+s=;
        b=D+YJHLBpbMsTr68JiUPIsWW3bcUbawVGyu/CfaX2tEmRRSeTbhb37yQRwUwIixQj+E
         ++K0eMU8R3l+w/BmnF5KErDfzhwJQooa3Rl13mvUU/HiwX2YXD1DJtlzHXuQth48Qhv4
         en82zojZV4l2VrVEPC4e12+IeX+i3vooBBtCp5AHfvnq5anYn+ysRKDaaN0Lrwpr1egq
         SDoSIPtc7tvuoFNntK0qD6kpWGFm/m3BeMXdNqEvzn8PSjg+WJlEolJtSIhtW+99b8mb
         pnrP2CBtN/lrvGMvGAR3J2/jGiCQOwzcD1IokiNjDe1gO/A18pbj7dD6AqkJd6BPAiEh
         ygHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055329; x=1796660129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=dCtUyWXQpR2AFLrqvkjipLzyzt5O5H4EVRfHgVhSGEW7Wh58+lvyOBhejmpSZzqgvG
         GwFtYw9y8DRUGxPCVYLb6nzNd/nXJpDAKO8YcDwxfw4dH2CuYDCVrgBVPdWi0WR573en
         m91JRqzcJuF+hxvYL2GyH6OOEncSMjHqYRWq0pxD8rMBQK39vZW7Q8WparEyomAw37UL
         MwTDduLcyqCfJUJoAf8g86RxtWvQNY5+hgEQQ+pGPtg3RTqh6Y25Lkt84kWh6aik1zRW
         AWdKRXg1BD6KCRST/bDSsqq0akFh4yCr+DkOhElP1c7IeUemh3aQo91nieZ47CfR18/x
         4lYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055329; x=1796660129;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=XK8KyNVVqh/cWAHSo+9Jcv3h0HVrSoNyqwUiSe1te0E9fLNwGpAlNi0bACdYPphFYw
         Ug4sNzfLYr1CT02uLBVJVyuBmFZF0sdSXb0UwEF583yJVgi6NPaREGCk/atmAv6kKJwg
         yebLVEU5i56NX4ciWSG4aIubzF3YE1HG2lNhIzhErYKe2m4LG27EE2gjTpTCKBAi2XHL
         +PBsp8xbzZ12no3wgneFNqeTaOUEy5wKsWYXomjY1Of8FjEjhRGSfvbiyxQghDAyywzp
         LVvSAHgb6JrwG3RqngokjoYEgcWJFjV2vBkXrmTZv1hb0Ctn1yppaWhInXjoFA2lD2Fn
         PEZw==
X-Forwarded-Encrypted: i=1; AL+hErEUeLAscP7y3LzjJzZWyJafaMRulIqCNM62WlQ9b22kC9n/sAR2iST2enCa8m1f2hH6FSFnXvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+URUYJY+fti7Nz8TQea+kZdQ2cxjBChRQbDxKoMWcBMIZ7yN0N
	hwCauIYO78wK+CuDp67w8I8VHUgx7RoulxmsDmmIp1GzbD4fB/YZVr+MCLHHQedFlCJhlGKsTyf
	i7dJ6M3XukBcgIVcsleQ2a0v/bf8zl86jrj3lSs5XFdRSz8lKmk7cGbgsygF+fs6G/CjtwMersB
	57K0IaLBqqtWPUn18/zKDiBzujbgUc7ViXOQ==
X-Gm-Gg: AZFdTZdO/wrxjl/eLxBQ9mWu+aYpmpDiEcworG6xaX62Gklet8Bzi7bwl7c2G7Od41Z
	D0lnJD6bjFR81Uv4KBL/rYLvgMkHgiq+8mOYH0l4RYk9qn1R7qfMbpy6A2HKPvjzJ1ke+YhK5GD
	+ZYmq3McZ9osS7hKleIVR4p/Exg86cSEvaQF8XKSYTEf46ShrviLxf5HkEMw==
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b41c95e7bcmr30980470a91.50.1796055327974;
        Mon, 30 Nov 2026 08:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b41c95e7bcmr30980415a91.50.1796055327423; Mon, 30 Nov 2026
 08:15:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113065859.i.967-kees@kernel.org>
In-Reply-To: <20261113065859.i.967-kees@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:15 +0100
X-Gm-Features: Aa3M54pXX7vU9qouPiA63ImH0xIPKd4wyA9dMmj7_Q4AxJykxW_CGZPc44B14YQ
Message-ID: <CAPx+jO-ZjKeZBwY2kcU1Nz-6PrYZAfMUUwFbCUBAE75zuEhyZQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: mmc_test: Set "cnt" to the allocated size explicitly
To: Kees Cook <kees@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        linux-mmc@vger.kernel.org, linux-hardening@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 4p3bpb4wsVUQ13vVvwIKakYzLuZcQjoK
X-Proofpoint-GUID: 4p3bpb4wsVUQ13vVvwIKakYzLuZcQjoK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX34dX0k8DOU2P
 1hJZsUIDfGRdfO5V9/osdd/tPn1Lnt1KQ7k75y1G8Bze5buQIp9QWeu4yj/FxC5pMJAg7PyQDEL
 XRhBy6J4XhSdn+undWt03yPeU11GmPISQtT4gvU6h5Qvd0O9tU+L0ZYStXWI3bzWkcRlHslface
 b8pVnFL3PAWqV18bPQmiM+4orBteP+YZF0o4/G7lfwiXDrH7Kj0x7SdPlAC8rQ0fUM+PXLreuTi
 4xKR8jG2obdYzyErAGPRVWOVtMDqN9uxyld7vPVdyeEVDZ6UOFLa1a/YSSpvcZyCsAQzBalEZZ3
 cMOLu67jQhBXs9+1ZzFz82ejIJKJZmDvdCDC1yunYrANlOfKqlIJtgAbOl36EBXLecB1eenL8Iw
 IxN+AHaVBdIfgal0FXdrNY5HAiuXZI/Uf88LenJRJ9AS4uhOEC4in4Dz+bba7e3ObqCCBfOgDb6
 fKhawkQ358tZGidm+Zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX98jnNLk+xgUf
 FSYPtV9YRsVXuYR//TFdA3akeZZ55utcAPfqKio94977N9Ku5dS3MUF7pyAJaEV4XC9asLJ2IlI
 qNkZsvhUNC5HbPrzAUxig8p4I7f0gYY=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da121 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=ifahejcEFcTRDaEeqccA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Fri, Nov 13, 2026 at 7:59=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> Since commit c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling
> after kzalloc_flex() conversion"), mmc_test_alloc_mem() bounds its fill
> loop with mem->cnt, relying on kzalloc_flex() to have set it to
> "max_segs". kzalloc_flex() only sets the __counted_by() counter when the
> compiler supports __builtin_counted_by_ref(). Otherwise mem->cnt is still
> zero after the first segment is stored.
>
> Set mem->cnt after the allocation, as that commit's description intends.
>
> Build tested ARCH=3Dx86_64 defconfig with CONFIG_MMC_TEST=3Dm and W=3D1, =
with
> GCC 16.2.0.
>
> Fixes: c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling after kza=
lloc_flex() conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kees Cook <kees@kernel.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/mmc_test.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..aa30df9d33d8 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -357,6 +357,7 @@ static struct mmc_test_mem *mmc_test_alloc_mem(unsign=
ed long min_sz,
>         mem =3D kzalloc_flex(*mem, arr, max_segs);
>         if (!mem)
>                 return NULL;
> +       mem->cnt =3D max_segs;
>
>         while (max_page_cnt) {
>                 struct page *page;
> --
> 2.55.0
>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925625;
	b=gC/jBvhMkC2h2R4xx6y9J0c46MFJte1mHJXcIpGWwqDNWmfqPj/P2sNq1eJOmSiTyT2W
	 PdIZH8q853TmdoiLMGsLM6uF0f2oUMD5A6YAU3fnznVDow3vFUCfMkHkOutecJ5VEWvQq
	 oA1/q3ZfD2jvMT/ZiI7cmo9N3vJwl2IbYWBKYpwR0P7Gx1RI5QLk1KOuItNY57LfvLG94
	 iofjuFZFpf4Pk9MRwgW6Dh/Uq7U7o8Imh7cjsNbzZ9dGk+q6ov5huQtFuztxGeuw8fJHQ
	 LRys2510N5WmxE5JyfIO8WdENRS3ww2ahA+X9s60ParGnfSfzafZIugmXTmnHPyB/wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
	b=aE31S+4u2f9TCJTcA8v+IhlrUc/FzUe0JjWmRMBJWCvCVDzJD+zSyYcHjmJTjLie1dV1
	 jQKWA/j7hF9BurmzEvABPNIkual+xcFueTSGQF7EimsGNslhmTALZ429ri4jR6biZyDyT
	 R6vT8V5Jkp4+8WkjwG76u4tqpbeXKGJqMRAdVvh8nb/STl4jOpDIcgS251TE5lRHLC/zN
	 8sn8VnpWAj1TirYO4RcE17A4U96mTQRyvUFDVDwbAeWOctYPcqkum/RH8aqdhYf9cUdX/
	 VP/lAF5zT/zNkYfpUSlrfqGnLrwwZjKsiHDDa7gVhuwlBGTX3rwJMr44KFXUWvy6lOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bij0amyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBB2606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBB2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bij0amyd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFuhMT2667644
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=; b=Hh6OteUpkK2J+PN2
	97wcRKyxjs7ZM9/z+WTTK82+B1+ty1pzQG3Qheul0j0TN3PmbfbVZVsMUPl5mrGP
	GuRpnoXoPTbqKi30o5HyRDsEaIs+BZZ+qGIMykiVlDrDF3HYCRxzEwBU/zc13BpN
	8DqtLC+Es5XapN2W4bAG4SXdPrHCH9S3XdF3tFuvV+t6xvUuZDS66XgLDB/SkpIb
	6M8p7xzzmNsAqydo864bXZBtLf1qirx/Z3GTLvVo0X2t3UJ2DfLt4HG19WV05ag5
	2oqVYYlx73bR/L2dz7ozqLkLZDc+bY8QLbflOQL9u0BF+6o5RvvWYszdR9i+3Vhu
	lCvnyw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s267m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:00:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso30582a91.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:00:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925623; cv=none;
        d=google.com; s=arc-20260327;
        b=MnoeEEWoHXpACEZ/lTOMmBcCZZtbHGWJzwcX7obEiU4KUvsP3iFn+x5Q6nSfKb505o
         5NcOZtL6sQpr8TG8NSh2gPCjyERwS4mt9JKwsYFjRCxXvg5NZDzgilHcpex9Ejc4boXb
         SmoXkkvZYg7LgYfjZMWEZkHyTOHny/WYPoadV7oQounPxtNbJSjCRobnA48uo4u9b2A6
         n1tk6t/H8zGC0UfT8okGslRafma82VKQOiJKiy0pW8fV0u3fQQdClveIAtP5EUqLFZmI
         STpnvDK9YzB1Vf9HQpStw0x23zGaupprmLNYfjuaVwl8E6l70Mx1MjvdNX7rF1ZSuwCx
         YZ/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        fh=GcN26tg0xUpQbrrwDsz9dSIwHImF9bJ2LCs21KIdXGw=;
        b=Jb9QJwqci7GvvZPXABvIHv1VXAcGAhUaxj+8e6IGndnhv3jsnHuZe6Kh9DCzuan851
         A8v0CKxkOw5Uq5+kb+2Zf4K1SsgfM9mqyDCmAjW6JTRc+gPupuWvETAP3pPKQ4QuD458
         dln690zlAgqXyT0ApYvIxw0w3xRPcujjypdYSE4oFwecSh/TXao/V9OfeWh66oF/DSfs
         5n6RTUXRivfu2V+swVyY3oCme6+Ioct85zoK+m80n/VmBejcndWJIc+cRIWjUC273Flq
         IqaR2A1OXsbCep9LsJcjwPJXaR2D0hpHjvyPP/mZEAqcQMSDxGBDeaP+sDLaygvTQU47
         d8DA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925623; x=1797530423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=Bij0amydlKJENcIxGsxb9K4ajRe9rOGFXVa781IwZBPF3ArI0LBW21nUx5BooSeQq+
         WZiKUGE7W9Au2OlLuqHh+saX32joaRaPp5pzlnEYwW6MU9aqn8P10LP0nnn/WW5CWWDq
         kAfCKA6uTF/bY4kPf/E3J/X8FNUANct5/VHU1TpoJS6M0UMoesDT7b3uktpDFETbBOqH
         B/sXO9RXH8ojuCSPTI1P8SYqqs+XXl59nct8/a+Ks2d2e4PmIsExu4Wb5AbTpaYGjng3
         dFNQYUOTu2UZohUuyD/cxAXQJzL90NB+vLJWpzrwpyf3SLqffUfMi+aVGTAsTVbXhyot
         2hFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925623; x=1797530423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=ZcTKP/+3eQSf5yg0J/cNO1JbkAuDK11+gJmL3Im3ZcEpwJiJyA3ydvAqumDGPw+6el
         oAYhphv4VHjtpAQ5bZMheoBy+IduYLCVX7DUS7rwpolx0/9iG6sve8TlRwgaWbi4rT7Y
         1qkx5t1vrFQIH9ybi/xd2Ql34zile8lsTBhUqbKFxDhCAMsXCAjGRXkVspstB4L+lFdS
         S3MRZieqWF25RevFSucIj2sQDVnHW2TfD0FaJheNN5N5iK5+Ecj7iIF96g8rAe7yRwXO
         imVUpEiOhML1geOIzBDcAgjLMMAVP4cn1wtj4DqsjHrb5gFBzVlzPwrrOIeyXX65lSoy
         qlNw==
X-Forwarded-Encrypted: i=1; AL+hErHgsKTA7U0JTei0ljOSyPZldJn9tINSHNaocla2Oc0YJ1pCDD6gc1f/49m86tPHH1jeW5OIiBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFogS+P9aOdIeBLU/S17fmo8VhM/SYMww8010+96sVkcfnImOBW
	KhvQQMVP8JZH4XPVJtkYgPdhwtBR3bHm9gH2016MzTmxkxtLugn5DT/IQV51J0iq6bhNA+5PcTI
	B9Zp4FxYUz3k3T8MGKrOhhfCbVCZXoGhtlcRh0jcRLYC7yEWeZaG8LjhOPfxDi0tGRNyvNs7sjI
	QOz0l8XJ3TBfym+K7RbSCbfvIP6MXv4Eel1A==
X-Gm-Gg: AZFdTZf1k1YqZWq1dGooJ1jQYtcwcdDGL8CDgcLj0FD8uylrRfNl5TO4S2es8GRZPkT
	wrH1yXhJhFXnjSg9gSf5tKq64o7lAFW0vEFACty4A07NSC6iJIHVVgYDZrT/KkXGRaSaMuaPixE
	8uvC+m+YTZMtjDf26jb9SMKB2PQicyovqyrkPKyw1j8u25Z87xXPxUaHn6HQ==
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b89d056cdfmr1972351a91.39.1796925622842;
        Thu, 10 Dec 2026 10:00:22 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id
 98e67ed59e1d1-3b89d056cdfmr1972301a91.39.1796925621675; Thu, 10 Dec 2026
 10:00:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:09 +0100
X-Gm-Features: Aa3M54oY3G4aqrg2Dr39BpULJwJ2z3Gu6ikyOns3445SSZkHQrrHFSwR2fr-838
Message-ID: <CAPx+jO_WYCfODxTDoyHaQ5SA6uYsWMdraa54TN9Yge4gvFAyjA@mail.gmail.com>
Subject: Re: [PATCH v4] pmdomain: rockchip: remove subdomain links before the
 domains on error
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        Kevin Hilman <khilman@linaro.org>, Caesar Wang <wxt@rock-chips.com>,
        Elaine Zhang <zhangqing@rock-chips.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>, Igor Pecovnik <igor@armbian.com>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX+LlR7jS4xddB
 nhLBdMB7jx+e6n2L+0lktMEfEfLIAhb29fUcQeCFqBi5CMMtmzoUQZznSuUFYVR61MnP8NMcmjB
 HfLdX2WfeFguA2g+RJzdvN6lZobaEFqXzTtEOuv3g3WXQDRe9OECFsyw/v+24qilVCmmfZ58Rk2
 /Q1rqC72VZJjyFqh0+zk82/UZ9nKgzyqkEIOmCQfoWeBkj3x3olQceeTzTw3NSTja2DajuQD/2g
 hn7qYJ4vQAdBpsr2WIro6fh/8PTAXak8XOM9aZloXPqxp3npYTn39c7du63LTQtFc2xkjVI5JiF
 ZKXOJeW0AfA/2lyW4mz2j/i4zVODrHafhKgcMj38P6LjiwORyYOGlmH56Jg/6qGS7DU2q6Yye23
 tBEof0uga/La+nJcJrPWaPEgiXmnVOJg5pjJsKK7GjPzRIDtguCGoNcWiwCxGHweP7Yrt4J8DYl
 2/0Yv3AbVXMoWQv+cqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXyXCL+CaTBEoe
 Z+OcR2yUqApv+63jTrmsTQHet7oX3WHHfvkis0HA4t1xRd3u7+pY5NhXK29TSYLQz0Jfhx2u4th
 tGC/uHMz1u/xOgji/P4T+vuXAPu4Eok=
X-Proofpoint-ORIG-GUID: jRWon46psAJTL9GPj1ONOqOG98IgN8jE
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ae8b7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=AoSjsy3fDKdT2xN3wboA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: jRWon46psAJTL9GPj1ONOqOG98IgN8jE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> When probe fails after some domains were registered, the cleanup calls
> pm_genpd_remove() in domain id order. That fails with -EBUSY for every
> domain that is still a parent. Reversing the order does not help: on
> RK3588 RKVDEC0/1 have a parent with a lower and one with a higher id.
> devm then frees those domains while they are still on gpd_list.
>
> Remove the parent/child links first, depth first over the DT nodes.
>
> Fixes: 79d12b7a7f22 ("soc: rockchip: power-domain: use pm_genpd_remove in=
 error cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe



> ---
> Tested as v1 (same code) on an Orange Pi 5 (RK3588S), v7.3 based
> kernel, with a test device tree that makes the PD_FEC clock appear late:
> no freed domain left on gpd_list, and the controller binds later with
> all 26 domains. The rebase is build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
> Changes in v4:
> - Rebased on the pmdomain fixes branch
> - Fix only; the pm_qos error code and dev_err_probe() changes go to next
>   separately
> - Dropped "don't report probe deferral as an error": Yao Zi's patch in
>   next covers part of it, the cleanup series the rest
> - Link to v3: https://patch.msgid.link/20261113-pmdomain-rockchip-v3-0-b7=
039ca30b87@gmail.com
> ---
>  drivers/pmdomain/rockchip/pm-domains.c | 33 ++++++++++++++++++++++++++++=
+++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index 563614a7bf66..81a9163b43cc 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c
> @@ -993,12 +993,45 @@ static void rockchip_pm_remove_one_domain(struct ro=
ckchip_pm_domain *pd)
>         /* devm will free our memory */
>  }
>
> +static struct generic_pm_domain *
> +rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *=
node)
> +{
> +       u32 id;
> +
> +       if (of_property_read_u32(node, "reg", &id) ||
> +           id >=3D pmu->genpd_data.num_domains)
> +               return NULL;
> +
> +       return pmu->genpd_data.domains[id];
> +}
> +
> +/* Remove the links depth first, so each child has no subdomains left. *=
/
> +static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
> +                                         struct device_node *parent)
> +{
> +       struct generic_pm_domain *parent_domain, *child_domain;
> +
> +       parent_domain =3D rockchip_pm_node_to_genpd(pmu, parent);
> +
> +       for_each_child_of_node_scoped(parent, np) {
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
> +               child_domain =3D rockchip_pm_node_to_genpd(pmu, np);
> +               if (parent_domain && child_domain)
> +                       pm_genpd_remove_subdomain(parent_domain, child_do=
main);
> +       }
> +}
> +
>  static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
>  {
>         struct generic_pm_domain *genpd;
>         struct rockchip_pm_domain *pd;
>         int i;
>
> +       /* pm_genpd_remove() refuses a domain that still has subdomains *=
/
> +       for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
>         for (i =3D 0; i < pmu->genpd_data.num_domains; i++) {
>                 genpd =3D pmu->genpd_data.domains[i];
>                 if (genpd) {
>
> ---
> base-commit: faa6cd23f6269990b09ec63849239aae5cdb238b
> change-id: 20261110-pmdomain-rockchip-3497a2e7fdf5
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

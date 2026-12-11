Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002889;
	b=HFHypfTL/dsE9RsEZVJXSN2J4mcExUMyeMl/Npxf4TPXK61FQHau4LDXQR6i8WYGGvVL
	 EcfGvtZ9UKoSiUro/Urs7Yx1HlaVV3DQjnS9pBvN1phP6/qolSNGxgSr5YWQGLbZS8k1r
	 iqaTIpO1IAUJK59UXhihIi+OyVRGcV4SXHQ8YMoydH5U1AcqdS5NJpc9jL+gC/u76v9nz
	 KExz/nbYw98sShO63VNhRxxVW5gRFAaBPJeEETD+E9ANLmcjYsGygtH/6QO4nud2opTj9
	 noMXhm6ZvQdrRv59c6+JmF2jG1Rp53cJ4Xh1FysrNl1hdNdyKchNEqfQbaeEsPDKQxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
	b=FSPU8cPrAJgcl9pPHfRQPGQ2UZJsgJ2pgVbfxW6oHTtOvXj9DrRYQv6oR+1GDgWgDea7
	 ApEOGjXfe0pU9vd/kXYnqPoL3Afg1yk+ia6nCzQRo1WWLfY6UQQFSWrtwV6kpN3AvzGzz
	 3W6hWveNHqV+DO+DIHF354cekAiVIuu7cULFP8d8A7pHi645tR4UKEpSGcJRzGosw9p9N
	 5WHhJ5Hl+cpYLF/4Rew+HiJ+yDMF+Y0mcGvaxLp8s4oHAW2g9wr4JGJLnLB0bx9KbSfYd
	 38iNkerODo3C6rhhbFmXeysieCS0haEhwreGV63xuIt1kYIOotSj7GtAUChJ3VN0z8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpdUCQAh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26981606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26981606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpdUCQAh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvecI2837463
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:28:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=; b=Dy6U0kNiM+zvQJuX
	KUUMZnOkVRVG5mbH2k3UaRIzCgsOh5MdJTaZDWs2BQDx23tXfO1knMgH3q65NeGU
	DIt2xaR41tkMTZQZDxA39GaHt5GnQ4NL5BXOwqULpziv39U3rwrNWniU005Xpweh
	+je0zBpj/3PcrGpV3FPCXLihuqlSNnHhlAJk/2Wjn0Po/jHiimi5/e3m55Vk1oxT
	u7eNpZcbA/VXe8QYlA8UfYw0vagZnn2PqVPw/CscULjs+pa03D7IR0XVEidqrlWe
	3ZDcqmLsiv3sDG6aACYsXsr1Wd3y94zp2SM7geP2atT/twSMHqliXMElZ34VSRtC
	uRNGKA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uuy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:28:08 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04b064e42so254015e0c.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:28:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002886; cv=none;
        d=google.com; s=arc-20260327;
        b=Dw1kdQalhdp6ZTdpKFdAJyRAU15YgGhOPKUTRA3FgL0BV51qeO7e87mpFw3ddU1olv
         Kl0QNpP8m5Rs9vLuamPPWHqR7vIu3X/6kZfKq/DaAB5h5WbOfBSzIVu8ODau8hCk2TJM
         1+7x+pawZkPXL8mqL3BTKG0K+yirpz8EDpfZtmO4NfMR8GRDAqpYJYNfeKDIAiJdXBB6
         iVO6VjT56SNG1ckeNQK9LlcB94qN+libRrstxU9Mqvo0ytKi6B4rTpkIAQoToPlUPDBN
         fP44JjaMVLwqQsY26+HskGh+8z5hfiOUG45yu0SsZpHik8vQCnaKaPY7P8Cb7B9TAxIR
         0p2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        fh=lwGpZVLOFtH82UtsXCsVr5JRyvD9+MwUFY8m8ecLar8=;
        b=GTfKzNZzTXH3gpyCbbAEBeENj0qNWF3Ouzdq4zdgxWi1kgRVEmjO6xrUhxuTlE8dW1
         5JK3OPHUKeV8AbeR0V4CeXqBrsAK2ovErPgS4OEZCSQ1MBDMUaMjzlNYLvT8EuHyyZU+
         Nnu51021UbBBucPZar+nj3nzy6+B26gajl/mHSsCXJuNBfy9nU+nXHEmVwrvJTo2DtaD
         2uWaM9vvj+5LbB9HamvGvx3SajBXxnzYLXB/jER7nrXyiEiFffszuomPk9vpZjbcr4Wb
         Q+inYe8vwaePucjvlR1/kew25ZhGngqAFRYTrTtFvTaI3efFq+p/I4JXzo2mbt2hfz0o
         sn5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002886; x=1797607686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=jpdUCQAh48IyNTQbxtkQ6Y1K3eF/4fbFUvyOAwcDsrZ9Dir84e8P2cONh+zB1OnxZE
         8egm9v4TSjHCKtpkYofTlVX+s+ohQELJDdlyfZL2J/2HUtiHqL+aiU06LAvNJmtesYFc
         vhxXoooWeQ+AyYJFADJLQPoqocpxOPNVnZxevk/qCiOpdZoBb5n6t8QG4Nc0HMpADCvA
         DgFypGf+NhYdXwOjLa4KMrhI8Gqu2JLADeEFNE/gejfA+y2/kqvGodYpyGXh63Z6yCU5
         +1nhYWmr3g7wpSR0ZynWlGI3o+z+9YYtHbuEWqKFSdTnBQ7qqnzw+bPbfffaD6qymOHJ
         QfXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002886; x=1797607686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=C4NqZWeKU05yfzOygaEb7prNhrDgj+4h/OzcequdDPiRZmCSi/jElob8kvIK+/nM7z
         wbBHIrEyCFPAjVmPje9fWISdb+4ZIxydsxmrq01Pa4Dh0ujdOFJL2Y+n5x5E+Dfpqt2A
         0rXhcGsFpIIu+sYc7WOZuwVZ0YVNvobUlEdx5SHbrETDHgn6bONSXy0+6aSJ5BQ9EMQK
         +UNnQDsdmgLv3YLuOhMqiW0wrjq6Z7TTFUsH/vkkzQOJpRDIl7lptmCeR0RlSSHuMd6M
         tjCp/hHSm/uFNxpwJXWX7I47IEBq/Yq/8hkexGsPJPxD9uSnD1GJLgkXWKqiFcGtI5aM
         nEfw==
X-Forwarded-Encrypted: i=1; AL+hErGH0fBu1KuY2EjCRP2xWe7TIcSedu0mRd1yDq461zU7qQ50toiAcJy7DkJhB2u+ZBp81Yp8XwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv0B6Il+GOmxeXf6RflfaRj5qzQLK+5wa4pmTMlCamMqug7no/
	tlWwdo1iRjRi43DE3hRmWN6UdQ6xzgxHFI7yI2slJ5bK3Z4LzCF2MsDXaNWvq8SenDAf4IP1NYO
	HdoJY0Jm1mPGGIaqcfCo8rhI5QWdDnR5MGmnEY6aOcckhzVxGoRA5LL3MkNq55RqxPRVSxaAJd6
	Qq3IGTq8xQwWvtB07803brYo5PeGOSPZYHEQ==
X-Gm-Gg: AZFdTZcWmR3qG5ylPS1tERQF4btXRGI5P0nKsaty/sJzCOK3/ZrrstIhEAs5AYigz6f
	4yoV545R4NIZB1qpYFO+9LWM0VcLE/YqM/Zxt+wWBay7HUyefXCxTorWSHYoqn4y2HH1YLGh23v
	1PoM+SpZN0jG1qHHnM9hjAlElaLW7iRIMOzBxMaz1UZ0bA8r3pB2ePskrxmiBVbXATZNgq
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f067486912mr2454290e0c.2.1797002886311;
        Fri, 11 Dec 2026 07:28:06 -0800 (PST)
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f067486912mr2454261e0c.2.1797002885847; Fri, 11 Dec 2026
 07:28:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:52 +0100
X-Gm-Features: Aa3M54qPycbs0rtmelWtWLuhtMMtmR1ItcpfZYAeLFs02dyCgcRI-QPcFNTdFHk
Message-ID: <CAPx+jO9aCjLKWy4ePQ0eUHCineW67Wka_37QyHvz5LHQFZ4reQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        LnxRevLi@nxp.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyU1wmYBprG9l
 1PZfdKJ3DAcWuu3EQQ0q5zZI0kAPjfploOa1swLaH2BYShYtxEtgEoUkR0+Ap+s583e2dFYkxjd
 r+3Q5LsNYkdJLIHgDbfHo0fqvQi0dVKcvTVyM1tNxxSaP7YHkQG0R/QYgxDXW1q3JxOI9GEguIB
 MpSpQxDBolmTa0zo3okfy7tDI4W48McBeE6NoVOrmoPZVHeSJfK4dWtuc4mFEcDYxVQUuBIJqlR
 QR4KzG6tmsS3JZBczPZV4X/xXnOHkdkSXOZ4R1HP2o3Z1jS9NExVH/kkNdSIWNIlxvQekbY+0Yu
 RaN3eCc6DhPeRKnYD7AgksOfShJZMwT8yitrW0NKW5N/QcKPPbxH51n5gW9kthJSiHjVMDvisNn
 DUmhovYGGd4L59asJLr6wLsPqYRgkJHO8+pnNnY3i/+4QEqnjv2qtsTXeLnRcp6wbYkdM/nkM4Y
 l5dXbC1Xy9Xah7v3Okg==
X-Proofpoint-GUID: OVYq3kmTIT8IiVI8Or28G-qwzLbQRJdV
X-Proofpoint-ORIG-GUID: OVYq3kmTIT8IiVI8Or28G-qwzLbQRJdV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX7dMV2gjXtpzb
 mUsRmqQyN6ie3hVHZICNJcw7uHHCJRnvhfrk8H456dYXLzPlns1OI6JaeCrr3uFInbL3RjWW2ey
 LWCmOMg/Xx+ayZqKwv/eAhPqp7oALds=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1688 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=8AirrxEcAAAA:8 a=4369U8d5dLiIK6wLjN4A:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Wed, Dec 2, 2026 at 2:18=E2=80=AFPM Stefan Ghetu <stefan.ghetu@nxp.com> =
wrote:
>
> From: Dong Aisheng <aisheng.dong@nxp.com>
>
> The MLB (Media Local Bus) resource is no longer supported by the SCU
> firmware, and no device tree references IMX_SC_R_MLB_0 as a power
> domain.
>
> Since imx_scu_add_pm_domain() skips resources that are not owned by
> the current partition, this entry only results in an extra SCU RPC
> call during probe. Drop it from the i.MX8QXP power domain table.
>
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/scu-pd.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/scu-pd.c b/drivers/pmdomain/imx/scu-pd.=
c
> index 32864dd7d17de..d02941db1c181 100644
> --- a/drivers/pmdomain/imx/scu-pd.c
> +++ b/drivers/pmdomain/imx/scu-pd.c
> @@ -139,7 +139,6 @@ static const struct imx_sc_pd_range imx8qxp_scu_pd_ra=
nges[] =3D {
>         { "sdhc", IMX_SC_R_SDHC_0, 3, true, 0 },
>         { "enet", IMX_SC_R_ENET_0, 2, true, 0 },
>         { "nand", IMX_SC_R_NAND, 1, false, 0 },
> -       { "mlb", IMX_SC_R_MLB_0, 1, true, 0 },
>
>         /* AUDIO SS */
>         { "audio-pll0", IMX_SC_R_AUDIO_PLL_0, 1, false, 0 },
>
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> --
> 2.53.0
>

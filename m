Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798331461;
	b=lUXmIWEyqBvhvzU/wCcDmS0oRNJVfLg4ZxpOEXQpM8FsPR1soD5tad2HUedbS/opOq5c
	 E2MhQVJqQwFSDsPX2tNv5K0rnIIVAbneK7MhLDowyqeHsstkKK1VM/b2q7eSsfHdgmfIb
	 l/LF6Ylbu7oh69a0oxbDSmjUmDnZUP08800lycEGDbWNAzVawyIwdLXmSxyKgTzBel/fu
	 QYijNuFYIdjVmIdGPTe+mUYR6rWWEVAzRsqkLQcv0QvZ16G5tnXO5t7d0vgJicVQ5s/Fn
	 f5UacaQjNjh7teCcYKgiprC2fZ0cb+sq56Lp8pKS2G21GWpwIh4vRheFp/+DvU3xxdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fj+wVyYMfaqrmDSIyFJyzpm97Z1oWGJcD7ScjsoZmXs=;
	b=o/Qne/YvC5mcl5lWMyDDNMRWFASILyjMnTCHPsarootv80iZRhtGzYgFeqXMN9FVaUcL
	 FKYFjIuBGxx/WwixbUfdxsAmco94HyQ0P1YdNGYPn+AHhdERx3wnIm6Fb0vaQURW0bGOm
	 +Xg5+nZi/bS2CrceCUWKNR6FOuopLHN8UwqJZ6zOo1IWYtyQwufStDn2Op+wiY7c1a1nY
	 HMZKEkmzQryLudr9t9DgtpVyQ9ADZS2/Ht4LHd3FkaM7hHdIaAZO2Ouf4mLwBrjkKjJ2u
	 tu+kcukwGR+k+nwlNj9tEd9UWJnG8RyBpO6QyVFPfm/mfUCTdJ4+v/sFGQpGviKc1nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FIC+BnAv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj0L9Pke;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FAC606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FIC+BnAv;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj0L9Pke
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQKfCDi158327
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=fj+wVyYMfaqrmDSIyFJyzpm97Z1oWGJcD7ScjsoZmXs=; b=FI
	C+BnAviyaqdU807CoGTonG6hkUROe10h5TclzmFCB53pVrl3jX5Yjik/ljJlIrnT
	l5XdLjua9HSrEi3AnLez3DE4P7TDiyG5q774CX77hx9UzkvpUHcIxnyAkCPBN3Zz
	d1w9JD7p3XOJBT1dmxkRw5omHAEd/H2AlloSUWZTeE4+Lbicz3Z7+durzKonuYuh
	OC3XMb7MOXJ2LyefF5zTs8/NuhbPUkV4gjqajrXXMWV4iFG+4inHMzlfIWxDrSBS
	MeVS+TSz+ciSQnzWOEdJKZMrH21mR4aXtOqsjPHc3jW9PALqG3r90n170L8oTyDH
	T3Ojn5KIwokgyQGb4Hzw==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns1kkm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:30:59 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71e03f31ff9so2803133eaf.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798331459; cv=none;
        d=google.com; s=arc-20260327;
        b=cQL03e6S01e24luLX1GWV0VMnZJKjYAsmulataUyCD2TigYKzgXTlnYyfK1FSX7QMz
         EJS/F0SpPM/Z2yklSqEkUEPyANuLKJknfcnZ/A8hke9u2ffXFiHtoHHBUBW+dhBVS0AM
         E5nT1uGPJx6fWPpd9niLKVmVrM1gmeFOqI8cGUN+VVZeQdUCBZjVVb9sjj58ON2CICWQ
         Kp6e76EHtmlxxFPt8IjJpF1GmQmq7EIwOjISk8649pqvEA/HBH9g3Om3hqSSQA64bRAu
         QoJ0R4nauGAoPBv3ZpySzM+9OlZwPGfuiqR/uAai/YIPVu1r8tXlW0ukEfgVd9vOM8cQ
         2kfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=fj+wVyYMfaqrmDSIyFJyzpm97Z1oWGJcD7ScjsoZmXs=;
        fh=UgYhEBxnWTdTU0B5Ae2few+PEty/ctfVCncvStXUWQY=;
        b=BAif78vg8ki3hAhTDpGjUU6H7g17PB6XpvLJqs1+moRAoP+GQc/nl+Z5m5tBrIghDB
         bpkOT/6qMHfpFZNerXmdqTmhGcwT3pnSLIVGnmzv26Cn/GeOJLrzlh+yuKI9SM8ADERA
         o6Qpo47x04pngCZC2+/ckuaK1DiWM7qL8eqeePmjKCiFgy4MgQVGoPCKVmqGExuMQMHN
         b4o9kxPNjzTX/s+sjlyElHUvXti4V772UDSkWsprk3Acs46F67mA7oeVaL6jkrk024nl
         sgDp1oNN+eNR+1yfheuzVvXFl0ialB+tJBTFNgczQu+U7SgtOaPaYxppLENNuoTcW69Q
         RaTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798331459; x=1798936259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fj+wVyYMfaqrmDSIyFJyzpm97Z1oWGJcD7ScjsoZmXs=;
        b=Aj0L9Pken8WWhLGq2Bfyhp9c26UFfCF0a0TYpq40PeZ203IooClT+b1rArc7cajujz
         KQrTev4uYKTVH/9o5LedAuaYxWbzRWEeLgHYgLgd1NOSmO1NAW1MVe8MnFrPU6VospSB
         BJtzGTbHu6Uz85p0mstpMp/GQ2MEtbf99A75zV9odgxRQHSvTXsakJ8t+3uIuiIBRPgD
         KtokP+hUxCtrWvNM3+BnCqnKPlzT7oDWy5lyKizBXDU9F+gW69D+bmppUENb8A4TZFVS
         OF5EpBnshtyT7f8p/Ct1PxKdqf39fyj1XwUTlAkGd7kAoB6J3z3ro+YQPdB3UOGRY/g4
         2w/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331459; x=1798936259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj+wVyYMfaqrmDSIyFJyzpm97Z1oWGJcD7ScjsoZmXs=;
        b=QA2FoWo1GlPoQM8x2IlYsg7Fx2Ovw2xPA8Lf48nRrfeDbFRtg3iIXqMXRQmnDLaBtA
         zRRAy/iRFz6j9H71R/6fzIxy9BRD+A9I7pqsoS22NJLP2k9xHdorOSyjxrwuN/Zt2MFG
         BtYxM5X/BobPBrm1iZrgTJ+UofBJKOdeIitt6z3/GdhHxYI+5FC7zIcBOHWsh/B5eLk2
         UYlGuZKsFg8hmrtoe3vEjYEAebwGe0ikrhZV1r+R99WR2n67FMLTnTMfcIrXlQ5Ia243
         zOvtn0fJpaA9I1HPqwmcH7WTjHJalgRiZGsdk7lAX8QQ/fW9+yevqYqtrusZP438Qf0b
         RZhw==
X-Gm-Message-State: AB4q+uGwOwGd9A7Z+xOt2sEVcBxWFnf6TBPG3YLdC+teruTwI2rRgfYZ
	Dvm7UrroGsTJiM3BKydESLxS3CWaZd20VlD5YQ3smGDJkGe3Fj9pAvn2Pm7u4hhRgVdsA5og2vF
	FgKJU2MFTJzLAMXTbKOLJ+qD8MKMNzn5sydtyEMFsXyaOQJo/KdZRIM12uLlDqN4dwk5HpP1JvH
	s4TVFkIid4Y3E7cFB5uNAi1kp90t/enyVdpw==
X-Gm-Gg: AZFdTZe9Cv9CqwTEltYG195hvZR7f9NNB86JIPAXyjgn/PaMwaWiqMNna8Q7mADoRjy
	Fh6Uni7hlhg6HCgzGUfwVg05evN3fKdqnIkPHHladX25cRB8/qzy1L35XkOOrryxNXyiWTGnllt
	mAU4mkUf642mjqMry8wkmL2pN8d2Tet8+q+sBcAv2g6K2Gj1baKnsKg2O6juPRyUWVg47cNp7xc
	Jgu64JzEjlDTNE1vH7+iMg+vCR5YyA=
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id 006d021491bc7-73ac5dd3fbfmr10930978eaf.41.1798331458926;
        Sat, 26 Dec 2026 16:30:58 -0800 (PST)
X-Received: by 2002:a05:6820:c85:b0:71a:e932:8688 with SMTP id
 006d021491bc7-73ac5dd3fbfmr10930968eaf.41.1798331458518; Sat, 26 Dec 2026
 16:30:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-9f750dbd2fcc@gmail.com>
In-Reply-To: <20261227-lumia-10-msm-gpu-ctx-seqno-v2-1-9f750dbd2fcc@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 16:30:46 -0800
X-Gm-Features: Aa3M54r1hyVqWf6_XPxL11C52OVjRnLN0c3MUOe-2l58TpHYEX-G2arTrB9Q2Fc
Message-ID: <CACSVV02qbAvMPqR=pqUN2H_-XTrAZY8_9p8u1BwjLhM-U0P6UQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/msm: Reset per-ring cur_ctx_seqno on msm_gpu_hw_init()
To: 0x200kb@gmail.com
Cc: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX1fAOM+IebMKn
 4KOUy2kUHAytOPelztCvVueAkmLvola34yuVPdW3Ov6y2Rd/WOzrwzkreeskxlmO2AjbbBQ7g1W
 sbXhkiQCJseYlfyPp0yfadEC4Lp9OsQ=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b305c43 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=27blyWfTmSajrVKNjtYA:9 a=QEXdDO2ut3YA:10 a=rBiNkAWo9uy_4UTK5NWh:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 0uHMwMdbo23iyI7pTpIpFnbeLU_a7lyR
X-Proofpoint-ORIG-GUID: 0uHMwMdbo23iyI7pTpIpFnbeLU_a7lyR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX6uhR6FMfpKMk
 9qJfhALcE8X5U+VEf3SW032Od+2n19CT+3cLawNFQFf/gcDtMgcCvyFzBWD1V1mpJ3BWiCZ5g4t
 +eh2tzHHRsLYMNoQ/N7nZ+NYLXRq+5f/kHvDBRdlqzX4dlp/XzJqPj4FIENAlxnuFo5Hri7fMrX
 psKg+7SiWctCsC4PNsCAL6VXx42q3TFuRR5cOYOWLXA9F5WKwaPomhTnW1+VG5MHQuI+jjkVd3g
 MZJ1kr5QNhVphDE4Gid/yOXp5v+9gzwyBYUVMcYCGE54bWpzPk1oIjKopz9z5QWg6M34qDsq1dc
 a5U/wqDeeaXvCFRckfYrx7kLpmE59/SODGfSA8oQsSZxqW9UBFAbczKQVbZ5wAKy77YqOL08wiv
 x+sPuh4cyQg0ijZuTzsPTii/0idk5UA9/fW4dNr1DM1EdR4AbQ5w0JxYIWuGPlcakK6GjZlNy53
 hU3h1Ff2KyY02zqauZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270001

On Sat, Dec 26, 2026 at 10:33=E2=80=AFAM Bin Kong via B4 Relay
<devnull+0x200kb.gmail.com@kernel.org> wrote:
>
> From: Bin Kong <0x200kb@gmail.com>
>
> a2xx, a3xx, a4xx, and a5xx submit paths skip
> MSM_SUBMIT_CMD_CTX_RESTORE_BUF when ring->cur_ctx_seqno matches
> submit->queue->ctx->seqno. While a6xx_gpu resets
> gpu->rb[i]->cur_ctx_seqno =3D 0 inside its hw_init(), a2xx through a5xx
> do not. After runtime suspend/resume or GPU recovery triggers
> msm_gpu_hw_init(), hardware state is reset, yet the first submit from
> the previously active context skips its context restore buffer.
>
> Reset cur_ctx_seqno to 0 for all rings in msm_gpu_hw_init() once
> gpu->funcs->hw_init() succeeds so every Adreno generation restores
> context state on the next submit.
>
> Tested on Nokia Lumia 1020 (MSM8960v3 / Adreno 225) with runtime
> autosuspend enabled.
>
> Fixes: eeb754746b14 ("drm/msm/gpu: use pm-runtime")
> Fixes: bd6f82d82894 ("drm/msm: add basic hangcheck/recovery mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
> ---
> Base: linux-next (next-20261221)
>
> Tool disclosure: an AI coding assistant assisted with auditing
> MSM_SUBMIT_CMD_CTX_RESTORE_BUF skipping across runtime suspend/resume
> on Adreno 225 and drafting this patch; verified on real MSM8960 /
> Adreno 225 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and
> rebased onto linux-next (next-20261221).
> ---
> Changes in v2:
> - Update Fixes tags to point to the commits that introduced runtime PM
>   re-initialization and GPU recovery instead of later context-tracking
>   refactorings.
> - No code changes.
> - Link to v1: https://patch.msgid.link/20261227-lumia-10-msm-gpu-ctx-seqn=
o-v1-1-660c6d08d9be@gmail.com
> ---
>  drivers/gpu/drm/msm/msm_gpu.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.=
c
> index 1fa22d3d1..7a0690201 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -169,6 +169,10 @@ int msm_gpu_hw_init(struct msm_gpu *gpu)
>         disable_irq(gpu->irq);
>         ret =3D gpu->funcs->hw_init(gpu);
>         if (!ret) {
> +               int i;
> +
> +               for (i =3D 0; i < gpu->nr_rings; i++)
> +                       gpu->rb[i]->cur_ctx_seqno =3D 0;

nit, we can declare the loop counter in the for statement these days

but I think you meant to CC dri-devel and freedreno lists :-)

BR,
-R

>                 msm_perfcntr_resume(gpu);
>                 gpu->needs_hw_init =3D false;
>         }
>
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261227-lumia-10-msm-gpu-ctx-seqno-37f0c132adae
>
> Best regards,
> --
> Bin Kong <0x200kb@gmail.com>
>
>

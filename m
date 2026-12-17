Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507442;
	b=uBOO2QmkM0wnTj8B5OoqFHktXSR6+wdeUNUTakDEFAtt71zdIv2/dJSfV9hNcxtbI69Q
	 zYmWDS0qi6HzTyuHLtKhZmN8/UrkOBmAa2At+FYmj67b2SYK4ZGZGwDkNNLT+RtsbxHEx
	 wNasBL2OtsuVgsk/sEA1JTh8JuJt4xYf9UJ5NkmxifKuYQbrnd3pJClWaQJxrRGptogBe
	 sW21C9CkTEMYnDz/7oVfs+/dg89catwwjWBDlSI0fJ8dqrsCRKDAlWICVzrU9Zpq4K9NH
	 7agc6/UmtAy1t+UoyA4zXDSFQnu/UbzPKaevlAlxUKX9UQLLxx0HRgDRYUfjxdIZqLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
	b=C66FF9i6RlaGEHVnKPI9m3N5CYoJxFo0oHMXnSRny9HnZvkOIcLwAj+r85LBhlp8o2sT
	 adAG5Zd5c+NiuNZfokxeWFqfoel4xZ2zt1Df3ydy38IsFSphIxNTQhUYvkkSK/eXyy+2y
	 RqtLl85xYB8JQdjMuA9fjdqmHEK0mCZ/xQQWRnCpqM3CDNUowPndJC/LZuZEl7FnmOqk5
	 fxHNGKOAkWXQtdaICo9BaK6NRzfh47c7vRbKV4ZzsQKT0IpWVGi6u3uiSbmVop10IpFrC
	 fXAZ7Vet3NEnjtyHSYzrBo/H5/mNvyFqxb/zKrWZqgBhM6S8uKO+IvkTJnWFG5T4v6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C954E606A33B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C954E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQZSt4090545
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=; b=Y3jqNitdh3hk+VTr
	VjTJOZEydzPtY8l6fv75pJxL3G7+NHY6fg/NDK2ajnsWoOFwxPuNyRR6kDr7/L22
	6ZZ8fbvf49WMzNOh6JfAoL+swGZtPblPlDxKbbQ6z4xJsjeaf+lEVhcbeajfPgAX
	mqnvW9i0/srcOThWlRpueR23hRoVPjlLTeyVJ9q/qYzKPcvyuu7Z7J8PEEOpb3dJ
	gYnmdhiYz3gQRgIjgXnzZ6ho6B5kFg3Z3cGKfCzktPYGVmSMxpK8gJURX+uYBIYb
	Rcs9incW1wVp7TVgND5MPteGjHsE0jH4bChR8mhIffrj+dOewtSI7K3NK+kyqo3m
	+5VkrQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8dw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so6328705ad.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:37:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507440; cv=none;
        d=google.com; s=arc-20260327;
        b=Hj+gkbcZEI/hu47hcx8hRq2YmlMjuR7fvkpfJqdp8uhFlAT7IuV7TdmDutvQ879Phi
         QiYFJ8+Xqnde5zTR8GX1hVBkxeHYFQVVT9imyuf0/oZQrRyREH+oeyZAuoknCC20LiuT
         niDxr7/UoPlo8WynwfcZyDMjOfvDr2Hci4j4wcf8iJULBk122PNNJr6vhuePB2D7yB2e
         lltMgCEl/jgQ3SFeEg3m+2xJRsPzRHUFYLLoe1/1w2A/BNqpo6VZ1XZDmnvkabCbPdM7
         EEWkLZhqv603b5E+w0bnk8+67NjorZ6W6y0T1EBkctXxZBHpaYC2mmi8wQnyQ7RbqTWn
         n9GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        fh=7vsYTnW5nKMSE5599aYXQcSTxIJiWmoF6X5CYrbMoI0=;
        b=rD6swZOiVr9e2cfwbNkq1ytoi3/7bGVw51GSzsZB3YzAUJQULoctKDnO/lQAaG3/qp
         Ga6RLxNbcWJVYzkmVPNUGGC4Wx9c/4ZgCKobso8f98a23WqkLMWdIzO3v9GcIuaKmPwJ
         DZ2sR9hCZdoGacr3/lwgAJRV+lgzSoWiiNMnELIacax5lHi1WfbcnumCSsOid7BfY9NM
         9tUGqIbD7+RZ7+UBtnx+MVyPtyLPmmBIJici+oE8y4b8P7WoST8N5w4vCYPfzib0mnxV
         JGp91NCLCvHSYhaIWGWVl35FbeOb3fWppplB2xBCVojzgwUDkTdIxXkZdbNebim7AmlS
         OvNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507440; x=1798112240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=FCNI3Z1pBRsSldfZs/XG7EO09Z/CU5sScHImTWUz2EWZpuEOxMcCBRqLjXEhOYmUux
         5ZBaD+UrjM8kiuQV0O2H9bAOAlXFaWDe5fWYd+mok7dUD91mqr5CffJbkmw/V76ykfxi
         4iozDP7cGoHxghqJCZyPmq1Pykh0Tzkf9iiPY7CzpuINmc+80/Ma3NWYLQAC6F97r7FA
         O2Do0NuAN6uDdF9KwMg+v2DG7L45JUvfs8XGfoT6LuDheM46Cn09JRJi3UGblBpvo3yw
         fK+lamJOarKh8t/eT99VtR1EN7UlZ1hFYXF1IwCuBJUCFdXX9XwgRXWFGsxmwfHB+RzV
         VxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507440; x=1798112240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=2bUXrvz6MahtxPU5/osufMWzsOdeUx4YRpMHpr4zdc8y5lKL+SP0SZaVDHpVnsGYDz
         DAwjsUl1KczZIpYG4CLjBCFd9XsRgDQGQheZjE/KoHxB1n51Rv/zVTPwxI680BHVJtFp
         LawyobTwwziIKbhfsz044PkUSqus0TR+Kv2AzJ+Yo2Od8NfUQfXzwodrqxJrZ/5uBQnP
         iLlryKYOm8hCraO9CGIYgMG96H9UwLfZMXiYJCTL3/PRmvtkuz+tk8C+DjBRBhdUxxvm
         leUCTrwCkVTTEe83QYMLo1+b06ubWit7SDJRe+kmJdvGpd1P8LDNIkFE1GChKbEH4nz1
         m4Tw==
X-Forwarded-Encrypted: i=1; AL+hErFvrcjzxeJOT2c4LcNlU1vjrSr5SkpV2hM9GUk24zCqDh2fH+AGLUFSQqFmZAu7T/F8oMTnf9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMf2ZhVU197Jb0ymC6yozOzw5JYrAKj8vnePZyP8QDwhieAbdG
	zQxNzVbplZeh5BRR1j7Uned7YXfVUkBux+wHHKICaFUere+YAntxQIzZupqnalEAkoZ0Fxexwbv
	h8hh1r3MQTfvLhpSVOGANzFIej5FQJy3+wYgPe+oyOcIZc2cj0jccphQuacYgxF3RSkY09kBpdZ
	wS43StMzsMTgXvCnPFlbEzP4XwuPYY15CmPA==
X-Gm-Gg: AZFdTZezmeBPhScrONr4rj02Oi2FZF1gS22M+cdPo7BUJDd8aI89+X3EjQQBvOPmV5f
	5e1l+xt6kJBlNy0S0VI+vtInKowspA0Fx+1kffbV0Hc5JC7c/cBYRgWEOYNiRRttLASuAfKZxKD
	2B/VGrYTAQEGCGGYuf04M/prEHg+qu/vr6q/6Jo4hYn9/2U3QHv5PUr9txzQzxQ6xxkm52
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f548feb48fmr15333915ad.25.1797507439613;
        Thu, 17 Dec 2026 03:37:19 -0800 (PST)
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id
 d9443c01a7336-2f548feb48fmr15333655ad.25.1797507439093; Thu, 17 Dec 2026
 03:37:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:07 +0100
X-Gm-Features: Aa3M54rdo39x-EK-D0evNpdOkMTEZsk6Raw93ztI1OWqQ_PTANJ4DsfMMXqEMbk
Message-ID: <CAPx+jO-ru5t+zS4f5cWkXXNXznC9m2BEUfCVGLg_zAqht=4ASQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c970 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=V-pzKxNpYlKBWnnTWEcA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: I3CtGm2qXGmkYtgmpP4AXSJykpYlEQwY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX6euvLVl2qBEb
 bp9N6qG6zJH8kntNyP6iepLITzKgLSX8nm5y10frgdgdxRgHy/LS9VZUCFMSwy9r/Y2a440swBs
 3CKHwZ1LjzlWa3elEZwy1YPHEH+VEpg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX7PdMBfJIW4Wi
 lr4BNRpmy9DExyHvja3Kmg5DiugV0kqsn15DMgZad1R2sMkqZg9XP7gQS9/uo0OCxmqLKzjNtWv
 EdVb/LX5wzNTU8xP3tTZK0k5bKODFs1M5KU0nQ0QWDFDUQES8s5W7fdMq2NCGkGbHIJZumRlSjZ
 PcXSOIVOnGAKBQgudhTQtnymKovFOWA0L1tEeKwAAX7Prz900IHMnYd1zbYkKJssbSXkFBah0Ad
 bfyFNNX/01r50SM8yKrDNJsKPVi6oyUWfXq3p9xnb0FcyEjIqiMjqN0OiCthHGbTmvnQxe+4pNC
 PyJi6pV4XQjMrEoUNur0xwtJIFq3AOVyc/SOiSM9Gnjk6f77ufwEMzXX59MpzDb5oFRpmpqcAR8
 Lh1031JuxKgl0PKsoSpms8zywy2dvl2JY1J9jQ1PYgi7+LMsFmDQgtft3W+Idkbc1G+tSytt9rv
 P7vq1nU8VfHr0ZI5RBg==
X-Proofpoint-GUID: I3CtGm2qXGmkYtgmpP4AXSJykpYlEQwY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Sun, Dec 13, 2026 at 3:32=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. Its only
> consumer is the CDSP, which Linux boots itself, so the clamp protects
> nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
> is pinned at its top corner until sync_state.
>
> On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
> This happens either because a consumer of rpmhpd has no driver and
> sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
> aa00000.video-codec never probes), or because the CDSP is booted early
> from the initramfs. The CDSP reaches "running" and announces its glink
> channels, then stops servicing the apps side without raising a fatal or
> watchdog interrupt:
>
>   qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event =
response
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: failed to create endpoint
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: probe with driver qcom,fastrpc failed with error -12
>
> The CDSP votes NSP through its own RSC, the same way the GMU votes the
> GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
> and gmxc before sync_state") excluded those rails from the clamp for the
> same reason. Exclude nsp as well.
>
> Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
> CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
> Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
> never appears.
>
> Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_st=
ate")
> Cc: stable@vger.kernel.org
> Reported-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> Link: https://github.com/qualcomm/fastrpc/issues/434
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/rpmhpd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhp=
d.c
> index 3f50e7d5dd10..ab0565bd1220 100644
> --- a/drivers/pmdomain/qcom/rpmhpd.c
> +++ b/drivers/pmdomain/qcom/rpmhpd.c
> @@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *p=
d, unsigned int corner)
>         unsigned int peer_active_corner =3D 0, peer_sleep_corner =3D 0;
>         unsigned int peer_enabled_corner;
>
> -       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc) {
> +       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc || pd =
=3D=3D &nsp) {
>                 to_active_sleep(pd, corner, &this_active_corner, &this_sl=
eep_corner);
>         } else {
>                 /* Clamp to highest corner if sync_state hasn't happened =
*/
> --
> 2.47.3
>

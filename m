Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584114;
	b=oqZVltDPy6RK/C34ZX33ZHuYURzpxA348xaWGQJ0T8/vkCQeFCfcmuiKe+3dwmdOAyxs
	 NeUJwA4NNmQMnm3hvoE6V7ZxE7YJnM3Zsrb1KVqDHTUuGyx90987TBL431s/JuJsw+N0r
	 KDvGaWXfRqGD/ZV8ijjfVu/QIqamfKVgLcmGP6/GDM1WmNPw7yaf2GrDBxYarWyIPwSDA
	 u3HH6X+QoDn6kyHzmBx8A1gmgnapqS1ZiHgwjt3oC47lzxR4DpKPi3aNV/7HloWLl6/uE
	 MeqDFh3js7+xVN7U6nxD2x8PhnTEBYYSCKK9TdjkLV4ddut1eKwHWOIfS0rt62ufc8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
	b=eG3VN9FRLByk1mSCEcbTjLCvLmV9v4u4dKSPa9DpB1zCOpzIcOt3PDcETEPfiTT//pIW
	 8s36Tg6UKx+zoTQ+x+NhSI0uJAinTX4jClkchghS7TjEphyu2eG8iT1uzchwKgiImZqJT
	 jpKSaOdK4E/H3nvrVoP/9M1XdkmVWznPJIhCShcGofS1+wirSlV1XrsXTrLBQP5uMqSqB
	 m4ma+wIQcJ1hgTfNeEhzxeJfjiy4NW7sYkKQUBzbZRYnHTN2H0L2PCrpv+7/ScPSRe/QF
	 dk8TbemnuaV2kWnwS57WuiGGNO3zqWVSEEcK/fZFg6WlQvi99+UWWk+akQbwDF8fvBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZEWf34xy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrwvZbQa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784E0606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZEWf34xy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BrwvZbQa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7xV479559
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:55:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=; b=ZEWf34xy3YyVJbMZ
	5600mAzBz67uJWpi9LfKbgpgOhVbJkEO82gXqSOMRXkzBblvOAiWWJRZ1OsBCjsh
	hxUvhBFyfE92a8iC0sbyDso5ujJ9mYf3aRI20gU71FDTdKN7WlSnAmdkzZu97CJ4
	9RoFTT5pqgq1DEOOZnVzS8fRJBBTRiZuXfCdhgCC4RfiG8yeADy64cpg8XZajrjk
	FSg9VLzOA1PeljnSa+s9vNaIYqmNyYxoT5Biw48JL6n0HMYAVuj9YtzVigSQbbsr
	6vX0mIz+Z4cp2zli6GEFbLtjliJZtj46yOklBEQBL4Yc0+b/SuOH5vRm4nrn692u
	U9A5KA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hau31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:55:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so549331085a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:55:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797584111; cv=none;
        d=google.com; s=arc-20260327;
        b=YYkjKNww00vo//GqSRepzAB//+H1NqkANB9nJfbAUrmOp6QU0MFBEcp5JzbVJG1wxq
         yymiU29ARWmOx5krYpGpXi2pbuwab4efawFcQn966m4tRd0WyrH+/MLAS/JO6+UG1tkh
         ocq2I9WdNRfZ7FTmYL9JPxE/02gu08LNGRJfR+hIbFIH7K6vTTyJG972PjGrI4y48lev
         b30nuBaoqXJIcPw5DF19OOvR6/tnPKkTFudZD9oTXkTG5IYA2HtzGUF98k6ByCWOdDnm
         KnK9tfRKlmPVeFFX3YuELRq132uvnfIsGUxHSfowILu+eYfsP7Hv0+u2Pm/ohHgUI5bP
         AZtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        fh=VuoxRJmXRoB1XVuT15jIL0OGcMdI68Ifd9GjRAIJ53Y=;
        b=gz/Ft+cmuV1Xrm8s9wsdWiyi/2L1eewSFhDvosYoAl5JpHxTbYTvfeVqKg//etre00
         uyT3ymmqRB8rzX18iicIYdZyoGEJ/SzymWslwfdkZL7fKh4WNE2PzkYtTqETLcm4AkwI
         AIm2ag7LOuFs+PwByhsPp9rf2Usuie/yOfrrYf1msRFEltnP6JokEe7GbpCeaOZ8ZZ2A
         gGN+Aly2ufYYaEyVOTkAHepuDcLFOaW0nTNTKGHz0SbC6S2n4AY+T1S2scCtztCbNBJH
         HtThziFBsUUFwhFb/4P5Q/vyzOFZEkVcZBvG1UGCGyNErs0HCDtuzO4MYKsht2TY0I44
         OslQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584111; x=1798188911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        b=BrwvZbQaeBMtX49sxRegMWM8tKepcc74eaIU+25gc1WAlpAxrtilJln53cj5qD6cdI
         Pd5pI41dBVWvAtlUj1i2dPlTdk1zSUE2F+do9VYp6CDImV5SARDFZz/9JkDMOdNLk+05
         TXJhBxZSX1i/TLZbAE21WntopOI7N9X+kyPJNelieWmjHKK0KKpLvD5yw9J9IMmRkA8N
         kvunItqxgjqWebLzhxZgjUx2B3zzrFKeU+N1PZly8Z/QR0GHZVkVCiYUMcc/WxzVvope
         E5fST2lOomwG93Ey48q0uJJIpQEeIQuuCJWg97QFr1TNt3qi1SMBMuJwHiuS8LWHkPHx
         YfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584111; x=1798188911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pfYcOYKFujorTta5nPfB6IYnN2RkJVtswKGrnzBni2o=;
        b=U3rTYe13JIhVLe2BmA+JTsAsHZY4TZ3Y4GMJK5Ne1xRVP/kiXugOuHTZIt3Ad+9z9w
         YTe8KoJD9iI4JAhA3bNJJaRjppyN4E7+PalkNpABSjMl8rfyvtg6h7K+SXSIHPfGY1WK
         vavVYM7CCMJCwA58Ig1RFQeDdnzaG8L2P5uYV6rL677M8jKscnBFwjkhtmDRMuXyk3Lw
         oA4l+OV+dA4VvTSpQPObwSAii46gop/CzZClb4Fh20Ph4XXA/iHH0So1ulmWmZMXqvad
         F7ude001DsSVK3ApNtDn4zElI2VhLdIvjfq2WT/xwQGjnzlNX1YsGeNA+2TIgrB19cSH
         RC7g==
X-Forwarded-Encrypted: i=1; AL+hErHMXlHRKJ2jEi6Bu/nY6nyNmSYBLJDIZqtXHmmjKho9xIkXPV8oXDlIqnedRTdORc8Dyv4X7Iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlk9VHUOEDF2WaeTW3AioeNrZ3/RBtCdF3RFK1w4o2KHGdHppU
	BrfeOtzPqGsOuHWFlK0u1lYMHA52CkUO+MS/p/fMXh69BbKFuIXd2rBkVMPWZQlFUSDAvgVKJwS
	GjBfU8lRkYM3ECD0EgJRO2qzPrYOU+qPMvOQAzUahFUPOIkYoKSzlKTvBk2mw+PkRYVZlID0m7x
	wc1bcxz4h/FOiPY0fpgOyMiLsBBe/jV3zd1A==
X-Gm-Gg: AZFdTZfUBx4yOhgzEFqcndcOmJLsdZrAGNj8iiSv5JKiojbohI9BOz1DnDYoIT8yK1M
	QtgaFt0Dr0Hr1VnjbHreX0U2Owp5Pnmh4uMtTmPivDvZMxFdT2+Qm9ASfY5bBcm6puNmXvBbws/
	dXeqNCGjvkA0/r5NcT0IMzxq1aSLP2QcYTTARWl+1BcHWcrutdziyo7PKnprIhVjbEdMBsHzc+T
	0pP5NMEYlUnqUogzZXGMM2whyMQqA0+ziZLq8SgJ91ksP/XJMKpYIruFDCUoyZmbgn5eVHNUCy8
	Uz60OknJFREwGEO7q31/pAnzBZquowNE3c6eyec=
X-Received: by 2002:a05:620a:288d:b0:94a:d25c:ac3b with SMTP id af79cd13be357-94f142062c8mr869652085a.81.1797584111461;
        Fri, 18 Dec 2026 00:55:11 -0800 (PST)
X-Received: by 2002:a05:620a:288d:b0:94a:d25c:ac3b with SMTP id
 af79cd13be357-94f142062c8mr869648785a.81.1797584110995; Fri, 18 Dec 2026
 00:55:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218013857.65431-1-guomin16600@163.com>
In-Reply-To: <20261218013857.65431-1-guomin16600@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:54:59 +0100
X-Gm-Features: Aa3M54qIvTgldOSFrg0WNBBth56jEE4FKFVvs8hSR1BfpG_Gm7Ax1Gkflx4qkIg
Message-ID: <CAFEp6-3cdWg_YK2bYYW_o6RXHqYwUWwms_h+LHEpo8KwJq6wJw@mail.gmail.com>
Subject: Re: [PATCH] net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration
To: XinCheng Wang <guomin16600@163.com>
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX0OG7cBMeavmx
 gKrsnE/UCsiE4Ks+sQjt97iI1GBQoYpfb4c634IqRIs93TxAQkGWw1VUosTGorwnlrq9IED2AhD
 tQJlB7XBHNqMAj7mroOy3RRbBJJfE/TW49knT2DBf2tv6n7h1T2kkJju06g6ka7+JzJw5FeNjQY
 8Ha3KA8ce9k96hzWfFeE4IC4uxhDNEYIOuY8Im0XR+MdzrLoXgMUfPdt9DHllrRs0fztInyAXuh
 /n3083Ia3xbeQ39rSR9ydMNHlGnP44FABzZj8M7BMpRZXzidMsUGfls8IXrJscSr5yqdo8Sp5+u
 h1IzVWm7XwhuwXndV3FxHfFoiQJPkn22ef1Zbt7klgzFVRCkUgyUaf0arxVcYsFWVgDoWdxY8H5
 iXF8YvVIRqBamvcPJEeztgHXTj/OfkX/iCRKOfjxNqKmdmGTT4Il7jhShP1wJiDeRORJdBiWFf6
 iLQkV9O9QX5cCRMpcRg==
X-Proofpoint-ORIG-GUID: Uv5TtYa7-SlqWKxQoooh8N4ZPT5blm3e
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f4f0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=Byx-y9mGAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bnkzCV7JIXeX833MFYYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX9Kg0pEE0Znkk
 o/ohtRH8MvhKMlJhZIj1/Wp8ol5iDPYb4fI8sroS9M4YbnGffDJt9+7htu0OExaEGze5/d40aQG
 kyxw+PBn/rAhtflmUTqQJLQa41HI89k=
X-Proofpoint-GUID: Uv5TtYa7-SlqWKxQoooh8N4ZPT5blm3e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180035

On Fri, Dec 18, 2026 at 2:40=E2=80=AFAM XinCheng Wang <guomin16600@163.com>=
 wrote:
>
> QEMU Q35 fuzzing triggered a fault in fsm_state_notify() during modem
> shutdown. If the PRE_STOP wait times out, t7xx_md_exit() can unregister
> the CCMNI notifier while the FSM thread drops notifier_lock to run its
> callback. The next iteration then follows the poisoned next pointer.
>
> Hold a mutex across the list walk and callbacks so unregister waits
> for both to finish. All callers run in task context and the CCMNI
> callback can sleep without modifying the notifier list. Codex helped
> analyze the logs and draft the fix. Testing was limited to x86-64
> driver builds with W=3D1.
>
> Fixes: 13e920d93e37 ("net: wwan: t7xx: Add core components")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: XinCheng Wang <guomin16600@163.com>

I think the commit message buries the actual issue. I'd suggest
stating the problem upfront: The FSM notifier callback is invoked
outside the notifier lock, allowing concurrent unregistration,
possibly leading to a UAF. You can then mention the issue has been
reproduced with QEMU Q35 fuzzing, etc...

That being said, the content looks good to me:
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wwan/t7xx/t7xx_state_monitor.c | 20 +++++++-------------
>  drivers/net/wwan/t7xx/t7xx_state_monitor.h |  3 ++-
>  2 files changed, 9 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwa=
n/t7xx/t7xx_state_monitor.c
> index 091d7cabd630f2b4607ceefb8fb43a2b0e29bd78..7c1dbd0db136f29ae120f4509=
e8d69eb7f0316c4 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
> @@ -57,42 +57,36 @@
>  void t7xx_fsm_notifier_register(struct t7xx_modem *md, struct t7xx_fsm_n=
otifier *notifier)
>  {
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_add_tail(&notifier->entry, &ctl->notifier_list);
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  void t7xx_fsm_notifier_unregister(struct t7xx_modem *md, struct t7xx_fsm=
_notifier *notifier)
>  {
>         struct t7xx_fsm_notifier *notifier_cur, *notifier_next;
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_for_each_entry_safe(notifier_cur, notifier_next, &ctl->notif=
ier_list, entry) {
>                 if (notifier_cur =3D=3D notifier)
>                         list_del(&notifier->entry);
>         }
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  static void fsm_state_notify(struct t7xx_modem *md, enum md_state state)
>  {
>         struct t7xx_fsm_ctl *ctl =3D md->fsm_ctl;
>         struct t7xx_fsm_notifier *notifier;
> -       unsigned long flags;
>
> -       spin_lock_irqsave(&ctl->notifier_lock, flags);
> +       mutex_lock(&ctl->notifier_lock);
>         list_for_each_entry(notifier, &ctl->notifier_list, entry) {
> -               spin_unlock_irqrestore(&ctl->notifier_lock, flags);
>                 if (notifier->notifier_fn)
>                         notifier->notifier_fn(state, notifier->data);
> -
> -               spin_lock_irqsave(&ctl->notifier_lock, flags);
>         }
> -       spin_unlock_irqrestore(&ctl->notifier_lock, flags);
> +       mutex_unlock(&ctl->notifier_lock);
>  }
>
>  void t7xx_fsm_broadcast_state(struct t7xx_fsm_ctl *ctl, enum md_state st=
ate)
> @@ -629,7 +623,7 @@ int t7xx_fsm_init(struct t7xx_modem *md)
>         spin_lock_init(&ctl->event_lock);
>         spin_lock_init(&ctl->command_lock);
>         ctl->exp_flg =3D false;
> -       spin_lock_init(&ctl->notifier_lock);
> +       mutex_init(&ctl->notifier_lock);
>
>         ctl->fsm_thread =3D kthread_run(fsm_main_thread, ctl, "t7xx_fsm")=
;
>         return PTR_ERR_OR_ZERO(ctl->fsm_thread);
> diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.h b/drivers/net/wwa=
n/t7xx/t7xx_state_monitor.h
> index 6e0601bb752e51cdfc348e443a91c338964ccb0b..60480e168f5d7d30d4ffd83b4=
8f283b91f7446ea 100644
> --- a/drivers/net/wwan/t7xx/t7xx_state_monitor.h
> +++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.h
> @@ -18,6 +18,7 @@
>  #define __T7XX_MONITOR_H__
>
>  #include <linux/bits.h>
> +#include <linux/mutex.h>
>  #include <linux/sched.h>
>  #include <linux/spinlock.h>
>  #include <linux/types.h>
> @@ -94,7 +95,7 @@ struct t7xx_fsm_ctl {
>         spinlock_t              command_lock;           /* Protects comma=
nd queue */
>         struct task_struct      *fsm_thread;
>         bool                    exp_flg;
> -       spinlock_t              notifier_lock;          /* Protects notif=
ier list */
> +       struct mutex            notifier_lock;          /* Protects list =
and callbacks */
>         struct list_head        notifier_list;
>         u32                     status;                 /* Device boot st=
age */
>  };
> --
> 2.34.1
>

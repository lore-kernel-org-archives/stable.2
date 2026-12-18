Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585105;
	b=DLxAUv+AMiJ/+vJTYROjZnn+HfMr8pGXlwhZxy3JLzFZ+DdTArppdr5jiCNdvenqKjYq
	 gHlQZ+2+k/XKk9rw3Whtv8Q+lLkcLstgv1krE4DZXQ0AQY1KFikugcRJnNqfhfz8lsekK
	 8vI74r7rrkXh1leORWOvalBQ3DgQ+0rCNrT3Au+HRZcFlBTrPVWnEQ9W+gyTDVuCEhrwQ
	 cKTwSQvXpIusCduBqimsOSngtFolRFxRG1E1kbq7yqV6Xd9CqeyvzVjCc9F058rmU3on1
	 c7kBSJuZPZa3ux1hZ79kdlnpAIuAG0o4U5CrY/+cTAj8v1ZO0Jpvafk3oen7X8ujTyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
	b=FVqyzQ9zy7QUQ1ak1N36ULH2W1oFNin2hWlItxVtqoN13hkhpFI5qJUde7e6iwfQNPDm
	 a4605toH9AgNhWk/FXZqoeO6Yes0VmthDU6edm82P4dCWa/o491D1N987UOGX8pOMHKZb
	 KYgvplaN/JFP6UKuMVfP7wgzE6YWtnLYDiTr48mxYyV/lAqh3nT5rC5RTMA2X8qs1xK7U
	 scLMvuJgAVB2PuoT3CPUtNF0sS/PcfvCWKbkBEyKBsf6pVGsaz7sRcLPyomu1dfusE0X8
	 6rV6iz6e5qN/USWrRD2JtjistzLiLKb5T5oxFwFIkhSwuYab2Oq/ak32T4yuWaS5rWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3qNY2TN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="N/ZKaVvl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB41606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB41606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3qNY2TN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/ZKaVvl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvnx1844570
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=; b=e3qNY2TN0RWaucXN
	tfSVdXJifmaNVlKlpv5gefqNVpprcVY9PlDxvJo24DviUmuy6zYl30txn8xOB0Ru
	6bvRodxyO4dlZKAVcQjcr8bWyNnudywcuUQZA0fs8r6YCqHCld0owyx1WTC6GWB6
	aLkD3Cbr0Bs9sA9gmy0ox9VS1pgAisyv72jtTcRMQy08SnSKUAud/XQtrsudGgoK
	XncMK1gGnmYyWxja6H3BbZD7IbP5y0hmBvjCLAQoexH0p/KVJnyPiWjGEiGwlPZv
	+ANlE745LjsndgFDrJQE1S997b2bS9936O+TW1+xiB9xIII5ta9zutSnIVHaK6eW
	XvMkKw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0pfj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:11:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso100021285a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:11:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585103; cv=none;
        d=google.com; s=arc-20260327;
        b=iDrMaVbwSBhuQHOA8hViGKUA2iHF7RpEE8/TFmwgofM51pa0LXMOUguTymtlRFojrp
         NvBkbYy0JuOf9aCEUlmoLirA+4zXl6Qs7PlHWfyF7A6OsPyCVgsESMk++YXth+DT2ga5
         jut6yyp5pfJd0yuImOQioPjMILlRFpCXvapP8r+3zYW/UiUZbUlYsHotqNRp8Z++pEIj
         LgGZPdmXd71MQ3RBlsHl8atO1VuPXNXNV3PRCzlMvUUs3Iu5nAZj55zJc/tPR+AeAtYh
         cP+sFf3tHs17yfARYj17jJzWZBPec03Id7+hpDaXsEmsJdhQMw5CQCFtaweR8hHRjoDy
         g95g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        fh=4LLOe3IVkPVobF8+/+aKqZ91zDwR7Xc+ozxxQKoqW00=;
        b=UVonwBZnuUchNDfv+qaKuub4hB/n024pTOyxwHqDelQXkLgkL8abEiY49asa2wn68b
         knr3t6oHBNqfL2O6QXL53qP5a16pB6pbDgi8hUv5+ICWdqRHu6olQkKl/k68gs7J/1QC
         Xa8YRbWzqiS/+HwRwsWuci3Vs10cAIC3pfFYxd5uQZN5kYUuX3j4/2CblVUqvB9Kcep9
         qe09Jl2m3sKUncDnEYvhR+t9FtQAu/dC/GSMwxhuzR+3sGFCLBjwgUmByoTiCNJQ4N5m
         zLn2NUdULq/qniRA6E+YJ0MVyR6Obz97zVxtHnRp/+oQSrkcPCsqLlVeWs83FZoex/uI
         WBMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585103; x=1798189903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        b=N/ZKaVvlWurwTMiBzqaKwC4ftb4tj8SK+8oq/Q4kiUdLm65H+I8j2G1S3/Hc6OOZcC
         ZhdQwaAUIiAXNsYvQ5EPKyXEQwFd0EuDRHNLSbyqrtzC2XBWwn8xDb4YruQCYmSFMSSi
         DTyzXK1CjWLQwVqcNcJuvPDlZuQP0A0eKF1+WglvKdQVsyTc3QryWdQlqzyygwg+CYTh
         9ciznLtkeLmNKpcpZfBttdMj+W3kjJyu66VtY9UhOUHjL5A1ygbCU7N4RLqMBtyj28uO
         0TYYQF5gLiCdWy7wzUjDwNNPtDpMoD1iZvcCwluiBoGwIcIcmO2uyvNrJyVw4cXoI/p1
         T8lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585103; x=1798189903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        b=GRXHEox2kH4/jW004GdQO9fTudW0ICm5Fj3bsy/ZXb0SZ4dnFoqNy0MCpKb0fmoyPD
         EQTcJngDuIfYp/YAXqXDapQyJ0VVfM4ep7duXA+ear++i3Bdb2zRmEzG2NF0mE4L1w3g
         T9xXg/9bsdd5rzwafZ9VczsarcTNXQmShEEaRnU21d2cae/xJMBVVXz9wSWIFEo7fw6O
         grLoY287uI5J/LR+Z2XuyZSMQT3HTSHh7Dw1z1RrEA0ht5ij/nYlr1qMd5VBua9zC10P
         44q1ZphFCaaXCWtgnCOPPAU19n2UZalODrEtBC7H5NIM99PGSGilbvZsL5AAfFT2YtCH
         NsmA==
X-Forwarded-Encrypted: i=1; AL+hErHAQq5JShzHldUAFRcCYJE42rGp1/LNw4aX6Cj4mW7FES8x4EkISuu0d8iZ9soOcinld1hl8aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcWzfrqwgZ1LYaOKtS2QfE/P2J+Yo41dkAHgSIRa+m/pBxPIhd
	+PuX0IGbPB+sUQzyxdO0paVcQVmd2fJmZ9Xm62l9tn6Mx0JPsjmgpkYPv7WeQYzTmD+424jBoKk
	UfFzb+rjQWGAB+1iLkv5xc1h5ZQAMxTw6PfhjdQEsR60XqEzbejzzfitHj5GQLkgvGFzFW6bTXJ
	Wgd4pESIZTj3abmkeG65nTe5kNmwFDW5EHEA==
X-Gm-Gg: AZFdTZdPHJIulnO1W7iw9/+7EBrglWnFNXUZVhUSpKip6ckU0NBuGTTLh6wJZZvFFSA
	sPQGyex7PnGE0c8mPSZ+yvv+VYD3mD7VX7yfpugQNY884R96LZ/Y/J0o3+99GLGnBpMiJFL3RKZ
	f8rgNzgrJV8/hlwqBW180GXNwTaXEdCVYXzrUxYNu13wQbaaOdqpAIbNIMuvgzAET5qbcCFya5A
	1emZL+Z6lwL2nUFkMBtOcZoCUI6n9v6T3PIa4kerAllH4M7L7IMuFukGZkZlgGphtLr/JlSFe2x
	vEjT5B88Oo2IKSrSzNDCyyg/hfnqPaGWC4iV3f8=
X-Received: by 2002:a05:620a:469f:b0:93f:2bca:2cf0 with SMTP id af79cd13be357-94f13843517mr874006285a.35.1797585103430;
        Fri, 18 Dec 2026 01:11:43 -0800 (PST)
X-Received: by 2002:a05:620a:469f:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-94f13843517mr874003985a.35.1797585103043; Fri, 18 Dec 2026
 01:11:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com> <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
In-Reply-To: <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:11:32 +0100
X-Gm-Features: Aa3M54oSbsWVxYBHgi_qpUAPg1GmwRx-PlIz0MyDSScyby7Phs25cxvSGx_95aU
Message-ID: <CAFEp6-1s2Wuv70oKCyOnDhFNvdKTWwJMPVV=fd2DGUtD37ao7g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: dkxBq9nX36d5AyAAzG7xl730LW3FDYnB
X-Proofpoint-ORIG-GUID: dkxBq9nX36d5AyAAzG7xl730LW3FDYnB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX3e6VH0UqJCGw
 rh9NJIDzkXbGltMPvbcOMNtP2IpEx49p1+m8AxuK1vjhvxFA+5lfAU2Y78W4EcxduWLaHuU+csn
 Y/kMIeJd6BI6PSt78jWYyHV5ZeNUGzULSSo3hhSKGHsykhJKZkWvwCqnH35XhcuZB0yeXFD8cYg
 CM3plK6IUVmv+UxJTkVGSk12Qr1ef5ZmZoiohyvAuV2YMctWDwxjyz3xcy9iA8sv/Wnp5h2hbFo
 3PWMW4WDQZmURYFWSv45y/2VwowQns8BjX399s8iQ+L6d4VwS/4MNCe43Tn3bsB8V+da0s4Ly2X
 PABxc80n/DRGT1shAw6nHJkG/QlbKJgjCGIqmjO1MnKqRYkPYhxctailDoOCRrhFUWT/y3lsP7w
 iunqKpzuOpvKYlqU/XICE3jxT//BQBa9HVSa+FhMvVsHg8lLZjosi9ojjvrtGqaOAKLjfcFfxH8
 VlRULktK/im8ObdN2Kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXzFHdMrgSz7PM
 ruKumsf8FTHNrPzNKVlnE15+y4aVbomSbXcPS1N1LvOhvzQbjclq19PuoXXA+jrB2JCneEd8XoM
 CeeQWJ0pZuvOJyAIHoSJY54NhONjqLQ=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f8d0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=kFkW_AfBTX3Hh4MCa-AA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

Hi Vlad,

On Wed, Dec 16, 2026 at 9:58=E2=80=AFPM Vladimir Zapolskiy
<vladimir.zapolskiy@linaro.org> wrote:
>
> On 12/11/26 16:16, Loic Poulain wrote:
> >  From devm_pm_runtime_set_active_enabled() onwards the clocks are owned=
 by
> > runtime PM: the device is marked active while they are on, and the devr=
es
> > cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> > the device synchronously and so disables the clocks. The error_i2c path
> > therefore has nothing left to undo and must not fall through the clk
> > disabling.
> >
> > With CONFIG_PM=3Dn there is no such cleanup, as
> > devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks sta=
y
> > on for the lifetime of the device, so the error path still has to disab=
le
> > them itself.
> >
> > Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
> >   1 file changed, 8 insertions(+)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a04=
28b9c3090481e8436 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
> >               if (cci->master[i].cci)
> >                       i2c_del_adapter(&cci->master[i].adap);
> >       }
> > +
> > +     /*
> > +      * Runtime PM owns the clocks from here on and releases them from=
 its
> > +      * devres cleanup, unless runtime PM is not built in.
> > +      */
> > +     if (IS_ENABLED(CONFIG_PM))
> > +             return ret;
> > +
> >   disable_clocks:
> >       cci_disable_clocks(cci);
> >
> >
>
> This change has a conflict with the other change:
> * https://lore.kernel.org/all/20261210-cci-imp-v9-1-2c876d45ebe9@oss.qual=
comm.com/
>
> What is important, it is not just another merge conflict, under the regul=
ar
> CONFIG_PM=3Dy situation devm_free_irq() from v9 1/7 above will be skipped=
, and
> unlikely this has been intended.
>
> I'd recommend to join two changesets into one to exclude the resulting ne=
w error
> coming from two fixes.

Good point, I will join them in a v10.

Thanks,
Loic

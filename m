Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981509;
	b=h8uZYq8/6rA87bzNKn2SYRtCLIthShOxucHCaY1daqj25GoPZ7ZMs0QeuixFnlGGknlH
	 Sjlhnm7+jpm+zKQAOAjSKEoDyT6UQZzJSlbsuYqnQk16nIbBoc9dHcxhfmoELpJYmfo3z
	 zRaKkifgputqzNkHcJFGzYH56jBhljazwS9nqlPrAmvYXmMBW7/XjAAJ+0PZuRCt6EjpR
	 qjQga5Iw6I9prB2qOphbgJRfiCcw6z2V82HZvEIkgEGlZD5g5735yAwJsW/hR/FwhB117
	 vx9wwEx0jXZCVsCHWnEk1WLHBcUNQBiXDaiZZJBkYK5pRTiiaFpy8708taXoOA0sGFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
	b=XpZ9X8LyUS5vaZ8QLNCmWqC1/SCdiIE+AyPVbOLaaFj/Nf7En17+F0TxEYQ/ac2iRRq+
	 UN7KGnWCUCq6BHEfOimQV8lT130F+3dRKzI/crfC7LjgpscS7U3i27DV6LW6NAWcoDZV4
	 vxWTqn3cgPzWAOsdRvm1cXWyDF0X/SoG5r6QLaOZdgA/unceRiZPymmPsat5sRVZ6ho2R
	 /ayu99sIuabPamueIDgRbCWEFiehkMywLdBlhs7jzDySZR8dxdlnLsG/KlHGCBRYO3+L8
	 rhDR3Y2360A/OAfb/aDH3YxpoXL+T/XmL4gcVSUDHprT1B3ENMB6cJUlPlN23/f2tqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR6GNkY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KEKDHCy/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBAC606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBAC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR6GNkY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KEKDHCy/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXHj2019657
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=; b=YjR6GNkY/dp31vtB
	GbTySVKB1zt/QGriOFREA9GG8MtCOJCRvTRN/QM8zcPAflev+SzqYc46jCEO9bCQ
	fgo4iuSOxzwj/KzuZDEKiaUW2eEB737gqsMSgspNwWcocn753eo2AVHWEKD2JfCg
	F8CTeCIq0oqRAm8fMMecItw/sk0m5t4QdA2GmQ87WYhfovmLj4hwzsTh0UHVHIlq
	5a1s+ebk15NBvVevi/ukkRf2UNiiEqBYAat+VBzBE/V1gj+T5BW+qqzVS+Wzf7zl
	U8UHe4nCnluvYpdIWXxgZEltlVGao7K912hdBS6OQXi4aA4MlpJ6ru6RtPv3oX74
	WH5muA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1tq3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:31:47 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923c1fae708so6975276d6.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981507; cv=none;
        d=google.com; s=arc-20260327;
        b=L8rWumvhNHVuuqzeudPZcZlOFUon4OQqlVlgb5wMvnjDZRdbK970WGmrm4XotkwtVd
         I0qtBq2kpkWYrWBn7mIMDdP1Prl/ngdy4+hbNfTXU2HEQAj3NcYUhAIkM32ZC41lxh7k
         ADzzxUOa/Hzysqz8Q546KWjJT5wce5P0azd//+KHK42mzAAu15DX55jjXTP10qzYD8Gv
         T6KUt107R95RGE4Zj3VMf7OaDL2B+lDVk5ACCo5JCl+8OzjVTUay7xkUG14PUbcIZsAq
         B57IaSS+nVAoJg7gD6HPG8feI9wp0WCzbXHPEB5xYu/Ctwdc7LzSWPGpo8c75p8sQa5Y
         QTbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        fh=gS6YDTxn34GTAE050OiVPqEqRSsrKQfRi/4KODgEadg=;
        b=Ck8g/NS8vgdyh6tcqziNB6idfLufkWZy4i6G1c4fNpHmCPHluo1FUqxoJLmIWc5sPO
         0sYydnbIti8rn+XWv0aGBOUovUfOT+eFqlpAdN2Lf4E17AAQBk4xZUeJ70pNnFtkD9pr
         00oML5t6jV29Q1Hb+Eha6F2YppsJiW01+Y6TX7rySvdUcQaR60M8GVzTdRiV5Vm4WoN7
         uxo9ScshLUKhRRiq+UDojMY5X5p0jNKiJsDP40/2a56YPUX2ewPJzcHJmSd3tkY2EM/l
         pLemeiZQDCIggU5PY708kQ/HEgssCXJWcGgjwAU53qoWcRE65GZDelGixvoygp1AKjMn
         3wUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981507; x=1797586307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        b=KEKDHCy/SAfELq/iUt5K5vb72l7dE2Gguh6yWglZ3B2fT8KkrJ81Uj4QGcQq5aolXM
         MmZgzKMn7HPIqCCnqZb4WQJD39Ji8FSdgqPa1JXbXl7lmLCYWxit+M+RHjBmoEYN0ynJ
         s5Mz9XS2+q+loK0wlQkfoSAmAdjvdOv5+pn/KosOcL/gJzcFXLnIW6t/Bs/+yfURc3g6
         xml7atj0vo4zzP0dIP93QyM1zv6pIyNn2eAgzfE9p8WtxuX6aNS7J4ouStrB0Obyuh65
         fvv/weoFO62agvZL69FWU29IDQKz3QMwugrDuwCHkue/5xw++MoXq3OJTJOXvQNek9m7
         AGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981507; x=1797586307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        b=Y8Cz+dcBykhTVCVUtg6ZZ+UT6m/7gxgR3mx923NLt47PYuU4W+Hai4FIZiywc1fP1p
         LFgM+H2j1mYG2nXrt6253IlBlNDDqHEo43naRa2gP57QUGZdcu1vK1DfkSa9UIQ9m8Cz
         eWZVHwIJLibTOefj+0MuSULWuyK9z1KE6+q4TYi90Eobzrqzkhrixxbksh2D+nD5i+k4
         EVAAU1FjX58Ctx5RNZ21VGzWaH89MciFBco1XVTplBOZYLdvwAL0Z2gvKR13g8e3/oxn
         39i+gBF+aycH8nwbUjPB+xeqidLBArP+5xbrHYrco37CJF6Kiti5pM/nVcUVaFfow5K2
         nDWQ==
X-Forwarded-Encrypted: i=1; AL+hErHIFjTAgx3OXpkAsdQEs4YUN0esOqUVzLGqTsLZt1bcPpiUW/zMStYJzk4zo0eAewewxKC0LSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVdHZ9HKd1aZAPmEejdN3SU98jUMQ4y+Ymd0tzfcmwwfEUfmkH
	I+XzgOSzOXyvxbiGhkr+To6p+BLEXejr+tO+O/R0kLOpITAWTVMiav2PE5/mAVjzcRY4A+CCXVo
	hWKSmeXwTONKGibe86cuC9WL6Z/ux6U8qdTL2O/aWU0c+XG31svPUeJdORbnccFF6FTSz8jAa6Z
	/5wiGMFGbFRUxUt0W0M2oE6IOV2R2A32FnMQ==
X-Gm-Gg: AZFdTZejfEThiK9sN1EiHYU04A8Iz4YV2ufzAcYy37dRbCmDc5QiUP2GAfBs9avUgGc
	muOGT9a+q6Yvk3D7YjGLm85kAiJTXNz47s0q2UyYczgrGMTVrjBlD9b3QEfMlUsnZU4UmA/6vub
	wvOPhtpZ07FDZNff4vE/dw5dxmRpc4ljcK4tVJjeY8oEiResqPLFIX9yRH+B9HmLVv5ZqJ9YJxG
	/XO4EhpybMtTLWYi6DTeBByzET0sxrjUwMvM107zBhYh5b3J8ny0Q/H4xkMEc/tT96S9T/T5mNZ
	sDtYr6rV4g==
X-Received: by 2002:a05:6214:20e8:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-923eafbbf51mr9750816d6.0.1796981506711;
        Fri, 11 Dec 2026 01:31:46 -0800 (PST)
X-Received: by 2002:a05:6214:20e8:b0:921:9ff4:40e3 with SMTP id
 6a1803df08f44-923eafbbf51mr9750576d6.0.1796981506181; Fri, 11 Dec 2026
 01:31:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com> <axrYCLXNtr99uhjT@zenone.zhora.eu>
In-Reply-To: <axrYCLXNtr99uhjT@zenone.zhora.eu>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:31:34 +0100
X-Gm-Features: Aa3M54po3IHC9hJphtAU7_rzJsDe_avZB1wQnRWce2sCjEVNe-A12GpjUjo9skA
Message-ID: <CAFEp6-2HVNpgd3wNekhJq1RKi0K0Hag_KUxQYOmeN4FZsDUjOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3D7nGxDXim4s
 ulYQso/kaBRR16RadUbE2TFPDuSeIzvoK6fUsQky2VQPvT/R9c/euqm9XltA+sST1E/18m1I4Nl
 gJukKo/+TdFWavcxbqrFuXjvxh72idElM1mpxN/XIzaI+tDY3m1bCTex4RQU4mxUhuOJSQP9Bss
 H0f29Ca59RYCax+gvtkLlFicu//kU7cQ9c7Ucb0WHtsFmmu2PplwDpHw58ZYRZaSBoT75fhnm+N
 mkeadbg40e1mnfaAT/eqhtWO1fOefMk5QIgr9yeS7kLWjIs8USPcGehRxTyq3gYpsH7A+n1PGoO
 bFA0FS0CJH5sZsT0abhyi7XGy5KVywRu+qagcDavjNoDZi43ll6mYT6xTujPIP7JQ18nqS0Luda
 2qAokzMMSFQaWO1doozcpIrxZMZHvvQmJ2eaFZBNoj9rVz4cABAFd9R/f30th3Om0WQ6wEKPDq6
 SkdEzsP21QAzesNRFqA==
X-Proofpoint-GUID: OCV3i_kWdtREZ1gCksgle-prHN_GWwVt
X-Proofpoint-ORIG-GUID: OCV3i_kWdtREZ1gCksgle-prHN_GWwVt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX1vqDXZ3pxK1N
 Mz2gOARi778xf6UuUXSO9BJafFktls+3qOykMnU4f4qUAyty5CWp5CHeeUVoD++k7Fdb0L8Zvtd
 eiT6Y66F8se4gZcRvixDulRQcSpuCjs=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bc303 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=_Sbnt4vfiZ3iKLQz27MA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

Hi Andi,

On Thu, Dec 10, 2026 at 10:28=E2=80=AFPM Andi Shyti <andi.shyti@kernel.org>=
 wrote:
>
> Hi Loic,
>
> ...
>
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2=
ade1aec9ce5aacedd 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
> >               if (cci->master[i].cci)
> >                       i2c_del_adapter(&cci->master[i].adap);
> >       }
> > +
> > +     /* Runtime PM owns the clocks */
> > +     return ret;
>
> I think this doesn't work with CONFIG_PM=3Dn and it would leave the
> clocks enabled.

Good point. Then If we want to keep the driver non PM dependant,
we'll need an explicit CONFIG_PM check here to ensure the clocks
remain balanced.

Regards,
Loic


>
> Andi
>
> > +
> >  disable_clocks:
> >       cci_disable_clocks(cci);
> >
> >
> > --
> > 2.34.1
> >

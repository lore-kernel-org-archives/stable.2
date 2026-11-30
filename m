Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043359;
	b=THK7XxvCaVO5V9QLmz5WHo83ETb4F96RS50LEIsx4hfOn7zLYVA5JQFdA0ZLiY3gAk9h
	 a6TdSs/aXx+xT1exC3wIU36jTnP43tA7YV69HqSFLHi4r+EY73Mn3l9+QgpZ0jDS+Xrja
	 1zXMtFz5spwxaD7N6FWJIxeYnw8pKM3Nyzqr/dPODpFzdnNcDuaIzYcaV8sIm7VPof5tI
	 LMxuxsYFtnkfqFxKwNT1Ikrz1fOI3SHbOxYOa9IF2QsIyiJzdoaV3pN+e2B1JyNjraqNN
	 k/5LfFO6gX/TiJQuIip+UAgcAAtlL9vlCp0oB74310NkgYeWM4DLTudwBJHOgjJV5hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
	b=CNu6RPKGsQ8WnV8ybJ7MILJS89iRpYLOx1oXtehIAsyYYoGb1buPZOBnz0u0Wrs5acfa
	 mAO5SahCIGuffTBLQAOyNuucwxgfeLVhaySygMiyo/n2AvAcoW7MmFOUru3Q0CeAESu3N
	 8bHgFOVlV2KGCqpW/9XzpbeGe6VTBaCvFBGkrFsXJb51DDdJV152PzeCOyKknzAS9rcNQ
	 0mLzQc/WqHyaA50aiuUPaanZZGDZKHVC48WuwxX4AMPYNk7RVkkQ3ysiU8XuXWm8Ve0tv
	 tcihMDj0s+CYVDxOPiJg3NK2JdPC/che+fuHKFFN2N2ElydXjuLjswnMtESfqiu9qOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T47pLrGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dd2RYbQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ABA606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27ABA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T47pLrGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dd2RYbQb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4YEL3431528
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=; b=T47pLrGcpHvEJzCa
	I9NRoFjtvhvFSYAGSnebfwhyYTj2ARk2GxYWmWLCNRClDmOQv9UMDLIMQgpjtuC3
	SG4uag++vrNK3ejIqvk+/yRKLUYUgt5Izym6Qp1X8lpJnTP6WzC3sk15uJfXk1LU
	AcvGbmqLlp7BJqSMRwFZoRPS0/k71gXhstPJh29Evz7PEoEKiZMJqhn/HnrFcXmX
	1NQHwdoopZG3WzHmBzfJBx9p6O6c74jNnij6yX9TRAabvihapzsHuWTiDpKTVRHn
	r3Kq9AQO5ecwjcZBvdZm66zd7SyiUs2Yy1OwBIlsFp4T9HRCMB0MLDWOzT4lJ7NU
	XohPoQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygd2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so197844911cf.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:55:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043357; cv=none;
        d=google.com; s=arc-20260327;
        b=MkmUQZWiNgtH5bX/+zREHR0QxnSzUUP0ByP/Z3YWjth7wY7UyEUMo8q/vl+Xqyis6R
         Jor9XKrlWh33BTTM6qz4LwcYi3z2mP3zuaN4oNvvDwypK11TIPr1J3ILIFzz0ZuD+W/I
         tJ2HmpIGL91ecYSQHsVOGjd+9gUAJWkiz7anjJ4rw4rZsKgHdXgicoDGHRzyWIwNJGH0
         7Hf2ms3hPXIJl9W4fT17h3g3kZbrY9jc5KpHafWOPdwTYjdMlfsVv2vQ3LWagJ9VtcQO
         MOrOx+dPXdxr3U7NrMvtOWkVmDc2oAIm1vUX80xucj7OrFxx1icoIkirPjWxU7jhyvMJ
         p6dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        fh=rJgcvzjcWDTn86y1NpVVupiTF1ZuFYOJJ3kgYHwUhaA=;
        b=rn+L6s+1EGQQkyUUwjBQ1GnDUFtdPl2My69DktRdDv9DdAIBN37ZEj549tyb9vCfGt
         rIpgDN7WTijRkcGI0CPSz1Mp5N315Aim9bKvVCa46/Xl/T9XNsF9YNDFrQp3CBrFx5lR
         zM4dxXlBjzeeJRo8hBbuOJoFuHXg4OlceSt3zobNbe6Vh2DcmaRirtYpgYnwCcDLRb27
         7MU51pFQKeFUkLBztFTIusMDlwLeUXX8mQOjKn9Kl1MawAOqHEmtyQXYEC8itCiuA7UI
         u8pvV4MZqpd5ZIXtoZwUBJ7UtiHciXQKBxlwC4vE5Fp0Ru+PwCGoGR08qKO2TePhjqi0
         yv1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043357; x=1796648157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        b=dd2RYbQbg9uzcRvkGJcqEM5tkXXoJr07gWS13HR0RUysjniTM5TMRcSsz774bzlRb/
         N7Eo+YIQt8l/VZ/j2I6aiJ4CAGOpVjEkGvOLxWLtXO7fDvvvL+fWskKyJGNSSq5m452O
         UhKXbvdwCJvpCg9sEEfH/MEECthXlCuX3nTsOuOYQnNxPAT6Y/LEv0raC8B/cujRfZVu
         IvUYI6mhSJdadGAx1f23dnm7FnDT1ol4U1wmQznSRtZQogljFB2DByR/cvC93NM9/npb
         Asd0yzH2pwgsCP+MHm5HZPr4pehAyKZM+GJkTYN/3zz/2kS5A5W0o3qTgi1pc58Hd/iT
         9Zrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043357; x=1796648157;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        b=G6DZPtmonuNIZ+kkuENJxiCjmWUem/F/XMU3hHy436h6wd8QBRN0pq051/qAnQRtvj
         34obU2VfDseeQZg6jHftxfgFunR7LHV50ZXRe2WW19TCvqHojpW99qj0YUWqZwk4HbQO
         XnCvX7STc0vVkkSfWeonbhsXsSNmBSNdK12GavdUr5fqbivRwdf0n8g4jF8o+JsbChiu
         x5NgmeQOyWRLwhmT2YWvct+z4Lnv8uv3meO6kh5rYU0W5LNjcD1lweCE+a26+gAj1NpW
         RzdxeglEHnToG0uBXQqaLupmVtkIIBbGfJXUreW6k3chylQ8xwrkwhwkF4tRqM4zhbJ8
         U7Ng==
X-Forwarded-Encrypted: i=1; AL+hErHRmOrF76jhQlt2MSU0P3Ng9zLnm75zaDEJkD5qRjgCicsO0WwS/yb8AN1Bw2ggUZlKKQ+EqAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KGot0sk9mdT39wWneHLz5TJuEvLtzf1TktDguITWcy67SKKH1
	STEBwMIJZHoMF/VSA7VSAH10VzgqZSbW0fz3VEed6GdbLKejuAfPMjkzyoaU6s5FhwCDX/8ydtF
	uLQd3HMgPo81IKn21lFtpecbSEOVIEU3EQJs375lQSDLyN72UhoEX2Iv8uT82G02n0hYZSD973V
	bJSRS4nKklWmbROR7yZvK+B6SqIb/idE66zA==
X-Gm-Gg: AZFdTZfBRDB82+y9pe54DaLP2JUTHuA1CJ3zAdHbrAnIOd5lmhHjcyhVv/AS0c26aQU
	zBQIPwCOVCIDKGE+kVMLNosWF99Jws6Jkn+lJKv2cPaUySe/VzzfhtjQonCMgYXOWJoADJoPfIN
	iswShUambya4hxPRtnyTBSPHa/5TNaLA7RzaNhkegY4mDi7W0R4XAf5W7sUFmg3VWlIAmLRe8Cg
	9ixl0tRI20HS7eXYsU1LIiel9PbivmvLZc+Y6/DXeUa3WLWCMInU0vdZxME7E5o11VOET/cd0JR
X-Received: by 2002:a05:622a:308:b0:55b:f621:e7cb with SMTP id d75a77b69052e-55d76a6e9eemr663798121cf.21.1796043357136;
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
X-Received: by 2002:a05:622a:308:b0:55b:f621:e7cb with SMTP id
 d75a77b69052e-55d76a6e9eemr663797581cf.21.1796043356593; Mon, 30 Nov 2026
 04:55:56 -0800 (PST)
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
 <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com> <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
In-Reply-To: <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:55:45 +0100
X-Gm-Features: Aa3M54pQs7oKF5TaFrzROlCiiJDq-COl0G3jkPRRzLc7ZvH3HP4hs8f2ovSza1w
Message-ID: <CAFEp6-3BKAg0241JfAw0GPMJvMQ1_9dMBYxXgcHc288VVDgpdQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfXx9MBlDE+iWlU
 6eIh6SsN36n0fdJ/WbLLktSj5254vSFrzr+h1xnIRUhIAGff2MkuZNvbu+C/kIjRVXvhFdNzhfr
 w9lftrco/88cSpeOwdzRmjBz3B9LmH9JHP8hEmAefVMXW67VLHFqYRdQzkCncZmjEb4dikq3Bw7
 1ZIKd7iWDdJ2NZvjT7fTWcCdEXBUP0nXamWziovm5CgQ5JHnXWRCLBd4tyArNl5cMdaJL5n86Fa
 QGRM1+uoD3GYj/JMnHv25Yi4lRUfD45jiZnOo8vgis7vCoZI5vI0PXY8ug7Y8gMq4IoppMyeRGM
 cxGH3FvdvcQSEACFfmH+TCivKRuS03CI77gHYa0QtJ3Ux3f66jVTyYIZgQgV0f1Zds61e8dly8q
 ctzGEoODT7vdfvFJFwmObSQWB+Ru6k0fuU3toya21bwd+XTohFbCodEOLGKXnRZ5CL5rczm9CVf
 vxWS0IbdXkPX/HWmdkQ==
X-Proofpoint-ORIG-GUID: 3rwbBm8UkxME_wKfaol19ZSzr65WO5qm
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d725e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=UD6jFWV5_MqAamJTNaQA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX7G0OWQ51u3Sl
 PhY3o1AdvwQmhX2bdVdZIXfhjgXN8y8Ho8wliqt4VRq0j3RJoSbpfL54OFhyNBVKIirAQMRz3ED
 78WlfAR1VBGq8I9tABAVnfxON9DKAcc=
X-Proofpoint-GUID: 3rwbBm8UkxME_wKfaol19ZSzr65WO5qm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300051

On Mon, Nov 30, 2026 at 1:41=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 1:32 PM, Loic Poulain wrote:
> > __device_release_driver() drops the runtime PM reference it holds for t=
he
> > device before calling into the driver's remove() callback, so by the ti=
me
> > cci_remove() runs the controller may already be runtime suspended with
> > the CCI clocks gated. cci_halt() then does an unclocked write to
> > CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> >
> > Resume the device for the teardown and drop the reference once it is
> > done, skipping the halt altogether if the device cannot be resumed.
> >
> > Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d59=
9a71b9c60f678c2a6 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev=
)
> >  static void cci_remove(struct platform_device *pdev)
> >  {
> >       struct cci *cci =3D platform_get_drvdata(pdev);
> > -     int i;
> > +     int i, ret;
> > +
> > +     /* Ensure the device is clocked before issuing the halt requests =
*/
> > +     ret =3D pm_runtime_get_sync(cci->dev);
>
> You may want to call resume_and_get() instead to make sure the
> device is accessible and bail out if it can't be. If you want to

Yes, that would work too, but here we only want to skip the halt
sequence, we still need to unregister the logical I2C adapters and
complete the rest of the teardown.

With resume_and_get we still end up carrying a condition through the
function and handling it again for the corresponding put, so this does
not simplify the code in that case.

> be hyper-modern, there's even cleanup.h macros for runpm now

Will take a look, thanks. Though since this is a fixes patch, that may
complicate stable backporting.

>
> Konrad
> >
> >       for (i =3D 0; i < cci->data->num_masters; i++) {
> >               if (cci->master[i].cci) {
> >                       i2c_del_adapter(&cci->master[i].adap);
> > -                     cci_halt(cci, i);
> > +                     if (ret >=3D 0)
> > +                             cci_halt(cci, i);
> >               }
> >       }
> > +
> > +     pm_runtime_put_sync(cci->dev);
> >  }
> >
> >  static const struct cci_data cci_v1_data =3D {
> >

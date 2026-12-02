Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206804;
	b=pi7Ah4Sye0L0klj1Ym1mOCAL3zg0FzJtTkykV59udBTnSaaH64gT3YJC4gr7WTcSUKRC
	 Iv9rVpET5Z/31+JfCllWjJ1amn4LBS8YTaiCp9qwNDaYtkb8ECAyHbpnvY4XySMtywI6A
	 G5Nywg10Yp8a1zWCwijqOrfiTWUVe3u73HUzE4Runxtt6geSRlE7aGnLQZFWsiFHdjva0
	 RY5yQPgigtZNWsfd0FCa2AinrNWUKcbGkXtGfaEsxFHPbTvIc8s+iD2MYEYCeJ1j5lJEp
	 VQM3y1mS3vC/1bgdbHtHrcn3iGxtDtkx0azEsygQ0pT/+dh+ra2SNiT8zoArtz6lr/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
	b=PNV/mxufGReEx6QWD5Qz2vKJnU4MCVpoNn6iXa70b/kMKVoH0vl5QMA5Y9lo7QuCHerT
	 P8KY7RJubQT7W8lUoWS8y0dtWky77eoq7XZZp9j9RlPPuMBqT7mqcVO0Q48b1PB8XFRoH
	 e428wHYvYMQmIH0EpCmMn2OyCAlzwn057+QVSmPgBtyuXN7I1oxUOJ3ibSRpKGd2SjKdu
	 oQF5NLE+RpbkanGkjFw0t5Z5mCoTQDIoRDCgmarmR0DACOPRKWzCupWms3CW1CO0VtC9p
	 qY7daa7m+SuLPFIqUD2Yjr38x+ogJB2KVpiG3TRkEWEZ+wg3AWEpec7kdPZO6akMxpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8hPH+gC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7666A606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7666A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8hPH+gC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pG873829937
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 10:20:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=; b=jYfW0aDTnxTmO7/9
	dnMcrFN1tHL+6lkqqzWsSz6WbhSd/5X/cyGHVSHalmr6ivEUW3c2Ehgf3pmEN9nD
	k2avWenwvZSWNWO/aC5O7PuI982Vo0Mf2UAAFXpZqj7+w2reKfSeDVI35smqeYH8
	0xXkdD1A53gqQv2Iqdxp33aNhHdhyCMwEYkPXWglB0DacfWLz5/24rm83v5GaEZd
	80npmVEz4+/7X/Ysm5tv9GOn1M+8cx0SCR/QNXTxHNaI7ioiSy8yJlpF3pbZoAnA
	yJcSvxZDwqR6ZuplR9skWUJvbX2iiJQz7nezIiLocXT47ZbJef1NYBt+4l+DqDhn
	iV8WOA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k19r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 10:20:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54af6c38092so154013801cf.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206800; cv=none;
        d=google.com; s=arc-20260327;
        b=EqmsZjioFMkz8Q3KilIjF3k2Di2ITfGDUOQdyGw3rI63Int4mOYYUqIb75mEAIiBgb
         zbSmZjteD/0JuU4oO5VU3N+mtPI+D3S8lEQyFTdnGLgJdt2kqmDCy24oRkLfmViy6BXb
         u6PKnFwV5JslBH9wz37urPrrY0r4tegNuFUR5VM7KEqjh5fzx6QccAclr4VhS6rCUwrC
         VtMNDOZpSdthiFQYRFY1dRkXGZ+ImBMZ1Nx90YgVtln1jPjFDJmcuLllLKuz/f70gncY
         Jgc24xsmQ/hBtLmvmChU3gKuEHi1qHA63f7coALLcfrts5Tml5YREDMmv6KOIEQcCyXf
         4ffA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        fh=HOH/GPMJbNoErcKe7ribiR/znCUsHBO0j7sDC4H8RWQ=;
        b=grcsom65sAJqks9c2gSg/UzIzbaxLX9OQGd3LVNj65aw7gyIWtDNaguwasL1ldgWFg
         jc+wU8hqHDnJKyfTf2S/o+e7tNts6o7b2p2afKOjcdq/bFd2cYcBlb72Lcs+nARySCck
         YsNlj3QMA5ByQmAH0gaisj9XmUx0xG5BZLLugzklhcuJKMcWwsAb0keTgdm1kJNUnJXq
         56bwWxahXsOobjfxZA+NPX0JXzru181MUETFoRPByUeKcM2EbWcJdcUekgracZrJq4Hi
         3cHP5fFKlFub/IMhYzoFXENaBvfhqj7A30Ifd1LHxhFXsJAvV4ByO7WEyQH9A9J3Qmry
         YCdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206800; x=1796811600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=Y8hPH+gCEUiCvxgiVlJFYbTxe4EQ2ojsgJaaMs/r95sAMzeW1ulSyXv2EGvt3inAPg
         lyzNYHrg9wgggSonzRRKw2aCErDWglAGHANFSkLg6uErP2aGR7ZhSjDbwiP5HeV9pd1K
         mUcU6ROcL67E8b3PrPWwEOHIhR15F97ru96m/Ziyfl/PLepZ1rU2tStE52faokjTAGjt
         2SCKDanyblr4W36NQj8v+dpsdjQaEmEIXLkMDSQkUPX+NdnRUCfjaT3LzxkmXpISAcoc
         DRy0H7dIciHXaBX/hPRj8+vi54dvOgW510CfDegOD1e3G1Q9qyQWorkFjcW/UNuV0PBr
         k3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206800; x=1796811600;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=zFAOo5cgdnzN0+Rm47DUj4cDQcDp7mTuZAkDJGKmNp9coz3KbKBbKY6DwfSs256OXi
         F5h4rSKgQtd4UClIt9noljPXZeMq5TwOEFyJDPOYqKdfi5xV4xZ/IhU9Iq1Cl7JTrKkd
         g83m6rzSNtY5ADaCyHJRY+aqc8cC2DLwLp9wjuB0qx2/qvE5W/7f6BfaQjGVkBbCeH7R
         ksSc6Nu/ZGghyDCISumFIUbJ5T0NM1IjMygWazUYJLNwBrF8JTYljt1GJ+qeuUakgMk/
         T48K6Qjeh4UtWusvlwtIx8aQdtLRGUgrjUrOryq9GFEwhQ11ZK1lrkJMOoAngi9am0iL
         tNMQ==
X-Forwarded-Encrypted: i=1; AL+hErFdc7wNZ/oyM9yo30ijcNYclqN4/Yu0tnqz77DBI2yUHidBCqpBppmVPNObRNyIK3kZZU1yzVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZH/JLfPhJ+XmjthQ1AuGrYNWGyrcIlZMghLU+TgHxiYKns1XT
	KaN5shAWIeGpIDHJhtjRQe02D7VxUuAfOD3ZU255hNRlRVO81L1520OVkZRigCjKhP/Tt+NZLSq
	zFjbkisJRcOdd7hLahUsMBVGnA5fmTS0fAs+2cSHyM+VjJUDL3gZe6aI39+VOMHHmSNGq75MjDF
	et8SrxHiPRqZntMsC8CR94aNk3tZ4x6gWn9Q==
X-Gm-Gg: AZFdTZffElbMXc1R9eBFwIXpoimEtak7uJkiZ3wV04PBkZVnPO2YzOg6mVlOHf0BD6D
	EvLzkqgzMfHqLYh3gsnF3ye9d4pEtd5fucYCzdI6PbNsXNhtYCYPCo7iTv7dcNN4BlWqoC2h6pZ
	JKNa/bfzM+3W+r+OUsKBLu0Idv+JiwBleut3vnfJ0pBCTCI5ZbWbk2Ffwa6kz280sXDqsRdBTqv
	Z4YzSdF4jYB9W233TBn3diD6gExy4szmnuLU//VG1iG3QFYsBOTT3Om3IN8FSpd0aCISjQVtrU=
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-55d769b8650mr794850991cf.12.1796206800514;
        Wed, 02 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id
 d75a77b69052e-55d769b8650mr794850681cf.12.1796206800010; Wed, 02 Dec 2026
 02:20:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:19:47 +0100
X-Gm-Features: Aa3M54rrge6sHXbXAtYDSyDLxefi51TWj44aFNdphdi1HuPR57lIh19sdp5QBLk
Message-ID: <CAFEp6-2_Zgnj72HgV4Wppe-at1_wK=SiJqeL24LE50AUhoFpBA@mail.gmail.com>
Subject: Re: [PATCH 2/2] bus: mhi: host: pci_generic: Use mhi_pm_suspend_force()
 for system suspend
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: PFVpSiopzTBQ9mtWW8Fh38j7M6fuFmf8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX67WzR0EWLyeD
 2vhotoC0Gau4syUhpF2ymkyw+3F8UtKoivQAvLMMG3kEoOWxbJvknf7durJXmHigbkiXMKwClWx
 c0Z2EsS7b68ezYHwErreTfJA81tyEV8=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ff0d2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=12edDtJj_M_IHYtpn3cA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: PFVpSiopzTBQ9mtWW8Fh38j7M6fuFmf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXzWxoJ+EHKKua
 WY5mTFxMhgcu9Q2YdsLTl7o5LkfBBjwzJwXcDNcP1xBzZKIs/vUHtf5GWzd0YJHNvfYRVOi7dj1
 97s3dFSfYajqw4MKg10AVzYgMIJCg/yKvKuIibqRGNWFbKDfSBzxUIyGb6rJdeo/yNfEwVWK+0Y
 KDZ+5ZBIKhQdG7WzOePf+ujaZmAPlkt+05oLpHlIC/SQ43pCKUWH0B16lGH5ODkaGnvTSqzdo8W
 NwC+6jcy7mN1zFvS/VR3xj1ve3a9OZ/+UeGEwbV+/4YjwnClz5nFkRuuVVuIOiCzyST+TH5sdiX
 CeAwIekYbFnUCRTE6xdtQumsimGGBUEccCctgbnn0OhnyTp7lodfA/FLHyDxl505fGthX8DBlpV
 0RI6z9oAoHEEWGBTbMkPvWjps7SUxpfEY22/zSkRVo0eXq9SDt0mUAxyOVCsUqoie+uOnlAePvt
 Q0epYrT1MqH3gkI95/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> System suspend reuses the runtime suspend callback, so it inherits the
> -EBUSY abort of mhi_pm_suspend() when the device has asserted WAKE or has
> packets pending to be transferred. While aborting works fine for runtime
> suspend, it is a disaster for system suspend, because a single driver
> aborting suspend aborts the entire suspend process. This is what happens =
on
> Qcom Glymur based laptops and Lenovo Thinkpad T16 laptops, where a failed
> MHI modem suspend aborts the whole system suspend:
>
>   mhi-pci-generic 0006:01:00.0: failed to suspend device: -16
>   mhi-pci-generic 0006:01:00.0: PM: failed to suspend async: error -16
>
> To fix this issue, make use of the new API mhi_pm_suspend_force() during
> system suspend and continue using mhi_pm_suspend() during runtime suspend=
.
> To achieve this, split the common part of the suspend code into
> __mhi_pci_suspend() helper with the 'force' argument. And set this argume=
nt
> to true during system suspend and false during runtime suspend.
>
> If the mhi_pm_suspend_force() API returns an error for any reason, contin=
ue
> the system suspend as there is nothing more the driver can do. Later duri=
ng
> resume, the device will be recovered if needed.
>
> Reported-by: Len Brown <len.brown@intel.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D220020
> Reported-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Fixes: d3800c1dce24 ("bus: mhi: pci_generic: Add support for runtime PM")
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/bus/mhi/host/pci_generic.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b1938c55ffda..9eb7dbb68d2e 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1694,7 +1694,7 @@ static const struct pci_error_handlers mhi_pci_err_=
handler =3D {
>         .reset_done =3D mhi_pci_reset_done,
>  };
>
> -static int  __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +static int __mhi_pci_suspend(struct device *dev, bool force)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
>         struct mhi_pci_device *mhi_pdev =3D dev_get_drvdata(dev);
> @@ -1714,11 +1714,14 @@ static int  __maybe_unused mhi_pci_runtime_suspen=
d(struct device *dev)
>                 goto pci_suspend; /* Nothing to do at MHI level */
>
>         /* Transition to M3 state */
> -       err =3D mhi_pm_suspend(mhi_cntrl);
> +       err =3D force ? mhi_pm_suspend_force(mhi_cntrl) : mhi_pm_suspend(=
mhi_cntrl);
>         if (err) {
>                 dev_err(&pdev->dev, "failed to suspend device: %d\n", err=
);
> -               clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->status);
> -               return -EBUSY;
> +               /* For system suspend, sleep anyway and recover on resume=
 */
> +               if (!force) {
> +                       clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->statu=
s);
> +                       return -EBUSY;
> +               }
>         }
>
>  pci_suspend:
> @@ -1728,6 +1731,11 @@ static int  __maybe_unused mhi_pci_runtime_suspend=
(struct device *dev)
>         return 0;
>  }
>
> +static int __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +{
> +       return __mhi_pci_suspend(dev, false);
> +}
> +
>  static int __maybe_unused mhi_pci_runtime_resume(struct device *dev)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
> @@ -1780,7 +1788,7 @@ static int __maybe_unused mhi_pci_runtime_resume(st=
ruct device *dev)
>  static int  __maybe_unused mhi_pci_suspend(struct device *dev)
>  {
>         pm_runtime_disable(dev);
> -       return mhi_pci_runtime_suspend(dev);
> +       return __mhi_pci_suspend(dev, true);
>  }
>
>  static int __maybe_unused mhi_pci_resume(struct device *dev)
>
> --
> 2.43.0
>
>

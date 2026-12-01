Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131896;
	b=4JsNSqO20lYtwPFANKDPl0f9lpwImnSpVXWilubljtTa84o71w4rVOCSR4NhyHdQKBY1
	 Lc0vJNISRP0SMxd/8T8bXzX9upADeBANbVl8QfPNEipXXE6vSTMakZZzeGZ0QuJZOxNeO
	 gF1is+zTkwMg9CC9+psPgUFD8evEF6TTKEl6fc/POgEd3OQrrupogoZIKxOHIk/6qhwdW
	 gpGira/gv2PxQpvauZAO4+93SvRUlK3ByQgtDhM+rNMvy4q4dVwQBWRv7CCUhIxOFUucE
	 ipxbAP1MDivdBTjht4fbLKpNoWJY0htLR4ndX1TjC2Ghmj7a+SP2pTPFZu4RvpCrsYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
	b=LJ43gTw4TOTdEDd+kXJ49vLbagvFv69xnT9ISl3feQxp+7DWRCHxegx670ie84neGJ77
	 xIZbt87+UQi9frB4QwdToxHSe0LBkpo40j9gVwKFiWTkMbjtJ5OrWSlbwovEwvGEgBczM
	 B9U9EQA2mo8WujBo9B0CuY/qMhAqUtp/JWS+jt7wA1OmOa3i8PepE/sKvCX0jPLOq76IO
	 Dyd43S2bUA+EZbT85NQ9gn9mbAGWebFrq7T0cMl3/Wf+VxoNvCKLhc8ugpErx7/Dbt2on
	 ULPg6jOhj4VYAaUi9pABido7B3I1iDL1unzs/WrW0MsDO4a/0Ir2PcsoGhOOlsMWoHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZnsCzQC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9Hp1lMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AB9606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AB9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZnsCzQC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9Hp1lMq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1X6B1826108
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 13:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=; b=mZnsCzQCd31C/088
	mzU2/tsI6Xx7YS2oXgM1JwKWkfgCFWvndvPzUgKayzVMLVSNKaVb16YcX0hG1Ipl
	mCbgcEekXrSyMbOeIwYX4GBVAaMUWYy/Kz5Arf7r92PCUQoQCXPEu36AzFN28/KU
	LJlWAmtM+VTlpAvPLVZv2hRAWX6gQlaV7EU7xARVdE+yCus59TXiIbAk52BEtcTd
	wHvZvNKc61ff4beTB6CBjSY7rgvkTIpqSOs7TOjJjNJg0DTEYMOhDjfN3YfuvazF
	aK9q7m46V9XrhQO8xGi1V0maM1bfV5JOsumyTnzuYUOS6D7HahFb2Cug7kDDyWLx
	/KeDIQ==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4t2ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 13:31:34 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67e05bd44faso13189034d50.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131894; cv=none;
        d=google.com; s=arc-20260327;
        b=gh/jL984gItQtVIZZ8/wUIEd8RzsrUi+Ot52Xs0vfdb4A5btPoLA50o4IbUKARi1Hi
         EiAxUr6+hbPUzcYYI9oNJyynt5fAmD6rSfeMBA+Bg4AX+r/LdB9c1eFXLNPPd+IbJMMe
         vG6alZ0x2ro93OM6BJXWTMA65C9TBoNbhT7YQtiKDX3z0gNgNHtUhwdKnBazqL9E+NK/
         39zF/CqSnDBuwui75JP4ytJ5jhyAU9C06PXGxCYSY4sEB/TCDeH5y1zwx3HYaHAe1tBu
         oBqOjciUiwgEnb1lzrBmzvXO7MkTVI2Syd5jQgVcYfVy24kht8N+6emVLGJGFYfQ9Brh
         8elw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        fh=Jm86ku/bF2sBFOdNs3NmIy7TzhsM6+dJelm9dlatVh8=;
        b=K9DbPykFDApl/9eP/tGNHK8iLCAOqzeM8+ha9q/4J7RV++7eY/U0YqvgxrRB8O1jBA
         gFFR7Cg47jCN5qH7GqiE2YHM8mA5qBxzxjxzCnL9XQJCN8JfuFxVYKaaHZgHbOTRsXGC
         bAPXdTjfLnUiGTLngEaaqEwUKFpKzQqCkLGzJdVl1plxwC9bfeV9yDl9wmYaAfnOhH4e
         +WkpFU+A4fekw+sfa3QX8gq632AeRkEAE4U+9lhSH5YemIimq4kXwIYIsbOJiTwDZ+D6
         oG37ot0wKtilqzkmusuA528WoRWRyWw7vsQweacBcGwLnD8tk/BxSpf5bkMmCjmOXqu7
         /taQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131894; x=1796736694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        b=i9Hp1lMqNjvsOcIV8a76pKs95dstexyO/kLNUFcNjJn6vOeqc7N1AKeKHIds2Itd7h
         erSO96bp96+a5zDgn0SLZFeY7I+xkTpJp0wonA3yvVW8jpyrHyTL61Ms3/JyLV8FY8qX
         izbA6v1rWlZw+UsD42B+DSqP7VqpBAVLnJxObuSJRD5DMqoUJBywyqwwETkFgqDL0Vlq
         SdDnfD9mR9i+tyrvVkhC4Fqeg0uJCKSyPgVXgfU92ZlcMiQv7t4V62+OR3TF9owLL+vk
         M3uMpuGuvjmyEov7cPEBcIu2B9WwA2fXz3li7cFn1rfy5zlhxYsSuRQxpVnqI9ieQNY4
         +Cqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131894; x=1796736694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        b=RajfzvN2bCZ+Ql7OuYMGJ4SyMU8azGj+1iJl+44qmLxhjS6hGr7h6hukPJOw55A0iI
         4xR7+BW5cnie8BVI1JPadcDDyODxPekqssUN6+Tgn1rrpnoxnTsj99iWInlgnaZ8ozs9
         46ySbg0k7VZWI9mIQdT5007iCqTLpJvWtZYtF42RPgvOd7WllohdX3h9HSf2HURJYbWF
         mIbjlCU+GbsFBN9o05cM9cIHZqvYxnKcnHDZGYBicsl1OtuzOHtw20+ORJVLKPWhx4j5
         Y7lzg+ZaWNYz2Uf18hjGCMLxCqyYa3yl96tD0KHU0zbsZwlk3jCsvPT8guKRnBdhfRaq
         Pm/Q==
X-Forwarded-Encrypted: i=1; AL+hErH052RIXYwrj3QlGQYl3smAJOvkhKH4ME3/KiGJC9cD9Ie2szGAkKPtVXPU7Jjnv7dHvQfu5HQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z92oOIvTcTTVwlqRvduRp1UVp5ndQUTNU8AOlVdv93xdAWJTPt/
	eMjJCeI3ub98bJhgoQWVn+qpPU10FJO5JE9bRFDj5h8+l2zomgHf8aH6ce4GdlvwOWPNGi+awcc
	UgP6BkMoXjYjM5t9p6e7f5Hi34J+V19tIZIYaTxUaNySDZVlKM4vcSGZw1hY+cs9eohqJhIBCeo
	4lo3PKP70zwN6DlnPFWfq3qOmEq4jt8V1XEusmuO7+1g==
X-Gm-Gg: AZFdTZclJUvjDrnBg0/NuUSVJGJp28aCDRxaYg0bP4NbUvuO1Jx9am88ccYW9E/ybj2
	Faim1MJQ8uVoIFx7Oq2LZ7x0BGSCFxwZnr/m3oARRk6OOVE2uer3piKYmoZl8qIN5EAv7budMlv
	zQM/YyTQasN1+UA8Yktc0R4/Qq/Jvf7CC6Mh4etgAhKEqgTnLwUPbxKrD2b9qbBK0DMIR5uOsYY
	d5HZp1/IS68obe8h1y/3y48VnwXn5+3rEMkfxiC
X-Received: by 2002:a05:690e:4009:b0:674:1248:2b87 with SMTP id 956f58d0204a3-67df43ce22bmr19163172d50.29.1796131893316;
        Tue, 01 Dec 2026 05:31:33 -0800 (PST)
X-Received: by 2002:a05:690e:4009:b0:674:1248:2b87 with SMTP id
 956f58d0204a3-67df43ce22bmr19163121d50.29.1796131892501; Tue, 01 Dec 2026
 05:31:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-tee-shm-dma-sync-v1-1-19d4efdfb4cd@oss.qualcomm.com>
 <CAGgiveWm-xH_SjA5QrBJx6NtQhWyQWMw2FvfSd9SfG-wghpwmw@mail.gmail.com> <awbTs4Ad041c1AjO@sumit-xelite>
In-Reply-To: <awbTs4Ad041c1AjO@sumit-xelite>
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:31:21 +0100
X-Gm-Features: Aa3M54o_UFGhCey4ll9i3ZUBk6js4PPEn_mfikgg-nFXtuI3jobvY4T3thHBcZ8
Message-ID: <CAGgiveU=WWx=1D5qu_1WAD+L3vCp5BGPO8ah1KRExj4pzzsgWA@mail.gmail.com>
Subject: Re: [PATCH] tee: shm: sync DMA memory for the device before it is lent
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org,
        Vincent Donnefort <vdonnefort@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXxpwwZnRUsSPB
 0j1Q9ZAnD+arFw6q7+PAws9xgLwpPOysUljpWRgN0P2DR2rSIN1RSqRe8Jqssnbs3DWASA6TK47
 xO06cnwKKd+iSe9dNiW2hHIkAv5s2X1s47OFAh+TO+fxol0QDtKo3lO6b6Crz5QzlV7lk4i42+R
 zGDp3G7ixEis0mpONJvGquecsMZ01JiIG0tpw88WNWGvrqC0+wlOa90zEJaOfu7JoM0U1TYwyrj
 wqXSmYTuj8gzpoZ8/ZSo1zV16jh+i23bsE8fn+q41YIw5/6U2sXyDYYukiPkKCVkEdVX/bQh/OO
 LIeuAzkMI1YfegsEeYTG3KXTGwR97160wXRlTOBG1xJjEvbnnrk4NeYMuaWtZi4PIMH2eaa+NbB
 bKqSG6lTHCc/AAATllUsc2sknWj41L9QvcpNI2TqEDENAOSlepZ95hFCz8Hc1IJuYt9W4bIJGF8
 6ek2Pj8IxkbVLoYrigQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ecc36 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=6jbKIeu7AAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=BmyAX1HEWeMLoxLZJOwA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8Ag08X2jW824
 QZlGlgk0L7a9Vdkva12nJJugqLs4bnwKMoyQYKcHcoY1FJ95S//CjMTAwBex+rxd7xIKXiu4q2R
 y44E+xH04Ja5gozxxvO57lf5HfdgXMQ=
X-Proofpoint-GUID: Lg-WIj4vu8xekl5tBYMwgFknCJTPNwFr
X-Proofpoint-ORIG-GUID: Lg-WIj4vu8xekl5tBYMwgFknCJTPNwFr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010053

On Wed, Nov 25, 2026 at 1:25=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> On Tue, 24 Nov 2026 at 09:52:00 +0100, Jens Wiklander wrote:
> >Hi,
> >
> >On Fri, Nov 13, 2026 at 2:22=E2=80=AFPM Tyler Baker
> ><tyler.baker@oss.qualcomm.com> wrote:
> >>
> >> tee_shm_alloc_dma_mem() returns dma_alloc_pages() memory without the
> >> dma_sync_single_for_device() that the DMA API requires before a device
> >> uses it. dma_alloc_pages() zeroes the pages through the cacheable
> >> linear map, so the zeroes can still be dirty in the cache when the
> >> optee protected memory pool lends the pages and a Secure Data Path TA
> >> writes them through its secure mapping. A later eviction of those
> >> lines overwrites the TA's data.
> >>
> >> On an Eliza EVK with OP-TEE as the FF-A SPMC, a TA decrypts into a
> >> protected buffer, a read of all RAM through /proc/kcore evicts the
> >> lines, and the TA's digest of the buffer no longer matches:
> >>
> >>   frame 0: 0e534d8c..., reference d98ddba1...
> >>
> >> Sync the allocation for the device before returning it.
> >>
> >> Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> >> ---
> >> Vincent's direct-map series [1] cleans the range in
> >> dma_zap_direct_map() before the lend, which also covers this when it
> >> can unmap. It returns -ENODEV without any cache maintenance when there
> >> is no lendable pool and the direct map cannot change (arm64 with
> >> rodata=3Dnoalias or rodata=3Doff), and it is not a stable candidate.
> >>
> >> On a dma-coherent TEE device the sync does nothing. teedev->dev is not
> >> configured from firmware, so it is not coherent today.
> >>
> >> Without the fix the TA's data is lost:
> >>   https://lava.infra.foundries.io/scheduler/job/554467#L2262
> >> With it, the data is intact after the scan and 50 lend rounds:
> >>   https://lava.infra.foundries.io/scheduler/job/563840#L1979
> >>   https://lava.infra.foundries.io/scheduler/job/563840#L2008
> >>
> >> [1] https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@goo=
gle.com/
> >> ---
> >>  drivers/tee/tee_shm.c | 3 +++
> >>  1 file changed, 3 insertions(+)
> >>
> >> diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
> >> index 5c47a36916c45..70a273a425f88 100644
> >> --- a/drivers/tee/tee_shm.c
> >> +++ b/drivers/tee/tee_shm.c
> >> @@ -297,6 +297,9 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_c=
ontext *ctx,
> >>         if (!page)
> >>                 goto err_put_teedev;
> >>
> >> +       dma_sync_single_for_device(&teedev->dev, dma_addr,
> >> +                                  page_count * PAGE_SIZE, DMA_BIDIREC=
TIONAL);
> >> +
> >>         dma_mem =3D kzalloc_obj(*dma_mem);
> >>         if (!dma_mem)
> >>                 goto err_free_pages;
> >>
> >> ---
> >
> >Looks good. Sumit, do you agree?
>
> Looks like a reasonable fix to me, feel free to add:
>
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

Thanks, I'm picking this up.

Cheers,
Jens

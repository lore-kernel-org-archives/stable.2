Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751806;
	b=UlcOEl564C/bSsW8b3N3f3Vye1csNyExFjU3Pc5meAtRVOHcx0BGlBdRf0PvoQTRfVXO
	 7jluYnSDkLNKYARIGUbV5mNe4skjGvHtbzTWJOgJVyoJhcKXD+Su7+xyJm7bwTjo3WLmZ
	 nNDm3uJ4dUUBb8xwt9UsErZFzQsCOIHgGqSBpk3srqwcN9FHOwK4pgcP9dTtNf5Y5ueFr
	 Npp45Rt9+cbRYriJGyfv7448e435BZ3NsEKlSCos7TKmCAPrJYJI0iw9hz2jYwofd/mbC
	 CnDM/1Y8NjvVmlv1VliW5JdM4a+oj3tTIXHzQihc/T7wZ3XDFas4BA+C9sqDEVAHKpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
	b=Kp2xXSYa/5XFs44owgZDlawA3h/w1TTqhYShfIq9JCt+2+YY4OPPD7Kp7sJzWJu96i2Z
	 qYZdBGBL9uo7N7VdA7dKRxFBOmypzGrrqeOEI0Om8m+j/Hn/4CnUz0GV24pSXdGUMxU7Q
	 bdJseWs6yLjdZD0Zu31KOPLd0EIz9bAYSFVlWc70zmE4KxUQ3FnYR5yi5pqm+bOyHmFxx
	 Kk7wRkvM3xkouu4SQ46cIFU2HCGUC/sGDDIGme2bOfEsJhw/6T8TR2+SpFxY4DjOqJlHd
	 FIwIykNSJUg/yTiuUQJ7Z1kAuSLaDSFno9pJi4Hgb+c/d/ohMr9VinKIFOTkz7jnJaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOVrRxPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BB2606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOVrRxPI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLq3g2851460
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 17:43:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=; b=JIwJJOTqh8F6Zz/V
	kGpiGoW28vyIoYRKEZmd7iAvXOo5esVvWn3nRb12xNTMyqBX30QVmzeqI4skpGoJ
	JmT4SmF9/bg7TS+UghzJtwXd3C5OR1g8EWim0mA0k5tgN5pxq7+3D20tUSdaw3lL
	21vQUFCbswXm6JFLE3xedXibTL6PrqqDBELwEPQ8bi+9qum9T37BG/MLZCbM5NND
	IB3DcBqkrZqhWegrYiHRnxZL3b9Oz1F28uROX0uP/6+J6g5BrfW03q5LZwbdsfAf
	ti2B3XV4PVf8aUsri4CYCzvGZjnnvOz1T4f5Frf8nITtVwq9hQAD/S/8TkAfwSeW
	Md+0tQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebeaaw7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 17:43:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so97442a91.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:43:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751804; cv=none;
        d=google.com; s=arc-20260327;
        b=KLlbN3GUbMmshhUy0YGUZ+2bMejFQamszIprde6HBJniIokPTs0/IM510aobEJ1Kug
         34OuKDfZqqN0vdi5YTGqwgg/L0F3eJWsK7uWAuSv5fN0/qIV8A9ISyH6oXPPt4rTFBjD
         eHQ2qF8rPzaMV5d0rcEdorfjY+A77I1shCF+L1Vu1iDtEJemR+s2DlQbnSabh5s0wTvB
         iNpmK2t3nDdWV9MUUZonWXBNSHVv/HlBJ7U/U4DYTvzDL1rrlYz5D546Mar2K/TBiI14
         k26ODbnHqhNuKfjE9lJQvtBFVLDPRAQ5KEd7Bxu5WH5/eiFu1XP0wrMwubsbjy0/KNel
         dKXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        fh=AmnsvJRF23o30JI/rqCYFGTRgfNbIX1/XAcTU6rruL4=;
        b=EBJhYb6iwAnHOCW+ZzHRePzu2AefJrwOE9IiJkvo5/EvJK3go89HpP+bXR2/IvHCaJ
         a2YK4Cj4l4oIOc1cBj/TNDan2P/fv1t2IlZXbc0Zqq2fGOwp7DoRX5oo20Cp5n1hN/ou
         kaHD6gTCvguvFJldFUZEDDZiWzK0WQXHpibCNHIReFPXDVQ+bDOBVf1C+g+HkoAoXlnN
         sArncYSXA2wAgdX3MWzXRSOqKBASlI8wTxkFhEpDp2O7VLTN7eaThL28Cdc/Q6PdvFtX
         ubQnJtlOmyV6QXQuBsPf1ujXGlJE9DTwnddeP4IC6kvG6ikQWgQqwAC6Qn4aTe99GlVl
         grzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751804; x=1797356604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=hOVrRxPISkLjtNAR7bGHXBmV9MklZIRYNZcsu82YPkuND4V+4E2bMJe6OdyWoU5KiD
         6Kfn9qFtMWO59fhHAcz0liKuMEtXqUF+hvBNKRgo+jadyABMPduWyciwNV8x+gFYRxyx
         1O6MPhPgb2HwAPSvXjAFdzmxn7AVeCVohJgkNnMHIyQuco/s/Uxun9moUC+BBFyqZBz3
         oM/FZyOTF7Y4gbkynPE4w/6idNYu3T+KGDQv0lf3XwAne+G1q06DeQ7rjyvoDrWOjIco
         yPHzDQ88lkeFAcQV6KYySFgMHVBZQaLusdrsS74QrGt8piELeEPhlENHwg34ts92Rye2
         J0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751804; x=1797356604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=b1eY42W9nyys5kxSZxL37X0/Uf6OXuYkwvn6c1dvoNrczRyCN3U/z8G5onsLDTqrpW
         1oxUGBAJc1C4mbvGnSzfqm2TJ7fZik77NQQL72Y5iELeY0X2MnjFlf95Da1ebh8+ckeT
         ZFjXSx6KfBnULW6HuV5ghlrET6Xc2tf+H3Q/akv1qEqM0JzO7tsnIqUKaMjXjPHv0vxG
         1O3MTX9DLF8irZ1Xgv8sPfvpvEjh9HgObN0mrseiu94/F69ywd3vjIvgYK3Mh0LH9AR3
         nwNmEmOtDJ+cuTMP/xj4wCkUTT5EX4G0zvz8CjsMrcHYbY1R6UpTU3+iPchf2yrUAY3M
         6VUg==
X-Forwarded-Encrypted: i=1; AL+hErHbsfRaKD2hyuIFBuh5uWYMBeUEhDwHYQaO/FMXMSolLEvI4DdRletyim5lZ+ej/7HLAvFQEQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMsoLh96vl1bMimkU7DLRW/fn9zzriMtPJcg/Ef2g6n3jlEO7X
	YJZh3OcdE/tM1SLwFgYd3JvZUwE+gpHzXbKg5sg996++E4uM24SOt5XWthrtO8JkCSBjeYP/IjA
	E2XKVF5h0IkMPv4Y364rws3rJMPlezUAefMb+Q2l0zZJGE9ncqQYvtHUusfeDeoK8bpEL+4RaiP
	5jEupopMlRw+BzUT+sp6E2AF0jJkh3GOjiEA==
X-Gm-Gg: AZFdTZdSjdfl01ubxpTSJiLAIwvb6y+LdiGyE1Hm48iZx32dbPFDzUd2UMtF1a0Rn7X
	D71cLrCBdnyi/+XHkc/MRCi6dRqDza1Dm9+1PV+UL/Q/b6l0vGqkml0vFsu2kBbQq36VMroHIq+
	cKQBDPoMRQ3JD/UeErwpOA2C/JUucxLN0YOtW7FgyJGxTUgIjFVeYT56vUUA==
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b86f527300mr299727a91.65.1796751804110;
        Tue, 08 Dec 2026 09:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b86f527300mr299695a91.65.1796751803529; Tue, 08 Dec 2026
 09:43:23 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com> <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
In-Reply-To: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:43:12 +0100
X-Gm-Features: Aa3M54oJ0wMzpA-B0hYC5WgDTxtnTmaHx_-ZNgCr4r6u-TLGS7a7W5dW15LN4eE
Message-ID: <CAPx+jO_ktCEunQsBNjMxEm17Up+upt983Fi-rgn+xQDL4afkag@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Saravana Kannan <saravanak@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX0iAGUBweKD+8
 FYCcbYQBeeXgKFpOFwgvED+2zUI8k9IA1IgtkpMA5jOJe/8YRvoo4dnsI3F0CFUD5GnyHNjkLDr
 l+VQxtVen5BiGyipLWp2UjJFP0iAzP42PfmeHhgl1Y1/Ux3RRhDJ+S7nWPy5nCEAVa+DbE0TFQi
 GIo7gtY0A2Or2i+fppEJNnsUZT/vORxFqh656HWZ3PSmi57+DuCTQBpBjLZfTh2J2sLljkgcwP6
 fWYkyAUA0ygA97RFp60EfMrxryq7dp8XNiRncA+nUDi0Rn96rGD1PBtbwxHaet93GnMGKJKoVx6
 NqqQoYnsw047V2Zr44uVbZrD2IQMsqg8LRZT7RGYDK0QRpp+I+8jN1J0u6Jn/peXEU9TNYsLczY
 xeabAcQejQnDIQ/qeyqXjcTZd8xN/VAtoM5/uPHPm+J1ylsG9CJyRijeec6kJR3Le5V5qZYSbqM
 kTPFzCJJZqZEtDHvLMQ==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b1841bd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=fU2uJDA1RCCsL1ONBLcA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX+bqB+iRLHrbK
 cfx1z1yHXwr8q2EGcYUdMtN84cocHPLNgN8RD7Dm/F+qh5wIWmZA0fiFLirRn83zIIhoc5KgqAs
 rKGNAuWQKgA3O5iNXN3WipkjqvxOYbw=
X-Proofpoint-ORIG-GUID: XCfeWkJgOu56i5vv-U4jgsQOOhUYjgEW
X-Proofpoint-GUID: XCfeWkJgOu56i5vv-U4jgsQOOhUYjgEW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063

On Fri, Dec 4, 2026 at 8:46=E2=80=AFAM Saravana Kannan <saravanak@kernel.or=
g> wrote:
>
> On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
> >
> > In case sync_state has been temporarily paused, a supplier device may b=
e put
> > on the deferred_sync list to be handled when sync_state is resumed. The
> > device could be removed before that happens, which would lead to a
> > use-after-free.
> >
> > Fix this by holding a reference to the device while it's on deferred_sy=
nc
> > list. Let's drop the reference when it's removed from the list in
> > device_links_supplier_sync_state_resume() or from
> > device_links_driver_cleanup().
> >
> > Now as dev->links.defer_sync is shared between deferred_sync and the
> > transient lists used to call sync_state, the two cases can't easily be
> > distinguished when deciding who owns the reference for the device. Let'=
s
> > therefore add a separate list node, links.sync_list, for the transient
> > lists, so each node and its reference have a single owner.
> >
> > Note that, the put_device() calls are done outside device_links_lock to
> > prevent a potential deadlock, in case it triggers the release path to r=
un
> > for the device.
> >
> > Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >         - Move the calls to put_device() outside of device_links_lock. =
Sashiko.
>
> Can't we just delete the device from the deferred_sync list in
> device_del()? Wouldn't that be a much simpler change?
>
> -Saravana

Thanks for the suggestion, let me have another closer look in this
regard to see if I can simplify things.

I think there are some related problems with the transient sync_list
as well, but in those cases I am more concerned about leaking device
references instead of use-after-free.

Kind regards
Uffe

>
> >
> > ---
> >  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
> >  include/linux/device.h |  2 ++
> >  2 files changed, 31 insertions(+), 15 deletions(-)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..1c394714d6b1 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(str=
uct device *dev,
> >          */
> >         dev_set_state_synced(dev);
> >
> > -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> > +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
> >                 return;
> >
> >         get_device(dev);
> > -       list_add_tail(&dev->links.defer_sync, list);
> > +       list_add_tail(&dev->links.sync_list, list);
> >  }
> >
> >  /**
> > @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct l=
ist_head *list,
> >  {
> >         struct device *dev, *tmp;
> >
> > -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> > -               list_del_init(&dev->links.defer_sync);
> > +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> > +               list_del_init(&dev->links.sync_list);
> >
> >                 if (dev !=3D dont_lock_dev)
> >                         device_lock(dev);
> > @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
> >
> >  void device_links_supplier_sync_state_resume(void)
> >  {
> > -       struct device *dev, *tmp;
> > +       struct device *dev;
> >         LIST_HEAD(sync_list);
> >
> >         device_links_write_lock();
> > @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(vo=
id)
> >                 goto out;
> >         }
> >         defer_sync_state_count--;
> > -       if (defer_sync_state_count)
> > -               goto out;
> >
> > -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_=
sync) {
> > -               /*
> > -                * Delete from deferred_sync list before queuing it to
> > -                * sync_list because defer_sync is used for both lists.
> > -                */
> > +        /* Stop if sync_state got paused while unlocked. */
> > +       while (!defer_sync_state_count) {
> > +               dev =3D list_first_entry_or_null(&deferred_sync, struct=
 device,
> > +                                              links.defer_sync);
> > +               if (!dev)
> > +                       break;
> > +
> >                 list_del_init(&dev->links.defer_sync);
> >                 __device_links_queue_sync_state(dev, &sync_list);
> > +
> > +               device_links_write_unlock();
> > +               put_device(dev);
> > +               device_links_write_lock();
> >         }
> >  out:
> >         device_links_write_unlock();
> > @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
> >
> >  static void __device_links_supplier_defer_sync(struct device *sup)
> >  {
> > -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p))
> > +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p)) {
> > +               get_device(sup);
> >                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> > +       }
> >  }
> >
> >  static void device_link_drop_managed(struct device_link *link)
> > @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
> >  void device_links_driver_cleanup(struct device *dev)
> >  {
> >         struct device_link *link, *ln;
> > +       bool put =3D false;
> >
> >         device_links_write_lock();
> >
> > @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device =
*dev)
> >                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
> >         }
> >
> > -       list_del_init(&dev->links.defer_sync);
> > +       if (!list_empty(&dev->links.defer_sync)) {
> > +               list_del_init(&dev->links.defer_sync);
> > +               put =3D true;
> > +       }
> >         __device_links_no_driver(dev);
> >
> >         device_links_write_unlock();
> > +
> > +       if (put)
> > +               put_device(dev);
> >  }
> >
> >  /**
> > @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct devic=
e *dev, void *data)
> >         dev_warn(sup, "Timed out. Forcing sync_state()\n");
> >         dev_set_state_synced(sup);
> >         get_device(sup);
> > -       list_add_tail(&sup->links.defer_sync, data);
> > +       list_add_tail(&sup->links.sync_list, data);
> >
> >         return 0;
> >  }
> > @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
> >         INIT_LIST_HEAD(&dev->links.consumers);
> >         INIT_LIST_HEAD(&dev->links.suppliers);
> >         INIT_LIST_HEAD(&dev->links.defer_sync);
> > +       INIT_LIST_HEAD(&dev->links.sync_list);
> >         dev->links.status =3D DL_DEV_NO_DRIVER;
> >         dev_assign_dma_coherent(dev, dma_default_coherent);
> >         swiotlb_dev_init(dev);
> > diff --git a/include/linux/device.h b/include/linux/device.h
> > index 6b082c638d45..ba6879502b60 100644
> > --- a/include/linux/device.h
> > +++ b/include/linux/device.h
> > @@ -485,12 +485,14 @@ enum device_removable {
> >   * @suppliers: List of links to supplier devices.
> >   * @consumers: List of links to consumer devices.
> >   * @defer_sync: Hook to global list of devices that have deferred sync=
_state.
> > + * @sync_list: Hook to a transient list of devices queued for sync_sta=
te.
> >   * @status: Driver status information.
> >   */
> >  struct dev_links_info {
> >         struct list_head suppliers;
> >         struct list_head consumers;
> >         struct list_head defer_sync;
> > +       struct list_head sync_list;
> >         enum dl_dev_state status;
> >  };
> >
> > --
> > 2.43.0
> >

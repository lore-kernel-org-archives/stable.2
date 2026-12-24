Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798147727;
	b=m5ssYkyfQm6ylUDErADcTRj4JHBtaRsJL3a6mqPM1zDVIV8Ci1o3B+NkvGcqK9vsoL6Z
	 ck9kXb9QesKU0HC7bofRwSEDWNjkNKV7vVhHAxdGqn8UlzR2BrmR9wJPHXYFioiaAnVv3
	 U/t1ZLH+ANftsF4IqOBfmgtL1qUEhAkgOaCmr7/xybkdnOpxuLtM/yzaarhmKQzjZ4b/t
	 MYWQwxT004sdIAhemXjEXrpAn2TJfpDNqV9KIOks42Ecg005Bzdv0KazOEbe1R5Qs44O6
	 PCIEYx9exQw3dNqLTrypRudXgll4V3jrnDZ9d1iuRKxd6xceh1Gb5DleJsi8itmnyoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
	b=b01Z3fwJvl3lSKh+XLC4kn6/U9OW+QJohe14G6s0F9Tz53yG0RlBzZ7MNtCKWDG6DL7q
	 LSo2fVB4IWoUFRDDnNVbLORmdRPONo/3oBZAGBc3ePFuO2jfYaPZvA15Wa0akelhu/oKU
	 JwiIPdTaVhq8LJGhxlqJrxcYvjTAL2wMyTf1Mw5cA/OGLJqFeTbP1QU8x3emvswB4103M
	 uSWNc0uA4XCFUn6TYwyi1m+kXTjE/ykS48JhW1nN/+CgXT2aYmvlIYlKAHdq2uWQ8BOR1
	 Ii+5rl9zvrU5SyaY7wj1EDZHCEZT88XICaO7gpvDZUy4uJfP33vkScSBqGreeqfVRyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=ExiXRSV7;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=DLBnqSkJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.240
Received: from mx0a-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3FA606A680
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3FA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=ExiXRSV7;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=DLBnqSkJ
Received: from pps.filterd (m0355795.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOI353V2587425
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:28:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=T
	beDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=; b=ExiXRSV7MrIrZOo7W
	T2TDahOWAC7H9WDxO7ZVwhPiJ20ZnaIcShVxZRH5v7JoHE0ZlwqKiuOcFMHS4Iim
	BuIu9nGytk7zHhn32DDegqoeDmwjzXAT+cUo6N0aI5hfvoKViNlcl4p288i22Mke
	IqRlQD/NeRlGUrSa+i53k47pkgDmXI7vilvXoEJ157TNS0n3OTe1mHCCGPfVD7oH
	p+rGNNa+c7F+6yVA0jWUQdYjMWBVavrPo8LNjwvEAuJMqLyNMIohgGyF2GdNO+wa
	LqH7WflRsbZ5hTjk7UFUF/9Tx5tdTeHjk4F6C+rg8CEliv0GKp2EtUBZGyCPbxys
	FSpow==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4js326e8fc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:28:43 -0500 (EST)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38acecf9349so2508971eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798147723; cv=none;
        d=google.com; s=arc-20260327;
        b=fCZnRPMf/aszss6gUNSoB+aYYfqAIG8ID5L8T5C1k6T8wWuuL09ttU2/vbPieOyR12
         wQEGxTkqDDAwXymUAJsA797QPMqOp/FXrevZo5GvDtl8gHz0QtRpQUrSADv+2FtgiS8E
         7Umi1LN3lFgIzj6AMjexzUshznQhe9zYUbBGVsrtTZRUjIOUZhi/19r2cexCfYejc8xy
         oeDeM5cqR5/zPyYLq1TypiqSacQdSu8etRhDOwUEyH6ld24ABORmyQ9ODrL8wA+PIKNp
         gPv7LtAJrBhB49Ocx6FIFgPaCqscKc7BJtCDemB7xZywa17rr+MZ5TCJF5Y45WmNijZ2
         Ds8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
        fh=95Qhc0sg1XcBpFmwccZ4VNbI0J5/U6IwAmPpjsFeAv0=;
        b=qmLgiJLQd/Ksu6LJlDUhRCXzkCCpfWrrKzne6fnvTrLONJ1+WibIl+Yc95xg+FZa7H
         Bj7+pD3o7xQX8gjecnDmaCxoYofQXPfKbG2XgE5+7yVY1QEHGiPxTz21Tg+coc6YW/rd
         dLm0b2auIxbECwvHezgTABpJfVy28KviZbsj9mrPe6bZUEoBqpDfKQERFbMJM2u00G1U
         RL3vtmJOOjZF5yK87e+3JrrONQC7DfRJi24vJoNL52IX7c6Clk21/BgzxMUYky4gvY8n
         IxfxbWZoBnStsBQFJR/SXUWeFjlr8NE00VvB011M9vXc2tbh84vCq9SgCLtD8wn5iR9k
         npBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1798147723; x=1798752523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
        b=DLBnqSkJXO9WcqGmnVvTV4Uv2XreU9Fu2OEzx6jbo5zwMyd5X2hdXz/qSfBKABDyCF
         RnYhYZ0QlYM0MO+Dj+mvkxiHmw97vV8k+C3VLO2Arv1VJjqgVtegT0AA9qM4DaA3Qzqc
         m8azw/79UStBQmCtn8CbL1werzft7EekCvZb9PGH/ouiISbNIC0pN3XZyu4i1iMUAzKM
         Z5d0Iyr8CyngQQtjm4uxlhAYXrXwggaGdec5Tu25TDeBRn6szfYY14l4oUB/mvbu/V4k
         /wMxFwRNvU3dbVhaTSP4GZYuleY9tC2OUyN4lVKMpBFqfCQLD+ggP4DyVVzdBMrhdXzU
         pB9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147723; x=1798752523;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbeDcsc194PlzrgCqisoc3tRXYk8y42488H3pdFlTpA=;
        b=Kop16bAaVn3wzrrrDpKyIrTU+DYhFUxlDoZVzngd0HDAC81kcm4PdRlk7baGcXinnR
         KwFWVQ0Tl4+oQxjVE8sk3IAHjhK3JcSCrmGm29+TwefGXLr2Bza0ptr+/WotiY5bkop6
         HiZHcrjCL4S9c7ew55U2AFdx/0MjMn8ZYv2LLsrdZjkM/qiM77TzomIAjgMZT/2sz7bV
         4eB/iONlw2dTqwPPOz6ZFMnIxRMaoevcBaq0O+nYpC/egiw0yizWMe05IxZy8icOrhYS
         9vRFXYgziXLVxwZyEYlieO1U0BH/K1BgdHNJ2HZpYeidKgPBtloSfPlaMMAHLovkf3R1
         7X0A==
X-Forwarded-Encrypted: i=1; AL+hErEK6haO41MR5d+P1Up5h8o8USg4jkTMFYTi4nNG8kzMAEKGHlYU47QrxSSZmkMWE16LNCtE4iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvcCAl8VAZqoLML8XuovwKSCUU2lIG+Wam2ujbCDKq0E6LOYbR
	tFNF6dmTMtapXu0bdocEmRYMFcjMF4uPiPKtaOLxmskjOuww7Y6HaEPDnqmCHNwYwcy0gq5xzKW
	9aID2Ws2xSl485TNtdFwqTOjqWRZoYqUg3grhSkvZF3+djW8aXJfv4vbjWtPZklkhDSVP3oF9oh
	FNdYvqKxTV2tUw6NF/ml0LGCYWuRMRrg==
X-Gm-Gg: AZFdTZd1EFkzsW4qTiiQXlxSd2uXA80GftZd5m7hJXqEGAgg4Q8Nd/6Efs0ou+R8o8J
	ymXSjuiYFHnT3Y6D8bO07LdKW9TLgwVkq61r7rjnPOip7HEshxP5P6uJnnCf7wbyP7ZktViBj4W
	zJdbsFhYqqhYuAn0+PNf+QaJGHtQzFcruDMtL9sdWj0JsuNiP8z7Fm5ZOrzoTrb6c8YXmR
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id 5a478bee46e88-38b145b4d1bmr15099069eec.0.1798147722734;
        Thu, 24 Dec 2026 13:28:42 -0800 (PST)
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id
 5a478bee46e88-38b145b4d1bmr15099036eec.0.1798147722185; Thu, 24 Dec 2026
 13:28:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202045041.130195-1-kj2864@nyu.edu> <CAOJNxRKcWrQ1QjY8qWNn4ZXZF4F+oEX+sqHJaECGo5LuBsDZqA@mail.gmail.com>
In-Reply-To: <CAOJNxRKcWrQ1QjY8qWNn4ZXZF4F+oEX+sqHJaECGo5LuBsDZqA@mail.gmail.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Thu, 24 Dec 2026 16:28:31 -0500
X-Gm-Features: Aa3M54rUwYVg4tpp1cCVqZWM6N2NxIhWLOXfwam4sS2rplsc4SpzZi5ZlxSrQCQ
Message-ID: <CAPqbLS3q7T4t-Pr9CR45+i7aSpqkQYYVWGyYZMZgho9rAQuzZg@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] ceph: Use unsigned types for snapshot split counts
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=PJ2aavqC c=1 sm=1 tr=0 ts=6b2d8e8b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=Lu3rmdZLeA08KL8VqJdF:22 a=m4ctf-qRAAAA:8
 a=VwQbUJbxAAAA:8 a=mZ7bt-V_mQBxI2l7WcAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=j2jfHXP1PwAwKcBWPe_Y:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA4NSBTYWx0ZWRfX6fQGiHC0o4kg
 wH2Gvb3D9z2EMkGW8F1H/udGghbWJW/+lgQkJkRLHjOGHxbbgJJ6UNv3R9ZBhmRbJJXsAmyIJVj
 kY1jjnVEn0Xg2TNvE3phLqq9jEMCZPozBrTUDem6cxCB+LYpyk9ATI2N7f3adlb6UjXSIQdNe+9
 kOX5+YQXbIcpEggJMiC+v1nATFLu7/kofHa3Ji8xZPd+reqShIJoJ9ukH8cfu1i9Ym1CSKPLzgR
 f2+pH1HgCF6U+HSYRch1wvpZeVMLZt2YhZGnXpsc3FLqywYfer3IaUOSG65GD00UgBxug4BnbTg
 E7UcO13ZVJMWIvERXe/LlwqrbUn4ihRU9SGK/QuBe/1AhQk/mh+HxPpC3vjB2Fob1JfqOM4UcuZ
 WTx059gBRDvD1m2SPqJbHAh0QO+twTlOcQabpgFriEIO4sXg5jDVf8Y65SydLaB8zqJqTJVcOfD
 QMRL8cJZUs0kvukehHQ==
X-Proofpoint-GUID: JdhDtMl_aZpGc_MqHF0Z1f1dbG0S15KK
X-Proofpoint-ORIG-GUID: JdhDtMl_aZpGc_MqHF0Z1f1dbG0S15KK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA4NSBTYWx0ZWRfX9zn0pLaGBkD2
 s4p85ET8qC0oxOoqaCdG60HXW4XwUa2IzlHIsThQrItDH1g7MnPK0JGJ0gUAbTtGpbRKiUD5GQD
 BsVvD4qYd/D9yrff6abL25azyMmSX6c=
X-Orig-IP: 74.125.82.200
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 suspectscore=0 spamscore=0 bulkscore=0 impostorscore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240085

Hi Xiubo,
Sorry for the late reply, I was busy with university finals. Thank you
for your feedback, I will tag stable for 2/2 once I finish my v6
proposal.

Thanks,
Ka Ho

On Wed, Dec 2, 2026 at 7:23=E2=80=AFPM Xiubo Li <xiubo.li@clyso.com> wrote:
>
> Hi Kaho,
>
> On Tue, Dec 01, 2026 at 11:50:40PM -0500, Kaho Jiang wrote:
> > ceph_handle_snap() stores the unsigned 32-bit split counts from the
> > message header in signed integers. Values with the high bit set become
> > negative and, on 64-bit systems, cause the subsequent pointer arithmeti=
c
> > to move backwards before the message buffer.
>
> I tested this on ceph-client/testing (3f90412e989c) with a KASAN kernel
> and a test-only module param that overrides num_split_inos in
> ceph_handle_snap() before the decode.
>
> Without this patch, with num_split_inos =3D 0xfffffff0 on an UPDATE:
>
>   BUG: KASAN: slab-use-after-free in ceph_update_snap_trace+0xdf0/0x12a0 =
[ceph]
>    ceph_update_snap_trace
>    ceph_handle_snap
>    mds_dispatch
>    ceph_con_process_message
>
> On a SPLIT the same value makes the client decode the realm info from
> memory before the message buffer.  KASAN did not catch that one because
> it landed in a live object.
>
> With the patch, both UPDATE and SPLIT are rejected with "corrupt snap
> message from mds0" and no KASAN report.
>
> > @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *md=
sc,
> >               split_inos =3D p;
> > +             ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u=
64)), bad);
> >               p +=3D sizeof(u64) * num_split_inos;
> >               split_realms =3D p;
> > +             ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof=
(u64)), bad);
>
> One thing to consider, since this patch is tagged for stable and 2/2 is
> not: "bad" drops the SPLIT and leaves the mount writable.  The inodes
> that should have moved to the new realm stay in the old one and keep
> writing with the old snap context, so the snapshot gets overwritten.
>
> I checked it: hold a file open in a directory, create .snap/s1 with the
> SPLIT dropped by this path, then append to the file and read it back
> from a second mount:
>
>   f2:           x y
>   .snap/s1/f2:  x y      <- should be "x"
>
> With 2/2 applied the client is fenced instead.  The append fails with
> ESTALE, and the snapshot still reads "x".
>
> Other malformed messages already went to "bad", so this patch does not
> make anything worse.  Still, a stable kernel that takes only this patch
> gets the drop.  Could you either fence here as well, or tag 2/2 for
> stable too?
>
> With that addressed:
>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
>
> Thanks,
> Xiubo
>
> On Wed, 2 Dec 2026 at 05:51, Kaho Jiang <kj2864@nyu.edu> wrote:
> >
> > ceph_handle_snap() stores the unsigned 32-bit split counts from the
> > message header in signed integers. Values with the high bit set become
> > negative and, on 64-bit systems, cause the subsequent pointer arithmeti=
c
> > to move backwards before the message buffer.
> >
> > BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace (fs/ceph/snap.=
c:815)
> > Read of size 8 at addr ffff888024f45478 by task kworker/1:3/2220
> > CPU: 1 UID: 0 PID: 2220 Comm: kworker/1:3 Not tainted 7.4.0-rc2-g7475ea=
8b5861 #1 PREEMPT(full)
> > Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1=
996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > Workqueue: ceph-msgr ceph_con_workfn
> > Call Trace:
> >  <TASK>
> >  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> >  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
> >  ceph_update_snap_trace (fs/ceph/snap.c:815)
> >  ceph_handle_snap (fs/ceph/snap.c:1057)
> >  __pfx_ceph_update_snap_trace (./include/linux/list.h:172)
> >  down_write (kernel/locking/rwsem.c:1350 kernel/locking/rwsem.c:1356 ke=
rnel/locking/rwsem.c:1632)
> >  __pfx_down_write (kernel/locking/rwsem.c:602)
> >  ceph_handle_snap (fs/ceph/snap.c:1158)
> >  mds_dispatch (fs/ceph/mds_client.c:7298)
> >  find_held_lock (kernel/locking/lockdep.c:5401)
> >  ceph_con_process_message (net/ceph/messenger.c:1413)
> >  ceph_con_process_message (net/ceph/messenger.c:1424)
> >  ceph_con_in_msg_alloc (net/ceph/messenger.c:2094)
> >  ceph_con_v1_try_read (net/ceph/messenger_v1.c:1434)
> >  ceph_con_workfn (net/ceph/messenger.c:1576)
> >  process_one_work (kernel/workqueue.c:3495)
> >  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
> >  kthread (kernel/kthread.c:436)
> >  ret_from_fork (arch/x86/kernel/process.c:158)
> >  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
> >  </TASK>
> > Kernel Offset: disabled
> >
> > Use u32 for both counts and validate both split arrays against the
> > remaining message buffer before advancing the decode pointer. Use
> > size_mul() to detect multiplication overflow on 32-bit systems, and
> > ceph_decode_skip_n() for checked skips in the non-split branch.
> >
> > Fixes: 963b61eb041e ("ceph: snapshot management")
> > Cc: stable@vger.kernel.org
> > Reported-by: co+408fcc361565713f@bugs.sh
> > Assisted-by: LLM
> > Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> > ---
> >  fs/ceph/snap.c | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> > index 54c022d1fd68..3a1b3beaacf5 100644
> > --- a/fs/ceph/snap.c
> > +++ b/fs/ceph/snap.c
> > @@ -1039,7 +1039,7 @@ void ceph_handle_snap(struct ceph_mds_client *mds=
c,
> >         void *p =3D msg->front.iov_base;
> >         void *e =3D p + msg->front.iov_len;
> >         struct ceph_mds_snap_head *h;
> > -       int num_split_inos, num_split_realms;
> > +       u32 num_split_inos, num_split_realms;
> >         __le64 *split_inos =3D NULL, *split_realms =3D NULL;
> >         int i;
> >         int locked_rwsem =3D 0;
> > @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *md=
sc,
> >                  * child.
> >                  */
> >                 split_inos =3D p;
> > +               ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof=
(u64)), bad);
> >                 p +=3D sizeof(u64) * num_split_inos;
> >                 split_realms =3D p;
> > +               ceph_decode_need(&p, e, size_mul(num_split_realms, size=
of(u64)), bad);
> >                 p +=3D sizeof(u64) * num_split_realms;
> >                 ceph_decode_need(&p, e, sizeof(*ri), bad);
> >                 /* we will peek at realm info here, but will _not_
> > @@ -1156,8 +1158,8 @@ void ceph_handle_snap(struct ceph_mds_client *mds=
c,
> >                  * positioned at the start of realm info, as expected b=
y
> >                  * ceph_update_snap_trace().
> >                  */
> > -               p +=3D sizeof(u64) * num_split_inos;
> > -               p +=3D sizeof(u64) * num_split_realms;
> > +               ceph_decode_skip_n(&p, e, size_mul(num_split_inos, size=
of(u64)), bad);
> > +               ceph_decode_skip_n(&p, e, size_mul(num_split_realms, si=
zeof(u64)), bad);
> >         }
> >
> >         /*
> > --
> > 2.43.0
> >

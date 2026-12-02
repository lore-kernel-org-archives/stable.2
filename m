Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187151;
	b=rotLyV7laa8ADRkznKdsrfwcFzc4RP1YOuL6hXJVUT9Z4zBgO1Ky4a+pQJPH/XIVF+de
	 YV0z2PySSM4aKKPlKiMEjI5wLIJjViYI71lkFsuFlYtfZr6mA4oFDpesmH8jLNMqSi1u/
	 oHb5rYfveSHrfDbyJZM7rInTj0BYDk9WxF51cabVc9amxXXHsjQIDmp/kcmwy7ft+vrGX
	 M54ewep+YUgDAA4GIQQCiixirV5s7qbJDjR3RYk5EsXyUgltblR43c9L/7RX8EbylM4tV
	 BuDJKsV0mF8sAv0EoPAekVQUtHYYNsqpXujlfen+V71+1iwpgaaS0pimZj/7fSQpixQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
	b=R87odJQJ/+LtQNP1OU1AEGENJrJXeM7kaqe7zNvMLrfDazdtvM8y/rxAewMDgQ6gmckh
	 i69tsLHj4DCIbyViq8gaNelrIlpk18foUiVJBaGiAjef3G/LeJ30UGBcLCy88bF/6QIUm
	 rvVslYtzb+sXScjQJIMOGzXDX8MKsvsMhnydMkH93O6GgbTTpkW7RLxpub0bOfScew0j4
	 F+bjXh5yiR+KDzmQ2Upu3iMvYEr2cFLG85YUZv7byp39zBOrOvpf3z1ypOQZcWENxWlcl
	 fiDP7Qpkg78h3zgy3pEEcRT1vXA/MlygEGFVrfKH4CBZy7WZbghzkdT3ko9V4//cUNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UqTUSkcp;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=L0iYQXTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4938D606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4938D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=UqTUSkcp;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=L0iYQXTO
Received: from pps.filterd (m0119692.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NZjPk2195944
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 23:52:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=20180315; bh=P
	IHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=; b=UqTUSkcp+3GYb2woX
	pam9eW6BYJivFYi/ei5b1sEYAGOyX3isEfpPGq9BX+oagvFnzshYqucc43HdQEV2
	OlKa9HFrrCJb1en5SiXiJZVIwqz4QUyo6lofV1jQCHwfoGtQ9PQeJabbGq0xwiD2
	E68w1qUKplW1/uNpyMQTldYPNlBfePhOnYSoGEJuu4nTD9kD19t5aBRUXuLng7jE
	xHUfnqU/CFPoC8IUHKs5WeI0fEp4v74RnHvfn1zvkOJASKYj7WkVjbmT53H5u0XT
	aFpFfEutVqxkXXhI6fv2ZB8rG4v3NGqBhnIHUsSIwwbpIv8vaNixW+2up532k716
	hRV0g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81t3fg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:52:29 -0500 (EST)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so9401630eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:52:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796187148; cv=none;
        d=google.com; s=arc-20260327;
        b=LkV9AdNhRwbryuTyWOYz0hBGPsOkm5RdmCGsGYIA58Q1KoHlmrSkj0THAV8yaHW430
         2jmLE2p0Me4Un6MLByoknl3elSVN+vCseTuS1l3TUkstiRbEGfVy4cc5jnrIz2QiHwtq
         0zJ72ZfDUuZgZiF5NW0PyNp98AkBbRTDpMHZ5u7yJ52mJCFtgKRcTemtH8yi+i6QEIKU
         p8Uu8aykfsETw35yiJ60iU687DaHu4dkWRhnsUf5NmWTJhAgPm54tRUbhmgl00+sOsQh
         IkD+1nSFcdjgFH34xQgTsARGV6KfTDeNCZYgeXZfv7SVsNraLhtMPiQSkvvFhZri4zqa
         j21A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        fh=yoHKobK4RxViLuff+mLSpBKkB82ZeWG86rhjwb7u76g=;
        b=QHaBGiao9eT69ExBy4yCT9+zSaau2mYKUTWGcucaR/bleC+9RmMXD7JT/uxYXgeTTg
         ByM2H+usVgddj/9+0hIC1HoL9Yhkp1jnYgXJus+kioYaOne+G0NOfIEToie6crRRVg39
         OC1MWWeX56D77JlUSj2PgrMBxaVLE+zL2HRqVfmev/R2ZEGU6m6xdi4VjuEVIR5jIreS
         Qwn53AdAc2cy6u5ktBmAfFhE2HDuOYcSEVFbA8CGJRWdGV9b08WMRXti4GFTSyLRiinn
         GaY47JTyUxV665tTtPjDyOpUGcjL//rBHcRtVqWhkIUsEg4ucnu21YtU/RxBR2CqxBp9
         bQ5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187148; x=1796791948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        b=L0iYQXTOEVDSgI6EmQUG6ghU22jC60VspQxYRQnGh2GeMf2Je1EI5fv7Ys1ZKaefGv
         bEI6EKOA8b0Jz0AY3jvPXCwxy8KjO53nlmLEWaJU75syVXF/cf31BJ8bD1b+8ytdUi2A
         mwlhXQz/G5N+YkVN9EenMhONGZAEvTRnxudObc+/IkrzST4GaHFDhosEJ4vWgSzEPMW6
         efwiu35qVfghyYEMNFOqcNjsGrQRkBnAkyDllhDcHKnNmR4Gn2YIFz5VYgqzZlJsi9/+
         krb/0vGsRJDYpDylxV0sH3rDNyu8IYR5UAuU/UIf2oGdLMisDvY8Dmzye0bhJDBi097j
         jcfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187148; x=1796791948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIHD/xqOheifScbQdI2da6w6PABHXI2IaCDjL9vbcmE=;
        b=TKZ0ejg/YMGB11URFDJU1Wsx9NjTcNwQ8q/IIhwZbToeU/a77GebnRnUCwauiNB3fH
         t1/3MmnJkBDSGHqfz7dNPapaFPiExo1PXSy/ew6gQljGeepB41aL4udJGDxwH0IHy8Co
         v8BhbW9dz2kkEmwNa6RzwHLxMGQxjZwnNHNQ3Oa+CtpBYFQy8h7fiuAsj4zena235Kc5
         s3y/yQWfoNMtUwXY2ZCdOKgdDqQExx4dth8Epu+1uneZ9ZSZh6Hn1r0QiCVXW7Bb08yX
         Fd150ymbXT1O6HDKS8GsyHkAiau/evohSg/+Ca2QWD2ri5kQMiNC6iZUerIReRUY1gbo
         OCxw==
X-Forwarded-Encrypted: i=1; AL+hErEznFz97PblTN02KSCv+E7gFmqPguMqNgvrgNAZh+V87ea9eKQKltINCrBCQ1Sz7hC+o+Wai0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rySeThF4XDnmKl36r1bvCjXj+NwCrQid7+duX4/xESCOUIFCM
	QM9y0s5Honr2l8/WItGjIMi7NlgU60O7rCnJCfQW7DEaFdk5NZpKGM88JsgQk+UcZeHy1j4dfFL
	laPYUo40Nljlgvf2vyfkTkAspxUT6ZaEHuZ6wWOsZnmwKAUMWwowPywJQY4Fnvx7oSgYJ9EGpe5
	R4kXs7n8ZcdiapTtUoEu2cvblrsYgIrQ==
X-Gm-Gg: AZFdTZcEd3Rh9ItsR03sQf3TcYV88gpUD62HBhf4OaUAiEhzPMwiwUlGBEbjZAoyWgs
	VD9WrwDqLTWokT0MtMBI0RqZB3chRsU3ZEzQEI60u8zODac1onHractAR7RA2t/GXE49HMfthzK
	SVSEKvpfzxChD9P2aSPAIRJAy2YkweYaCAymKRP8/O+Si3VjTnaWlCXdwK7A==
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr30684554eec.16.1796187148510;
        Tue, 01 Dec 2026 20:52:28 -0800 (PST)
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id
 5a478bee46e88-386b5660d73mr30684524eec.16.1796187147948; Tue, 01 Dec 2026
 20:52:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126032756.265377-2-kj2864@nyu.edu> <20261130154441.33052-1-amarkuze@redhat.com>
In-Reply-To: <20261130154441.33052-1-amarkuze@redhat.com>
From: Jerry Jiang <kj2864@nyu.edu>
Date: Tue, 1 Dec 2026 23:52:15 -0500
X-Gm-Features: Aa3M54o8y67RHkGOg2Qn30W37kXRpipsoRhDTS0l2SDvk24Ro6dsSr2NIjOp_os
Message-ID: <CAPqbLS1tkmzA9=KvSw20iCqLJxa3+P-E0n1e2f_S94J5tDusYA@mail.gmail.com>
Subject: Re: [PATCH v4] ceph: Use unsigned types for snapshot split counts
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>,
        Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Uw89Mj-1AXRlxzNZT_notNiQ4sW5uhTm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXyUMHZkKpEXEt
 yj2tHzuWRER/cMz/UM0qAvn3sQkp06/utj80S1ujRlI7wrKEH5xqXyOY8R/1HOjZDjsPRiyiEEm
 5AxE+JY0i9osnLIcdJptwG+dKxno8wOnYbnIccox/4Ekkvh8XL8FKwPxsSnfgBmX0BVHV8KFJIa
 5OEjH1u3UimkaFgRRSkG6ph+pcPlORKIFSGEfCeONkTA7G/7V9brxynkdh0n9frUe+I9aNMML3O
 aR9RAQlZaDPbfgtQw+x4f1V+BxfooFaocNENvB2g/5m9uBDAeV/RTi7tIsueJZtd4UL/a+eFaHi
 HFFev+EAUroORV6uQKpCyvG94/9eIxNHtPhO6nZD6AqJ5civgaUp82y3oWibI9PmSVkynp1xf8u
 AqSFUUhE9zYD1O2uoQAjRpYKZgiXtlc8DeBykUXTEhkf0G+tA3pcUbgpjG1wAbde++28yjzS4iy
 VoMdn/WLuhU5At6E54w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX0hgpsfOCteKZ
 CMg/5UuYRndIMc5ZJzB1c5jS9s7nhchQBMPz73MIxHkO1CO7/DKXr4KAwZ16PUWksxkeUbc7qOW
 Z20z/EZM3bcD5zEytoMDV+/2FvwNCF4=
X-Authority-Analysis: v=2.4 cv=KurYSmWN c=1 sm=1 tr=0 ts=6b0fa40d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Se5WoFf3ZZRiLcel0nel:22 a=_0uBWF9-lnOxR1nRej8j:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=QzIzIrvco3pBxalm6uMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: Uw89Mj-1AXRlxzNZT_notNiQ4sW5uhTm
X-Orig-IP: 74.125.82.197
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 phishscore=0 priorityscore=1501 clxscore=1015 spamscore=0 adultscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020018

Hi Xiubo and Alex,

I've read through both of your suggestions and split my patch into
two. Please let me know what you think and if I am missing anything. I
also would like to ask if Xiubo can provide more detail on the ways
you test my patch, for example code you ran or commands you've used so
I could do more thorough tests so I can create more robust patches. I
appreciate the time and effort Alex and Xiubo have made to help me
improve my patches.

v5 has been proposed:
https://lore.kernel.org/all/20261202045041.130195-1-kj2864@nyu.edu/
https://lore.kernel.org/all/20261202045041.130195-2-kj2864@nyu.edu/



On Mon, Nov 30, 2026 at 10:44=E2=80=AFAM Alex Markuze <amarkuze@redhat.com>=
 wrote:
>
> Hi Kaho,
>
> Please send the unsigned split counts and array bounds checks as a
> standalone fix for stable. Check both the SPLIT and non-SPLIT paths
> without changing the existing snapshot error handling.
>
> Please keep the fencing changes separate. As Xiubo noted, when snap trace
> decoding fails during a cap IMPORT, v4 drops the blocklist attempt but
> still closes sessions from the messenger worker. The new fence worker
> also runs unmount cleanup that can free snapid mappings still held by
> live snapshot inodes.
>
> Thanks,
> Alex
>

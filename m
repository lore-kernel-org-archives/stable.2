Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055318;
	b=WcVBcehzUbHSPzL/fX3XGhWUFBLaIqFUNgVoPriC5MCTrTE7r6N1L28+dr0y+WtCnRPr
	 jPxhMxjFMNV142q4d5k4jlA48J34YGlNeQOGFvS9XCAoXJWBrLAGnSS96j5xnCB1tJhR+
	 upNqtqosij1sWdJLEqCdPEB5eVF8FMuhe7xCxOOk9LKQGL37QvUbp3h60ozVzILupPnh2
	 JdMu4JZfOjCicF+TnZIzjvcKleaEPZI69lINTEgVXhXRYupaZ3niHdOqScyrsARkvZjwF
	 XmBYfPkYRORe8CmmBBSiMXTfUqKxtVLVTemMHB/B/aOciFfJzQVNDaN6S1uJbDi4p5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
	b=zd99hJPYgx4Y5d19ZYePlIjqvuC4zym3urjdDyfBA3gj/SgirEvKeI39UNJwVVhsA03F
	 X69wNyU3RI6UXQPd0EqhaxK/ikIaPyPiJLGtb2jLQsfKwL11RnW47kqUwBQV/MMzXRDS8
	 uS/ikwhJ9giKUl/OUhKKfXnBXbo52ps1CEe56JFuYkQ/1mq66z2nWjJ84oaOzADYHm7pd
	 0A8YPrbwsmt4jJ1WHj9WJS7O2kx6d1UQ9JOYhLyvdzvNTL3DsxcTSnyq7U46eJ+U8KjB9
	 YCyXLJaABanXPyAIyz3YVl55226kmU/33CbDdLK1GlX7IttMaWcWLudhoOJ55AvX19g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJ42y4ZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhjUJPg3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B1C606A330
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B1C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RJ42y4ZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JhjUJPg3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjsVx4051699
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=; b=RJ42y4ZYjv5rSBcz
	HBlh2BvZfRDzZ8cOxfwYCOIARHSHASBpHUynGyKYbMbQa+COoUVTbAu3GLF/y7xI
	fWXyURnttw4QUXF0R4jbhSTVNpNiVAfZ3byvPyGqOJCS+0VfrB2TmIXVaxJPLUca
	4P5A/1It/eQrGGWNqbJ3Tv5yvP5/KhI4brxGk9xJbbJvXCkR2bL05KYZW7l/73lY
	Glni7O/C1+ThhuRUt+9iYwzsN9HOTzdt1rbxEeVOmWSg234/KdJmI9ezRJ8GkPK1
	ywpnGR5ySyks6JtsdZkV37RhOhhKDXm4+jFC3WqSjwhwCTSWirFzugFdHRYdh2U+
	Dlyz4Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7kq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so5200436a12.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055317; cv=none;
        d=google.com; s=arc-20260327;
        b=nx6Q33HfXD9hOMHr5GXYb7oQdoECOpMF4yMeoDT7Q2gkyk5lVQva1aeWbGPqv1N5PQ
         6VxCraos5y+XFhD+DbC5wCMEsWs51D14wRhNmJ9w1w+DNnyCTNv+SSxmU5GvNOyBf5uJ
         U0lvns0qiRznCogcJhkxwKkCU7cTabzb+GWw++TSBe51hSmaB/VOgctduldAx0lZTtNN
         vIbtTiMCm0UvYZM3yqCln/UJdTGLwDmyemnGrTuufxOL+Nq3T/cZWznc1S55AkmRshKE
         fm2OgQAdJrob/soBoHlgs1ui5fAJ60X7kEAQ3qCc7GdAztjirfXjjxXHQ8rGx9+k/PWt
         rbnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        fh=zjlQn5GIMEQqdKfE7roj4IM7DDv+Uo4oSrYoLJyvtJ0=;
        b=e/cbmKMjLNUFVoCemRhS90mBcKXENn5B2SYDFndrJYD9yfakgRZWpbjiTHoT7o6MPK
         Ufq6kKJYslIUZWScmJnzaPlH48h25vMvCWVIvBvUA0eRqtYZApkAAdQHVMiP3NYACan/
         6peYd3Yc3XoVIiPSsPt4a3A/Gx4dGeGZdHdLXESra+997ThrbK4VNetwPznKH7ctGEcB
         +pmB7KEX/iZCMYGYDpilOcODmwrdT71tVEfmPDOJ6Tt0uILiDiuTjq/55pai1sA4p873
         E/k8XH3JbJ2VxJ0Xd46TUR/GPkPpPlu9cXtcjcAOeIgxVtfH8Btz9beeT4d5FD0rq4LR
         y/GA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055317; x=1796660117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        b=JhjUJPg3ub0iezVnKozhWT956EBGSibV8cR1wLc2ClNMt+xkXJAAEj/RfhA4KmMmx1
         nVcq/sGN0WOkSjBvThTURzYBiL+BEFihtgFuQf8kw5hfQtSaSGN5ECfxOnr/5JzSQduC
         vzuWE2c4Jvd560lZqV0C+baZJG2fP+DlPxXD+ZikUVGNg6Xly1gu2r/bUq0P0JVg1YFy
         V1Guk+nd9nWfvCkeXTinJmGHqmwCboS8tzD0l8kHB2+1d6cNhaptOWTwPAmFgFg7dU95
         0K/05L9P/nZyqP/V8jnObOewOHZDhbxK1fx3ckp36UCviqBqTd0ivZ3/HWoWx4zu82GO
         4BxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055317; x=1796660117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3fuzZkRMFjCINfkzABK+TvpyoPH7Fwbk7W5naC0LHlI=;
        b=Vfo8waXPgElJaPy+DRF+a8LaPea6DzGWncymTxIroafu9g3BKPoKVaFqu+pFIz0Ruh
         wE91w1mEkXQufBQdIt363bp8cHo7ml5J1vBHscwWtA77i1TUk2eRoAEX6l1T2NTwlNFV
         m+ejvkUh9gLKUvkegwR5CJRI1cexR4gD/y0VtHATExPMoScc+X3syLifs47rC9gMRwQt
         vcxmAKDI7AymlR1VxHMt3m4Is6ziaEc8iNxhlTpAWD2a22eO6rxUr3aeGlEQ6ehj5XLa
         6CWIUb0k9wOHAOGC2Vgu605GH7hf/pO04nyz2GM0k6q4APTY32JwvUMk7ug2M+4bBcvp
         5KFg==
X-Forwarded-Encrypted: i=1; AL+hErFHiKJRfH44Sfg2qPH/84s9Zd/ajXEcFl1Ae/QFohprwmqvFUuGc9dNgQX4ldIjJ2LEQmn66u0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3ARe1il75stiMjPalmoeMu9CsMp8V8H4pGncZvqpLQJ1ZtqX4
	ZiHrWl+YCBzTiWlhuytsg6JcV8N+SJywqtoFZFan/A9TuCK1FBoqCVrUbvTXRbz23PzRZSEXD5Q
	KFWDKOc9cLU5AKiOemx6FTAub0axXFyv5KFIt96+xXamtHqVQrtRSdQ4VCwrO2vhDwHqSCYWXle
	EPAfztwsZ2/5b6J1KtJp6kO4nwqtD81yqHcA==
X-Gm-Gg: AZFdTZeRBa41uT5r/AkppXCpRDoDu1R3kMmhFXOodCXseeBzBe2YKFDqjgWPjxn0UiO
	6OPjmAJYzVfCJjfKPToxachGOX4yDgLxjRtytheebNgxw+WJ/P9vslzkpe3BmvUki+Xr8WvwdZS
	BVBnR7mu9GM1LgsCXHOHZEkRe+cphlQXNmfdxCxUBbfVPW7iVBCfzKRHKFVg==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr369795975ad.12.1796055316939;
        Mon, 30 Nov 2026 08:15:16 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id
 d9443c01a7336-2f03f1cf443mr369795455ad.12.1796055316345; Mon, 30 Nov 2026
 08:15:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110043020.57040-1-mhun512@gmail.com>
In-Reply-To: <20261110043020.57040-1-mhun512@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:03 +0100
X-Gm-Features: Aa3M54p-4u_0taqZTVOXYwSNboKdk8HsBwZsU7Y6hMB6Kmcdr-MThzSxdb_da5U
Message-ID: <CAPx+jO-bmN0tjLRxCYG9_PQ8MLD4c22akiGSr-caKuaZighHjg@mail.gmail.com>
Subject: Re: [PATCH] memstick: rtsx_usb_ms: disable poll_card work on removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXwJX2cvuUBEMR
 9okZFAXXy7UGJSppEmectQiforxxww5qiV3oIej3YeYkSpgFEWDadY1HTl1O1tzxEZypFl6LTLW
 Nnblksqm7u9S6ie81nxTdkTWbmxC5PIGLJl6r11LpUkdeIDy2nbERJNdk8cWeNHlAVpUzfUQqtX
 9q3brKx/dOLXIeL8sdtelsZCRdDaYgSNJPv657fOe/YHztfSTAuHcXDB3pylgX3dOsSqcyuMdag
 E1wgoQOYtIYn1biJsv35TQKkOYGPGvF+gNQhTRZJJym6PJgeUNdxkHwhnusKVOx6W36p6xmAFQq
 w4QeyFbRJmtrXR7RNEngJBCVguTTEtAaomTZEXmH1q3W1xWLGRSOw5iNDt7bnT0z+q/VucZSLJd
 RqA1lIAGJWY8nTAqCqzolkxvB2YvvT/mcRckyoQU/eDayjno5rPqex+ZCSsDzba9urq1tFd8imI
 I/fIFIeQE7aZbTtLVOQ==
X-Proofpoint-ORIG-GUID: jfe34ii3sM0GKKP7fwe8WpgEXlbWivZ4
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da115 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=pkE9SAm8U1tXZ7R7vYIA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX3lGvRHQy51q/
 /bpmizLTExEIEWAhEPJDo2xog2QyImXaiy1cn1LVcqod0f68J4j4BL6rv4nkY4fduw2rOVLnKII
 lTALVeWuhnGCaThJBGl13fZxAzjn3Po=
X-Proofpoint-GUID: jfe34ii3sM0GKKP7fwe8WpgEXlbWivZ4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Tue, Nov 10, 2026 at 5:30=E2=80=AFAM Myeonghun Pak <mhun512@gmail.com> w=
rote:
>
> rtsx_usb_ms_drv_remove() sets host->eject and cancels poll_card, but a
> concurrent rtsx_usb_ms_set_param() that already read eject as false
> can queue the work after the cancel. Its callers, memstick_check() and
> ms_block error recovery, are stopped only by the later
> memstick_remove_host(). The delayed work can therefore run after
> memstick_free_host() frees the host.
>
> Use disable_delayed_work_sync() to drain the work and reject later
> queueing. Probe initializes fresh work on rebind.
>
> Found by a static analysis tool under development.
>
> Fixes: 4676741a3464 ("memstick: rtsx_usb_ms: Fix slab-use-after-free in r=
tsx_usb_ms_drv_remove")
> Cc: stable@vger.kernel.org # v6.10+
> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe


>
> ---
>
> diff --git a/drivers/memstick/host/rtsx_usb_ms.c b/drivers/memstick/host/=
rtsx_usb_ms.c
> index d5b3a96fc609..85a681e4664b 100644
> --- a/drivers/memstick/host/rtsx_usb_ms.c
> +++ b/drivers/memstick/host/rtsx_usb_ms.c
> @@ -820,7 +820,7 @@ static void rtsx_usb_ms_drv_remove(struct platform_de=
vice *pdev)
>         host->eject =3D true;
>         msh->removing =3D true;
>         flush_work(&host->handle_req);
> -       cancel_delayed_work_sync(&host->poll_card);
> +       disable_delayed_work_sync(&host->poll_card);
>
>         /* Balance possible unbalanced usage count
>          * e.g. unconditional module removal
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> --
> 2.43.0
>

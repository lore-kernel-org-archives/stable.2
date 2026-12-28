Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466507;
	b=WJgptU6DfPTtcXXb+i8eNCLwRzALMnqseGpcnZ63/tGmii1P8aUvHAPCSrwIpmyiHCZm
	 1pvPS4+BBicg22ZAkVv48XHYpCfTSak+bjDMEXBdCloRTCbbS7mwpsVC30RJitdUTG9S1
	 WJzInamjh1wirfbZ/ZYJygOPHb4PGWWZ0LeD9n41I+FqE+AcanaP1dhB1G+6WDUVBI375
	 hRaAGKiKEdE7vfsdoDK6slsxB8uqbyVdUuSOz1y3HHRQBAUPntNP3eZQz3T7qkMUS+5h0
	 yp9z6xgg4340Uhf28Uqll//kHnVk2XFfOs+VqwTKvxvf77IaE6Rt2E7Ojf6DEmXFcag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-PGP-Key;
	bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
	b=h+JnqmqIF3+RLud6GHZqljZBfjUalPFWijb8jA/eyoh8r+HpA5pE+z4TgAhOWh5rKV4K
	 5FJcwutje0s3ac/0/Z+jh+mvLW+QWVls0CkLKSq+aNDXzI1xo+kvdej3gZfn1m6WLqeSI
	 DPoLGgsRaTYCQqB/pltIlZG+6/XACTnX8UCEK2Po+aTgImGDFC/wmgf4cNXUS1qIO/scU
	 v+vp/a90GwGdo4ww17vBmsjNSWUg7sZ3w97BOfYo0t4/vuPZ5HqoFVDKMCi42jKfCLmHd
	 ckYcONb55KI6lutyLbMUffvAoAVY7tXi6URDALWVpLXCmJ9Jba1tJFGXVthjY02zGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgFVVMwG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C832606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C832606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgFVVMwG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so2242073eec.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466506; x=1799071306; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
        b=IgFVVMwGB//Ag0cvIpO2pECigA0p0orphzck+OWeBl7RePiQ9m4bxwDdhgbjOkWtKW
         Ty+sjZtk78W+r3FOQz3+LKs3NIkpPmpV3EGy8Yy0BY/fT4OPXWzu8VILscXWy5jKH7ok
         P/9hyKp3pd6DWVQV3/tiBLnknSt9muq1FYMd1Xj9IHpU3zNfCL3Aq7PDDS3Kh+fneQjg
         +/nb8YeA0DlDTqIv4eS5LlqzpgimEFXceu7G4QIw+0sM8MVMgChdbvOEVOB+EY4Lgp3v
         iXZBr60jED8ape1n8TQ2yTGvwKcadu7RNUX+WuhAxOMdcZhkDo090NjUhugd8vXnF5jV
         g8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466506; x=1799071306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
        b=ATfH4ZwwQZEImCXK35FYha95zl914Xm/Z/J0jjqG5h/2kI80piIB+OzNeVwgxRVjbl
         CZVD4atZSxTNgWavXPnnTX0UqkNJiv9P91sf/Sn2jw8svMfL0xRa6ECBALrc8kWCttQd
         xgBjU3ud9yT+P2RnWCmz4zQYgMVHOvECSihfKkVBJvvm22N+XX+F1VVRQERuqGjk+SF1
         TvWA+DWYRW0zNRqxfXiBr/yLGTzQgcAgSnGzkprMas1eTTwR2nMlg5t4lkoeBNcWppD7
         O3CMu9PWI9V17FoUp6esr2wVl57heLVdr6C0sFIlnZXq3wV32TAQ9FfTdjgtGjmrRAi9
         l2NA==
X-Forwarded-Encrypted: i=1; AL+hErG7FgphjThVp86/c8Wgsi4x+nzrwBDHl6QuLlUb0hMEAnQXEK+skcXFtW2fDCb525AS6XgEVMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG4KtaXh/rT7NdYQGxwuwgsTM1lK8YtZlbmD0VIWACsUwO9j+O
	bRxn02LbLrB38axSb3vdeP02EZYD1PEQUMfqeGFT4HyoKtHSJUSKS+Di
X-Gm-Gg: AZFdTZfY19l+TbcS+MwnQ8K3MyFoLRmydeJqn6B3We7pw+5Zue//dGb5EhDOH3/GlqP
	apwGq5sfShfDtZc6MwAQWzjzkAe2r7Pvzu97q4dZxQQliKSm5+44Y6ZzuqU4FeaDMPu/16CwM9O
	Mad8rA8aK2i3gULubixxd1hW0eP2PLiNZMmP/dhUK/G+99ozSEDsspJjL/Z5CD0pYaVsDbWvU5Z
	WYsc8qS/zunJjGzqwiO3NP57LigALJxN95TJ+thSbnhiYefcjfvLLYsTJIFyA/bljUObzAH2zIX
	dTXQai3iT/2mdiQjCEpJ/LztKvy4z97QnLzOJYcNtrnZ0jECqa/PcUL62m7TQuY3MqcA/3xo38m
	x4Ax5YpZauV9pLNkzq1eiMjm2orREZ79jCj4PDrV3PE6u4SAq/g+jBBDo/mvbuCZz3/tzlzA+0k
	CfY2Vghsgy96/uUXGRhS1A/fRD0mdlg0qS6cvb34qe7RdrwsKUOWtqxrggkMG46sm35aE8y9lTq
	MVc/d+4ttVVVm2249bmS6Dkg5UjQNBIAvmYx6Gp7l1SUvd3TFHs00P53Uh/O1O+GIWUKehdG4ve
	NiOL9U5rJfzJTcWnAIxJis3aYs2e+5ert+ABgeBbDTxqidQ2o+uc/81cYu6VQtafNFofT22TxJT
	MQd8Vab2aDms=
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr8679286eec.6.1798466506058;
        Mon, 28 Dec 2026 06:01:46 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm44751878eec.27.2026.12.28.06.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:01:45 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:38 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	stable@vger.kernel.org, shayne.chen@mediatek.com,
	sean.wang@mediatek.com, mingyen.hsieh@mediatek.com,
	lucid_duck@justthetip.ca, yu-ching.liu@mediatek.com,
	leon.yen@mediatek.com, linux-wireless@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <azJrwjyrIkxkaK5I@gmail.com>
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ICa7CxnvZAbNmUVK"
Content-Disposition: inline
In-Reply-To: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC

--ICa7CxnvZAbNmUVK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
>
> Adding one more data point, this time on aarch64.
>   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1-Ubuntu
>   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/12/2026
>   Workqueue: phy0 mt7925_csa_work [mt7925_common]
>
> Vincent

Hi Vincent,

The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
backported wifi patches from 7.1+.

Anyway, nbd has my patch merged into his/her branch:
https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83d78ae5e8f

So I would assume it is on its track to upstream. And the linux-stable robot
will backport to 7.1+ as stated in commit message.

--
Gris Ge

--ICa7CxnvZAbNmUVK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsya8IACgkQh4lWe4cV
zrxaxRAA3uFdVt2ExYioxTfoPBVX/+k63AMTJqC6NeyhnvQM/qNzEKI8fjjsRMYt
j0fZJuD1JNQbl4fwX0HtZJ5tiil2L50PXwcwOQnvEKxvyaHtdlDv2CeJzZr1Ehm9
G1eganqPCXVyctQTzhZCn4lKNkHp8tyLGludlQKkrnRWoQdyiW/P5e6/mmAYksoV
ocA9eFK6qbKZlu96z51zmYQiSa0fqUUelmXBPcYJaON7dbfqIcoi7sme7E7v75us
xXWIU3eoEubBNI+141SJVwCggXJJ9zui9FxGTtWbd2JK/4AGl3Ow9yJ9L5eoOfVu
RAJv6LsO/eebCfNRdLS9qX3KphNmXgUY2xxSPVhzCoKemB8fbk8Ok76EvuutFEps
LXrfVg2j5Z0z3xLFt6WGZK6+OLxaBrqLrF3+iRoaGiBqavjsLsfe2SnwqMPkZZBp
y18/1NEkwLjKveBCV06cAH0rApW8ohdTxgtn8nbz3FvQ+54fd0z8jxm9WdQsN5jM
FhfUyWQ6MTcyYEJbvigrS0z03lG7d0OcNCed1hgT519VjwDaqAOg7u7GRn54z+aj
vQEeKNe8PAbwolzIU2YtKs1ppSQl6s5hfnuvZP/ArA1kQEWr5biDfJYLrulfstSo
qfLIWz3BK1EOao21tOLrVFhSu1BbD0FO0ycxIvR6kZbt0+B6TjQ=
=2XNJ
-----END PGP SIGNATURE-----

--ICa7CxnvZAbNmUVK--

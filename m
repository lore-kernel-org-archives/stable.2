Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443719;
	b=vcpOKfla7JQg5sla6n7ymsMQlYXejZAo0mmvF47kTOd29+rGCKITSHKSvpjKE2u2nbLO
	 BIpluMRFsnJXo50dSuGlSBMiqnzIqQapy6rPmVgYrbhGk7C2sobmJ3PVYStjy9H/jR+aT
	 BM2skQBhO84CkDHTO4+Rm5He59Xq/Ydj/icazF7q92/DhtoajzomuUcsq4AN9jF1llADz
	 JzF/wIQYXFNDxw6UOU8EuvCItN364EMYcGkmVcs2OyNTMBhQl85xqmWiAysMtpR2YcFD+
	 lEhZnmFQ/afeKPqhfhUXNuOgJn4kZ/iM5pGfmCW585WzsztXQ+xYC4JaBl+ajxKbzlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
	b=Af56DjdWrMc7GkSTh0s5qJRJ+TnVHrrp9gmKf4wV272atB61mTBG1Phat/1vPVA864jB
	 lqFpanJCUVZ/rGk2Qt5WljeO3FNE2Ak84VrGky3yvJ/W59DFV6JenDXQXR3KvNAZNfw30
	 tl6HY+ANn/L8IjnBi3X04fHISRn6kPoucGjhb9giYWOEJv8QOFsPeohCoYpe/shAMOt0R
	 AceNKY2mK560KkQKS/t90zRGzbItqUdhpaqpB8UHjAbI2rZakH0r1o/ZXEQGyWFqz0I82
	 8Kzxjlode5mLhOJPqD8rWJnXaKZRPyaw5U5k/wbsLjW+t/Yfac2KLINz05CioJ7+XXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F450606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F450606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b9217a01f6so37478347b3.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798443718; cv=none;
        d=google.com; s=arc-20260327;
        b=EaSb9g+zBBmAYYyrjmG1D7mXICv8lwv8pw4jUz5w1Hv6gHQqPRMundjyIvCooQjUos
         a34MVohAaJh57FCrNW60MrcbOR0eXH/xJy7qOx8jEwSuIEDcd8/T3aB3QvC00KtjghQ1
         +0sQVMEio/62btAYxD67W/V42YWYN3HRWpTiuqeehPwp6OKN6OCEPin0b4Ke0h8z2VDq
         8M1wWz9kCVRFUYv9VcDpzImAgT3dKn+gcCf3W1NjfpDPSRmyXGgTi2bSXVgGqhyB0I4y
         DgiKKG717dXLddfFqJrx00ZSSPBoQDrYs3CWyqmsD7AXEHyST+ls1BxLzXUdfZ4S/L9e
         fQhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        fh=dVcmu6R9ebrH78B/a5QkuVLtjSbVyGmmPUpPstwNqSs=;
        b=raRaP6MAloPOE/nDJFRiFHlu4O2GtVyUZKTaXSnz6iQyI+2fQNmy/50lxQfmjPa2mS
         MvRv70ulaJguw/sf6VjHrviYtCvQjCV9KF2F67MG6uVb/lgJx/zatYrSTMJGcl+n1cV7
         WRAyxe5pW0T9T05OUY3/lB2Rdr9Py1zWFmH/9dWMEB/Bwy9gx/l7WDji67qskU7Q+YT1
         o8Nu2WFd4b15JS3xlAkDntp9P8BfgBo8wDTe1h/hp+x7Hp6HJ2rEg0rFUvgRSL20RdOW
         mVrYK3NjdAxF/E+3kDtV3xBj2px8zm9dMOLv7r5unL7XVWGlJfoBIgd3aMXXoBby3uos
         pOvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443718; x=1799048518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=zK4F2d2ATUejK9mQDIjHhrfLhkK6lv35WEb+FixNz1YRIBEHrx9cfrUBMiMysPvwsm
         wGmUYw9eLCgItghLYUWEjGs3efpWCb0dE8EI3ZYyDko25KusmIVfomWZZRhwT+ZMsbsc
         /Xu8xldvM7ZD8jZsLvFpsZ9RQm8SeM1122iwVyfTm9gQtvi7SymjG0PurKQRBlIltYkr
         xtXbV4i1PhgMuBl35Dm6D87drXNCQHt67wy3nidq1713Xm9QH5820a85M+0d2JHPJif9
         CMoT0zEcJ/Whtod/gBy5S3KrDincUL/gH2riESOo3nTsUJWC8fZ5vqYYWtUV0K+mDLxG
         sBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443718; x=1799048518;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=BicVW8XDNJe5czU4Qrw7CAO/IQAHDZXR9+4zFquO3OaK8k2mtTyQg+udYudRQ5lbsf
         0m8S3jAtQuAa6rYyvWIv7NBRy8Sv2frWfcKTlOgDdwfAP/gYrjwTibCDEC6BJCsCnK2M
         4K0UuQpNkRHW0Fz0UyAk6oeMGapk1L2w95pDEdWajUfWvNyNsRSWnLCwB+Hk8R8qrfjp
         P9O9IYWzHEqOffgGLbltOrvJIe0K6k1G+kMNM4XYUpmKcF1a8l6z13HzeZ65khPQk8Z/
         rpw4DWx3BWsdRhC9CSB2MBqouLReqzrcJrkLo1vQp96KxNmIKDRn8QLYdz8whOgldTxO
         +H0g==
X-Forwarded-Encrypted: i=1; AL+hErGRTbCKi8cThWezf5jpkpCCGwtJhoB9qPQJuzdfVXmVga5hAVRvYoW5KllEsGvzmJrEguaNiBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kqxmdOUT974nyk/zEx3VgUJsq1Ax2BiNX8RMTPq6If3ly6+3
	4caa0znGI1QB/DgQ74/LW7MFXv4P7s6/DJ+w+doYWlwOfLNsgiB41CklER1XRs/wdp8rkvIyE8Q
	dxzXwf5kSXIxDtiwpUGWM27xnO7vVRjaCgHSqty8=
X-Gm-Gg: AZFdTZc47MzW7XrLoJr9bJD6eHc1IKVUDdMgWe6GQ1EK9jrqZ91HGricnfBXRd8++CH
	mjVoidt8wuPJURQlVayHwq8n+lcSdVNvNzIwsY3zYjtnx7PKGN7rBIR0jiX11UaMPbXiQJfagu6
	bAVAkaT3Wd6vSfp7JyC34lZtKkHTWF46cBRlHissN21pMoo9uVCwzJGAUw0U3Qcpv8TQc/t6+XA
	YvY0Pp8w/gVS5JOHW3ktGhp7RVJJ97Wzn+luuo7PntHYT/gnEeWE+JDHlEAGVg5HdM96ACDj419
	ep8DC9gggbLI0BaPOJ1vpIGs23cR8VTnH6Lv/4Ebq4FV8/AYdSE/9LGOzi8biAQ0jQjQD59vUCP
	ouijzXkLBeT1lUgnjrgyfKnBnfvJEy3I8Z8mmI4D4CcqFAY6u7PDaQyQcvBfUE+deVrFIoATbkg
	RPw2cxzznWYTFh6Uw=
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id
 00721157ae682-8b94207ceabmr27359367b3.62.1798443717992; Sun, 27 Dec 2026
 23:41:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <20261227103423.GA3890513@shredder>
In-Reply-To: <20261227103423.GA3890513@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 15:41:21 +0800
X-Gm-Features: Aa3M54qaJR3rSeMER9qdqiXiD3qBjc7YDLpbeEKrogVk94OL9TVLihRlonqcDzI
Message-ID: <CANgPUi3aot=Y6=BaWFQsSBtHGy1QCMsdL=2FSf-paGGBH2Q2ww@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Ido Schimmel <idosch@nvidia.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	bpf@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:34=E2=80=AFPM Ido Schimmel <idosch@nvidia.com> wr=
ote:
>
> On Sun, Dec 27, 2026 at 01:28:28AM -0800, Weiming Shi wrote:
>
> [...]
>
> > Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> > NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> > encryption encapsulation while rejecting excessive reservations at
> > device creation. Found with LLM-assisted review, reproduced on an
> > unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> > reproducers and tools/testing/selftests/net selftests.
> >
> > Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}r=
oom")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ido Schimmel <idosch@nvidia.com>
>
> FTR, I suggested adding the limit. Whether 1KB is OK is up to Nik /
> Daniel. FWIW, it makes sense to me.
>
> > Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Thanks for the suggestion and for reviewing the patch. I'll wait for Nikola=
y and
Daniel to weigh in on whether 1 KB is an appropriate limit.

Best,
Weiming Shi

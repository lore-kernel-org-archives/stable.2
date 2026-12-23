Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057667;
	b=GFiWdvljTMIrfjZ1bPRkijZAJzC9zNB4NQResMLuxIptZOUkhdVrkbzxc/g66kyapFiW
	 5tgoir3ol3H0dBJSqWCkxHp67d2YjAwWzR7B4YDkF72J30vFvDELndBXZlfVgVeIufdzm
	 M0IbAxmIBlKz5fIQ8hdyzuSRk80KvW1QI9yYh7NOKWG77CPvduaJRG9756csDuvtwpekP
	 S4L9CdmzEiYI7HtmwZuuW9EwbOkkkP1DjoxibKSXogllB8BOqt31Wf0qiCJfJkFhCBrVk
	 IHLb22u7cIWfNXSnfhV8Ycap1u048Id+YN1To+CPhnnHE03ySvUGshMmwRbyXKF8O0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
	b=HA2sb13WUQ/scfsS6jnA1kQFasPtfzv0HtfdSjfRiahHfAC7oA/k+7kpmX7wpBT8z2xP
	 H7odno/04SB1wi3aA0m4q9v/SWmU5UlIP6+Es74vhkGPyD+6Mmi7o6TBVtlSU3upNvY+H
	 SKoM5pn2mZWG9IYfMUdTF+lsPhn3//BrVnahFafVFjRMfTpF0U9HrWSgr0FaXds13lVzL
	 1WjXb28N6Q/PxUfl6Gk/hC/OYjVlSFsXRCgcJEJfCen1gUeZPX1v+JLJMxGxde6KOlFzh
	 sCeopiaviwMtLtDkw/7XjXiUYGr5MeTRu9rl0EiF10cynUF5I7+8iPCublJyo8zIRcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148E7606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2mYBgRj
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1223733b3a.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798057666; cv=none;
        d=google.com; s=arc-20260327;
        b=fjX9Vs2PM/aLGa8pPDwsDfy1CEgA5k+1a2Z6gXvxJTv3wlmpSzCZqIi2DRWoNAK8om
         EH4sqNLQebBO2rkeMVEiBVmMw/HaEnHTIVlUKKmM7ZGpu2P+w9i3ujY0VAfQ17z05Ykj
         0pK23tHBblFN8FvAPEAUsJn0Wog2b6xHn7ZoxULIC0WqCFZosXD7DmIfnQCnDcuVXm7y
         MPhde1+JuRbRgo/jH59z9USwR87GBu/eRLElaRI41GbiJBX61/X9UfAhav+u1fUOymnD
         D4j+CaCGI4Kl4fNIUSt0+9hR4pCVD3rhrq2UzquucqY4VAgbeAaXJzLAvet0T1wTrwxa
         xPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        fh=oLpCbNcDzzoBfDtwM7qrDiF/44Tx59co69UNDxyG6Zs=;
        b=qE75z3lBd4lX/7poyqfft/aEUo3B6Wm65VMe+nJAkbo0syTO2saDuTVzc3KCox1qRW
         dkBydHd35/YO6k2LlhE66VYCYCX7Xe/HQVpAkwEVQIg1LL/y4ieoyIQFOiuPDe/hwp/y
         6ssK1uPnBk2ApKXFKLgQ/dLQZ/qsM9jIN1debe6kOKZURf3zxU/IHQCzlAP1/tsb7VET
         N+UBXfVbS+a65lrbAmjAfEDHm1eZw+G4/xqKQVnXbfyKz/Awz30yeNKyBOhR+BlubeiW
         Fvy0RGG11PveTN77O99PxqECQZnHw9DxmQHNsUZVt6yYs2I9vnHSVikcbJafGFn3/sTt
         hC2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057666; x=1798662466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=p2mYBgRjuEwgBx4A8+WgmsX6HHTx5PlTPrJss8oh+wsYn27TztzRcB8o47QDioGO/j
         3Ahhxm6258EnwTHpyYtUs2HyOn9eTOHZsAPyeapYHudhmGxVgJZpA9d/R7aN8td7pZ5m
         RXF/LAyAh24JuNq/tYZFOuz/ZT5iAh5skPK78ETBixbqzzBryegA2i63iYjzLhTcbvFC
         lusb/F25FNo6+qlBugAG8OL2DWbBe87/FiJ+gQu3/CGSmUsu55Q64tUsjYN1Wh6tOlfK
         6z6pqoTmc/R1TagYdUD5p5ZHb9XHob9Ife5c/hxP12I5s3d09cVT3+PYkalfTtW8DLzh
         toxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057666; x=1798662466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nHywSR8K2VGHvPzEGFGRfGSEdhCW9MF78VHO8xR+Zw4=;
        b=10u8bqQWvkg9gebNPRtk1gY+rXtUCy2Z+mHkT8U7kdN9Sa3Qxg7yBNvpSRev+pthFu
         5PJFJVTIsJddfwEYjU5i2ThGq2Dcz28GfaNK9cGO2sBQGLM49o6ct+81bJxvvSt5PPfx
         xs59M1o7iu6qnLmt2qRRBc9PxTPkX5Yavx1h535tsh5SdUCNkEXtF5Nx55PntTb/srgt
         4Is7QlsBdMiXlcFjcjyNJ17gC6RSAI/U752vkarbyy/rLqgBBbZVnDX/BCHO40lQXRn9
         RNhadrXHXLZhNdk8bhwFYfu3FSqp7GvejqJLVwnqb72YFcWeaYdWnfmvH7kyKh5+9t6a
         sDEw==
X-Forwarded-Encrypted: i=1; AL+hErF3TUge3vdnIS/4bb54jqdHClQNF3MbMCQCus1qFLub7hOxuBqEDxNmNUJvpnCxS6oEoD7CsGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb2gX+grDVineG5OdPVkfCTbqMoZDuZM80Ccu9TOxTjv7v8JZr
	CfKUl5IbxzhL9f0YJFj+emXlkAaUeA9ic1v7GTrANPyTP1IXaful9EFpp/1A3BjYicCf1gO9aUi
	K7TP8Bdi7aBMvOYpKLNZnbopWE8E0Oec=
X-Gm-Gg: AZFdTZcsEOWTeULws4OrifYcAl1LEvtilrBSaJpWahM01Q/YPGsl9M53dc1oN4vMgYC
	r5tIedFJzW6BMUMuwaQYpnh7bVRmFHRhW3JNrkqZoCYZavf/eEkAM5oyblHngQB1UEaPRHNEN/S
	RgU92WyeJprcqRvL+bxewy3M+lQZ4k/KSG2AKsNmIm3JOlF3xE/fFrAMIDp0qmC3X3dJdzLnnPY
	uaa3ndgSXEdfMal8iui0YigpVncbhZafBjav9HIhUHfsae66uZpvtIOXsmqwUECE4tV55I7DETI
	/optJKER/lNLi1rgU+PhkMrUyMFgBuaj3rHbmNuxPmY7ThUeUFKXbWaJmmEyXBcPHNFpw4mwkj1
	nIH7dX3FeFkM53qkfw6222j557KPzXjDx+tbgeXOTW7CGWnQeUBFCaYeWid8VPE2kxzUbQSo1KT
	s4nL1nYe5LnEC8lDVgkNVDGEIbWtjmdKLT2f74exx9p9mJBQ4cKjz5L94SV1pVEiK8DfXnqJMwl
	0442+0=
X-Received: by 2002:a05:6a00:2e98:b0:8f2:280c:6b6e with SMTP id
 d2e1a72fcca58-8f274e38675mr6130824b3a.57.1798057666377; Wed, 23 Dec 2026
 12:27:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044738.3926117-1-l1za0.sec@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:27:34 -0500
X-Gm-Features: Aa3M54p2Y0bI0Wkz3nn-bR7Byh9yf3LNQlskXsIf03mouN2Uot6UTNNslI97JQ8
Message-ID: <CADvbK_eg5StGe5ryu=42Wx62orfsjvdzySxK-30hpGHjCvFgtg@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: l1za0.sec@gmail.com
Cc: marcelo.leitner@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:47=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The out-of-the-blue chunk scan stops when exactly one chunk header
> remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
> missed and the packet may receive the wrong response.
>
> Continue when a complete header remains, while still excluding a
> truncated header.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb(=
)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index 6a4205d..c319a6e 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
>                 }
>
>                 ch =3D (struct sctp_chunkhdr *)ch_end;
> -       } while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
> +       } while (ch_end + sizeof(*ch) <=3D skb_tail_pointer(skb));
>
>         if (ootb_shut_ack)
>                 return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, comma=
nds);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>

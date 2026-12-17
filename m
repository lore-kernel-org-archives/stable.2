Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514052;
	b=5jxpjeRYxjpf63lzLJB3/CQ0eu7b5eDN+TiSvJUaJCz0JhBCQbN2mKC1cNI8vm3nYsZP
	 IREj0DLddcyFvmqfADvbCrE5gzx5WBV4VmR3I0lYlUTg5VrhYsQw6OVJA0nYd6NH0dr1S
	 bCJnKUaEKx2ORONPeHGlwu2gYT/6gax+Xt/svAOIocYR6KqB13/ekMGoL1nmt+P55uJeH
	 FAh8wUq55hY3s4w11uOApPh2dEtP3tWXID7j8r8/R97w9imtN8znbD4aAFiis+ztZ9BF1
	 KwzAWuwaugiCQJlI/kAbdjmFefe2SKc6NkPSK/I6zRM3nqCN0ph6JzFI2nF8mQy+vGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
	b=3kA37I2UF/vzBM/Iud93cTD0rzFMDTcFizBkPq8+7WPLtvnwVSX1AKZs470jtXIjD7yi
	 5rpTaohgm/BGFW+2swNzkWQb3JwEwRdiMf+jwFskvPL/tdOGv/beGSc/4PAefHHqoZn4/
	 bZ/3keKGwTixsF3D5wy0FHToWNi7wYd7kU4cE/hCFCYiOssJITiryE0o5O+Fj+/O+86Bo
	 xfNiKIYlpzVuULhs3Off/Ga6dRnm6SJucjDEh9WcBWRbLXrIbIyB+SGFdSmw1Moe4gq2J
	 HYWwns+xKorYWTuaV0/3k7QQYmuNB+lajEROjvwlGxwmL/WDJmGvUlhii8KtsZMRTiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vLWmsteH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB38606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vLWmsteH
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b2382bf051so362351b3a.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:27:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514051; cv=none;
        d=google.com; s=arc-20260327;
        b=GMeqE1WZqEPeaYlAyJfTCOTji+av1ibgC6twNO/nRuPfkRaGuXEAol4K3XeFDyJdKi
         XNg6KuDD56PbPyXtR0RasxuDjPNn4aDOJDBwyZ37zWmYh8QOxd+OCe6EQzzpCZEc4JVV
         Bt1I9GdQkI/HpjC7jcG6FQa9+mja25pUfpb90AvWhlkxDR6UESMi5QzUYUH2b4dbISyk
         mzpgJSCHqSK09oCn67gwmoiZJM55lL3BQTtrR4/vSNOOwNIb3LEAOlQl5cYRetTV14x8
         mgv/0bbaFxOi9igjLh4lMGfnSkhwb/GiN0Y+oEe/nozAm1Mi1Ntb/OIqIq8zP8logDvL
         8u2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
        fh=gqmBFd3gP9AkizJucx4nr2/YDF9gx7TMypRdBonOQdo=;
        b=drymSeiL2FCA2IVxj46uTAyY9S7MUuC0O7onmqQuVdg5iONcmdq1BPVhTGv4+LS+zw
         T+6Ryg5S6gpKhdRc/vKRuujgiq2txXIHP1ZdEKvIM+9vg1/bcV3f56/ztakDgfYR4gu9
         jKsSc533ARK2fuXHeUYyDGUR3D3jNltR7myqKoT7ERs134Gcas+mAsykj9yy6Mw7eh2J
         e45V7MDvj3bFqWzYoGJ4noG6POkQ1AfzukpylRaWL0qBVvqc771xoSFXFjoZIQmwIccc
         wQgECqhjOFiardM9ClEWwmf1hLMCmPGu8mqP/AGVfoooKBiLXDIjSn+yenKv5bS6m6ZF
         bX0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797514051; x=1798118851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
        b=vLWmsteHzYlHi0dHCPw1NVMrMaYqfh0sftwPOuCg/1DaDGnH31yuL2LZc35X73WDNa
         N63oXpB00lB1sAw/b2YXDY8P82mPclm7/WM3SFIFR0DdO1Lh01kvYVuOnpntQprlsEfE
         /AOj9CPNkQTAqdKkpKvrzpKcX7cudrWmtcgEc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514051; x=1798118851;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPrfGLj7avFTh3jixZh63Ke4R8VfWOX4Mu+D3rtYGOY=;
        b=UyeIbBnaNHkpM5P5ssJtT7TybCjo3Tzegwg6sI79lmuFERdibfRNxY10zvPf8rbY8k
         tUNjsgFPwZ6UOk52nTmZSW7hF+WCtadg94lQn8YD1rn+H+DAvovelZfP/ZBnoWB86cBR
         FFR2kbo+M1RmJD3nQwjT1sPE8YIAKChPmW0LB/9XazCF3itTW7u3n0mr+fHrLLn9cXfJ
         m1mzuaWk2SWZ6P+3FBWCXvaoO/0PboUKZYL4u+Lf0L83ht+34eD2FcKhKifO0sMcck+r
         hAgAoBkMiU/VRHzEOjg3SfogbEytlFrrvirV2VfI1o022FBYKjb0CKyz7xr4u0E53E1o
         xTuQ==
X-Forwarded-Encrypted: i=1; AL+hErFlkwksthU5Ll0i5u9e0CQKMNSzeu1Bb29n9wGNiQYxOcMLshxeMDzXoUI7rdjlslD6Lv70oYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUch3RSd2INNsKZu2JjkGA93kxBaFsbcWWYBV4D/dDZ7k6s+Ea
	S+Fp/qklYuidxS++VLiomZsNGIDPytz5ZK8ZOOHji3Zdf7BuTcgg3Aic/btL6be/p2Y06OeQFyQ
	pexDWLE1b4pLUMwNE2aATmbRmY/BQQpeM+fHcNtt8
X-Gm-Gg: AZFdTZdjjNPhgCh0MyfWJcqYqb9afAn3Ff6/Tc457q0Wj1UlWVuXHms/C8eq11YpjFk
	EcwKhXjDT3E/kZrOO6LjV5jhiR9BCIn/b9rUofAt6I04Gw864g4JAqPWnLTOtTo8fBXDsw54ldL
	cgn06Tkn4LU7GNDBLAv08ywgx68Xi4qaNUy24XBp6t3cS4VXsT+8MmIsK5EHNGTrSFJrNl1TxXw
	wd7ChbzszGvmCIPGvZY8JX5Ybk316ILpiHnp9ezhrZLnLX+mK+nljLJGEKQZ56mLadqO0DtVkV2
	YQEJH7L7SPCnAPB+bb/tkUGpBJerJLkaB73JeZRCu+9We869axz/DNZYurlo01B1UdAfthN/zBb
	cpInGuSQiwv8g0gqj6yYLvkFN9fSUDL7lAOlkgmY3QYa3FlVlwTmCB1J0MKP6dectY3bjvQwbnf
	gfEKEjiyQ5t2QsLgJNcT/Ql2WrkDy7OMeO060kiSbMXsrz5YOy9T11f8ysxqzpBxgup3zOZ15ic
	tkNzdfF/W38B3vHGxAeeg47EOD+
X-Received: by 2002:a05:6a00:b50:b0:881:158b:ea8c with SMTP id
 d2e1a72fcca58-8f210a10948mr1452611b3a.26.1797514051329; Thu, 17 Dec 2026
 05:27:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
 <179714931335.3136.17764672995718412632@kernel.org> <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
 <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
In-Reply-To: <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 08:27:19 -0500
X-Gm-Features: Aa3M54rTbu2PIxTUgzcmfBAOwf52lZG4AbaU4i61QGNZm-OxkNsMb-eQZZ05fvQ
Message-ID: <CAM0EoMnwZxSkWDJw80EDRxjugG7F9Kkvs6Vo0uqYSMHSSsOu7A@mail.gmail.com>
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org, 
	tariqt@nvidia.com, eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:25=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Thu, Dec 17, 2026 at 6:34=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> w=
rote:
> >
> > On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [Medium] The rollback notification in `netif_change_tx_queue_len()`
> > >    (net/core/dev.c:10237) ignores its return value.
> > > - [Low] The re-notification is added on the shared `err_rollback` lab=
el
> > >    in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on =
both=E2=80=A6
> >
> > I think both the above should be addressed; the `low` one using separat=
e
> > rollback labels, and the `mid` one adding the mentioned warn.
>
> Not sure how the scripts missed this sashiko message.
>
> The low is actually asking for a commit message change (unless i
> missed something)?
>
> On the medium:
> I would argue it is a best-effort rollback - even before this patch
> listeners were never told about the rollback at all. Re-notifying and
> reacting to that would be very invasive, for example
> tun/macvtap/ipvtap will have to allocate new rings again when already
> under memory pressure (which triggered this failure in the first
> place).
>
> Would the following suffice (+ shows the patch changes)?
>
>     err_rollback:
>                 netdev_err(dev, "refused to change device tx_queue_len\n"=
);
>                 WRITE_ONCE(dev->tx_queue_len, orig_len);
>             +    if
> (notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
> dev)))
>             +          netdev_warn(dev, "tx_queue_len rollback
> notification failed\n");
>             +   return res;
>

forgot to say
pw-bot: cr

cheers,
jamal
> cheers,
> jamal

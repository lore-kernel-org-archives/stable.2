Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513940;
	b=2bLLX2K9sgqxFhjNdhxNBEIoz4mXBQckZ/PGwC137VLiAnXyysIFi5gAv+uLEoaqQLOB
	 9LaTJ6YV5dsTh3ypmJNjrDrqmFsATiGDP8/rnOyVsiLBz5byhBCFpZUshf7cPyt9Bwe44
	 5RhP9nsnwddpLEP1TLJpycsEsfMe9sphTtO3sQgm0Aizu1Y+KMd0ErpOkAcIdq9ZZGZ5s
	 70MGhBATndPLLzvdGfetpTIQI8H/RLSNbJNA8RfgHrxfQcelncj8/ek2ssr/1Q2cBClMn
	 MfVF7fVBvlKgl3VUtsaesXDgKdAfrH4eFHFrv6vvPKEgqDsqqCxgVHfRd47gdd7Tcpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
	b=NQGmlgAksD39TG8nJU39+BJtr1xp7PzeYvacbQSrUho87evZmyiCVQvXdvai1AgzaEng
	 /RqipJhKfF/7YIp2OD90kC4A3cXEWhuIT3YqMdojzIpYP0Vii6Dtf2r/DyI2PrQlexrDl
	 xcrLWxdo2nt8nrSf96H57xobEcbkFhKGAZ2h1Rsro3E0qREfaV79/L6r3QHeQsU0BdOhe
	 2FeinnCOd8OYDU0bbN2w2fj06n2MiT308JRL2mIBxvOtZJESKNv04QU0bNajAlgR96G32
	 6M9Xg9p0I93yTlKB3YB0/bXhw5+Ik4EyqWCOetAPTETtT273DhQd0WypWYhZcuLMJ9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZyjYFKd1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FBB606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZyjYFKd1
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-89d6bd67045so343730b3a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:25:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513939; cv=none;
        d=google.com; s=arc-20260327;
        b=VZeuO6UCqmmQ4WTbK1gYHKMXsoIpl2lEZ2N8hlcOs/BwRvgPBiEqZOoUBjlW4LDgxT
         NiTDZhFmkf5w9tr1Wilm21jHqTiL4xo+CEaTsIKc7fI0SzjK2tIUm2DNX4o1NSGbS2Wg
         eoQ/mxgfPMcOU+XGAanwXnYzHMiGuhd6qziab/pokuJ5JnkUBfrYH+Hx5p+xryOLct2U
         WgLpSX5Z11i0sBDzz/I1mnJmEqsKo3PWuBro8oE4lL4Ky9iANWA21pH8Bcwc4fEsBw4N
         adh+OQQnm3B3ZkjT+q5uKvCR0cLMVk+SGbdfqVRWB4zO4LhTr+izlSM1rsDw2HNrwDzD
         D7Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
        fh=4xJ18rDf8wmFCErVP6gL5xotrKkqo/XrUHEdmL/fWZw=;
        b=TCVMVyAjcnnv7zNGb42P10PrVXnX6LJnJERgld5aXqWjCFCupuCiYSg3nO53jR2lcN
         jECCb4zRU8/ezSlRgNo7serO99hqPEulyWanUOF1iVXU0n8/PWSUJ2PlhFYFhq+sRtbX
         FMwcJKB2LPXyZFH4652/3Y2D25rcGmKrYNKB2Kj2yzuhKAI1weFNdp/9kRDWgq6ZASS+
         Air0bvy/QjcXv+hZt7Yu1Y2RMDeVpNQ/HxBNRCRk68ttR7FgpWVriCBwF47ytZwLpJJN
         JJGiZJ1sfH6/jYF4qqNYnQjOHdNV4dfqzk0iS4tbixNQtKRJMHFgfIHEaDkZ3X0nvkAl
         1Z/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797513939; x=1798118739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
        b=ZyjYFKd1PlmhWyXYqLKbM5nPCGRQyVmocTCzTqZbpKjq42x0y3jgCW7YoDIQsGZEis
         wdpUu2i7tcz7R73f3FZnGsApe0e/rgGDLEf91mI0uLIiSfN9Esx1QYuhlTgQq+H6B4DL
         nIeBA2k6sjroJmtx6F3SqqFaN0Io4QYaXxmFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513939; x=1798118739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUJWHbEJpZP5wOT8A+cScCLzDHJq4HGpwNemcJTQLvU=;
        b=G3oxg8p+KiPgrFmAhqjr1qA1IrMzKzOAhQKd+t79ZGEK2eSJwQY5KG1nHFBmmZxgbL
         gm6hKAytUUKBvnUiFhlTXu2RguyNp6wmaZMg7v0euExNK+v/v/R0CzvM1wzT2JAR3ReK
         P+o9IyuLVDymXSwuW/Gnemt24NB4qlV6X/d6gwJqZ5rmCZFIeJcmdN88RwTt7sbShc06
         Q+t8B1FGCwa7sxMYD4AEP8j+0L661KKEJzJP5emq+UnIHoyLJuNshNlV09JzLAgp9+yN
         Ac31lObisxtz7kwZesJBo4LktRCVI3tP/4qgUu/zLFjnMypuQk43yGROFF7zmhzp5+0x
         BxJg==
X-Forwarded-Encrypted: i=1; AL+hErGu05vf+/YE4lvcrRk51Z45rVv8FOhVjuViG3fmCBSxku7MDsimgetsaHeXLdnXD5DhlOrZDiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFstwiPJ78LjR9ZdhINuJArivj3vSk+2Pz8gQJs+h0nPtztiw3o
	FfGVXfGGqRjjzcT18sVYhwS83IJUX7Id+kM2LDaYtCk9k1H/SJAhVLHedTD2zSdtEo1kgc+qUgO
	bkxDLAc1ef/+3A4mbcPZPijiw3mtk8ai/JS17UT30
X-Gm-Gg: AZFdTZf6mC/tO1tqAwPcexp11YkM9HY9vd1liAtQozUz1bId9t1UF79uax0uZu9VSzi
	7ZaWqBnRU5XUH93hXs5HybCt7cxQDTbtzVvq1vvZNRKXIfy96q2MU+kfmjOjVXg3h8iwZ3HRuab
	oSOGUc37IM2HdYWUtByZDGCJvV+95hJ+iuAabr2gd2KQ4FA3NTNnuD8tWZMh3HbUv2NBEFeeelK
	Jz7b+uMlocmCgiXAOjVoroDYOycp/7TvCSk58ApkZj51+7a/+nS3Vi/709wmOMtu/+iXISBFKij
	iz4zN3uk9kevSi4NQXHQZO+X4DBnrYVGY7CmHyeMlrfa6eulRImsJS6w5YT6RlKYbmlpGyxNJ5x
	hZXqcLefYEXyFkKgeoW96teepfkeXuZSuHtZPZgkz+WDsBRr3agsMdQfI/z4kfmlEGDKhuRt6h/
	WDSe+qChrGO55baoewWp0qvsbv2Gxn+tlwKZgk+jszhV3tvwhvS9aGWJ28E2DWgHp3iSnxAmw7/
	nI44DLXOkhh7tobo5XDNTdOG/G3
X-Received: by 2002:a05:6a00:1a8b:b0:8df:49d8:9c9 with SMTP id
 d2e1a72fcca58-8f188dc9136mr2190501b3a.31.1797513939083; Thu, 17 Dec 2026
 05:25:39 -0800 (PST)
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
In-Reply-To: <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 08:25:28 -0500
X-Gm-Features: Aa3M54oXZFSG0fGx-Sj7TlyBA7csOWpObmbBCWb1rsVR-kU3xLRflTqLp9qhfW4
Message-ID: <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org, 
	tariqt@nvidia.com, eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:34=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] The rollback notification in `netif_change_tx_queue_len()`
> >    (net/core/dev.c:10237) ignores its return value.
> > - [Low] The re-notification is added on the shared `err_rollback` label
> >    in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on bo=
th=E2=80=A6
>
> I think both the above should be addressed; the `low` one using separate
> rollback labels, and the `mid` one adding the mentioned warn.

Not sure how the scripts missed this sashiko message.

The low is actually asking for a commit message change (unless i
missed something)?

On the medium:
I would argue it is a best-effort rollback - even before this patch
listeners were never told about the rollback at all. Re-notifying and
reacting to that would be very invasive, for example
tun/macvtap/ipvtap will have to allocate new rings again when already
under memory pressure (which triggered this failure in the first
place).

Would the following suffice (+ shows the patch changes)?

    err_rollback:
                netdev_err(dev, "refused to change device tx_queue_len\n");
                WRITE_ONCE(dev->tx_queue_len, orig_len);
            +    if
(notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
dev)))
            +          netdev_warn(dev, "tx_queue_len rollback
notification failed\n");
            +   return res;

cheers,
jamal

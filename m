Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.194
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852493;
	b=ZXGpnAJsMH3zVCpIWGBU4xQQnVN7tWTmJz8tHpbkYKmSZGAK7peUVpn4gYriRcasvu/J
	 WzTW6y3eiiRCv4yt8vnPGsJol6P+qcLEUPaaGiNPaNFchGoboZQwhk0hnQwWPgBvt4iju
	 3GuqLude2gT4SWwBsEMkeETzFQVbIe5SFAbgDlOIpbmI/mGBDpK2g2Gh5pk7zxF9TpV2+
	 uIefRDvEHXWcaNs2MnV6mcQRh26rZtPg9BgsseqbdYeHfarjE28tdD8sBDxSofJw1dqsj
	 RHsc6+UrHYFiSnnoffS55827FUbjSOav4/Vzn1kFOhYB3wQGdHa6anDzpvrWsrxO+Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
	b=giOPz+toCluRcaQzlj0LAcwWSBWVdD7XUVjInGO/BzyvUI/ozLJqqxdhYqakaxH2j9gM
	 kq4lAsKM41mMZSXXJKp2hrfrFg/0qW+wfCGi4UFlv67z6Q4qbq7fDFoHlpycIqfJmHWva
	 1A0T3Q6HEZK9xDmJtOsnJRGCOA3/AhbZo9lyQjh1mP2jlypthy786JE6rJa0yrvvniws5
	 h6DspWdszouVEfOxuoji+tPITl3L3yXFkO4GU9RjcpTZwXM4Hn3CvUp7yHeIHEZsAatBb
	 0Tr8wMXcHHjKTRs9iH5dYumGh0ihOIjJJveihvWiIirrINf2eJxXrPXDLD71uE/SoAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEwUj+8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.194
Received: from mail-yw1-f194.google.com (mail-yw1-f194.google.com [209.85.128.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C17606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEwUj+8W
Received: by mail-yw1-f194.google.com with SMTP id 00721157ae682-8b8f37c79b2so279497b3.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:28:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852492; cv=none;
        d=google.com; s=arc-20260327;
        b=aD6elMUGa2NMAf/0r+8posUvhgEBqUZqzmjo6qFRYmNvh2IP86/9imddzqQf0+ymQ1
         nHTd4ZMfdZ+LoYnwA6v36Fp7CGsVJkHj1861xoYn9KzHFO8AEeeljTT9Wo5VL29cVym1
         GZcXoUzwZLBBiIVOrxXCUdNph30eGwNyafZF50GL07JrXQlqe65+NZ1s5awz7ilL7pqj
         wS/O0ukpFF1r+agxunnxETUQiZplWB9jiFqw3YPuypgfIJNZxzLg/NnPjR1o3ODcsEx3
         XcZNpSc2t+vvhajUqID1cryEtwb94HlB0a+9qXQh4w7KE+ynLiuHXePnjs/J/hynYNWp
         zW1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        fh=fN2qd4+vxyCG62k3Heo2XDqKloS2fdc/ifcpMRiZmuI=;
        b=sYkdAnCGC14z5WdP7Z6B3aW2FrBJAS3AMJT6hegUyeJ5F9vq5W3uzGZFTiiRyI9065
         0eN8LkmQIOC8cVUrBlWVu6fix7EdqR6zV5vsTcph1K9juNYy8MvLg/mRTiFhs0tVzKpg
         UCN3pU9NNBySsX5i5g759Sg8YDMAWQPzYEbXNyhWBINDygcFQUrHY73skzCi+aI2OD5w
         8sm2jeSOJCp4KCTyOePM6IeyJ3+jWN/PqHVBAJa9Qyx+M4Uy3ipRDzZoQpVeIewDkG1j
         ljFc5pf+E8XZcmycBSLQni0BdtAaA3x+NC+nbrBfzcCq2euB9AGmjZiHs+n1vZxJ91DQ
         K/tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852492; x=1798457292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        b=eEwUj+8WLO6RfTP+aIPAmGMy8i+u30e8d/Y8dQM1c722ql11DugTqTAuFZ+je+pwqA
         lxP+GCtvMCT4STMGXldWnsn/96jWVGurLdNoLNCHQ9UTTjOpKzPEgzB5OQtejiocW7Mo
         /OvmpcqkwTRlVSQ97D+EBky/DXajwsfN1MCWHbfTTrwU+FQxehlupStOjKoiIWEWZ347
         adM7NwKo+A7U2/4YrDs5sps5/O0zkItLlC/N8/Lpy9b3sHGP/hCojZdcCMrl4pDYg0Jp
         /iWClbqnPfXFoHaDZpFh4BgAuyS+jLkDLfer1F3ggjUtHXKHqFOzKMejUPFF8VN+VtdT
         2UnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852492; x=1798457292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myioAsNZSvBPGPIiUDWcWYnGeielCuFHuh/0OM86TqE=;
        b=WGDbvB0tYwVBsddmL9sLgdhYxuHdyS6M3zatBLzThfjhEEhusCw+H+ESusGgRZ4Fja
         nhGKoxxbHGr/JAXTXa3vjkNfa+nVindGvkntVKAHpVHh1rP9e7nZPreu82eEUCwXwqn1
         41YJg6wRmZMNuHMkYuOgAh7s75rcj1HdNAnBeeE4e5w/tbDFf7RG9Q7V1yh03p6HQ7qk
         /1Yv8jQrEv4ovN11BcCqlfSKub+kg73tPXdbwHuSVCmzYhVzyu2aLPIHhJe8sq3JZir1
         pOfZx+ELwnjV8jr0JMwRsXUPevVe6oQN6BZQ1EvVAEgA79HmgkkJfwicN2iWo04nsOuX
         JOrw==
X-Forwarded-Encrypted: i=1; AL+hErGriKblcUvT0qUttBegNzY0CYH5GaOSXYox3YDWStjPYPzs+cdI0mMrO+AIlqO2mB/X0bwJZzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsbqP0+aVkP5yqx+JtyRB/L4q+x8SpAc0kZ3LKmDxPUoxVk+aE
	ERjv4Ptt9RpYE0s148ovriXpiKYjCMc8FugQc1WgYNVdzPh/bXXbXRoVDUQrGFvd0ZSJCkAleu5
	gIkCCeaZ6qasUE7351vfsi0+adsCuNOU=
X-Gm-Gg: AZFdTZeJw7aVr6KkkBRpBnPnGMa7EfIBGJ1zy6gWrtQeiSFBNoJYLCc7AddhSINZ82W
	XvGJyjC9HwvIJCH7EDimnPiBdRJdMCI+AL9WqES7uz0EfoIOJbXlpg98TcmOdjGFFDfbq5aLkSj
	yKFRCAo27DuOoU++jPVu1/os2Y9Ye6vAkN8QKR7HQ+FUuilMOETHpZzMSVGNDBtEVgNAR41nnIV
	dr3nSUKzVoDQPmy/ANwF9yxG0ln33tO0Ja0u+YT/Sq8C/5PDGmbP+GflCQzVTMZmaNahVyAR4TP
	nK67zE7JFZm7Es2fq77zKDlPIQkfMlmdJ42AsGq2yFirNM7e/lDCEvK9ln8NirUnHbviOwP/pod
	9xCFz/wlVZMz5ciBaxO9umgzgqxA7tQkS4kTG2Ebz2I46C/SPVKNPbDfYelk=
X-Received: by 2002:a05:690c:9c0a:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b8dcdc48f2mr29840437b3.15.1797852492528; Mon, 21 Dec 2026
 03:28:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219043310.3857143-1-l1za0.sec@gmail.com> <179765524472.382735.10746955999223823198@kernel.org>
 <CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
 <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com> <87tsk8hvga.fsf@bytheb.org>
In-Reply-To: <87tsk8hvga.fsf@bytheb.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Mon, 21 Dec 2026 19:28:00 +0800
X-Gm-Features: Aa3M54q7TzLQRyUr6iVELUwVoKD0jmU9SlQ7zeXX6OZcutIACtkTHIA1lPxZnJ4
Message-ID: <CAAwbnpeBD=WF3gc9REZTLjYW-sg8Rheh2rAVOxx7QTtY0GAU9g@mail.gmail.com>
Subject: Re: [ovs-dev] [PATCH] net: openvswitch: only export ND data for zero
 ICMPv6 code
To: Aaron Conole <aconole@ovn.org>
Cc: Li Zao via dev <ovs-dev@openvswitch.org>, netdev-bot+sinfo@kernel.org, 
	aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:34=E2=80=AFPM Aaron Conole <aconole@ovn.org> wro=
te:
>
> Li Zao via dev <ovs-dev@openvswitch.org> writes:
>
> > On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wr=
ote:
> >>
> >> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org>=
 wrote:
> >> >
> >> > Hi!
> >> >
> >> > This is an automated message. This series looks like a fix, but its
> >> > commit messages seem to be missing some information:
> >> >
> >> >  - How the issue was discovered, e.g. hit in production, hit during
> >> >    development, syzbot report, manual code inspection, LLM or static
> >> >    analysis tool scan.
> >> >
> >> >  - Whether the issue was actually triggered, or is only theoretical
> >> >    (e.g. found by LLM and not proven at runtime). If it was triggere=
d
> >> >    please include the symptoms, like the stack trace or kernel messa=
ges.
> >> >
> >> > Please do not repost the series just to address the above. Instead,
> >> > reply to this email with the missing information, so that reviewers
> >> > can take it into account.
> >> >
> >> > *IMPORTANT*: If you do repost (for other reasons) - please include
> >> > the relevant info in the cover letter or commit messages.
> >> > --
> >> > The evaluation is done by an LLM so it may be wrong, if you think
> >> > that is the case please reply and explain.
> >>
> >> Hi,
> >>
> >> The issue was identified by a tool developed by our research group.
> >> The tool combines static analysis with LLM-based analysis to identify
> >> potential bugs in Linux kernel drivers.
> >>
> >> These issues were identified through analysis only and have not been
> >> triggered or reproduced at runtime. Therefore, we do not have runtime
> >> symptoms or corresponding kernel logs to report.
> >>
> >> Best regards,
> >> Haocheng, Yihe
> >
> > Please hold off on applying this patch for now. I need to properly repr=
oduce
> > and verify the issue before resending it.
>
> I rolled a quick test using scapy and ovs-dpctl.py listening and was
> able to upcall a code=3D1 packet, but on my system I wasn't able to get
> any kind of primed stack bytes back.  Maybe that's the same issue you're
> running into.  I'll spend time tomorrow looking over the patch again.


Thanks for testing and for taking another look.

I have since completed runtime testing. My results agree with yours on
receiving
an upcall for a code=3D1 packet. On my unpatched test kernel, I also observ=
ed an
ND attribute containing nonzero data that varied across boots in all
five runs. I
did not establish the provenance of those bytes or demonstrate recovery of
deliberately primed stack contents, so that part is not directly comparable=
 to
your test.

With the patch applied, the code=3D1 upcall still arrived in all ten
runs, but the ND
attribute was absent each time.

I have prepared v2 with the runtime test results and a reproducer; the code
change is unchanged from v1.

Thanks again for your review.

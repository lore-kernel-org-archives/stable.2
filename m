Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777295;
	b=agdizzBoT4pVH0wVKYm+SiXAWu6+1K7zN34dzmUZyl8PzRDGKFftZnqxRzjcTgKSbd8Z
	 C0TOMuj+SB616oXHojbOUm5RLL9DoDXWr3aZHCLKcR0962zrFXfD4fIYId4nqTQLTEL1r
	 zZPJble3yZK23De5IwHSTmpVP2rgQhTX9N0OGykIxErUcNgFNGBY0BsiwOPJsHU+pZZx9
	 5Q5eDVC/g+hQf1xkHFE2ct3sRCL/HCQdTYixiJil1Mworyli/APmQs00g1w+DsPpFkyP8
	 /tc4et+1bs40IQgD7vpXjFp4XDfnqqLby5WI3K6C0l5jn8SUoMDVnoccfUJK11E9SkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777295;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KbK+irHDzlkke9yLf35ZnhO0HJ4duJn+hNMQzYpdmrQ=;
	b=y3fxQlwarqxrxqWILTEpYS8bqsClFgIJsJlqahy+nqbWkBw520lIxqq3FCsZJ8Wkpt0R
	 bx0iAUEFkCG2ekuGmy6COHeKAcwT1Vasf+jFr8zhDiQjbQd4qH4faWm3w+lR62PYFhqt6
	 qATifEkiWHgeeD6EEvMpzD75a14eeqL84UnYcvg+fUETRA9x1znUy9eVwLIp4rQM6E227
	 pQlYe8501ATqteMiIt+x+A87AN3GLxqPjc9sWoDeM4HSiXGoZ/Mb/IH57OeBaU6zIVSVh
	 9+51r/GBbAtbB9wTDzC+yvyVAAmYQJa2Y83W9Azj/En1olmzmel1+iUq20IcWxNsQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=fvCNC1FE;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=LrsqUuHg;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CB4606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=fvCNC1FE;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=LrsqUuHg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: MIME-Version: Message-ID: Date:
 References: In-Reply-To: Subject: Cc: To: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57; t=1797777288;
 bh=KbK+irHDzlkke9yLf35ZnhO0HJ4duJn+hNMQzYpdmrQ=;
 b=fvCNC1FED0CamFQGs/APPua4Mjsb2lNF872QeJKlzQAp3jliAO3+BdP9gNiTds06BRLlnxaF/
 u+RtlFtXIIg8ENpF06+upMsUAFmjX+or4Ih9DvMfl7lSEcuzOWwClh0eNZ6clboqd61ERNXmjGN
 rYgslqA/wx3nEb/mGnkH5cU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: MIME-Version: Message-ID: Date:
 References: In-Reply-To: Subject: Cc: To: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1797777288;
 bh=KbK+irHDzlkke9yLf35ZnhO0HJ4duJn+hNMQzYpdmrQ=;
 b=LrsqUuHgzm456KDjJTDCRtqBwE4oNkTkZ55G16xfeuwioPHzQ3P1AslMsojvjilyfohnZZnjR
 b7IWTjTcCq4G84Ca334YTLGmiiXEwHdB/PIBTH/daVdsu2CnOTL7MnmhI7NdaRPTQeYNP+miJQD
 a0A09rdW9MqK5WrQR/QMuQo=
CFBL-Feedback-ID: 6b27e787ec5ede25b9861376:78ba86d757c1efbc9ba30e0019757bb7
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b27e787ec5ede25b9861376
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Li Zao via dev <ovs-dev@openvswitch.org>
Cc: netdev-bot+sinfo@kernel.org,  Li Zao <l1za0.sec@gmail.com>,
  aconole@redhat.com,  echaudro@redhat.com,  i.maximets@ovn.org,
  davem@davemloft.net,  edumazet@kernel.org,  kuba@kernel.org,
  pabeni@redhat.com,  horms@kernel.org,  netdev@vger.kernel.org,
  dev@openvswitch.org,  linux-kernel@vger.kernel.org,  Yihe Zhang
 <l1zao@zju.edu.cn>,  stable@vger.kernel.org
Subject: Re: [ovs-dev] [PATCH] net: openvswitch: only export ND data for
 zero ICMPv6 code
In-Reply-To: <CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com>
	(Li Zao via dev's message of "Sun, 20 Dec 2026 15:26:00 +0800")
References: <20261219043310.3857143-1-l1za0.sec@gmail.com>
	<179765524472.382735.10746955999223823198@kernel.org>
	<CAAwbnpcmHS35tdbWNTPv1Gde=7R1nXMe3JOQZ1HrefLgwxLaoQ@mail.gmail.com>
	<CAAwbnpds-iL92051dNibgr_DXpobiumbQ78yR7Qr+w3h2tqzNw@mail.gmail.com>
Date: Sun, 20 Dec 2026 09:34:45 -0500
Message-ID: <87tsk8hvga.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Li Zao via dev <ovs-dev@openvswitch.org> writes:

> On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrot=
e:
>>
>> On Sat, Dec 19, 2026 at 12:40=E2=80=AFPM <netdev-bot+sinfo@kernel.org> w=
rote:
>> >
>> > Hi!
>> >
>> > This is an automated message. This series looks like a fix, but its
>> > commit messages seem to be missing some information:
>> >
>> >  - How the issue was discovered, e.g. hit in production, hit during
>> >    development, syzbot report, manual code inspection, LLM or static
>> >    analysis tool scan.
>> >
>> >  - Whether the issue was actually triggered, or is only theoretical
>> >    (e.g. found by LLM and not proven at runtime). If it was triggered
>> >    please include the symptoms, like the stack trace or kernel message=
s.
>> >
>> > Please do not repost the series just to address the above. Instead,
>> > reply to this email with the missing information, so that reviewers
>> > can take it into account.
>> >
>> > *IMPORTANT*: If you do repost (for other reasons) - please include
>> > the relevant info in the cover letter or commit messages.
>> > --
>> > The evaluation is done by an LLM so it may be wrong, if you think
>> > that is the case please reply and explain.
>>
>> Hi,
>>
>> The issue was identified by a tool developed by our research group.
>> The tool combines static analysis with LLM-based analysis to identify
>> potential bugs in Linux kernel drivers.
>>
>> These issues were identified through analysis only and have not been
>> triggered or reproduced at runtime. Therefore, we do not have runtime
>> symptoms or corresponding kernel logs to report.
>>
>> Best regards,
>> Haocheng, Yihe
>
> Please hold off on applying this patch for now. I need to properly reprod=
uce
> and verify the issue before resending it.

I rolled a quick test using scapy and ovs-dpctl.py listening and was
able to upcall a code=3D1 packet, but on my system I wasn't able to get
any kind of primed stack bytes back.  Maybe that's the same issue you're
running into.  I'll spend time tomorrow looking over the patch again.

> Sorry for the inconvenience.
> _______________________________________________
> dev mailing list
> dev@openvswitch.org
> https://mail.openvswitch.org/mailman/listinfo/ovs-dev

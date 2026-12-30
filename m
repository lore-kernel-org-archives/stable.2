Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616683;
	b=AFdjCMaakJWxxmB74K2x4WksqH95K6P18x/3yYfPbF6FWCenr7ohiym7ADj7ezgjeWt+
	 Nd/c9y8oQepS/oWR5yHnIueHWGlZ37N2JvfIjFsuMlkzbW6Uv6n0Yn7ul5gx9v6ANpR2F
	 LcCWlrkL2/PbAQ1V/TJXmgpR0d4nlxkWCXoZGHosVjtMiPvjoVPhuyQEHs6r4BwIGFvh2
	 pajaT5cC8S/A62O3K39ldCk5MNbPCpV4Z9ayP0ud6JB622w9XjmZWSCJShCSdMY23EeMG
	 TXOi88mSn8o28xuz66uQeiUuVoH1SImQYUiv5Tfs/etgM/UuJI3f+IraKmxkJ+M28SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616683;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Arch-Chemical:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Envelope:
	 X-CM-Analysis:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer;
	bh=oFM/JctczCbPt9J1Cgh47ETTNF3AC3up6T2+blHoiss=;
	b=Dsv87BYssaLwJlpD9QcxjmEOaea4MOD0rY5CEgeao25v08xK0mZYlWXyP0Zx9SNOvOZW
	 xvjI+MowJcDzt1tofGs5Vcgl+bv1vBnNTzojnWgkDBIloxM2rRGOLzSmK9t+RnCKRr+Ne
	 zOw2cSteuKCYhRYlL3WvTnhzN9yR95uaYJy3ZZszwDLMdM2gAmwhV1yQF5MBGMaZniJCV
	 TG0AWMDCr3/4oKAU4sf+KScYnvLdXCfSmT4yhM8uQXszxHcJMOwOleseIhyH3aZaMSSiu
	 nHHzT5Dxg/Z4jC9uwRRJoZc3s1mcO7isDI+3Ya7CtVc9d7MYW161JzV32rglr18LZcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ioarx.com;
	spf=pass smtp.mailfrom=ioarx.com;
	dkim=pass header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=ESZe0h8z;
	arc=none smtp.remote-ip=23.83.223.161
Received: from seahorse.cherry.relay.mailchannels.net (seahorse.cherry.relay.mailchannels.net [23.83.223.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBAD606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBAD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ioarx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ioarx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ioarx.com header.i=@ioarx.com header.a=rsa-sha256 header.s=hostingermail-a header.b=ESZe0h8z
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 3D5F07A1B45
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:44:36 +0000 (UTC)
Received: from fir1.relay.mail.hostinger.com (100-104-255-116.trex-nlb.outbound.svc.cluster.local [100.104.255.116])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id B46227A18AF
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:44:30 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|security@ioarx.com
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostingeremail|x-authuser|security@ioarx.com
X-MailChannels-Auth-Id: hostingeremail
X-Arch-Chemical: 707cf76000a1424b_1798616676146_1422501910
X-MC-Loop-Signature: 1798616676146:2217350967
X-MC-Ingress-Time: 1798616676146
Received: from fir1.relay.mail.hostinger.com (fir1.relay.mail.hostinger.com
 [148.222.54.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.104.255.116 (trex/8.0.2);
	Wed, 30 Dec 2026 07:44:36 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50Ijoic3RhYmxlQHZnZXIua2VybmVsLm9yZyIsInRlbmF
	udCI6InNlY3VyaXR5PWlvYXJ4LmNvbSIsInhfY3VzdG9tZXIiOiJzZWN1cml0eUBpb2FyeC5jb2
	0ifQ==
X-Hostinger-Mail-Id: d7cd33f3042411f2b99dbc24118fd0c1
Received: from smtp.hostinger.com (199.7.159.10)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id d7cd33f3042411f2b99dbc24118fd0c1 for <stable@vger.kernel.org>;
  Wed, 30 Dec 2026 07:44:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ioarx.com; s=hostingermail-a;
	t=1798616668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=oFM/JctczCbPt9J1Cgh47ETTNF3AC3up6T2+blHoiss=;
	b=ESZe0h8zNfc0fVkES4vRCLYkv+2Plawiosb6dd9SCOyIc0vRQlRlF6+9QcidDIxcMMvuMG
	r+BwwbkSkMQZ2+Ntf8iQQS+sYokHF4BF+IndpmIOS7lc5XVNkX8aJjPslXvW0FqdCv7LfK
	wWHts05jy4GWRqeX+XDJyhwzDFASNN/DXiz8Uk+OoMmA/ZxMjj/KZRfBvK9xJz4ZsSG9IZ
	w+EDUVroSOf10u6UIim+44Tv+ynw50eU5TqaPYe2e8HOK3sX3iIa7pb7fLc/SCST3fp5+f
	0ZuR+5EyqnCF1L6na0AMUfeYwcnDLXE97Z++odG5xf+OCX/hkIdvoKD8PIdESA==
X-AuthUser: security@ioarx.com
X-CM-Envelope: MS4xfFKsjnE45rr+4wdok4SBYAm4ei4om+L1bgeYCuYT7Twu68EQZ69MiLhId6oncmGQWT/jEgEJKmXAvgdulbzSxUWp27/mQ9nC0d7BAnHx5XyjbiLtVN+M kOtp9wRjT7oxT+dlsVXN4kUZLzbPJeED/KX0WGkNCwjJown0MrecJnEgTS6c4UmQZVj9ZSk60pQEeebb6Ro32ugsoO4pM7DCeqeizLWWXbCZeA3rW4rTFxEf OtBnd71Gab36SXH6nRMRlyzpIY9LtnAkTMn9wT+L+U29MxRVNLHjUdJINW/2Vxw2TSSCPj8wkM6a+omBYqhbPU+1mEnpTDWnN1lFEYDmPIlQePv1+PxaIFr6 vzVDZBqi2V7I+50DMFOt2iNOL8CXOcMRTMnNqLbROEKuAwmsiidKmKmBD0kmfn/28k9ltzj1
X-CM-Analysis: v=2.4 cv=CoDtcW4D c=1 sm=1 tr=0 ts=6b34b65c a=phks/8s7zT2b4HuHhrqWZw==:117 a=phks/8s7zT2b4HuHhrqWZw==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=YyWad-C4AAAA:8 a=ZLGELXoPAAAA:8 a=G8HsNcpH9wickQqY0Y0A:9 a=CjuIK1q_8ugA:10 a=zY0JdQc1-4EAyPf5TuXT:22 a=axF2gdSAH91XkHQ5xmYM:22 a=CFiPc5v16LZhaT-MVE1c:22
Received: from smtpclient.apple ([199.7.159.10])
	by smtp.hostinger.com with ESMTPSA
	id hRIyElq2NGsPORsAuhox3Q
	(envelope-from <security@ioarx.com>); Wed, 30 Dec 2026 07:44:26 +0000
From: Ali Mohammadi Ruzbahani <security@ioarx.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: nf_tables: request to backport 1e3b9e1c77fe series to 6.18.y
Message-Id: <712EFB88-68B5-4B4C-B026-3DCA84C4B9E8@ioarx.com>
Date: Wed, 30 Dec 2026 01:44:12 -0600
Cc: phil@nwl.cc,
 netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org,
 hadis.karimipour@ucalgary.ca,
 ali@ruzbahani.com
To: pablo@netfilter.org,
 fw@strlen.de,
 stable@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Pablo, Florian, and stable maintainers,

Could you please consider backporting upstream commit 1e3b9e1c77fe =
("netfilter: nf_tables: call set ops .commit when building new ruleset =
blob") and its related commits to Linux 6.18.y?

While testing frequent nftables ruleset updates at IOArx Inc., we =
independently reproduced the interval set regression previously reported =
by Adam Tulinius on July 28, 2026 (Message-ID =
<589d243b-3d88-4138-9786-1bbb4347e79d@app.fastmail.com>).
On unmodified Linux 6.18.71, newly installed rules can briefly observe =
an empty interval set during a ruleset update. In our tests, this =
resulted in packet verdicts inconsistent with both the previous and the =
updated rulesets.

We tested the following five upstream commits together, in the order =
listed below.
- b343ededb3f9 ("netfilter: nf_tables: move set_update_list to nftables =
per-netns")
- 1e3b9e1c77fe ("netfilter: nf_tables: call set ops .commit when =
building new ruleset blob")
- 132a02beb46f ("netfilter: nf_tables: set on dead bit when performing =
early element removal")
- fc04229727d8 ("netfilter: nf_tables: remove leftover set_update_list")
- 86b6471e690c ("netfilter: nft_set_rbtree: skip transaction elements =
during GC")

All five commits applied to 6.18.71 with line offsets only and compiled =
without warnings on x86_64 using GCC 15.2.0. We tested the original and =
patched kernels using the same kernel configuration in a QEMU/KVM guest =
with four vCPUs.
Across two runs of our address-only test on the original kernel, we =
observed 127 unexpected drops out of 40,000 allowed datagrams and 127 =
unexpected passes out of 40,000 datagrams that should have been dropped.

With the five commits applied, we observed no incorrect verdicts across =
three comparable runs, covering 60,000 datagrams per case. The =
additional test variants also showed no incorrect verdicts on the =
patched kernel. We observed no incorrect verdicts in our tests on Linux =
7.4 either.

We tested the commits as a series and did not evaluate them =
individually. We have not run KASAN, lockdep, or the netfilter =
selftests.

A reproducer and detailed test results are available privately. We would =
be happy to test a backport prepared by the maintainers and provide a =
Tested-by tag following successful validation.

Thank you for your time and consideration.

Kind regards,
Ali Mohammadi Ruzbahani
Chief Technology Officer
IOArx Inc. | Calgary, Canada
https://ioarx.com=

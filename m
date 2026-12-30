Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.248.110.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649415;
	b=UNNoeM3O6Q12BlP8kghuQa5Xo7HJmyHK5LqaEcVQlSwX4F7N93YU62SJ9b6Qnjnht93+
	 3vQEdCf5kit+keLI5+tV3BjvPap6+C8NZstLRv7tSynqCCVCKsP0ikVY0WBBeZx67Crvw
	 cwW0alK3Bm9Hjvp2nt821qaFcXlTP+b4ys3blt9DSHED3c+t3dPzm7l/9ORz4OEgCDcT1
	 3ypBWlhE34cXZc30/TCqTzvdpRwm0dBVpzQO9iTkvysVXshp4DV2KCFIu8Dgbp9aMcWUt
	 XPhUEGz5rsN/GDMp6gNzRqRy4dE1iowwDYvDapP3t4NhVm0jnvVaiFRFdwGacIR6CVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649415;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=co8KNC/QYNYHlzWyq26IhxrW9hs3iIcG2a1CNdIXMps=;
	b=rQQDnuRdx5WP3b5nu3KdwIZ8B39TGBphkNa4eKDo+EDY5IsvASPsc4fQ4wqw5d0rpfvo
	 sgR1QB55vygPav/MINnq13rHsHt+9a7Etkzfg5CMFEI+eanrb9/zXWBNYgm7UxbGQ+uU2
	 Rn9fEurKE9rVZ2reOZTq4jREUCzBiJspzzw2d7LJkp32jfjwBpUGOUj9mwIp4GPNAEhb2
	 QkpULfzycy37kU4dvRGjONyG/Lwfdlie9RFyxcO6QTfrM3WZ09+Fclc8Vr1QiM0oagZRW
	 4/BLMYbFGyeU948z55Q7ochYR80McMRVQKL4gNIhgvc1z1HFAgayPFV/k4kA8DiZ57Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.co.uk;
	spf=pass smtp.mailfrom=yahoo.co.uk;
	dkim=pass header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=Fmlnehe1;
	arc=none smtp.remote-ip=87.248.110.83
Received: from sonic302-20.consmr.mail.ir2.yahoo.com (sonic302-20.consmr.mail.ir2.yahoo.com [87.248.110.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA5A606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=Fmlnehe1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s2048;
 t=1798649412; bh=co8KNC/QYNYHlzWyq26IhxrW9hs3iIcG2a1CNdIXMps=;
 h=Content-Type:Subject:From:In-Reply-To:Date:Cc:References:To:From:Subject:Reply-To:Content-Type;
 b=Fmlnehe1OQpiQwW8TlJD3Hwjhm8x6UCZq73n36Vc4Q6Z3CzY7zmKFVgEpfn/h+npvvG9UecqvS3
 soEeVeBQoATEhAmzrNes4QwJlqmTaEQdOrwB3ieeIPkF+JGyjAkAeFH0NpXwzs7ctqrC8P+n5CQTA
 modtLkXBY3bUf3wp3pBTeJrtN5H7gcQ2WUz+XwgM2MPL7WMAeh/VKLUNUvVGoJrUJFDnDfiDd+7cA
 8AKU/rF5MKKNGoNQAxnOPWdLvAUfoiDTs1B//I1hjhoFgcGI8YyHAf0xnPnBv+qVPImJXyZ0BjfP3
 krgm0jBhLt895tBiR09idXZwU8MF72B7XN9Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798649412; bh=QaLkS/YloDtVUkAhCBYTjiR3IPJEeGIZTWreatTEg+7=;
 h=X-Sonic-MF:Subject:From:Date:To:From:Subject; b=UbK5gBD0I3xpUH3gYtMBDTZ2iX3
 Z9pu0Wr+/74NPIwcLSluKn/WVHvKYepA8qInmecQyq7c/4EyBQ6Ku+OvCJiHFQiAcxV6p12U9wH7T
 u+rItO1lgBMcyWI4SMWX/Vkae8LWafvC+LGvjyx4nL7F1BGyYxFEzxC4Qq3uRuICI1oJWyDAAG8YT
 gg/GDuAzbeJL9fd/eFcj9jv8ow2Dwa1ditllbTTmpNdw21+faoOgWB0WH4m1lIpIWOvG9WZ83TsH6
 +uNiMXYbiSLXKN+yYLdipOj7h8AKb6hWxbtl7v2WFgMhASsnFIyRgNn7sOxDV9y/4ux8BgDaqM4CC
 xKfIzZQ==
X-YMail-OSG: 85qNw.kVM1nEOotd4MVRbMkpW6OASETKF6pF_A.6sPNLNSxInwXYuKOYFSfVzIg
 tKCsU03MQBGXE6qZL.d8WlQ.ObKkBkBWI8Dct0bpw1eMGPnvh_yGTX8ri2SPVs81kenCA4sl.aJI
 8CAhEJLOLL73vIRUgvid8ZN53gdZK3y6K8gQSRERvPilwQFOX2RdleMcVlsXyknBEmDUQsna7rmt
 xFLCkpKgk_GhpntULpLHXCc1d0MuVlGELpWYFuli.oZueEOu8tOYy.S4OWUaKsxkb8QVBpYVvqeM
 1tl_kB0zFYNxTRlrODrHM9fHFbipsSv51UBpt.iI6BnYs2WoQFsFAc3HvqXYMaKewyK_tvZ2R1RW
 prkFzXqk0ymStT9jYEaAXtcZ3Iaz.Xdfv2YjAGbI91Y94h2n5PhZMogUB14p0jz4hceNPPUWY4XL
 UQ18okkd3PSL4R_eVjwZPxMMGp6x_.5NOWhYhP6irNu93QdoHAQaraq4Va9SobsA0PHyHeOfE4VG
 oENVmBqkBOT3sR2aPHVyWABks6_dsV7MtyhoYqfaJpWmkCEFFH96aktfcABa7gqMJfzH7tTzZYGU
 Z_0o75b0F3zj0VP9fed8bcZ3XkpMMi.y6nvxzyhuxYBYpwx70FERThSymDyKRZ80katPvPLZahp_
 EEJehbAnoB5F6kGdJB0NfAfMJGIctzJM3Y2FRyluPlEBEQgyxyAsa_SwsYQbjCRw24vMbsPUA95g
 WcuJq.b3brwbydqzSm8e7zJm5C8WYWYLuMO5zUF8l3gynBKYAIYxqQN3vgBWnGijUoEp7PFjp1MO
 RzRdCNNK6G8O3YYHu6hDP1bfjwWSG.iezp1OaRcGvdYrRdgigYMVr7SnpW465SQ0CoMptt_TT2Zz
 P4QEj2bYTsHSK1nTPZeCcMaS5.HvWVQ63NKBfcaRj11lYnlNhk80SZg32aGmdVpOVw67WMZ6me2Q
 uYw0XwUmrLylr8IHdrSD1y0.IkpeCRW.rSLUMhhLSrIqRHgHWsRdk5Sn_3XfT59E87gyPxjM2K1D
 QSyliZuOxiwgbVwa2SUFqU0NvrwFtECtIaclKtZIYae5eoOusIwWL9repOAlgO4hPW5b0I441e_p
 jd3EIP59CoM.qf9h99cVtQ6uQuOFQL0dqx1E9kaZfdb.u6z0IjOtT7uJI87pOZvu1_G0HWAE67q9
 d6yny5BWZK9urvZA5vsI15BY.a6ZDWi5gLppmR0v6Y7sRSvAPaIXOyIdP_Edge3C0YZgAwUO1F2g
 u66tSTcqpdimaNxI27RSCJL82oVbrjyuv_vupeABEEMOGzh0EOTkoR_Qx50Iz4Ycta2H5ez2G84_
 g8sWwqqzgPxYAh6J8Tk.bO0wwmlEWp7FhgjfgWXuCthCoeU18QDdfB3qz5E2JyWnBogh7GhswHes
 k5osenocXaX6YmbLLpqgSPKZtJ8LvKHSs8e9ftJpTaiOti9JQnvq1qM9CCAKwmZZ6dv4JjwXI3Hr
 8yN.N6Fh5Akirtv6aGPGO4PxQLmfMtn5rPCMIqOQveCmVlipOFrRAHedU39rg6NV.aQOoUSaaZ1h
 mzcFVvenruXDrJj9T4Dah.JQEKbGRuQ_6F1fmJQ1iRilglDdZQQp5rnVpmq.OxsewQgnqTRXB9Dn
 pAp4cD_5Dw9gBKPA1J4RC4QS8NTRkbbt1obMgwH583fv5YAD2TkLd0nYpaqc5vLOJ0Bn66DUAGY1
 EzU.HaE0GQOy50Vmtwvf.8wxDw4G.MiOOr3qfE3R1XlVFF2VpbYtaVIArNXu5OxbJK7r20ZPKm4P
 8_X2CGOZWPf34kBtWaGUBdNpQOb2UAk.jUiycWqgHM4wQstFEfhZJ4avkxFpuncGu9TYAdc2OEnB
 2hlWb.KN2JJZaBqZYs7toyFqSzlUtCPmwqkpJoB0AWL68GZQCIxF61OgK5Y5jvZtt0GF7PjRGu7y
 sPT6Din9DB2e1S84jZ2KlutlvkAg6vkD1IiTxSIq6KC7iCUlw3NYhkdmFY1mMzMrMsvAsTPe0rI7
 YiUn3.0WWK6B70CN4cel7SVMa4dOZxa2MxknGlSvrwr2LBdcaz0A06uh1blTMHKzZJcRUSO4Gh.K
 ZC6WSANyBSVR2iDTkPmZUe7i6sWKwECwU2Wk2RbXVOWZxgvxSQE5NR5lZ3lIdxxkQMt0ksIYVvt_
 _k6pfEA559emImE0gt89_tYzG4MhC8_gitTDayPuBDuZvZ48wwXi2HpfK1VtkFQH1cCJc4X6M3j9
 2IHzUPyFkykKeeshp6pd1mI3mZGLuxG0q6XpzYzPGS.7g1UVyHm2aHHAkYtview0wHvukucK8Ekd
 FkBTXR5TsHBuYwjspBtkZ
X-Sonic-MF: <robbie_cox@yahoo.co.uk>
X-Sonic-ID: e786fa9a-268f-46e8-9a61-0d9736f80d2b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ir2.yahoo.com with HTTP; Wed, 30 Dec 2026 16:50:12 +0000
Received: by hermes--production-ir2-7c4859dc89-622bg (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0cdce3c8fcc50a5919bce6f57e96db25;
          Wed, 30 Dec 2026 16:50:09 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH net] r8169: advertise 1000/Half again to fix
 RTL8168b/8111b
From: Rob Cox <robbie_cox@yahoo.co.uk>
In-Reply-To: <5e34f759-9543-4ab5-a70d-e3ae9ef9bb88@lunn.ch>
Date: Wed, 30 Dec 2026 16:49:58 +0000
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
 nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Javen Xu <javen_xu@realsil.com.cn>,
 netdev@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <CF63BA2B-9ED7-4237-AAA6-99468855288E@yahoo.co.uk>
References: <20261230004233.90095-1-robbie_cox.ref@yahoo.co.uk>
 <20261230004233.90095-1-robbie_cox@yahoo.co.uk>
 <5e34f759-9543-4ab5-a70d-e3ae9ef9bb88@lunn.ch>
To: Andrew Lunn <andrew@lunn.ch>
X-Mailer: Apple Mail (2.3864.700.51.1.4)

> So it is the PHY which is FUBAR?
I think so, yes. It links at 1000/Full either way, but only receives =
data when 1000/Half is advertised too. I only have this one card though, =
so I can't say if an RTL8211B behind a different MAC does the same.

> This should be fixed in the PHY driver. Please modify the config_aneg
> method to OR in half duplex mode.

Ok, thanks. I've added a config_aneg for the RTL8211B and dropped the =
r8169 change, and it works on my card. I'll send a v2 tomorrow.

Rob


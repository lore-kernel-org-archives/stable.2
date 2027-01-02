Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897314;
	b=gEm+0Yhdilv5TCNRy5HObqSkzE2izbQonaxMydjbanOeZV2At6j/zpG+V6aURxR/OooA
	 +Injsf1lDCA9JH/5iKZNS82uV6aGK8pTBEqcXB+I9IXfiLH9xPcBl1IZDApoovF9+AgPl
	 zfRqz91t0mx1xxwuF6j3Wj0sOpAmxOIYOD/vbXjxzqcSyyYrgN4wy8t8+c7hqG7dfLbDG
	 wazBgt1EqdfIoiU0+kLkfqDaA0IIRWHWRt1DztSTYl6OHY4wHn1bRDLZujrquRUTreysr
	 s6EEkDY7uhnVlUlN32vm9InRnql8fN1ersm/qIQ8z5kOJAq6i6ycPzJj3qEHZZk4AKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897314;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qz3+r0HNTNOc+W5Dg6rZG2CmUo1V6p4abmPhHFCfO+s=;
	b=oNNSmJqvzTaVxLa/phY9M806oqnFb5ehRxhW5bUd80ReOQcgRLiI4u5nvlhhxr+Lym+Z
	 2K4yw76QZDW1KSCQ5q/8QWb3IRvCzyfMI9EUMtQzg2CRs8+Y39i1ud+hRRGiL+Jq0Ra7h
	 kS1cwlQm77h2em1gTRrmvjq/8QOAP/dyXuon6qp4GujHLsUoQbYK7kA9c4AHQL7RSCnrT
	 KVDgS/uIWpabtC0WY9qwx6kO2s21TLy0Wnlb3AM5jn3XPl/VCrft2JVITfYOWKioQvoRh
	 1W+ffTyttOOuF54IHW+lf3gN+oT3dlcIaprEvTbf0uq/CWNWkxjeG3hRdUHjROWYnLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=15AwFFx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8537606A31F;
	Sat,  2 Jan 2027 13:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=15AwFFx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8E81F000C4;
	Sat,  2 Jan 2027 13:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798897314;
	bh=qz3+r0HNTNOc+W5Dg6rZG2CmUo1V6p4abmPhHFCfO+s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=15AwFFx5+Le2O2QJ0YCvmBFCeAkzTDWQLx85MYSS4lDaID1qXXh6XwBQIaIlTh5G8
	 23fIc2/T7ZcTzHoyMp1pb3YUAjmhyVmCmEe460dccF8LP2VluZffN3K+h/IVirRc/4
	 73yqtYECd/0R5kNz+VK1Uluh2k/+6payRlid5EP0=
Date: Sat, 2 Jan 2027 09:16:52 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Daniel Owens <dowens@arescorporation.com>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>
Subject: Re: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Message-ID: <2027010221-uncapped-battering-cea9@gregkh>
References: <PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>

On Sat, Jan 02, 2027 at 07:28:50AM +0000, Daniel Owens wrote:
> Subject: [PATCH 6.1-6.18] caif: fix stack buffer overflow in cfctrl_link_setup()

Why is this here?

> 
> cfctrl_link_setup() copies the remote modem's variable-length RFM
> volume string into the 20-byte linkparam.u.rfm.volume stack field
> with a loop that stops only on a NUL byte or packet exhaustion, with
> no comparison against the destination's own size anywhere in the
> loop.  A malicious or malfunctioning modem can send a LINK_SETUP
> request of service type CFCTRL_SRV_RFM with a long, unterminated
> volume field, making the loop write past the end of linkparam and
> into the rest of cfctrl_link_setup()'s own stack frame.
> 
> The adjacent CFCTRL_SRV_UTIL case copies its own analogous name[16]
> field with an explicit bound against UTILITY_NAME_LENGTH and a
> caif_assert() tying that bound to the field's real size, so the
> missing bound in the RFM case is a specific gap in that branch, not
> a general limitation of how this function copies variable-length
> fields.
> 
> Bound the RFM copy the same way.  Precompute cp_end as a pointer to
> the last writable byte of volume and add 'cp < cp_end' to the loop
> condition, so at most 19 bytes are stored and the existing
> unconditional '*cp = \0' terminator always lands inside the array.
> This leaves the behaviour for any volume of up to 19 characters
> unchanged, and bounds what an oversized, unterminated field from the
> peer can write at the field's own real capacity.

What is the git id of this in Linus's tree?


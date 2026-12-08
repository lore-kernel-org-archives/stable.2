Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713112;
	b=le6cIkncNBPAKnu1sxSkZ/8mqdMRNcLxWdASMaD/Rv59nWZ9NUwqPm4BCGwe4WnxO/1G
	 ZP9N1FOLbdjWnm6jmh2gTieHS7DmYV87VkniIY7wEB8XUGcXpE7XMy0cfWb/BTxO9vzdX
	 wAccM5AZQNk0sLymmI3qusIt/opl5mFN4tKDVjlYDvL8bDgrrQCFriHlds5BlRpDydrWI
	 kpwtGJoKx1Ks4GF63cAYkdwrHEX5g8yvk39DgXPJoLHmOjUJXIMRZG8GUPsVkMZEcRCvi
	 TIHQprxcs5UmAJtYvqaV9/fnlJFckzg0T9keIrWbiDwMbQuEfHAQyIJ5j45XBaifCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713112;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=whYEDvbGNnwlcl+mURAR/bcaDBZ7cvO5E9eKzLFOQp4=;
	b=WbnICX/s6LRyxkaq+3w2j0x+STt5cRuvSR/rYdWYcLHzB0KXHM3TG8iGm+gzfOSnju6N
	 OI+k34voJPQHgyW28a2e3GSRonrb8RuUsMAAvmQv7HcbybH2Z4NuvL4XZI7AX7oeaUmCe
	 hMvV9dhoLYgnYM6vO3T6hJFVr9R5jGv2IR2e8vdolsc75E4balXS7D7auS2bcTttl9xVw
	 Fg8PdRU961iLLGZ3aSDqg9y3T5iWeuF4JJiKqx90M8jP7B+0wCxI6lv/ght6xe9SnTSqo
	 EyChjkfX8/OJ2a/+wbPS2D2FfaaAnwWNgzSkvpJm/Bv50JPcg+UBibZR2ksJvuPrskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq4ZclYS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACF6606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq4ZclYS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2991F0092B
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796713112;
	bh=whYEDvbGNnwlcl+mURAR/bcaDBZ7cvO5E9eKzLFOQp4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jq4ZclYSWDpR6z/XOOt+aFFqx/nU54/eXwnFMMwZbmImutlGU6NwNkC6+os0MVlcn
	 rjE2CmUUXl/0RZKac0UWQ2gltocbaIVZ3P4c1FlZMUbPX7xCiK0jDpX+R9MqhUYCFM
	 o41L6T8n4Aq2pwhVY6ENnBZe2GhXb1nNjyel01DQW5ZH8yG/cDYeVwlfP66ec+7yn4
	 oUhLipKJ82hoGV28png9kOoENtBJfTUVGAHSlDL28wkEcDy+8y8MMvYr/8JNW8PgfO
	 cVtT8cJ9CnhmRQwlTpuSONHKBp1KMqFg4ImN7uv+ILhXd0LhIeZeepyNc5c+w0Aodd
	 EQKjCzpVCBI+Q==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id DD9F5198003A;
	Tue,  8 Dec 2026 01:58:29 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 01:58:29 -0500
X-ME-Sender: <xms:lKoXazFjSSa6gq6ogJGEQ72eURVhee-dJNq2k5Bou4MT5YtHEs21rw>
    <xme:lKoXa7IVGAdFx7eCXWdgdFBKdfc30Bw8psViauiLveMoEqsUKIqpn7lZrkYXfPBoN
    p46Q8SRVcfwewmr7XQrtxjWHY9LFWayiL9wdFZhx-ruy6XH4N4YlVf1>
X-ME-Proxy-Cause: dmFkZTEO0N6jjjx3G+kgTmBXJkPk0brMg2jlpn34YSdiqVj/mlDzQ25bkPe25mchYiLypY
    j2FqciX328WARiL98DVNXyw6QEvGdBf2NfokYdVj0uJcfP+CAV3j5Mbi424PUwVE4php9W
    Cm39bxeE5BXI31aPXeL9pvoBe/CEU1pLAYqVr3m6qp8Bn9hRpo+7V0/Rou5ZWOl6Cex9wD
    kJy4iYJHb241PMifDubHKp8I7+5m1LdzGrFLEjwn0O/ASVUVLTuqybIBCu+nTFUN+TF005
    eQBV0okRXS+OLI8Goe4aeieCIuVh4BNt9Vn356qrHrGIrb9amQmjFTD7o69773AaDas/X0
    uxWfgQQulw1xK5jwn+z/2uorAQbHjTvIiz70HE3k1N7Mbt1jg2YViG7gsV/dgWHgonCIlP
    ghhyLQRwrqIE4Dg4Q8G1+JsG2y1lbbU7j3rNiFIcbt9SxrsIwUKlzz2PvDtLY9G7UYr7cD
    YeVUH068Wl7j/nOs9M1q8DbDo/nPcbWVMpm4y+sJmrdI6WCsuOZAqjptJb1chVhRLx19LK
    H2t8cgSaFZorjaLDIow5KbJuzs+TXv4jbKzuSSqqnIZmnzVFOqoT0U9ftO8KfMjsGD6svN
    Z/7ul49/3m/3IEAWfMP3oEUuNysl1A9GHFwJvzLgyxooRCMlVXGbdgEcGB7w
X-ME-Proxy: <xmx:laoXa5z45pi5Vg8TDn2g1sZ_szhgCMSoU8gbFiqs7LRg0CXiktiesA>
    <xmx:laoXa3NLXj2a-MwxG5AXSS0_WSFOOCC3Na8VRwFW2fM7EAuQ6lisRA>
    <xmx:laoXa67vuQoYsw-IGXLghomULGpPUYDQ4v-cbpSakW2FQXusqeWuDA>
    <xmx:laoXa4NMgRQ7ByQqUWNKQY90WxNArMCFhq_d35Og9xQjWUZF2ogwLQ>
    <xmx:laoXa4n4I-QkrplsWqSlBXER1rXTJrag2eRJRJ1qO8ETierorYIZVaAX>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C44C8F80096; Tue,  8 Dec 2026 01:58:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 07:58:09 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org
Message-Id: <c719429b-0449-452b-96be-0871ca7cc86b@app.fastmail.com>
In-Reply-To: <2026120829-crowd-starving-e247@gregkh>
References: <8d53eecb-7ca4-45e5-aa7b-9a9c5d4e3cd8@app.fastmail.com>
 <2026120829-crowd-starving-e247@gregkh>
Subject: Re: missing backports for 6.12.y
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, 8 Dec 2026, at 01:46, Greg KH wrote:
> On Mon, Dec 07, 2026 at 02:46:23PM +0100, Ard Biesheuvel wrote:
>> The following patches were backported all the way back to 5.10.y but were
>> omitted from 6.12.y inadvertently. Please add them there as well.
>> 
>> aaf3ed0f4629 efi/libstub: Don't replace an existing LINUX_EFI_MEMRESERVE table
>
> This was missing, now queued up.
>

Thanks!

>> 4c86b5f3fa78 efi/libstub: arm64: Don't use the platform register x18
>
> This was in 6.12.118, so all should be ok.
>
> thanksm,
>
> greg k-h

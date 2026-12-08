Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743519;
	b=rOv3JCM00lzepqCboH8gakh7jTU/9VOxqvvn9eLTMb8UTYImnRB/g7F26ToEr7eek3sU
	 28gHuPX8WpSDz9M6qvHFbzT91UrSasADhgbsdAc6J/IdLrxdcIw5sW8O6aCLHgGh85+hY
	 E/4BLqN9hg7DtMV/9nTjvPx1H3lqQO2oFnUsNupVXuVdfnuyUSMl+1NYSWeIrdnofzBVx
	 ZMgS3gmmC/97DhbCtfBCX2MJEEIhsv0ruM1gXVJalse5ikOLRHtb9myKEut0GStbEs/NX
	 A4pBb/gAy+hqQoGnNbU7CEqZlAQssiOeESSczfbasbI/cdf5cx4ho4PaNpDRCTZbf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743519;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qurPK4UPbOlBcn94gKK699Lqr/JSl0piigSqK99AyVo=;
	b=wVQ6eCGDpKCb+KPwsRMJ237CeLaBiVKifU6hdA84xnx4zBl5LqwkC5ICVoQER39b9bTA
	 F5C7YlOdWbNV+dfsKf5sFyd58DBvqKVpv47K5P4KUEFfJkf66gWDiWVwxY7i+O16OyHlf
	 xJvyZ1psQbE4pO5gPcwk64PjgRbAsOG+cKYMxSieuslkhcN4f9imq9vJ27jBFua8KVVnd
	 U49isemmLjBHQH6MERTVpMLvQEjaNCuWAElRRuht12YsM7hVM9l98f8SVmXM0nM0B7VUS
	 Pz4/yiCjlOZCD4dlbfimU8/Spo/Qbi0TYOzTQpftm/lh0RhRTXcsakwu8W/H4pPf9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq49V+wX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D592F606A33A;
	Tue,  8 Dec 2026 15:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq49V+wX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4413C1F0092B;
	Tue,  8 Dec 2026 15:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743519;
	bh=qurPK4UPbOlBcn94gKK699Lqr/JSl0piigSqK99AyVo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gq49V+wXHUOUGu/ASowpDVD1qz9smyShShkeoTyZxsS+TZqKXrPunKRolhkQo8HvW
	 95CGpxYIVkdhPaIewDXcjlhL4P0aK9rk0sJmE7s+CqVBLZTuHl1GH9unTbixVXXbpv
	 argp6k4mmBM6WFy4XIiCWLju3wnDPdKT85Eh+lx7I/3ncHkCJCWwNMZD/32CvWk2Ie
	 3ndd4h7x14LTbI+DVt3ZDgrbgaghTVcAY4VvQwXFBcuH+mBPkB9j/dnr2Lp7SOQqaQ
	 nJWaVsiEpQLdNkAT2mjZh17sOlALUL2rTks2GbaSelbGLVnQ5Q5d93TTR1vNcV3Tut
	 qkKpRlIfxqj2g==
Message-ID: <396d1016-0367-402d-bfc3-c8e6a6dbbf88@kernel.org>
Date: Tue, 8 Dec 2026 16:25:15 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Anthony Pighin <anthony.pighin@nokia.com>,
 Madalin Bucur <madalin.bucur@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>,
 Camelia Alexandra Groza <camelia.groza@nxp.com>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 lkml <linux-kernel@vger.kernel.org>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
 <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
 <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 08/12/2026 à 16:12, Vladimir Oltean a écrit :
> On Tue, Dec 08, 2026 at 03:59:08PM +0100, Christophe Leroy (CS GROUP) wrote:
>> By the way, looking at all the discussion around this patch I understand
>> that it shall not be applied as is to soc/fsl tree, right ?
> 
> Yeah, the patch is wrong and should not be applied.
> 
>> Summary I get from b4 adds a Signed-off-by yourself which I think is
>> unrelated,
> 
> Yeah, this is because I pasted my own patch inline and b4 picked it up.
> I've been told not to do that before and attach them instead, but here I
> did it anyway because I was sure you wouldn't need to run 'b4' on it :)
> 
>> and I also noted you rejected the Tested-by: from Anthony, which
>> is also weird.
> 
> Yeah. In context, Anthony's Tested-by could have been understood as
> "I have a bug, and your patch fixes it", which is not proven to be true
> and will take a long time to tell.
> 
> Given the time frame given by Anthony to reproduce the original problem,
> what I can do is resubmit the bug fix anyway, without any claims that it
> fixes his original problem (just the problem that's written on the tin)
> and time will tell whether the two problems are one and the same.
> Anthony can resend his Tested-by tag on the change for what it is. OK?
> 
> Then there's the other issue I was working on due to which Madalin CCed
> me - QMan PFDR corruption - which is in the same state: I found a bug
> which fits the symptoms, but testing hasn't fully confirmed that with it
> applied, QMan PFDR corruption stops. I'll also bundle that up and wait
> for time to tell, OK?

Sure OK for both, for second one let me know if you think it is mature 
enough for v7.5 or if you want it in linux-next for v7.6

Christophe

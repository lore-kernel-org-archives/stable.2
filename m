Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954673;
	b=o7koo9eBhyLhE8U7m4fTkOrjQ5RtuvUQPKJW7PNPPQRwWWXFEBfzRVw7KCwAWo2AAqom
	 RGvD3v0pYyJRgBoF6KiM8GzTs1ZXNqoDu0MStl3mQTQGLQzQAhmM9cAMPiARk8KRKm2cx
	 Db1TUfkffpgiWSOfBbPnvqS+ECXO+4RaTkI7OiFhXXt1W0+qEjXGk92edtyV+z+B2+WVo
	 FilkS53L8Bt+7ztoAAgkzzqq1ulqM1qDYPl0g8kPP2ZMpAAZ11JkHlmMlkfr+pFVeCAtO
	 SI2m/X5WKJfrQ5xhqYe6iJziixPFKbly5KhlCbktEOJw8NU5DArmTnWXVqIjHt08T/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954673;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=42+GGNQh/EuvXfO9LqjqiS9kUeWJE7QiN6FjNTApyMQ=;
	b=xbB33R+MAisTAtdVtTyZmGNKSlOSxUtzM4R2otVzv/nre7b/Xanfx0ViG1bDUwgq8Jpo
	 u8tMQ2w0kUo8sXIn+P0cR8HJrs4R1XnTuwppL0YvjJGI1kXd+vwlzE/gnkzAY2El0UCw9
	 mcOInyPn4pqYoiwY4zDx1ZeotBs1rPPwWPcmzqyhOVgQQ54l41RXB8JJd/Ik0vh2BkWGO
	 cN3spsVtmdKL1QJwMpPbdL9XkAnJm5a1ts9p+g/M7XUaMWvKQOHK3ialSryiFccDQJyeN
	 Ce3KT9ioK8Xs6EwNIsteDJAwjv3m8j+JKbyFj+F90OcV25WDWKMuZL87y3RARIxOqFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uxcO4Nhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A83606A31C;
	Sun, 29 Nov 2026 12:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uxcO4Nhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FAEF1F000C1;
	Sun, 29 Nov 2026 12:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795954673;
	bh=42+GGNQh/EuvXfO9LqjqiS9kUeWJE7QiN6FjNTApyMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=uxcO4Nhjram0lVLvMUnbdj4BU5bhBZPtmx3OUm5aXPqoxeLrLSMToAwciW98r92gu
	 x/8FG2KWn+werqK91ObZ2X8F5Tk2gQDZYrUUuJEGgwWC4JUz2d6sowkhpYUnlxnC4C
	 Bw12VhHyhcGFpmSSKjvpBtHaR7vTs6ueR36sWAsM=
Date: Sun, 29 Nov 2026 13:17:49 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: "Kristian Otnes (kotnes)" <kotnes@cisco.com>
Cc: "brgl@kernel.org" <brgl@kernel.org>,
	"bibby.hsieh@mediatek.com" <bibby.hsieh@mediatek.com>,
	"das@emlogic.no" <das@emlogic.no>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"srini@kernel.org" <srini@kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] eeprom: at24: wait for write cycle before releasing
 runtime PM
Message-ID: <2026112959-enactment-catty-ef3b@gregkh>
References: <PH0PR11MB5807A1944E52A7E9DA0732E8C8412@PH0PR11MB5807.namprd11.prod.outlook.com>
 <2026112740-jackal-unchanged-f21c@gregkh>
 <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>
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
In-Reply-To: <PH0PR11MB5807381CED6D08AD6A2865F0C84F2@PH0PR11MB5807.namprd11.prod.outlook.com>

On Sun, Nov 29, 2026 at 10:14:00AM +0000, Kristian Otnes (kotnes) wrote:
> Hi Greg,
> 
> Greg wrote:
> > There is no context here :(
> 
> I apologize that my previous message lacked context and was poorly
> formatted.
> 
> I am referring to Daniel's email of 26 November 2026, with the subject
> "[PATCH] eeprom: at24: wait for write cycle before releasing runtime PM".
> 
> The patch reads the last written byte before releasing the runtime PM
> reference. This uses the driver's existing retry mechanism to wait for
> the EEPROM to respond.
> 
> My question is about the behavior and trade-off, rather than an
> objection to fixing the reported data-loss case.

Then please quote the email properly, don't expect us to be able to look
it up somehow.  Everything you need us to respond to should be in the
email itself.

Remember, some of us get 1000+ emails a day.

thanks,

greg k-h

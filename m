Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.128.210.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653442;
	b=wLzlpvcAHahLMycc0KSh7IWiAC9dA8au+yMaHcjuFnuzrkZN7f4ANvTJBGNBHr9G0f5o
	 nr2bjj+g/q4VjiUvXnTS+kIzs3Tkc2Umi7IbagUFF6bQhDPvYMrs+M4Ghttsn6rm9aEHt
	 UC92nZdceOaOtMFPsV1x09y6KUEMGiOiwqwaBvYBjehVHJt8fj/+ZzN7wpfuauJGEej8b
	 jeGadlyDnHQb3+1nl9MwPWOAWLIoGm4Uln4oK8To8mXffDhyZus53X0vz4yp56j1YWPdG
	 IXxG+05s5FY1N41o27BaSujMFoCGTK7T6g7kg2APe6vfKFTjxPVLubSUry/YEIin5bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653442;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y+80v/ro3a88awFS8I5Wx0PEwh01JT2ibe3x0Yv3Nqk=;
	b=Z9SbTE/8DIph3gV0Tq9VQ2wRLVZ6XBO42E4koaOtHZIflZlzExyVvcVqVClCG4x1by5b
	 iUYzQuKh77sZpIxtVJS+QtvEyt5R1CmJpNsCzzVBcweA3ipY9QGaZons1ml/uPRrFxJ54
	 zTBnDjVQF87OCn61GVi/Uir4DCHn5T6bafIKr3ry+lHky6ENL6hf5mBm6/5Yp0xEXkGKy
	 A87kRsezO1IAhSOvlvxH3kK2+DVgOCZbPMf3c8jLB6FTk2kgealPa8S3AbWaOLXeQFyz4
	 9pPKetUo9TziLvXAgXy+Rrwb5ZS0ZdahYOW1lGi0HboWYEGM2cqEeCswq33PUzQWMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=librecast.net;
	spf=pass smtp.mailfrom=librecast.net;
	dkim=pass header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b="cwV/G0Nk";
	arc=none smtp.remote-ip=185.128.210.58
Received: from bregans-0.gladserv.net (bregans-0.gladserv.net [185.128.210.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6953B606A31F;
	Wed, 30 Dec 2026 17:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6953B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=librecast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=librecast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=librecast.net header.i=@librecast.net header.a=rsa-sha256 header.s=2026110900 header.b=cwV/G0Nk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=librecast.net; s=2026110900; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Y+80v/ro3a88awFS8I5Wx0PEwh01JT2ibe3x0Yv3Nqk=; t=1798653439; x=1799517439; 
	b=cwV/G0NkCJ+XWnJ1622ksBD+cvq0sB7FF7h0sPHEHMJW6MKhEyZ6f2Kmof5+zj7A0dEuX6uMh5O
	O0CwEt6DGkMUROEdbc3Is/3zy+eFGSU7Vc9hxrnDE6YybFP+MOE6l4KCv+ZmiuKWxUtvYugKhCBy0
	lWziX21L6MJnfgiOEZgBPfB2XbfLqBuQW8bRRFrbZg0iubSdjuFD/4GmpBCxXiPWMvuXYPp8Juu7Z
	7zk5BB2eB4hyOMvGNH2qB8q60jCbOeXad/BM+gx6xNrNTb/Z8PRWFXX7G6nAusDOFAjm3BSArttlH
	0boOTJQ+qYfB4rQ5L14JeUREPA55hwi+bnjg==;
Date: Wed, 30 Dec 2026 17:54:57 +0000
From: Brett A C Sheffield <bacs@librecast.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	torvalds@linux-foundation.org, stable@vger.kernel.org, lwn@lwn.net,
	jslaby@suse.cz
Subject: Re: Linux 6.12.124
Message-ID: <azVFccdQ2HtE334I@auntie.librecast.net>
References: <2026123028-amusement-survey-0212@gregkh>
 <2026123052-passably-asleep-5e84@gregkh>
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
In-Reply-To: <2026123052-passably-asleep-5e84@gregkh>

On 2026-12-30 14:32, Greg Kroah-Hartman wrote:
> On Wed, Dec 30, 2026 at 02:19:27PM +0100, Greg Kroah-Hartman wrote:
> > I'm announcing the release of the 6.12.124 kernel.
> > 
> > All users of the 6.12 kernel series must upgrade.
> 
> Just a short note to explain why there was a "no -rc announcement"
> release for 6.1.y, 6.6.y, and 6.12.y....

FWIW all 3 test OK here.  Thought I'd better test given the changes to MLD2 ;-)

Enjoy what remains of your holidays.

Cheers,

Brett

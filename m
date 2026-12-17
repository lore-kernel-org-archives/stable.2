Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521625;
	b=mv2r70e2ccaoZW03yklyEreYclgQN5tmOhJOpXH2D+4cqWwL3GKvaMi4N3luZ25sEKbP
	 8oxogJJMHIlgxSyrZUvfT3zEOVKD5wfiQ3gLDmwLwZZ0ccK9HnvGRvypIDSvPAbRODIYN
	 4SecWzwRLi9RZGscpcg5oES6yXPbCND6B3/CTk87ReTXMkIs6ow2K9bfwBW/5/IlDOmUV
	 L+rL4NywZjH7SfHiRDaiepQhmWSPLzVnvhyc+Pl1wbSEjZvUBuzq9bpZdW0i//7c4bt4/
	 3ZG6W2UuVLgzoEbjmR6BLnoMuIavkVX+LecBNZaXBVdR5gkLI3mSIDUlWUe9d7RJp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KgdNhWtn8yFyjNjRH0zZ+nbb2YzqiKdw0TU/crJpBwU=;
	b=ACv8WeHVbFE9FraIPgvf6BQibycbTNtENzmNJicwFIJ/et5vTVTdZ9lKmg/d6t0z7QvS
	 69Ygu9fyfDP8BOyJDxonIXz5KiKJED8tmbkP1FGBbtequmEZj1NnMe/X3NRvUyrLaeWBn
	 N5D2n3gGT2mZ4c49sQT05dOxP90Y0RUk4Ano3C4qyUp7XTp7F0jP+1hHhtbkNI9jy9QVw
	 DarFZGBoI2z5YU2rhV9nnSjcWEED1xgMIoqHZ/eDx5CflroxlrWCI9cTQQwogxDzHvFdH
	 O+EWbUx4Cgfxdve1iw5Jm7WI++f66t8FxS39CZIt12R6OcK+n5Nnxtr3a8NPDyiFn+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueYPqPaB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8DE606A31D;
	Thu, 17 Dec 2026 15:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueYPqPaB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7D21F000DB;
	Thu, 17 Dec 2026 15:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797521624;
	bh=KgdNhWtn8yFyjNjRH0zZ+nbb2YzqiKdw0TU/crJpBwU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ueYPqPaBBDUDHd0OKF7QbUi0FTQAIbTa2Bkzy3r4oZTenHxksa56apdcrZOYqCJzQ
	 8yFZu7UR9CQfB0k8FKSabzAuqtpd3is3I3zep+CY/fS9pm/SjAL6pOiMldY+lrcika
	 s/I/j/ffLaLk1JTDW+JBHX6Mj5zbN/fMn2qi7OZQ=
Date: Thu, 17 Dec 2026 16:11:25 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before
 using them
Message-ID: <2026121708-cider-asleep-5ed5@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com>
 <2026121437-giddy-blinked-79c9@gregkh>
 <20261217140423.171408-1-vineet789thakran@gmail.com>
 <2026121711-reseller-clever-ee29@gregkh>
 <20261217150627.220364-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261217150627.220364-1-vineet789thakran@gmail.com>

On Thu, Dec 17, 2026 at 03:06:27PM +0000, Vineet Thakran wrote:
> On Thu, Dec 17, 2026 at 03:08:53PM +0100, Greg KH wrote:
> > I have no patch context here, sorry :(
> 
> Sorry, I trimmed too much. This is the code in question, from
> port0_show(). temp, button and port1 do the same:
> 
> 	buffer = kmalloc(8, GFP_KERNEL);
> 	if (!buffer)
> 		return 0;
> 
> 	retval = vendor_command(cytherm->udev, READ_PORT, 0, 0, buffer, 8);
> 	if (retval)
> 		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);
> 
> 	retval = buffer[1];
> 
> > If you don't have hardware for this, then why make this patch at all?
> 
> I found the bug by reading the code, and it does not depend on what the
> real device does: if the transfer fails or is too short, buffer[1] is
> printed without ever being written. I could reproduce that in QEMU with
> an emulated device.
> 
> > Worst case, you read a 0 value, right?
> 
> No, the buffer comes from kmalloc(), so unless init_on_alloc is enabled,
> it is a byte of old heap memory. With empty replies, port0 read 229 in
> one run and 25 in another.

Then fix this like we have other places, kzalloc() the buffer.

thanks,

greg k-h

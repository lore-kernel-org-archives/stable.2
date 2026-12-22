Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909823;
	b=GUaUUg1d6lYijFyIz05PEPzaimwwAjg6JOsrABFt5z/3uXTwd77L1Pt7H+nos0bhGBvU
	 JJAbCJ/MG92uIL4u4NmSHC0SRLYyJagrBXuLOrn6pjXESH0v6F8WjwZj+PxP1YOGPrflR
	 WNjTnpA5ERK5DuMDoGIBZ3YF16l8yKeCVhmmiUalZBMMsIqce7rt9vxMJY5eHadpJv2dD
	 8k0lyiABPlnrgkkEFpLIDrtnXzvmd4byX8Lk48VFEt7Tp6aujADiK5UduGQzZk3pDCMJJ
	 BdoiK+VztsHP29WzEw/lKVZfqr9Y7d9gVRID2AQiPioQAO4BVGV2dBtxBRQpRcduGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C3KshzfYwk/O4na2i+l1P0paqvFZmTU4eR93YIGS1g4=;
	b=yn2Kg0qsCs2RVqQXgkfBvS8wu+E3MCTkMcJYmM+3pNYkobE3KiP/QB2smY1AYeXMAJ7n
	 vzzPJS5hGobi8OLKzoWEudSe7GbIUqe/I8Mcx4PnxULKU+t1Mmsj3dFeCkiQX60bWrWJs
	 UMRNOmdwVlP3hWvVE/hUki0V8Klcahlw+fOrzrpgmE4G8RPL/WPtQOyQUpfIHxXDSb0D4
	 fkBx70NEI6nCFF5mxggxpF7GYpuA+KiTZkLPVsUP2YV9z+jvLLsNrEXK+rj8VxTgitElO
	 t3A+k/WYWJCoIy8An0BOF4EXKNpy3fJAm2TbCllh1p/Iw/ybQ2RrcY33N7bCD2Llfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=ig97droH;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717A1606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=ig97droH
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5608cc01925so4376571cf.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797909822; x=1798514622; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3KshzfYwk/O4na2i+l1P0paqvFZmTU4eR93YIGS1g4=;
        b=ig97droHalGo6aU9Q9/R8GpBw/adsCllx7yq7X3pjL7SHSAwpjg99sdk0EuYxXz2mZ
         KifEcvy5o6ZGzms5McaX11w/q1rLZlBbVRT2P7STiAdzO9xD/sd+GPUeQEkTV/aEKhaq
         GuMM8zWX6gd1CD3OIEjckC5HAQlGioiybg0eXq4Rc46ikpZly2FDakEDfosjqP38zCuN
         Wd0xsbgJ3HylccbZn2rQ94047HO7r+fvquCVcsbPy7BTfMWYG0EMMA7BogczmgTj4xk8
         GirlLvj9FlGqH8UzodLX8c5dhqU+bofNmEUqb4+Z2FQE9XILebngv+JzBj6G8t5q6pgn
         xTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909822; x=1798514622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3KshzfYwk/O4na2i+l1P0paqvFZmTU4eR93YIGS1g4=;
        b=A9TlAdRFg/ztpzjfjGkkNXPr8G9Yy8hM1tN6NdurNS0tG9ovv4YRcW3PgirshZ9uhN
         EsaCuqqt2mD2RMdf0Sws/dNXGRJbbSJjxpGJr/BU6j3rCCN0ybarUO1FwYuOQKJi6VFv
         32GTukqkj3UNp5uVcjSf9t6K1VF4vU9LdJ3qbG735zYwvZt+vIZnS5Lrz05uIiFuAKpB
         5aPMgD2DasDoIw/LM4481j5eUWWl8DJEeew/k53aqQdWe1LYow44mLsJ0UTg5M16O5fe
         eEFhx+gCFahJ1SCOLvbf8jOZ2ixZ/MUWZYECrROa9R3IxNulZGSSlQr7nXgvK60MuizY
         FUlQ==
X-Forwarded-Encrypted: i=1; AL+hErGXTRE3Qpio8YBAzTj+6VTgGBjTqF9w+fGetgkWkCSKFM48STGbnuF6VTZwHlG3592VItWT3cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uElkWZtouhniN3x0rsUzxj8akffq6CAVpCUM3m6OBdHQtuME+O6
	i7lrvi+SJzCDIsYKhC4xdWo84tR6T/t9MWIxkLTpwIU8uSE5ugjU+9k/P5kR7YvTBREGl+edyaM
	xAaamCA==
X-Gm-Gg: AZFdTZcO9VvBncwiVqpTCdIttxml4Va1K/PsFuUL88Xvv+3AOJmdjMpwEqPfeZHUsiI
	zaH0bJ79PwIbXtwvgNW1WGRNg5vOejS/a2fAdAjKyAB+bcnJyYJ++pNEyB6EiATUUaA7Dpi5rYS
	jumJEBlhX/HU9o9CmVBQfehKHA6db7fiWLDszMTsysSsCngS+dKDx2loZU8mgpeY8G0QsjMy5PE
	p2qySiWrAA1Ee0taz0NXPaviCO1ZMqFRhTA9Ow5Otk2Iu1Z9OOEpMOj/poeyILMbG8ufUkLQL+o
	rO1yR6PSPpcoDUhZMy520i94LDjrvHrF03ILYr2B3q3VTWute2xFxCmp4fS5hw6qXubxP0Frp/7
	vSOM+5u3TfT5fkDwfYrpXM9pyq15dI1IDGpgFGy9ytJXfrPBbcrqzUKnSZv1+hQE4sP1HKzJLuh
	JNprVCrTpTf9pORdZ9B79W/1/IaWBDhEzah3tjgeVy+mmZ4htvY4xrYgtpYGJ0QtKJF4BOmMDGU
	hpX0Jni+An8PrWHD1AtnRgk4YeF1f+eqQcSP6n/+cNe/c4b6SkCTgvIXX1BbVtkxxu8tIt9ocXm
	jUJWvGITeA62q7lUSFgb3FvIIkr1mOUyXHMn/c/AtmRy2UZWWcM=
X-Received: by 2002:ac8:5e47:0:b0:55f:cf8d:7d46 with SMTP id d75a77b69052e-5608f45b66emr16507661cf.37.1797909822312;
        Mon, 21 Dec 2026 19:23:42 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm63839406d6.9.2026.12.21.19.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:23:41 -0800 (PST)
Date: Mon, 21 Dec 2026 22:23:39 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Hafidh Musyafa <j5musyaf@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	stable@vger.kernel.org
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
Message-ID: <295df510-29c2-4021-a302-3985d14fcf63@rowland.harvard.edu>
References: <20261221104316.7654-1-j5musyaf@gmail.com>
 <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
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
In-Reply-To: <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>

On Tue, Dec 22, 2026 at 07:57:03AM +0700, Hafidh Musyafa wrote:
> > It's not clear why this should be solved with an unususal_devs entry,
> > given that the USB-SATA bridge works with some drives and not with
> > others.
> 
> Fair point, thanks for explaining. Since the problem only shows up with
> this particular drive, a quirk on the bridge isn't the right fix. I'll
> keep using usb-storage.quirks=13fd:3961:u locally, so please drop the
> patch.
> 
> If it would help to look into why plain READ(10) commands stall with
> this drive under UAS, I can capture a usbmon trace.

Sure, you can go ahead and do that.  I'm not very hopeful that it will 
show anything useful -- but you never know.

Alan Stern

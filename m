Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825277;
	b=HhhwbUtqEQQeiVFMcSbywtIieuPa4ajKjvy4uRlF53gZkCqtFSvqVE9q9lZKnc7Tfg5y
	 OID5Y4ak3T01jYYpwRy7nRkigqJpD0APj8typr6jtewg7LlbMQ/I3tt+b1gM7hv2H5pJa
	 5WrcrWjk8ZOS2G7Qxvi82cAJ9tSOYpbApZ1ay9HhO8Bz1DvdvBPnQRYQHIkZ/h0lKe9PR
	 K9beqMjhSvxhCuw1OMRHMnikielYitmiAicR/InveZ/7UydX764Q543anEgtbA5CP8152
	 1sh2wpqgnls4Vob1OPv3IhEx8NI4jNfbdCyKnnOvY+1FQv2XQMUgJmeXlPEHrXwzaEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825277;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sFKDv5AQ61tPfcayM4poou0VtoftKBrcMdcKQoa7RQ0=;
	b=f4gQ6ZpzbKhGoJNEuwmGTBGhZeDUFcZ6cL7Rqi+qyDsgBaVi3RKEK4QazeZScEY5ldA4
	 x1s3GcoPY449WFsZqlrtsqm88zNShaH6CtfWB6jR0Eyqc+JSh+n13CdydxGgzHFbZPgJw
	 JP7Y8jdAhBn+NLtjzd4ol5pjGRkFFKuIwyN6S3sIvzJi/w24M0ytp74KZUSfvfmF48DEp
	 S6OZNdEJ7fGDxodOrMUZ6aCh1IWsRxJVr+VqDeK43uixb0ElrEsa9kmOqwXFl+pAtlwqW
	 or6YS8dGcERux/zLyLEqsXd6+adLQgpnVwxETMsGC5Z4k5YSDohYdNKduOWZrhDIPEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bjWWOCGE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E127C606A334;
	Wed,  9 Dec 2026 14:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E127C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bjWWOCGE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 809B41476;
	Wed,  9 Dec 2026 06:07:53 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D61AB3F7B4;
	Wed,  9 Dec 2026 06:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796825276; bh=j0YOnN5kwU4jQfArExN04i6y1xr8JZpBvf425FT2VKA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bjWWOCGERS8NyD/fQC0e57vvgbicNjlNOiamaY2/SdOsZCtE70pvcTrTgH9ubE0og
	 SGe8zVnCGja4GNdfz6A6OCq5O4vFLrH92tVcfZJrnlaf70C3R39TPD3LT+52ZT0fo2
	 d5UycoV8JD7kwbXVAEUQ9A0mjGMas/T9Swaujtfw=
Date: Wed, 9 Dec 2026 14:07:44 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: jbuck2005@gmail.com
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] firmware: arm_scmi: sensors: Reject SENSOR_CONFIG_SET
 before protocol v2.0
Message-ID: <axlgsK6X16MeeuQQ@pluto>
References: <20261209-scmi-cfg-v2-v2-1-f753098854c3@gmail.com>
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
In-Reply-To: <20261209-scmi-cfg-v2-v2-1-f753098854c3@gmail.com>

On Wed, Dec 09, 2026 at 08:50:38AM -0500, James Buck via B4 Relay wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was introduced in version 2.0 of the SCMI sensor
> protocol, but scmi_sensor_config_set() sends it whatever version the
> platform reports. A platform that implements an older version fails
> the request with whatever error its firmware picks, and callers cannot
> tell that apart from a real failure to configure a sensor.

Thanks James for the quick rework.

LGTM.
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765709;
	b=xnl1uLyxVKm0O53L14U6+F6JVW9JwuzxO/lANRO7s3cNJpaQtyQ9ZB96+xqWQUHT9mxw
	 91AjYWgUwvvR/QNHgrbLXgYZs52ziEaxtoimHedcfhhwcZR3p4g2P/Hwd2YlP1submRVd
	 W61z7DaiYMTbLJb60qrvN5yz4AmBPicgB9YM47eq7HQmAcEhL//ebb/RlkYiiddROfSM9
	 NXkFQsfqUySK932EBkp9WUsayrsuQEkGbatjXE79eOjM2hAIMeO3tEKfm362BzhGx4aiG
	 3mfwqtMikudr3AhJoGQuaqTgoI3n8ckO7HPDeZoMjtdDe1C/9yFlQZPOkp2jMQWUzQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765709;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=8gk8KXGdoRbE8cZfAWEktWSYbSOvkwHr4EfZIWuR8ls=;
	b=ueN9HoGdVXLd2vrluuMXkSEYW1gPwZyMKVUW4ZmKSMRFDgzHeJp91JYz2GALrw5FOXUD
	 lSoElsGxS5Xy+WCM7oHH4U/dv1p73q3Rm+yd/09iK28YKjZ15+9ADi8SYxvIpZKBm6+6l
	 ubG0k9UIOYXARQIBbIr3qTxABoRucGPktDSJm6N29wBHMPQuMVoh05DK0WV3NKBWa7bFS
	 JfFEKl45/IQYWdx99SZRnee5OFtrJ5q1d24reIgGRtFb6ep1Uuv893Z86ACQbhrD/uBzZ
	 XXJfXa3JVLgCr9mfr5Zs+VYk1sLNJBkLZZFqfv9yU0ULJxATU6DXdTl8XajaJdzwmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=41G7JvWc;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A09606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A09606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=41G7JvWc
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id azS7xW1ZZyb4Yb2q4xy7oe; Tue, 08 Dec 2026 21:35:08 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2q3xLnqDuGcDb2q4xjDAB; Tue, 08 Dec 2026 21:35:08 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b18780c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=b3CbU_ItAAAA:8 a=VwQbUJbxAAAA:8 a=xv-ZlEMVEHEm6VHCMx0A:9 a=CjuIK1q_8ugA:10
 a=Rv2g8BkzVjQTVhhssdqe:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8gk8KXGdoRbE8cZfAWEktWSYbSOvkwHr4EfZIWuR8ls=; b=41G7JvWc00UaB0wY2IPvNeNWbl
	W1DkfVM/de58Z9AC3wBSsBR4xsoqSunGi9gA90ExSNIR5vj23nV+uOQE7TUTuo+2ttdyjakRK2b3c
	S2xQgRJjt+uD83Vo2GL2pbLtn5bfHiwv51gylAS05EO7R4XlUKxKA7v+/aNICeN/iLYq/OpKIfgq7
	X04M5jI8YjJbrKWZVGutIksqaRi0M/+QQ4sXUKiSZemAWNUZXh2Z+4KmzmPMLte9Bb2k9fr8io5rE
	971YadOZQJ12BVKlzT7x8XMW5wMfnvOf1czt7JfLpggdUyXJIxj5jgayqtPUOyCO6M97UvZnj8FRT
	HseTgzKQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39426 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2q3-00000002upe-0ECv;
	Wed, 09 Dec 2026 03:05:07 +0530
Date: Tue, 8 Dec 2026 13:35:06 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>,
	Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 2/2] hwmon: (scmi) Keep sensors the platform
 cannot configure
Message-ID: <f24c2b0a-2623-47a7-8806-579e73332645@roeck-us.net>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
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
In-Reply-To: <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2q3-00000002upe-0ECv
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39426
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 16
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDtujxtK3lT0gh63Ko2YQxYqR6gGiQPOFp1j2VCzf8C0WkYQERgIHgGL+GW/BxcQ9tatIkGy9SVH5T/SiN/a7rZjz1QGSzKRvXQA0klAgQwiCrCTU/lt
 eM4Ai9HpPl5rK0dZsd3RW7WiQExdbjVLWr3prkpakw1koyRHV8vFoYpt+KzzK20Ls2W6JVafD9ptlaauYtIL9ORAFoK++pMFGyc1X33FU017QHwe1yq0a7jf

On Tue, Dec 08, 2026 at 03:26:53PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> Since commit 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
> can be read") the driver enables every sensor with SENSOR_CONFIG_SET
> and leaves out the ones where that fails. Since commit 68af85b730f9
> ("hwmon: (scmi) Configure sensors before exposing channels") that
> covers the hwmon channels too, not only the thermal zones.
> 
> Platforms that do not implement SENSOR_CONFIG_SET fail the request for
> every sensor, so they lose all of their hwmon channels and thermal
> zones, although the sensors read fine. The CIX Sky1 firmware on my
> Orange Pi 6 is one of them: every sensor logs "Error enabling sensor
> ... err=-2" and no scmi_sensors channel or thermal zone is left.
> 
> The SCMI sensor protocol now reports a missing SENSOR_CONFIG_SET as
> -EOPNOTSUPP. Keep the sensor in that case: the agent cannot change its
> state, so it stays as the platform set it up, as it did before the
> driver started to enable sensors.
> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
> Cc: Marek Vasut <marek.vasut@mailbox.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter

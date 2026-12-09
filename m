Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808417;
	b=D5V/1NYIOcvqB+9meCojSAAF0YipdBAACsZWUoAWxP+jV8F6jFYyAwOydeGSNp7LKCYX
	 FF2qF/hjSsdt7doZtmzVTR7fG9l8wfexr6sUCEJDnIZ0uFMrFmj1q35/ATghgF/KwSlBc
	 1S0tcxW4+z3F+xjfcRH6XhvNs2NVGCywjGqKocOrwXuYBQAZ21ZDXKp+M09SzmJkn6KF0
	 YBv3WqPi1f7HiuU19UMrD908KyVrQGCOxIGVZKAdp8tLSBWzij0Fe7ta1crbKSnDyf9mh
	 nuEmj/mv6MyGKIs/GHBLk+IiIa32h1N5vU+6rLIjNKD6QcUrS/SD7sa/tb8iyiqh5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808417;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=p2H3tDHexJj2zsyMupsYUmIyVzzi0CjSnz7hvmauk34=;
	b=feKKBm5+wF1HtWT9emWuq7sg9PTcRWJgVUgit9LDdBLKpkjh7WS41ipcbscl1MlQ+fzb
	 CqqTtKDzcWrlcxNWIuHZZdNzSniLSEQFNhxyaMqLNkVmYYWeyfD5eYpG9ZoLOjFeNo/eo
	 BRSLheyjmoAodmv3CEK9Hgjkso0bmYJ0tXU+TySSPyHDW/uB8yJJqvLRROTUPS6RoqCJc
	 ObgQooVhgwLbweldHRK8hV2W0+EJ53Q9kwp5SKQU+0VX76P6hjgiAafrfLg1/YtlWHx26
	 3NDL/ojJbirADL8xEFGDHRcuzhrXraJUDI6/2al3K3+dFDHDVsKf1r8iWhJqsj93sWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Vd16eURb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DB44606A330;
	Wed,  9 Dec 2026 09:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Vd16eURb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CBA311476;
	Wed,  9 Dec 2026 01:26:53 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C58363F86F;
	Wed,  9 Dec 2026 01:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796808416; bh=qDeICnoY3rNjROKau1D+W8Rt+/Q0w4mltUjTE7J3lh0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Vd16eURbrY4VRqBOpMKdcfsYkfX0V9A9hA29GghY5v0d08QF9i7XRs909FiYaSBoz
	 DCLto4cHye+9+OiRvlFhlAtk8ysA/yduOMpLYQWHFuGYYz/WCU+Wox9Ly63vA+tAX6
	 RBrYNVVTxDrA2zrUkmMmKksZYoEtttRpw6yvNxHk=
Date: Wed, 9 Dec 2026 09:26:52 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: jbuck2005@gmail.com
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Guenter Roeck <linux@roeck-us.net>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>,
	Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 2/2] hwmon: (scmi) Keep sensors the platform
 cannot configure
Message-ID: <axke3OytN8WCqg1Q@pluto>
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

On Tue, Dec 08, 2026 at 03:26:53PM -0500, James Buck via B4 Relay wrote:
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


LGTM.
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765510;
	b=z2Y4N0IHrju8eXpk86RBUPj9yLrwLPz/Uuoqu0BoWv/P9cAzNqjMC2iRHGIuURMMUTiq
	 CEHdeFTN5hEMnNDDbCXo2+EMjZ1JS8qKnjXj3fqIFYjzmL1vTSSXwM4LXwJX8hEzfcEBu
	 gDJ+A4OOzWIVDpQo/RmnMTJSIzBLoGZoq0v8gkYJE+w7EmC+fh2zFIjVCfYI0uxA3FGI0
	 cHO/bYx2ARyNTL1HsbD7QPcjXeXZX1YvJSE0skaWPLwvfze14UaxrRTyYhZKW7b2Q7cRT
	 YckrvYTb61Tj9QM8bla66delI86DGzgDt7z6Ll0U5BCh1lDT89f9CKkp4UjIV43rOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765510;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=HO03eOOafdolLuVznP4ZR+aArnVisGO5zLbeTBHgWLw=;
	b=wVsUllabCC72HtiWA6zcr+ibEzI3d3nSBLAr/wgYCV706efAQYYK1nnUPFQew9oiIEif
	 Bu59NZsOcSAc9K9U8i9NpGVN1f9MoyKLuo5VaybUHpNpZpUbIqqBxwl+HpEhvPdW6sl78
	 NUbHDgZdD+TmwBox/wentZqbMG3PyFEH6Up2wTCQjrIeWC7LPIGOj+3jO7YyEIOOp9pQH
	 AjgqOWSJvDxczNDGbYEDnLvG1YWilRHYmQRrs5cs99YAAGBYqUEYuDOZpmYKlcHosUvQs
	 J5mlQ7SXERNobot5dPcls9DpjpFqkMqLgUpbsKNeaxh+NSEw4qh+PulkrPWEZP6oFwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="hY1k/4mu";
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C76606A33C
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C76606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=hY1k/4mu
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ab1ixKH4QX1kwb2mrxsjgz; Tue, 08 Dec 2026 21:31:49 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2mqxMq7ekya2b2mqx9Xkl; Tue, 08 Dec 2026 21:31:48 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b187744
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=hAkz-B1ZolwcbsbikRkA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=HO03eOOafdolLuVznP4ZR+aArnVisGO5zLbeTBHgWLw=; b=hY1k/4mu75x9wFcDg7k0zPbNw4
	fY43bVdFdkCd7tTOTa7U+5t2W3OFWENDiPM3DN50fkDURujkZfHO8rvgKq28sHbHQco9Q5JdBY0CP
	dNuW7jtRn8ODXHGi4NgYkf1qBGkusO7191Q8OJ/L8DCC1S5swO5kOspY4AQu3kFZD2AXYFekp/Rw9
	nFqIJ70zglADFVhYb/o7YVASeHXj++7nIER3OZcg4BtwQRWLskkDQ4F3PBNfXs3JLpc1XNyp68rPS
	ZYeapetNRDKbSyyvSE08PJoeZkLKW0M88iDu1Eb4yTwtLK3/anNuopP43P5DQoLFE2PNDuVy8qlSB
	L6S+cT+g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59690 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2mq-00000002tYS-0pYi;
	Wed, 09 Dec 2026 03:01:48 +0530
Date: Tue, 8 Dec 2026 13:31:47 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] watchdog: sbsa_gwdt: restore WOR on resume
Message-ID: <e633910c-522a-4792-ae5d-8633056f6eec@roeck-us.net>
References: <20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com>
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
In-Reply-To: <20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2mq-00000002tYS-0pYi
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPG59pr+wrXK39varf9E7s/5BOL5TjR0l2A9e3jkr+wd5VT5XGTkoJNhbPS713DyqGUF8MEcgDFWhQbdF3yajysSys404PwOS0a7Vz62C1KFbXVsijVS
 9czSxU+dmZSCHxSDe2PpY5lmi1Q11JdjjoAZFxTthbmrfZbIkWAjk+ID2oUd8sAo3DJAl0HFHKAVbFlAqczBpCnOORRxsMrjUnqYZoG5IJD8IN5eEyAP9lrg

On Tue, Dec 08, 2026 at 12:59:19PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> The driver programs the watchdog offset register (WOR) at probe and
> when the timeout changes, and only toggles WCS.EN across system sleep.
> It assumes that WOR keeps its value while the system is suspended.
> 
> The SBSA does not require firmware to preserve WOR across a system
> suspend, and the firmware on the Orange Pi 6 (CIX Sky1, ACPI) does not:
> after resuming from deep suspend (S3), both WCS and WOR read back as 0.
> The watchdog is disabled at that point, so nothing happens until it is
> next enabled. When systemd then opens /dev/watchdog to arm it for the
> reboot, sbsa_gwdt_start() sets WCS.EN with WOR = 0, the watchdog
> expires immediately and resets the system before the kernel has shut
> down its devices. On this board that happens about 0.2 s after
> reboot.target is reached, and the NVMe drive records an unsafe
> shutdown for every reboot that follows a suspend.
> 
> Program WOR from the current timeout at resume, before the watchdog
> can be enabled again. Writing WOR also refreshes the watchdog, so this
> is safe whether or not it is running.
> 
> Tested on an Orange Pi 6 with firmware dated 2026-11-18: three cycles
> of two deep suspends followed by a warm reboot. Before this change the
> board was reset 0.2 s after reboot.target; with it, every reboot shuts
> the NVMe drive down and restarts normally, and the drive's unsafe
> shutdown count stays the same.
> 
> Fixes: 57d2caaabfc7 ("Watchdog: introduce ARM SBSA watchdog driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546572;
	b=cK5biqygrDwYRB2wbnwtT/DPu7zWbswPj+n0OvcN/HUfZhdGvYHpAylhzK9wf2KD/Dzj
	 ahgmiKcjQSZH6e5G3yKSvZxePttJ2en9AJHNdS/Hn5df6jGdwSQHRtjvLQ+lPG6187f1T
	 f/5iz8l7UuV4mA9xwJo/65lesKhgRZZeO+EFvuB23EQuEvUDI/yooTAffpW+S8oN003UN
	 Rd4oaN+IjEuFP1AwIy4DybNiKKDElKVTERupPXa6ZshL/jad89BNu0H/u3/xtoS9RCMc5
	 +2pQVk4wj3P6OepaZ//Jrm0EVgZVULfRB4fKtqgONJyEb5K59rAIcReyl6rfb7Hp5CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546572;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=mP7QBYWBtavhfixjnOseeBHp4Qdx5Fu2DLuWsBoL8Rs=;
	b=xneyM8mZn1SwuL4Z/h0A53i6eN/cj7z+WWf47b5B9XjhoaAtLO5r1j7s5SYYBLw3JILa
	 5gP0iOm535vDNzM5sPMlqTLtO5ew8kmTnnVY9O4YYwAwye8CzLMvGquj4SXRHKcNodGox
	 WahBBR4t8vwyb/fGVVvh4RXnYe8LylcVOYAPRwBGGs++ex7Pyq2bFsgnka+yyZScMopp7
	 LLTAnHOSNvAmKJEdJrp20IlHMcrQJVTqCNT1n0lE8n4Raj0IU1ijTKZgMNywQENm3EO5+
	 lacbHBkMuV/vNaWV8qFcTCIHb7KvyjYDdx/LXc5SoPYBWfBXTe139vpsgGYMeBCLPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="k7TAym/Y";
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0F9606A687
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0F9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=k7TAym/Y
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7YxRzGC; Tue, 29 Dec 2026 13:16:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546564; bh=mGeQRd9l6Pb8vqlTEv7W41WifVNgSAydkL7huU2ODWM=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=k7TAym/YKrAWwigXNW/ALGVySxUIGuJkNdh8FIkjbBubnZF2W2dTm/q2BLzDDTVsP
	 q+5V4h3AXcn/GD4lzVSXWrke04B5iIqAvYve6CbACmr0gAJ4S6jofL6tMY/PdSh8ef
	 5g+4SqpI0kFHaBh32ya7sIlNL/5dXm4Nt8XS5lKrekvcBIlv/wZYU1Wt63YiXlZ5xi
	 tpXczHKwXWGu2os4DVjjEERbScfxrrtlMpm50hjl1pETmQ5aGP7jbSMk5PFBzp2FFr
	 n31K+H5rwTC2cGmZeK/t0eNiq4da2z8gbXSRdm7bzG2Ql7cPMXgc6/GpF7Aa2jSa9Q
	 PnTls3OgJvzIw==
Message-ID: <39200754-5574-4404-afad-0461a942f48a@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:04 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 2/5] pps: generators: reject opens and report a hangup
 after removal
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-3-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261224170008.2261788-3-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfFJ/g8bGCTKvFWOsnNcXo15kebbOR1yuN90wkYFcqkn6OFYYcxJvGy7AXZcspDbKyNc6Pjf48Bgh3Utirp1udwrdZQZFTzlnndfN46hOCqf6opbyd+t6
 p0+8hmV6yuv65KI3h0OFQs8okGAsnpjX0QtSILxYXUWexZKvoLk3MuorIxX5IUQe805ZGbQ1aoSkfl0ORfKtyivRIOnXs3zvYTvZ64XzaJ5atLftnXTMDOHL
 r/KZUU9GulGVwqrYhCVFrbqnlS+ZnG1BFUCRrivlO7IAl1Ypmvq7MImEljzUcFFZTt8sGQeG0WwuSQSuph2W5p6ar2LUf1oRYtXA0Stc2aS6J44g2/DNjjMq
 UrSOm3RRF4UFZ0useWvxn6OxjJCoXMGGyMxviaqcR8FA3YK1chAfK4qeaXzkx4tVi568exelwV1oaeONIPQCYLpgWydxKSx466vrT/cw986rjDB7wzwJE0S6
 DQBfH8XhEzGQ+HHChn3LskS6zc2oNMsedlAou4JyQ0pWeOhD4OM/9qv3Iwa1FemMyFynMRKMvT25j/+TdRTobZAGaw/r3kUJAxtVYA==

On 24/12/2026 17:59, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> Keep /dev/pps-genN open while unbinding the generator driver. After
> unbind, poll() still reports the descriptor as readable even though
> PPS_GEN_FETCHEVENT now returns -ENODEV.
> 
> An open() racing with unbind can also reach the driver's open callback
> after the source has been invalidated. It succeeds but returns a file
> descriptor on which generator ioctls fail with -ENODEV.
> 
> Check the source under info_lock in open() and return -ENODEV if it
> is already gone. Report EPOLLHUP | EPOLLERR from poll() when the
> source is no longer available.
> 
> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/pps_gen.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
> index 474e17c36458d..9e1fa117a582d 100644
> --- a/drivers/pps/generators/pps_gen.c
> +++ b/drivers/pps/generators/pps_gen.c
> @@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
>  	struct pps_gen_device *pps_gen = file->private_data;
>  
>  	poll_wait(file, &pps_gen->queue, wait);
> +	if (!READ_ONCE(pps_gen->info))
> +		return EPOLLHUP | EPOLLERR;
>  	return EPOLLIN | EPOLLRDNORM;

There is another bug here, in the core and not in your patch: poll()
reports EPOLLIN even when there is no event. Can you add the patch below
to your series, right after this one?

It was tested with pps_gen-dummy only, can you give it a try on TIO too?
If it works, please add your Tested-by.

>  }
>  
> @@ -134,10 +136,18 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
>  {
>  	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
>  				struct pps_gen_device, cdev);
> +	int ret = 0;
>  
>  	get_device(&pps_gen->dev);
> -	file->private_data = pps_gen;
> -	return 0;
> +	mutex_lock(&pps_gen->info_lock);
> +	if (pps_gen->info)
> +		file->private_data = pps_gen;
> +	else
> +		ret = -ENODEV;
> +	mutex_unlock(&pps_gen->info_lock);
> +	if (ret)
> +		put_device(&pps_gen->dev);
> +	return ret;

Can you use guard(mutex) here and return -ENODEV directly, with
get_device() after the check?

>  }
>  
>  static int pps_gen_cdev_release(struct inode *inode, struct file *file)

Ciao,

Rodolfo

-- >8 --
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: [PATCH] pps: generators: fix poll support

pps_gen_cdev_poll() always returns EPOLLIN, so poll() on /dev/pps-genN
returns at once even when there is no event to read. The program then
calls PPS_GEN_FETCHEVENT and sleeps there until the next event.

Remember the last fetched event, as commit 12c409aa1ec2 ("pps: fix poll
support") does for the PPS sources, and report EPOLLIN only when there is
a newer one.

This is not enough, because PPS_GEN_FETCHEVENT waits for an event that
comes after its own call: it would sleep even when poll() has just
reported one. Make it wait for an event newer than the last fetched one,
so that it returns at once when there is an event nobody has read yet.

Found while reviewing the TIO fixes with Claude, an AI assistant, which
also wrote this change and its message.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Signed-off-by: Rodolfo Giometti <giometti@enneenne.com>
---
 drivers/pps/generators/pps_gen.c | 5 ++++-
 include/linux/pps_gen_kernel.h   | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 9e1fa11..7d26aa9 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -44,6 +44,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file,
 	poll_wait(file, &pps_gen->queue, wait);
 	if (!READ_ONCE(pps_gen->info))
 		return EPOLLHUP | EPOLLERR;
+	if (pps_gen->last_fetched_ev == pps_gen->last_ev)
+		return 0;
 	return EPOLLIN | EPOLLRDNORM;
 }
 
@@ -100,7 +102,7 @@ static long pps_gen_cdev_ioctl(struct file *file,
 
 	case PPS_GEN_FETCHEVENT: {
 		struct pps_gen_event info;
-		unsigned int ev = pps_gen->last_ev;
+		unsigned int ev = pps_gen->last_fetched_ev;
 
 		dev_dbg(&pps_gen->dev, "PPS_GEN_FETCHEVENT\n");
 
@@ -117,6 +119,7 @@ static long pps_gen_cdev_ioctl(struct file *file,
 		spin_lock_irq(&pps_gen->lock);
 		info.sequence = pps_gen->sequence;
 		info.event = pps_gen->event;
+		pps_gen->last_fetched_ev = pps_gen->last_ev;
 		spin_unlock_irq(&pps_gen->lock);
 
 		ret = copy_to_user(uarg, &info, sizeof(struct pps_gen_event));
diff --git a/include/linux/pps_gen_kernel.h b/include/linux/pps_gen_kernel.h
index c4d22b1..5ea3419 100644
--- a/include/linux/pps_gen_kernel.h
+++ b/include/linux/pps_gen_kernel.h
@@ -52,6 +52,7 @@ struct pps_gen_device {
 	unsigned int sequence;
 
 	unsigned int last_ev;			/* last PPS event id */
+	unsigned int last_fetched_ev;		/* last fetched PPS event id */
 	wait_queue_head_t queue;		/* PPS event queue */
 
 	unsigned int id;			/* PPS generator unique ID */

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming

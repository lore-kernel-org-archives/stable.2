Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898113;
	b=qPTkdGpIBK0UykQxxuQyTOyC9GByXMGrDhSEE5yvkjXPOJ73uf3SJp6XOGmDp490fhTT
	 VtRRQbIyrdli7+4ti+EwlhVnOH/1BUASW2+7S7HH248nJ+fnfgcQKGuzUpM9+UMj99E5h
	 LRjQtF6/+R06oBi/sj8JJ0dhmlS4CeyYgv/aETmcymfhodMGXSgr3UIZOW0O+JPY9ZoLU
	 xTNYKslFyEUo8zNjxDkCyjmeJAHPUH/j97TIme5yP3pfIje/F/pgshF2tNrZJwsC+Wr3q
	 DZqys5CjCkx8r4P8Ore8RFz7/2QkF1jDAU06MeQPqsatZzaSLSEDtAJmvj9d9J15Hxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898113;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3eq+YNf5qpxB9ArqjyWsPucIYe0ol5BGyN9eSLngFGI=;
	b=WQoxi/DwTiKADDziUCs7jEa6jnfFmQW+aq9N8JGFw7G0Z78BTxCgoL20h2XN3eVR3Jj2
	 LMKZigbq9HgT55KebpZEScYfuQaGmDE1P1VsHYfMZQ6LQL1oVn9G3qDd1XkbFu8CkcUGI
	 vB6xXA0kq0IyVs82WpKlnjq5T1QKOV04TU0rtOHSl/khWHrm+Y0lRgfgydHb5iz8IrCKJ
	 pvl4gsgbJ4EymH9oQqbN1Qx0k3Ta5gQpKyxZJqyJwVcE04lZ96uGJn6dCGVBmh+8qXqbE
	 JqGcz5IOwBtxwEDorN+Y0MjODvev1rD5FZJW6VpabYU+7MctrWUesq/ysXY+EJWfmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jIggLtDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D78606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jIggLtDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94BC51F00936;
	Thu, 10 Dec 2026 10:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796898113;
	bh=3eq+YNf5qpxB9ArqjyWsPucIYe0ol5BGyN9eSLngFGI=;
	h=Subject:To:Cc:From:Date;
	b=jIggLtDUCZlc2/3tRrtbJaSBGYMPmchLu/VbRU3I0rJ2qVOd8Fzdfk8T+KLJkxyWd
	 nRnkjyFXkhKEtBCzIycek0v9nDyq3q1a7Kf7sUNtEJIKBnz12KWbW9ufJ9Ni7hIzdl
	 EBrxnr01pfIXaEAzS7pomLpwpfGwbiIpcPmpVYco=
Subject: FAILED: patch "[PATCH] usb: typec: anx7411: zero on-stack alt mode descriptors" failed to apply to 6.1-stable tree
To: josef@toxicpanda.com,bleung@chromium.org,gregkh@linuxfoundation.org,heikki.krogerus@linux.intel.com,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:21:50 +0100
Message-ID: <2026121050-altitude-prankster-9350@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 7907f2113796db7ef156911255e18976ec5db83e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121050-altitude-prankster-9350@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7907f2113796db7ef156911255e18976ec5db83e Mon Sep 17 00:00:00 2001
From: Josef Bacik <josef@toxicpanda.com>
Date: Tue, 27 Oct 2026 15:57:53 +0100
Subject: [PATCH] usb: typec: anx7411: zero on-stack alt mode descriptors

typec_port_register_altmodes() and anx7411_typec_register_altmode() fill a
struct typec_altmode_desc on the stack member by member: svid, vdo, mode.
typec_register_altmode() reads three more members:

 - inactive: a port alternate mode is registered with active = !inactive.
   If the byte of stack garbage is not 0, the mode starts disabled and
   typec_altmode_enter() refuses it with -EPERM until somebody writes to
   the "active" attribute of the port;
 - mode_selection: the DisplayPort and Thunderbolt drivers enter the mode
   on their own only if it is false. For the partner alternate modes of
   anx7411, garbage there means that the mode is never entered;
 - roles: decides what supported_roles of the port alternate mode shows.

typec_port_register_altmodes() is what tcpm and anx7411 register the
alternate modes of their ports with.
CONFIG_INIT_STACK_ALL_ZERO=y hides the problem.

Fixes: 183b194d8fb6 ("usb: typec: Make active on port altmode writable")
Fixes: be727d400066 ("usb: typec: Introduce mode_selection bit")
Fixes: 7b458a4c5d73 ("usb: typec: Add typec_port_register_altmodes()")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Reviewed-by: Benson Leung <bleung@chromium.org>
Link: https://patch.msgid.link/20261027-llm-usb-v1-13-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/typec/anx7411.c b/drivers/usb/typec/anx7411.c
index 6f9c15ee0d86..c4730b96e696 100644
--- a/drivers/usb/typec/anx7411.c
+++ b/drivers/usb/typec/anx7411.c
@@ -552,7 +552,7 @@ static int anx7411_typec_register_altmode(struct anx7411_data *ctx,
 					  int svid, int vdo)
 {
 	struct device *dev = &ctx->spi_client->dev;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	int err;
 	int i;
 
diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
index 54c7810b563b..9d9703c70820 100644
--- a/drivers/usb/typec/class.c
+++ b/drivers/usb/typec/class.c
@@ -2684,7 +2684,7 @@ void typec_port_register_altmodes(struct typec_port *port,
 	struct typec_altmode **altmodes, size_t n)
 {
 	struct fwnode_handle *child;
-	struct typec_altmode_desc desc;
+	struct typec_altmode_desc desc = {};
 	struct typec_altmode *alt;
 	size_t index = 0;
 	u16 svid;


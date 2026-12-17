Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527820;
	b=jtZ7MD/uSaF6E5N1fOR2als19FpxTwIGGmW5QAuWLsMQFzbkOaYPxOREZ2trNquEtalv
	 B2BvF1RLO4hM8i82JfAhha3+f3/viB2CSPWbOKg0ptCcxwSQ2MInbLh+5bCwIWriiVUgL
	 xEP4NENezbBr2V0Id0ZFWP8mPkPg4qoZLxw7DW00w62EYcsUFakdIeooDGK3rQfJYuiKV
	 RRspy6yGL0jA975qd2Edh1ULbHXFyLrGS7EmTQA3W92Yc+7ehfCg5c3zCufjYukumEy84
	 GnLTRp56Kw7jffSHdRBFuYzXPiV5KU2W2VxTqfPgmC2U8DPdm2zk9qUh0NR7bSjtTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dtMoSPYMQRP+ix3zMbTwpOyYvXbQX0AQ4yKim/AYrLg=;
	b=HdvF8lG+U1ZZUssTxF6fpUDGsuvniztjyyafG9r3JYhTPjI48XKEs9hZWPE/0ycuVBDz
	 ce8zyssU9XqEW6x1tPc7YJIqr9uov0ahN5dGSZaAvpHUHFT+jhFoG6KjYLmHmsfGl9Qr0
	 VMHunNI1U95JAquT1btxDjTFZ9abbRoEieJhRADMQTE7pUWqE/SSpgn//4PKxCZWjnc1l
	 X2ferkFbSSTDHAJ7aLmHzXt9jiO0txqW1JTbR0ZOABktOU+RV9TCzOSt7zfkCS/JS58xH
	 icjCsLr7wQfZ1t73BA8CGE+xCPRc/iYc5+Y8l6npzZFlaNRxaRtAwRyCKstDig7a7sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fn273nH1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BB2606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BB2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fn273nH1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9372595e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797527818; x=1798132618; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtMoSPYMQRP+ix3zMbTwpOyYvXbQX0AQ4yKim/AYrLg=;
        b=fn273nH15volPDLGuipYZwv7Nd5V5U5JfBEfJ6pYvy16Ux5L7R9VSfniWbmeI0txPH
         NgjeZbja/9cr4z65o4g5aualEfiZTLOTusyCmlDeQiLIY5RSigvtNKQdEj9r+0HfZ5tT
         cPnu3NNo1QSCBuDGPs7eYNRTKfCnirP0BOeXge8WbGO/vSq8pIPzge1dFRi3LmzcDhK/
         gTDMXxWkyhN2RvHlk47QtxpLMDTDmyImcysTAcEDWqQrhV9m+c2GbUxh3R4ysqdb5dhQ
         l/YCGtUd//y9E+2C7bA7eP4K3XGKZCtH1pA+OBd1VjCVcGEgKbG/J4WbinbJ9nV9NTL7
         ij8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527818; x=1798132618;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtMoSPYMQRP+ix3zMbTwpOyYvXbQX0AQ4yKim/AYrLg=;
        b=0C9aVJJIBsLOLuyB8lffFCQ6vFP8xA7TKMPco1CjrDxkrpcLbMhvbONmMJnfO+jfBQ
         dhoMb/VC5OP9IS7CG9KapXSPOvd+oN8nV3kq3wZeWuXAJ0NjhcV2N/gMaz/KnQNuIyxD
         yxJK5TadcyiG9qkzKHw8hUkVMjmb5+8BTefu658gBtWnRqRka18voa0YY/RSvDsE0KAU
         jKKu+XDsYkkzyz9kW0lOX12MzS9eERTTheo5f/4WOasw/d2Clbi3e/uFSsYHg/GqeFzJ
         Af2e/5J+YnsuRiU6KJLhhjypKmr0Qz2T4USVZuHXZGWnt3fdS+gdkhdR+ytnIFfg67T6
         PwKg==
X-Forwarded-Encrypted: i=1; AL+hErH6B8EtuiVaWqq+mBCm3/MkkONIfMF+BGUf6S+HsfkX0MnAWsZvFJ0Pcek7sbTbtkHGrb6w1sG7+Z3NQbFW@vger.kernel.org
X-Gm-Message-State: AB4q+uHjw75VTmwGLa80JnxuNS3c3/lzGU23wwMfsq0vSiJE2LJmgLGm
	mavTGP8sWQdKNYkdA36I9iizBLV7cov/pRFdMNgBl8V+avgRMO+odrOLyvDHq4l1sFI=
X-Gm-Gg: AZFdTZeEArhY3+hwaik172Y6NnWNbei1zoTy7yT3FlLDXFN98UR/qhKNz+315C3IyIw
	hyFYk98eL8aIjxOVQSx2i/hyjWYrBMb1a32SdXdlVGkhyT+BbIUZ5OCzTS4t+fOPW+JfdlnPVJt
	IdhqWJ3KkIjMxYL9ZNH6clRnrdXvxxck9uQGXaA4X7nLd/qmrpDzUCuoOs5Nh0TdKlh6qVMiONL
	/cTR10GE63uNN2gzr1nBzbRc0Qku0ed70HQB9PO3Oil4u25A2uBWdNRzSpU0tMCdvc/2G0axcwg
	F+XqS4zv9rvZgx/hN8nM/juxGkcSL32zkS5UYUU84a1pOndYXVwyL5dalbQOBL/XXQ6nHDYZ4Ma
	CqvfT8KDjFcq9QDpOmIc4apSKCMNmTIa4HnuZAQBJ6E07EHK8LJeGCn1l2YljA++m7kroCj/Zry
	g9OdyF6Pw8PC9F3nYWwPPJF+dUXtUBMT+hMxJuNPVlY/GjrF+D+y5aZmH6rP1qMm/DEWtNkvq9I
	md3MLdT0nb1vsCA2AdLF3U4RDOPZM/Y0csnDlhzrf8TOKxCfUttGEXUUAsmfdwwBjbi30UDpZZJ
	iha7q2lITfE2lErFbjeQASC5uA61iniaFjALQVnb7qCVUHRh0BLDJntonXc/2A==
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd9e0c02f9mr52013835e9.24.1797527818515;
        Thu, 17 Dec 2026 09:16:58 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:1482:71d3:5be7:26b4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm258572115e9.7.2026.12.17.09.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:16:58 -0800 (PST)
Date: Thu, 17 Dec 2026 18:16:56 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before
 probe has finished
Message-ID: <ayQZCLqM0LlHuwE3@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com>
 <ayOy1PRglNF94bO6@linaro.org>
 <20261217123138.1270980-1-gabin278@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217123138.1270980-1-gabin278@gmail.com>

On Thu, Dec 17, 2026 at 02:31:38PM +0200, Andrey Derkach wrote:
> On Thu, 17 Dec 2026 11:00:52 +0100, Stephan Gerhold <stephan.gerhold@linaro.org> wrote:
> > Can you try this patch instead and see if that also fixes the issue?
> 
> Yes, it fixes it too. I tested it on a Redmi Note 5 Pro (SDM636, modem
> over GLINK): 7.3 with your two rpmsg core patches, and your qrtr patch
> on top of smd.c from before v4. The modem came up fine in all 21 boots,
> also with a 50 ms delay added in probe, with an RT task slowing probe
> down, and with the ADSP running. The old smd.c with the same delay
> crashes. Modem crash, restart and reloading qrtr_smd work too.
> 
> That kernel also has my GLINK patch [1]. Without it, 1 of 5 boots with
> the RT task still lost the modem's HELLO, so that patch is still needed.
> 

Thank you for your tests and for confirming that the GLINK patch is
needed as well! I will try your GLINk patch when I get the chance.

> > I'm not 100% sure about the lock ordering there.
> 
> Lockdep reports a possible circular dependency on every boot:
> 
>   &node->ep_lock --> send_lock --> qrtr_node_lock
> 
> Probe holds send_lock while qrtr_endpoint_register() takes
> qrtr_node_lock, ->xmit takes send_lock under ep_lock, and broadcasts
> take ep_lock under qrtr_node_lock. I don't think this can hang in the
> normal case, because the new node is not on the list yet while probe
> waits for qrtr_node_lock. But lockdep turns itself off after the report.
> 
> The error path can really hang. If rpmsg_dev_open_ept() fails, probe
> calls qrtr_endpoint_unregister() with send_lock held, and that takes
> ep_lock. When the open fails on GLINK's 5 s timeout, the HELLO work is
> already in ->xmit, holding ep_lock and waiting for send_lock. I forced
> the open to fail in a test build: both got stuck, and the modem stayed
> down until reboot.
> 

Thanks, it looks like we need to change the locking a bit. Using a
completion instead of a lock for the initialization race could fix both
problems I think (untested):

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 14d47247e1a3..7d4bb0d4eba7 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -4,6 +4,7 @@
  * Copyright (c) 2013, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/completion.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/skbuff.h>
@@ -16,7 +17,9 @@ struct qrtr_smd_dev {
 	struct rpmsg_endpoint *channel;
 	struct device *dev;
 
-	/* Protect against channel open/close while sending */
+	struct completion open_done;
+
+	/* Serialize sends against channel removal */
 	struct mutex send_lock;
 };
 
@@ -47,6 +50,8 @@ static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 	if (rc)
 		goto out;
 
+	wait_for_completion(&qdev->open_done);
+
 	scoped_guard(mutex, &qdev->send_lock) {
 		if (qdev->channel)
 			rc = rpmsg_send(qdev->channel, skb->data, skb->len);
@@ -78,14 +83,14 @@ static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 	if (rc)
 		return rc;
 
-	/* Block sending until we have fully opened the channel */
-	guard(mutex)(&qdev->send_lock);
+	init_completion(&qdev->open_done);
 
 	rc = qrtr_endpoint_register(&qdev->ep, QRTR_EP_NID_AUTO);
 	if (rc)
 		return rc;
 
 	qdev->channel = rpmsg_dev_open_ept(rpdev, qcom_smd_qrtr_callback, qdev);
+	complete_all(&qdev->open_done);
 	if (!qdev->channel) {
 		qrtr_endpoint_unregister(&qdev->ep);
 		return -EREMOTEIO;

> Two smaller things:
> - If probe fails before the channel is opened, nothing is sent back to
>   the modem. Before, the endpoint destroy sent a CLOSE and the modem
>   opened the channel again. Now it waits and crashes after 40 s.

I think this should only happen on allocation failures, right? I would
expect the same problem would occur if rpmsg_create_ept() fails before
opening the channel.

> - rpmsg_ns has no .callback and sets rpdev->ept itself. After your
>   second patch nothing frees that endpoint on remove (virtio only).

Good catch, I think rpmsg_ns should also destroy the endpoint itself if
it creates it manually.

Thanks,
Stephan

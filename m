Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510809;
	b=MKRgXbFpEdCXWPSWTowQL/qowvRJqnugmPkgbYQNgbTQSBV16ta3sSAVUpdDQX/gGVPB
	 j0I6ajQu4zvxwz/x8Z2LY4ETtSBN8i5tIfBM1ucbzPU+0DTQ91roXnVWZBblg/9VAvr+k
	 dXDC95/gRoy5h1FXjFDd2f4lLC+9zV4RrJj/DLBLYf0OOeNAfDSyyPRRcwMIF/EUdJiNy
	 aKuE3QsxMY9e8ACa699c+XhTccsMxY+TQEgGDVwlOqdFVHrf/+H12XH611QsVROZ1HTD9
	 2GH/ltF93bNQOlW/gkIfwe5yT7oLpDdZVdR2RZr7oED3rHpobG6nMw8AkVyTVjrCsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B2rgzf+nHcuzPrN0ZN+SVG/39ysdl7oVL+uU3RVKYRc=;
	b=Kr81qe8PM66SKYR6M62+PKhp9pYE0kb06v3wkW2lTijQU8CBqYPvZx7Fbj6F60BZ+Ngs
	 wa73NqHMhOvxZCbU4pqUDFLNMlQsgPtdMhGILYQ49R5T1dXj7veSoxomsmUC4DFvTgkmt
	 B/xflrc3niWHzLWsjDExgrmv6QJfksFGajkAoIRjrCSRUULnaHmJoJO4XxTEUB4iu4Lta
	 c7fUd+/BGItqaop0Mb02QV2dLsk0BElaxvSQtHKdA0l9+cqjmFF2lJFn3S1hUSKM6G4Xq
	 LIBoGQs/CAXhpijvBgyFXhx22/OPcVROswVkMcBN6T/Sz099ytVYhvGmty7DznnBOTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jva+jrlh;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD74606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD74606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jva+jrlh
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b22635df33so6596341fa.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510807; x=1798115607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2rgzf+nHcuzPrN0ZN+SVG/39ysdl7oVL+uU3RVKYRc=;
        b=Jva+jrlhY2tNq40R2H75y5GttsVvObsroLJsGZaPgAROZyUWLYPZk5+ja2ZH94AruX
         iA1sm8nFtvUVXSXV6YWvpqysmYvuv9rJtah0LJWn8XjCLTk2o9g2W7qAPrDyzUHjqpo6
         PhiPvtSKoX4MXbX+WLlUvfjuUAzJK0k+uONUwJTIRYWDfLOQl9O13RjkcVHCSFWR4goX
         ysiF8l51lzIyvc5Cq3F+XMcyOrqJYBaYaSwbg5gOZoJa61sfcNfrV/8HNDXTzlnsN2cv
         6JukbRlgNnOM23NiwiKGnT6gA96H2joLwAQ+lAPynupt0W6bsFU6gUGQUDcmpHee5dwI
         21+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510807; x=1798115607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2rgzf+nHcuzPrN0ZN+SVG/39ysdl7oVL+uU3RVKYRc=;
        b=c6H+kYhpau49yPfqxeQf4L9UizLazzIXZYhfdvEQafaWhCT3VpaWskXu41kBk7qiB6
         mRSsRBTNkuJuTQkuNiNS+AtrFKXHV+MkVOrb219RRSUvmn1C7jVXwQv6i4GDAI6Ds0Ba
         GTVKtIL05z4gB7MzlKwJAqxNsIoO120KIVbhFaUp5wGRKdg/jaabwXkHCXcXnrc8x7mc
         I/tUdI7jw94pBZkuBmFRE4uRJEGFL+trwKibbsmlE14IUY2CCTF4DSIlrqgTny+plyvB
         fQRnXXX48MVq5Q/c+Lq2giD2rlQQ8SAwUhKhd6N4nfvsOptiYnJ+HfDQxn/CAd6zQaBr
         NJqQ==
X-Forwarded-Encrypted: i=1; AL+hErEoQDnvV7RCQ3RbVcVXKeYgSm+dH1weoc9tMhqaendYWp1ZqRuP9ZTZF4uoPt+9R7L3XabZUlDMtMpIloMz@vger.kernel.org
X-Gm-Message-State: AB4q+uGtZ604ZN3Ey8+8FntCwQ/EszGnx1Pek4QqWATxA34dTyru8X74
	Ec+5l2riF8gBi96FIy+SxRpN+0EZ1QmMNSRweFOKKFFSplMDl4Ppe1f+PzvcXABk
X-Gm-Gg: AZFdTZfLEiJfO9sN482yKmf+lJz5EogBxtugWygdwRaH9OH4wdGMKQxomwPPUNH/P4U
	19qxg+CAjk7Jiah/LRO0sc1RCO8/eh66omD7BiWtqCZv405S2T5ElQ+1wiO1L9kxMivJE4cnhzK
	GhReHkOmZ8eICnOOh34EfU8/148/riHZBTXjN1MLUb516N/nx+vFCCLj5t+Vu/JWUcsPJTKW7fv
	N8uPjs9GL2VLxLiF5RhoXXeZGvZRK1qBcFQ2vXmwdYPFFZkG9FyYxMw/SRPmHmFL0LlxVjidZgk
	SI36XmJTPlLwgXeITlk9Db1GQ+H2iX1NIMo6eScKEH0d4Q1nj3+knFf/UvQIPT432ie+43f3YjV
	+DYAbdNq1OcWscTuJ2u4qds/ejwom7Jqp98nrbnX33WvsPhSZyFvERvv31mXKAajCr8wNBDt2jR
	tJ5OVpQLirIL0m/voH2j+RAeMkq0rFs/87NBh4NTTn87E9te6jgdJzQsDJVxTEQfZPc5CCpEvVi
	JEH8w0oSKZVdJucZnDb1Rsqxn83f31K7k36gH9uVY7gkDZlG+/dUBUalFx6JqgFkBL0TWT53xgZ
	VuC4PhbraBbJoawiFimcW8XMw57OIz8L2Jz/QeqAfZ7QA/Q2n99ZGpBoFr0HmQ72LxfgVOxglYc
	Yo8VXK6ci3HY2kOnK2P6jZMtOxsjQnLms4wn1EQ0CWshzk2X2a5PNUmF49S7cGz0ReX1tTDzc51
	AksHTlbFOXW2qc46pN/NnQYYSebwHTq1pvzyfvOuqcUg02Iov709JOLdnjoO7rVoDt8KzIn3mwu
	A==
X-Received: by 2002:a05:6512:31c6:b0:5c5:3c5b:2a58 with SMTP id 2adb3069b0e04-5c55af09d11mr465463e87.32.1797510807249;
        Thu, 17 Dec 2026 04:33:27 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc0csm1723351e87.47.2026.12.17.04.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:33:26 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v4] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu, 17 Dec 2026 14:31:38 +0200
Message-ID: <20261217123138.1270980-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayOy1PRglNF94bO6@linaro.org>
References: <20261210112606.345505-1-gabin278@gmail.com> <ayOy1PRglNF94bO6@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 11:00:52 +0100, Stephan Gerhold <stephan.gerhold@linaro.org> wrote:
> Can you try this patch instead and see if that also fixes the issue?

Yes, it fixes it too. I tested it on a Redmi Note 5 Pro (SDM636, modem
over GLINK): 7.3 with your two rpmsg core patches, and your qrtr patch
on top of smd.c from before v4. The modem came up fine in all 21 boots,
also with a 50 ms delay added in probe, with an RT task slowing probe
down, and with the ADSP running. The old smd.c with the same delay
crashes. Modem crash, restart and reloading qrtr_smd work too.

That kernel also has my GLINK patch [1]. Without it, 1 of 5 boots with
the RT task still lost the modem's HELLO, so that patch is still needed.

> I'm not 100% sure about the lock ordering there.

Lockdep reports a possible circular dependency on every boot:

  &node->ep_lock --> send_lock --> qrtr_node_lock

Probe holds send_lock while qrtr_endpoint_register() takes
qrtr_node_lock, ->xmit takes send_lock under ep_lock, and broadcasts
take ep_lock under qrtr_node_lock. I don't think this can hang in the
normal case, because the new node is not on the list yet while probe
waits for qrtr_node_lock. But lockdep turns itself off after the report.

The error path can really hang. If rpmsg_dev_open_ept() fails, probe
calls qrtr_endpoint_unregister() with send_lock held, and that takes
ep_lock. When the open fails on GLINK's 5 s timeout, the HELLO work is
already in ->xmit, holding ep_lock and waiting for send_lock. I forced
the open to fail in a test build: both got stuck, and the modem stayed
down until reboot.

Two smaller things:
- If probe fails before the channel is opened, nothing is sent back to
  the modem. Before, the endpoint destroy sent a CLOSE and the modem
  opened the channel again. Now it waits and crashes after 40 s.
- rpmsg_ns has no .callback and sets rpdev->ept itself. After your
  second patch nothing frees that endpoint on remove (virtio only).

[1] https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720642;
	b=YpnhLaxqtkT0Nv5VK9VAdLCdtVhdHXrhn9AVm/yCM5y3jG+D0ioeskN/o/IRui298uII
	 +D70w6eLLUqq3MXX/Ln6ZCv0tAYBWWWSdyO+UAdvmsbrm+eH2gJEQ46RgZhgXXFNEdSl/
	 0yhqVeCWByiSLEJonkp3gAyyDyq7pcT40z/UnTIAvEPUNV8BFlkr3QIIG+7aQldr4HtpO
	 SSrbow156WkDuey7LgEaWBjdkhGH4+OiYRZy9nfR/+Syv204S64Mfj0jx76Lf3j68TIAn
	 Vk4+UpaSj/Nz5+qwKlZAfRhAUOd4iTnwT29lald+fgV2UP5zVCd4GX05/jWAHIB09yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
	b=QwojS8/3p0sqDlo04QaO+hScgIbSde3ORf41aiRQB7sZZOG9OG1XipVye3MQF6T0q63G
	 SRzhShkeV7Ov4E2f4xlI+SJlybX4pNpZOhDd+lKodLuJQWygz3ne9rMfGZg/1lrbp8rwB
	 IoUQqtrn/vMx3w8fiNu/hstlJD5yO9s+5Lg207+KpdRI9WyOls3O6rK6o1cuwA4Oyu01V
	 LA8Hfjz4RWzVogC1YDrkRWXsRkWeo4iTReKMJHMIH2eyjPcebevfvo3XetSlPJSmrlZfG
	 yiXt8Lf8omz0B0XUaNUSn6tgW2MVXQ9Uqk0/bCv6gQJXhSp4ELmcTmEqhL4jDJOOIWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8EqfxY9;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3A3606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3A3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8EqfxY9
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so4581218c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720641; x=1797325441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=W8EqfxY9pbDNxR+V3ZiJPMG3gVa5/1m2fYpySidQhhr/up99LCmEfY/SkfFPJngWTG
         ki3ig5r4YXpQ4/fI3HcVR5f5j9SSzY9rNp2CNc4xSsI0tj8HQf1Xfu/ggxsb1yz6f9UW
         PKI0vzyvn1awDFK6Q+1BdWXXNzFNOS/0bNXlvZeD8IjZ/Yi9kXsNFnrzY7cVM3eseqjj
         LAi3CPQe2x5Tt8kXXkZDJY5VsKKDGGj8ivu8PT+biZLRP9aZi+aTaCkx9pGDjRSx2p7J
         rTTTSyT4xt3rt8aoCumAdt87MDVnzx6XvmzBl/SBc8nGl29/p9poQYTSS3JkwvFfy9YX
         ccRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720641; x=1797325441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=bg0PYaF2qcvUTQA/c/6Q8dysRTMe4fAHUFLnE89h5VK/DAnQxoWtzA+lbQp+M9drc+
         Wq0g4oOBHMw4G6Ni6AjCjVGTjI51D7pHay2s0UhpS7A9ab2CWUBywUrtNhV4RBi+mhl+
         WzDs+mPDKIMjcV5qgOfQDOLF8HzXTSG08DtjaEbIDb2ibJwQQvjT9ImjIZmnQqueRJmO
         kaTvDOdX+vmo82QoMKq2tJhLbdHodw0yKMkxT/mqLGMe1soT8SSFBhdZNeN6TevnVyMs
         9IqCD0CTKzbjR1ehhfh6NETZHw5HJroqeQfsF2HsE/ZcCYWQJRcpzu4KSvyAGZAQNH1m
         Y2cw==
X-Forwarded-Encrypted: i=1; AL+hErGzaxmoY2BeLnUVY4pXngWRlRh0Ro7jSicxmBLtZ9I9ChnraOBEFXtMuQcQAzBey0as4eTOohecLfMFIT8p@vger.kernel.org
X-Gm-Message-State: APuU4Z8UWnTYGd/Q/2f8PE1Sqxhv616XcKNfXo1S+1+EeDkdTNgPo8M4
	tU3FrDOCBZF5Zs6S60FU0lyXgE/LquHGA4u/evhDc57URusVoK8GBYuz
X-Gm-Gg: AZFdTZc8gOVW/4nFjpS+lS0WFhpq8VxW2eLUJSf/myzD18Nnyz26VUfnt8mc2gYbRYT
	3uO+KjIks5K8XRTYSen7hZtxl1wfGBlUjTASz+eWFI1mLphxrHGmjKwVMA8PNPkHp0OSLyB6pWk
	SXr96wMm3OdRLBEIGxJl/G5e1EZ1cAN5ruFbXgHgnJo/aJW3zAeraCrHT8PN5KEl7kqCfJoKZl7
	7d3p8ykrxt5f5oilSzTwAdGRHgbu9tyiuwIP4PmA0AOQj6tC9K5oxQb8/6LI+bm+xkyXON+NAV8
	eW0WUiQoa1nKDvFfJNg4irqtPbqGdJcfuqIdQtDgh1nj/6PxPvUHzjwBL1HUzEaW3acl4aBsK9F
	CjUydwxUuAysntn3ReKARoYOjJY7ex6cg3y2A5Py2e0o6qm2dMN2T6vMjTw8YpdXjyKuwuLThpb
	M1O7h/9ZN0C03PipwqMELBid/2teEzwl+24I189hh0ZX+wCO75j+/EwAX1VraCe1rv1lXAP3B20
	rQItapxW1PveUoaAcP3NCceFE4zvYFOh6YM8Cf2lrcyEqk/lFYe2SXoGgg7aXUsLrLJIYrvoXSV
	9AT7GIz+BWlrKfybyYEFyRsAALOpOLDNQ5x5xj+H
X-Received: by 2002:a05:7022:6ba0:b0:143:297c:276c with SMTP id a92af1059eb24-1b5d7112baamr19059796c88.33.1796720641171;
        Tue, 08 Dec 2026 01:04:01 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm49979049c88.0.2026.12.08.01.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:00 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:03:50 +0800
Message-ID: <20261208090350.214321-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207094544.Ax0LCyGs@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261207094544.Ax0LCyGs@linutronix.de>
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

On 2026-12-07 10:45:44 [+0100], Sebastian Andrzej Siewior wrote:
> This looks like the right thing to do.
> The two irq handler
> |         .irq_handler = pm8xxx_irq_handler,
> |         .irq_handler = pm8821_irq_handler,
> 
> are used are IRQ chips if I see this right. Shouldn't those two be
> registered with IRQF_NO_THREAD? The commit message had something
> about setup_irq() but I don't see this.

Thanks for the review.  Both handlers are now registered with
IRQF_NO_THREAD in v2, so they run in hardirq context on PREEMPT_RT
instead of being force-threaded.

Regarding __setup_irq(): the patch does not modify it.  It is the
caller of the ->irq_set_type callback during request_irq():

  request_irq()
    -> __setup_irq()                    (raw desc->lock held)
       -> __irq_set_trigger()
          -> pm8xxx_irq_set_type()
             -> pm8xxx_config_irq()
                -> pm_irq_lock / regmap / ssbi->lock

That is the second atomic entry point into the same three locks, so
the commit message mentions it as a call chain; the fix is the lock
conversion in the driver, not a change to __setup_irq() itself.

v2 is here:
https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang

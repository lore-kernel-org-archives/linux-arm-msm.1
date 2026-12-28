Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447398;
	b=D6XF67Al+LzAgkia8OKKikcoUILDx7utiLlJIIvzbdMELJjUmtmolYPu2U7Uj071CZyI
	 e4WHbdIoT09H+ZLCdxD416PzWCYEkmp6RkzRfiV795NK4np2bAHZw+Hsgf+BHIortPYzA
	 MVYOoqTy8oUlyfxmQ14XFhwlqONC+BsUZBuijma2WMwOFks6XkFnC0a/xBwt1hrUhpxA4
	 XVF2NkiNKC64XpsBVaQug4EyS35XdsgUW1wXVjPkfcXTQVRtAp2PObyMj/fUXKXhPOVGA
	 oA750cR0njzSP9nMSCxvE5ap9p8LqfqEeG09oRa9XJEIODITE7XBU7UvbTkUvujOQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pgDnTCBt1PU6T4jOBEuii/EU83Uj30OjQ0cEeIzjFBE=;
	b=mO3OtCZrdjf3IFN8H4Kh03BulhuDXtTmeE8OT3HuL9XBL1PgGMR7F9U8pCNyGHTkvmms
	 RhX7ZeD6ZQ3/hXBub45a3ZKuvqCBkYqzFoNHa5yGLgNSYEBP5e+UuV/cL+GxEoCDa9UMy
	 wp65NN4DfV0hd8jbYndbHaZnuIwSpomu1vJKHkc5wnzIePsffVyhc/ZTSJMnsSg+W447y
	 nT3HJ+7OuiVVg0MHakiSXwy8Ev1y2xtC1z4w+VqtSBgvIwvNM99BkeQC/0PCDe4pRoM9H
	 TtOhSZOz9IIVikmA2HW1wbA0FOlKDF7gjwk81y+cXDjmezOG6NIE2N+weS8JkdKWkew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vhvjrzbQ;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C662606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C662606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vhvjrzbQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so5621156a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447396; x=1799052196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgDnTCBt1PU6T4jOBEuii/EU83Uj30OjQ0cEeIzjFBE=;
        b=vhvjrzbQCY7Gl18SZO6+6OXMDr2Iyk/svaV0zCkHVnM2+/HRaP+Nv+5emJFBh1tZVK
         fiRMXO+XCWi6bMZ3RvqS2h1uKXBWeIpSaWPoCOZF21BSrFEVDG3+ISCRndlw7WJnk0eP
         9e22+4WYlAn4weDZscZJP8ozlCWee2/ALVyBxiNNE6ihf/1IOn7+rQQY+dWXamymIK8R
         kckUfrshqcDyyZY36sQjHFCSTsgbbXMIaD0pNjax7HE5T+rYk37aUyFZ5tD934emC4uw
         wxh3yfR8HhvFMjSG4TuoKFMM4dbZo4DgsVZHXRDRoB73xfxafeob9CyXPFyqxLGto5V0
         8Fyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447396; x=1799052196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgDnTCBt1PU6T4jOBEuii/EU83Uj30OjQ0cEeIzjFBE=;
        b=u9k1yyUAKB2Gtv4KO5ClLLkRkyvPvbuqL6qciyRKdHS1kP+ePbScrR01sVcHGdbSBk
         840b7o5dxTbiYpRrjwi98SbIQuWr13W7f4lYBj/9d05fd9Sz3J9wXAOmqFQMO8JiMJSj
         pXZczrDE8Qy/I3XIbkCJBagz8DXzmVYcb1iRTrxCWqqn8jbtZpOZ639huUvdcrBE+Xej
         efBO6k4Na1cOS2rcth35LPs/E0mZSnka9NkrqGNiQ8puSjp7GIXAoW2wUZD8lQKWqTd5
         aPUR5I6h3p1jFwsy27Cmw1fIAwupdLqcFIwGOm+7aF3nSWd4FRGMrow+p5B7/FtG3uyw
         1LyA==
X-Forwarded-Encrypted: i=1; AL+hErF/vw8KIWhVQivv2mLwNQ/+CIsy32UoGJYnbauXeHFdijJ6h1NFfTLXES2A4u5uN8CA8+jb6DefcpyDbye5@vger.kernel.org
X-Gm-Message-State: AB4q+uEPid3ByJpwUXG0ni1hdWUgCk2jgW3lJ+uNrJ3lWLXUkE7Ct7un
	qGduut70WmTSj8SK4VjDFBA/46K7E0yHZ6HQrMqQ7gQBAKbGXmcq/YZO
X-Gm-Gg: AZFdTZd91dsaSmvLChJ2XPs/aEK7g4Yz2GE037KdAhVeVsoDB/ntTdRLrXYekk5CouV
	poEUYgM2xk4OEcW9bfrhSSHOq2s2scYvJsBN24gF1X257zTBO4e+U+s/HH68jOITA+AXQgdrLXF
	+I+deJikHU1LSq6NZOkNp/I8rajMBgt4ZPbGShuUjRCwoabUgXt8P77x45l+F2vY8QxkiTnzt7G
	smIvcysGMMmAqowPjIjc/q5vtOKLqB1sMl9uhTvBCffUh4IgmnLGau6TuDlP6EysJuJzqicijsT
	0KR0CUmc5qyBHqguotBEcc7zvtZ+qu7GNK74JyS6dLB7tEKoF3WdzqU57buWkOwzDEzx9d714eM
	e06K9xwt+yQvY/WvI0ygAF1oGmz87TOfzu4dnnSc6lOktPfF/JnKAnn+v4ZTsTP6WSKcJuCl1qj
	tJTsWGjLgyjG+IaKJFN+HuiGXcCDscHse6SczjdkGA+iQN1ZTML2U4VdatxBiiT68jsiQ5Z4Fvv
	kvO2AxVI8GG49J+udrOIyzPPRzz3v+Z5F91c83BajTAW+4/JrF1oaHeSU+5zj2x8xr0pzAWd++w
	fTR+OFf26RDvtVOTtp3RYxFH8zpNfoleWFA/1qFYT4d/nnuMt9WcqA/Q3gPTK15OeZOYa9Rz4v2
	21gTe4w==
X-Received: by 2002:a05:6402:11ce:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6d2f9fd6f32mr9023497a12.0.1798447396368;
        Mon, 28 Dec 2026 00:43:16 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm6721837a12.32.2026.12.28.00.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:15 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach and detach
Date: Mon, 28 Dec 2026 13:43:07 +0500
Message-ID: <20261228084245.10117-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <be84f837-5275-46d7-8ebd-263652d52411@linaro.org>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com> <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com> <be84f837-5275-46d7-8ebd-263652d52411@linaro.org>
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

> Are we not reacting to events correctly, does TCPM not handle events
> correctly - a plethora of new flags indicates one of those is true.

TCPM handles them fine. The driver could pass it an event before the
mux's I2C bus had resumed, and I used the flags to hold events back.

> In other words, I think we need to go the opposite direction to
> adding flags.

Agreed. All three are gone in v5. It sits on top of the debounce
removal, which I'll send first:

- cc_pending went away with the delayed work.
- suspended: I disable the port interrupts in suspend and enable them
  in resume, like tipd does.
- wake_armed: devm_pm_set_wake_irq() on the attach-detach interrupt,
  so the PM core arms and disarms it.

Testing on the Xiaomi Pad 6 turned up one gap. If the cable changed
after suspend() but before the PM core armed the interrupt, the tablet
slept through it. v5 enables the interrupt again in suspend_noirq(),
which replays the change and aborts the suspend. That worked for three
out of three changes in the gap. Without it, the tablet slept through
all four.

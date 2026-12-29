Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539658;
	b=2Q7X3BhnPJ0zfGDVsZP8iTz9szkakbriNY/kqwq7PAt1oQQkjKsDNgwgQBUvdYMQntgX
	 vw/U4oTju0n8gyb5B2IiKt493QzQ3bvvbp1CjlJ3uBklbsluHqwygJExM8YchlwgoPXqQ
	 T0qQTcpOkueZeeDg0uPyNjaPdQlqX3koBv1PRcxzEvQ1c0VslfwoyCNO2JKUg5oMPJn3P
	 0w7ff3diBU4/dI1wY9Zusy2CvIEqvQX0ji4r/lmLlpu7pS2Qv5kawRlLVYEs8aYuKM7cq
	 d0VyPJclaxwFAnpvpTnBh9tL3MeoOFHimY81n+cBmX7WwaWyS1LRIZxgga52Ju7Evlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539658;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pzXcH40x2ggEJUMLe1kBxIrJzwXDB0OrHkdWFKykWmk=;
	b=XRKxmbeE21FzT0liGix2J+wwmk5L1IiiHy9b/pRjJyE4CXB2VnyaAsQ1zS92cGCOF5GH
	 kO+MAW2Z88lAtZ07llHz1+rwhFzMh2+BgZweCf1y3b+SvmTkH72+8hP756RMulDURMWbK
	 enB62inx+K+/u3a8/4mAmh67iHsxDcGnY1n0kfrdi43GOJ8hV9hImyMCetL/0OS/vJPpm
	 jcQpUTQSk9rfbPU3jb5+EE9I/+XIDY/iEMvCoFDb5wAVftfPpX5Fd275iCkcsvhGaXiIw
	 WUwfkNg477q9lsVpmaep7uSVZj1ARGK8XzTTd5lAaJwYhn8YNIBygBHd0uEI/dno1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=prBzpUuD;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB7A606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=prBzpUuD
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 63DE71A1C92;
	Tue, 29 Dec 2026 10:20:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 370E060772;
	Tue, 29 Dec 2026 10:20:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AF3DA11550075;
	Tue, 29 Dec 2026 11:20:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798539655; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzXcH40x2ggEJUMLe1kBxIrJzwXDB0OrHkdWFKykWmk=;
	b=prBzpUuDVmyFBj1m+NQTJj7oIEi7GsEdFoZNFYx7RlFufI0miMi3C3XbsaTOIi4+MNdM7G
	h8TheocLtjVaHWAphuRwmFwIgs6SQhCZNy+p3APFe0w/lPGcP5usKhFWPCKlEK5iMSTYu4
	i7S7sBwHuzj/Eg31RFzbRyAesckxqaYM/L6thq6l8EiK2Qn2PQvPQOKZlbAVW9ih5OuBdq
	8UX3IklpDM85e9tW59eqp9/Gtz0bWz3BWmAn1KHAXql/gGWuylf4Jb1oLhYTK+sjqzP+tp
	GibRkWtRM2tw19fmdE/gxR3CeUGiiE+BAQBpTOFEI3yevUFIxfFKyFScTuEyrA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>
In-Reply-To: <20261030074518.516993-1-m.szyprowski@samsung.com>
References: <20261030074518.516993-1-m.szyprowski@samsung.com>
Subject: Re: [PATCH] drm/bridge: lt9611: Don't override ADDR strap when
 strapped low
Message-Id: <179853964916.100768.15340998278703199078.b4-ty@b4>
Date: Tue, 29 Dec 2026 11:20:49 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Fri, 30 Oct 2026 08:45:17 +0100, Marek Szyprowski wrote:
> lt9611_sleep_setup() writes 0x8023 = 0x01, which overrides the ADDR
> strap and moves the chip to I2C address 0x3b, and then configures the
> ADDR pin as an output (0x8157/0x8149). On boards where the pin is
> strapped low (address 0x39, e.g. Thundercomm RUBIK Pi 3) the chip
> becomes unreachable as soon as the bridge is disabled: all further
> register accesses NACK and on resume the bridge fails with "power on
> failed", leaving HDMI dead until reboot.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: lt9611: Don't override ADDR strap when strapped low
      commit: 450839d32bb233f5a1cd704ef68104e69b276247

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



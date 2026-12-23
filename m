Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034451;
	b=xQth6JgD+Wc3zwhLGmt6OEsMLRd3LJ89akp+JblkDTeLYas79t0ufiEnexQRyT4ob6R6
	 98Zlne1fFFBVbRiiFxgN/1TvYaK1i6mxXdDOX+wZW7ukKTmTpJV9jpCDR37P2/0nGGCS9
	 99da9/YHk6iOD2XtQgeQfxvZpKniFfNW4aDwAbTvWSGLY4QnOxgR2GeiEk6FoQVI31QJL
	 g4iI/hhcHG7ORW2fkycDkQrp9VHJtrNq6x1pB32Lh4z2fo3rvael58GXZ9QgEzPWG96xF
	 2JMAqU2stS3WA87KIu/Z3m2YIzdjbT6f6AbAwdbWo38imj0X0ObzWenVYdnMSvhfY9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
	b=SUAZmKmZ1dPQKar+WQ0VOLNkUtUsfidXgOBxofDL3/3fAiiOOXtFdHwiI65vCAHw8yi7
	 dYUiJ7ED4tNPqOy3L4Cgbxbz9vOokBLzh/H31fJpAboV9vcj5Qej969yd5O4zLr4IENAB
	 i6divs7J3Ttf6UAbvmaKfHs8tVTFe/mynkOwlJsvUc3rufXJU77p021o8B8fF54GLwzNI
	 uYUxj04PmmVLtoLZoa7dhJzlrkXKtk8KHEv+MjZqTy7MSIExDBjyvlfE+ZN2dmuFKuhU+
	 HbPVXFzmU3bF+60eL/tj08nAPufAU4c2xKf0EaSLpLRQUtc5QVOnKa/1joLAFZJyB9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908FB606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 14:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5588e01920so345729866b.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 06:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798034449; x=1798639249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=laPJ2j1pIyyZLJ3G1OJJ+jeC7WAsWFrdTG4EbLa3w764GkcCF6nqyu9dLeGyReJLVY
         fB0HTQ60fLTpVQc/90kasGPw7znnrZrXY4nRZPSpgNWBUtuKhtWP60c0XNfJ99e8Tt30
         vIAKOVjbLGdx/ZSxlPZ4cuZlJcKABR/B/fxYc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034449; x=1798639249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=l/ZsAPlZSRUhFc06Qk1a4cKZUSnxmzqWKiqVkWxXwToywIO3165wpuV5hN7zjYsdsK
         lgWuAp/YOFsAcPjVIqf8EM7M8+k13sBYs3eG5fdRWnU73Id8jxcfUw5s9PjyU/0Xgtfv
         J/eblGUbzw3G//zCkqE/cUBzD3juR++rH1CZU1qs539ttSe9R0UPqU4aoBzXCMBMaSbv
         lAhzzw73leuwtdQoM4fL8+TNS1YYMJDK7+Y6kyPgm2FeMSmGLsbDzcQRLcL7GdumSXty
         4832OwQwRavRvCm4jpgiLfOGUv8HgppyONTDMy9E094mxDQPTK2ALP8fvVI6e0TYxeFn
         xTUw==
X-Forwarded-Encrypted: i=1; AL+hErGtNdSx9FayvEDWPZNVBcOd9YB9zQ8QokGZ7dt6IZAMVo3XzS2IV5KT1xGE+0MjON56asLzra8BgPWzKL75@vger.kernel.org
X-Gm-Message-State: AB4q+uFcCU9xcFiT7VG4WPhkozGHTLh/fm8AhFWL42hv0tsYrRPiWJ2a
	CCm5wFFwawdfu7A0fR/6GxSX9XH8b1Mxz55lQv2H1JBGR5CizNRB0J5kwHeM4mXCDQ==
X-Gm-Gg: AZFdTZcofeH44CJz8PNbNnVrn4pEIaQ8WolejMFPrkCOVBLQMEuUUYq0tLSyWN5YPZb
	CmZVRjpw5nclM808agyz++H7nU2LjlWBX/3I2bvzDKEUH434MC0eYPr6IdiyndV3hE95DPMNV8r
	k+BlXs+NeELFDNsZxvisTaHVI6FqjgvjYl9aetENDIcVTwo5LtwSifCt1wtkT7jO4WC5y863Ygx
	0k35nEVwdglawQEafsk9Q+KBW+mhN7A9UZsraiwQVnwgX7dndETaWDWEFpJCmAdedLPT1fFfD90
	leAlKTtGIOeiVl5QFr+GkeUsluFHVx5dLBT3Urpe9kjm/Rd28kHQG4LSrgQ4M479VpLLkuXq/JK
	SB/sihXS0LP0avpfKgXx7P5+Lyh4v7i5UHkzqimokw+LRQ/c5naI3c+AnBeoIRPZ2TW9qrNFgWy
	IpzaLuJ0d3eCwW2z4icZZaAwpFov7Xwnyt7IneiVtp+ghgLODbm4f6n2Mu9wbnj/sUqbGniZ2Gw
	ikX7ICh7+Dt7MGJx2LCe1TEIF7HxYO8MnBOIdLM+1B7l4IssDBF38bcuTF7o/YswpOjmwLyX/y5
	ZJP6RnZFWCsViQSpA9RVNvJTkMYeGesl4xDF1UWH6Z7k2TL2T9BEYoktr6TjdIhVlobNuol0H5b
	x+IqJvDF+T0E/AJlbfg==
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id a640c23a62f3a-c59e139e0f0mr491734166b.28.1798034448831;
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
Received: from localhost (66.122.147.34.bc.googleusercontent.com. [34.147.122.66])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5cb4bcsm331284966b.25.2026.12.23.06.00.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
From: Andrei Kuchynski <akuchynski@chromium.org>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Wed, 23 Dec 2026 14:00:47 +0000
Message-ID: <20261223140047.1414687-1-akuchynski@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-2-tvlad744@gmail.com>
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

On Fri, Dec 11, 2026 at 06:16:02PM +0200, Vladyslav Tymoshchuk wrote:
> Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
> same UCSI instance again after unregistering it. ucsi_unregister() leaves
> ucsi->connector pointing to freed memory, ucsi->ntfy set and
> EVENT_PENDING possibly set, which leads to use-after-free, double-free
> on a failed re-init, or dropped connector change events.
>
> Clear all three on unregister, and serialize ucsi_connector_change() with
> updates to ucsi->ntfy and ucsi->connector using a spinlock so a
> concurrent notification cannot schedule work on freed connectors.

Hi Vladyslav,

We need to protect ucsi->connector only, not ucsi->ntfy. Since only
ucsi->connector can lead to use-after-free. I would:
1. Keep the ucsi_connector_change() changes as you propose.

2. ucsi_init():
	for (...)
		ucsi_register_port();
	ucsi->ntfy = ntfy;
	scoped_guard()
		ucsi->connector = connector;

3. ucsi_unregister():
	scoped_guard()
		ucsi->connector = NULL;
	ucsi->ntfy = 0;
	for (...)
		ucsi_unregister_port(&connector[i]);
	kfree(connector);

4. Add at the very beginning of ucsi_unregister_port(), before
mutex_lock(&con->lock):
	disable_work_sync(&con->work);
This will cancel/wait for any work scheduled earlier.

Thanks,
Andrei

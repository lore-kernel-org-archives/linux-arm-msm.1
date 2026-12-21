Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816231;
	b=IBPypdSMXeAzTX7FHd98N2wLJEIcXpNLD/6pl7EiLF0XVrLkzHH1S/v3OGDXbxNcMsbb
	 BfNBigT/b0iymBJXiZHUbeoDCkYcXc78pkp3GCbIkOtOVPospBfGmogGaSuUST39rxFRO
	 vexkLhhyIscazsDIiLWOQPDc05vGdX8Q8U8cpvaAtzy/qIJrYOQhdbIfWNWu4FwIbK5p8
	 sLBbNTN4C9nr9NMyOYhZF8s8pTFv0xv3cHXgdpN3ZdwUEECO+m+Zx2dyB13udrf3pnnQi
	 5oj6fVWCPgk14q0d+l07YUgdyyf8q54CGp/YI5GG3bYKWFv5mpLqs72f6vHEXkE2hhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
	b=x9KWSXUYPNaNXMwCZ2ZAOkkdEUDU8XmmKMXtWx5v3r1Sx4z5y4yQ/6Qg2FufyTmo3UJx
	 zPP0yffsjEYknmGXvqA2OIcrTdpTJf/VIy3LOHlhNikKFAq2YtHD9itkR6m6vQLEmnWXf
	 8PsjWzZ0BW5gbwz4gKOhydEpobuaT2IB9bxpfhL9s2gth5EhevbUm8XGT2RsIfxa4Kd6u
	 n3wNNDLBTD8ojFlDBVQXgT0L0VZNACZZ9rl6nrXTLm7/vQqy+hRvvsUhrFtVFOLUDLbVQ
	 xUZm+FP3J6JXmJnnBNSAaBVr4gL/eYobimjOjxpIbgosq5e+vDSUI3DbZFAgtUJsHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp3Io0j1;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1013606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1013606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hp3Io0j1
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9215934a14cso44715946d6.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816230; x=1798421030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
        b=Hp3Io0j1DChuxHA7ogLIP/IdxxkvVY9qBgONUxfiVEs0XbqJ8/nBUbHfVG111alwJ6
         1YLJEqQLOtWZ4IlnWSA2tT/poivqXSk8UuKXeiTgWrByb3TgjU0xnxplPCwTDqxiZ0Fe
         oh4/4cKYqst4Pfx/pL7uhx/oC6fHpqdqOJmYfKXCTuyeLnWq9APZVAGm3E7wPGcmyyZO
         uUxHi0374Aynfe/hqPT/h5p/vc56vvYUOk8NL5sygWVdJitOtODmhyxInvHmmpToswMj
         tXHLS811zGop/4G2Jp5ZWaRJKYzvw4nVREvyophLFep8bcqCc+f51bf04dqHj6aQif/1
         qUiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816230; x=1798421030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UsH08e9LueBFNmmifVPPzsu7B5rTPQubM8FFuuLy8s=;
        b=DoCgkB2ei8s/FLNCggwrQp1/rTsipC7eAeqEpsmk3Im9jBAcK3PZYyrwCbTeLWm+ol
         +vikHNTAHdowYSBwdKQKseDFLjy+Y+Q7ZtXYHqh+c1Q4pquZX7mxi8bXrW8oUd0/awL/
         kyzIlmIkkncwg7N12aIJr8k0BmLCWaSbjUUX+dFM6fJDkRneETK/ArRWsuI2DxHG4u8J
         sWkXmvT9HAwFCQ+qLaFd2zyZMs9vHQiDWA7X8Pa2Akx87mLciNgGx9UnFSsinNaftkzy
         anX/a79nO/PkECJBvPCdtInbB3uBiPlargAhjH4f7GyTOBoUNONz5/fwt3WVMzBD82IW
         rC5Q==
X-Gm-Message-State: AB4q+uHFbvTFq3IlYpT/RcVTC5HTrkI+SiYvwUe3+ZOgpdFBn+DGDQ5x
	YIByxaKHInGdHKGRqdpHqub2N2rN4wU3rkyDX6P8FBa4UC4gZJ9T+kOQ
X-Gm-Gg: AZFdTZf6bYIN7uWPuzytxyYf+597I0WSfj2wzMR7TH9W6C83wFj2RvP1QAS+prajXq5
	wyRMLA64BQQjmr06oTuBRwfeJfgTtYSfjCL41+/sd2BtDrRvm785KuvucJcKiivaIDrAZL4QPpL
	EqFbqWG7Hc7thDnFznf1riCl/EJ0narJ+KXSIWoUqtiWkASgjhQBSkxJl99IcZTdyd/11BIxFR4
	2ZDZxySIpsCKay/iLhXrmPee3OUl9mASCsZNVwcCONuoyAMvaU768BW69k6klBvJLmb0rq35nSd
	3sbPo8SIIeT/Q+YcOVsGyHhzM0LWuKr/nBKufGD45gnIyUTvfZwW/8Pjrp9m+G4RL2ACTj6GsPe
	HJXskiINT50e6vihR4rivQXBVQUjaYJwVgsAE1Vo6gCaOEW8g8UgHwn0CSRHyV7p12cdaPJrJfm
	6MFkbKeDZX5aisptR+gQhAckOQG6JFNwF9F7CWyfB5p5faefMNVh6XBRcEZKKHiRic6WEH3Zd30
	Ed7kGi47FXZdHqSGZd408yvB9K0/dyE/qPBg5X5Fmnub+vvQQdOel0TZi/i35hdfItENo+h0b13
	dqeHTJTYLah7cIdO5PhKQr5OV3USqXTl9eXZie2D6tPsTldumOTdmhzhXI5KJYp/g9FfMvKUasD
	TDRYCRQ2M0P4w+yXDI7P8wxsKRq6ngA==
X-Received: by 2002:a05:6214:1248:b0:921:7815:2632 with SMTP id 6a1803df08f44-9246edc9458mr104943516d6.57.1797816229963;
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/5] slimbus: qcom-ngd-ctrl: Prevent manual unbind of the NGD device
Date: Mon, 21 Dec 2026 01:23:33 +0000
Message-ID: <20261221012340.24138-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

The NGD device is created and used by the controller driver, which
keeps the SSR/PDR callbacks, the interrupt and ngd_up_work active until
qcom_slim_ngd_ctrl_remove(). Unbinding only the NGD device through
sysfs frees ctrl->ngd under them, leading to NULL pointer dereferences,
and tears down the QMI handle without ssr_lock, so a concurrent "down"
notification can free it a second time.

Suppress the bind/unbind attributes of the NGD driver.

Found by static analysis.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 9edeeec14..bfd7084c8 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1847,6 +1847,7 @@ static struct platform_driver qcom_slim_ngd_driver = {
 		.name = QCOM_SLIM_NGD_DRV_NAME,
 		.pm = &qcom_slim_ngd_dev_pm_ops,
 		.support_driver_override = true,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.34.1


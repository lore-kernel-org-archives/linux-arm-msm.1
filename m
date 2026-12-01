Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124315;
	b=GK0dpG+Lv/5SVnWzcdpSm0Cr3IytbCDKMWisag5OeYcw0vcD9ectkIlR5wm9s03Hn/fj
	 8SSwTwhrHUjK4Cm51u3PMw/bUic0MLvrjiDG+O5he2WuiXjXX8XUSqByEGK7aMyo/VHdW
	 KwKaoiB5kaheZsNKclxAoCQayYySnzYmYf7kSmHT/4qC8d4H5/W3jkd/VHmukvafScn8u
	 6XkTL2qs/k3Yn+JojTc63KENPaDcEwsRc0Ge2nRCZezc+kh/b1xM3/yRn96GCWK1v/lW2
	 Ef+PCq9A7D3fhO53v9OWlwrIZaSlw0NM+8K6g4o8z4AKNRrEQpmynk37Jxov8ZP+OQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=LyUqoS3yNEJ1c+VDKrgpviF4BCp7IN8pTE1D57G6Jhs=;
	b=oDVvHept/3WkdudjD7l5OxrXoNK1xdKB7tefPV6F4jfMx4OS6KnnhDX//K99VIR8DT7g
	 Y/dPuMZmi1pukRn4S3Z61nU1BW+7J8A90pj0QRxC0u16LfI4urlUKlx5LVgz7b7zjv331
	 KKZPEH9XKw5P04r70MLkn/7K+TvZCb8bgGqBZYBxIfHeRohAUHCH62ozwTcL+4IEBD/p7
	 jt+9ukE/kA8c6XQd6I/LvZYgk2APMirXwSAoOZ24kHNPFm/6F4aonxqLtR9W9pv/nsYfR
	 gdpvZqJKAolGOVtYaGNOyiW3CqBqriokZvXTVKI7cSQ3Sz3N1IYC+JEgDWUzcTXkbvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dywNtMgN;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14923606A680
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14923606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dywNtMgN
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11217981f8f.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796124313; x=1796729113; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LyUqoS3yNEJ1c+VDKrgpviF4BCp7IN8pTE1D57G6Jhs=;
        b=dywNtMgNgSCZfxkm3+NXsYUQo8xZXwGSLY8+Dy3MAmV6A35xH5BvAalasp9QU05/XI
         EyK1bs3k8QhLaLPklAEMH4+NZAkiuFNGAXsT9E5mKTJdzuYGEx1K3sxGw0bq1024cCnW
         BRPEzjFrLguxEUOA83Hr4jmI3Yl+20vwN/RVE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124313; x=1796729113;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LyUqoS3yNEJ1c+VDKrgpviF4BCp7IN8pTE1D57G6Jhs=;
        b=fOwkqeVEugMGhqWFA29d3E/OsYt0NGH9oF9GH18P5MGSXIMgTodBMWG6ReZhuElHpr
         khZXXDAOAOTMhoMZ0km6yDA172fQ1RF7PRdnPgMgUGuiKWzfAbKRXYi1EhUtDnSeLXZ7
         WaZna7U7x/uPpmkcf4TDZCAU544RB6n1chjhJxI685BeaLUmIN7Q+7BBlKEE52ml/9x7
         i7oIA0xLPBtMm5Uub2HiWST6GREfqjWb4sj33Ece2vtdtyItEgt1uR2dtl5klfl0WG0p
         iqpa7XnQpdQstuPDuYRpoTX3MBPDDZSnR+PT8wNndtGK+MaBX8cBlBNJnaAofJzeJ5t7
         qe1g==
X-Forwarded-Encrypted: i=1; AL+hErF9JIp7Ah37YRg2b5YWOUyf/oZhgrVCzu5c4XkYFzLG07Vd+ZFyhhiNjVWyP92+Q059l06qyOA9YrW/Vycx@vger.kernel.org
X-Gm-Message-State: APuU4Z9zs6Yi163m1J499ARMgYg83m+0DhwSPgagrm949Vpy0sAxOt21
	pEO29YAMzwaru1ZrxWbhYFw0OjhdT2LIbca1oU9nt53u9cn4+UnGdd/TGtm6BvRm2i6XVxOPc2z
	YvGurla5yi0VkT8+QMSx/L7dBLaoybo83DFG0u4d2RQqg+Wxc8BOCQ3qP1pYS
X-Gm-Gg: AZFdTZeBsLHQkSsrF7NK9wOdCSkogfUhxAwHRNz74InQAt+yp3opRMetcJs7kwlOMf/
	w+DT8NlEc0keZwzuZFwP8psqIR8GvqZNjZrfjMqRqJdH4b/f/luIhAPvGIti9E/ahHtUKIX76uu
	oRG5+3xeJUomMglXULCjQqexq9Cyw+Vjs5PZ5eM9UQIxQVs9KRWyO/QzTj6NG6fyJln2MPnjFAI
	1XT+mhYMluibehX3pbtJsEwYNZrJriIjwpF5d9cA0QyQha0IVD8eOJfUpSqs5PQ3d7PJ6dc9NQK
	LiqoXrV3yaMVujoofVrdNx+IL6tUaQB7JyqMGW7HwcDtRgfJvqLBaxSfbW6+YrZhZ9qgLH+Rfww
	RKqFDctwaFmxi/IZoxTqne1XtPUw+WMVSv7lH+RiSFpm7vDJ8y8lFzNignPleQORhtNpC48feUu
	2rll6i4OIFGeLD7L2C/cbcsloca8Kmjqmh+m2atTUtBSOyyP1/gUcW51A89XCYU+IifLQXyuzRK
	LuWxyAlLemgxXDp4mve9bE0gwRc0u2sakDaNo6V3qloiHvL3JVWiKL0YbQRSiOcvP3Zh+OL0gkf
	7+HPt+10XzkQBSOK8+w7ZHj/+5TZlnzKjT5pKR3rV/mPsIyg4A/ULB62CJX9eg==
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr57316221f8f.27.1796124313311;
        Tue, 01 Dec 2026 03:25:13 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm69963890f8f.50.2026.12.01.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:25:13 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: skip DPn_BLOCK_CTRL_1 for ports without a word length
Date: Tue,  1 Dec 2026 12:25:10 +0100
Message-ID: <20261201112510.150238-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201104714.142340-1-r.mereu.kernel@arduino.cc>
References: <20261201104714.142340-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

On Tue, Dec 01, 2026 at 11:47:14AM +0100, Riccardo Mereu wrote:
> qcom_swrm_compute_params() fills a port's port_params only when the DT
> gives that port a word length (qcom,ports-word-length != 0xff).

Please drop this one. Srinivas already posted a more complete fix for
the same problem:

https://lore.kernel.org/all/20261125103825.936939-2-srinivas.kandagatla@oss.qualcomm.com/

Sorry for the noise, I had missed it.

Thanks,
Riccardo

-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.

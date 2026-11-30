Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=aceUDtAC7r853ZSMj+PpqTuN3R7cWiw/fBLqwX1DQ9nvBhbDgqYDIdkFSHBQ3BLcr7YM
	 c2AU9jTSlxDL7sHzgwvvUpTxEhZfDS8m/pz8Lmx8btqWdMxJlRm3eY2STYHn1jJeuJp5+
	 bPDjxAm34eUvMUM/4ONJnK+T4UGIzBRkLeN6QFVA44bfsvywtL0K5VwzUjQHX2mAH9fzp
	 TxMUv5S+qpHL4H/bAiP/A2vAiEW1E6bYYSzxCH2CC1m9R68Fgi9jxIu/8y3h05tJ2//Cd
	 Afml2EvjhDPl4Vbf2Ch77pa2v0rAZkP2mvB4O0U1IVrm/t3ZUGjUSUMJOqQmfe7yz1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=gutMjuLl1nwHOconj3td9coewuNA/ItU2nnb76+Y2ZCgixDHSfY1OqIeobxMQ7q7E9VJ
	 FHbF7zk5bUcBZx5H89IC5eQTxlv6DGPKG1NHD5/C3cGAm1bofjEyb9q16gfmuvuSMoI6D
	 4zgix2+p17iyRx6V3AbugzvrmWzRReVWH8pca8XLkGC8ZkT5QwfXeEiiK2xWLgSwarNbB
	 I1t434nWWnz17QpyCx4IeEwH0ISsBGAsXkdDmrWNXNmBHa7ba2rEWRPC34jkcgRtoa76v
	 CHVNHmEFPVnIuUlz8UHx94t2eVUfv5gM05qRZSzEyeZEiZcQlDoBNCvfgndy552aMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ECB606A6AA
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ECB606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso94639035e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=BYI+omzHkVFM/G5Z64YbRQFULtQJ3Mcwr13+yvEctRTDcKHZNnh+FYP2jhnw3ATwXT
         BiDYHImI/DCrx8EM5T5fSw9anqoP8s7HFa8OhzRuA/IM60VhQe5LBa7jSREPTnnmQbKS
         MpTTs3Edqfh6tpQtQEjtH6ux8IEvf9NtSCv/4p+03zzpUo2scb6w6OY9sSqD855kvvK4
         6oRtsIYA9QR+bbF3oDXdqhyyFvhv2LSL8+t1OK7xHpk/WLF2X9h9nR10MNwRKo3qhg6X
         lUK5zy9asGEH4zXqdCPsSZ7c8sel0Y48GICv17O5Z9Q0RjaP2BLHyfGGflFcwdgpZ3W+
         QnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=ljMOKdy6hS3rbbE+46k01cKr3oZlKgYO5d9ASjifItF42R5sSynMFieXoiMO5m0poz
         SKeGUYFw94UYx/9GLU4GoxViIkp2cYmvgduzbsvPAU8Ra/ly2PYxXqan8MEZsgn10JJx
         4P+8Xp3IWs96wSI92l4MzTQqGOBZeVNSu+tFtOSqJhsLaY0yyg1BkKAHXZJ7Updcy5Iu
         lWwD8e2rcpYEjvSWujK3LnhbJuGZCWI1Yp17JQIpxtZezZekSbUH5cEkR0HcONOadT23
         a7IhoJ+bdpLr1lfQEOpMcE+ePCwJV95CXXDJL3h4rwU+9uaTHbQV7+HTvCW9njH452N2
         qWAw==
X-Gm-Message-State: APuU4Z9aiQglhPTghZr21vrQ1PC2+i+a66wHKCgYRRbgxX+7EyYnRx9g
	DStp9HWAFNYXb9239RRtyyzU3Sliu1hxc5JPDiRgNOYsPIpttTUuVAH1
X-Gm-Gg: AZFdTZfGwyDZL1XzaW3Q297I+suc4Rjo1mECXjUfoDue5KmW7sIaNcTqanq7ZephtHk
	vNRQsRg4ad7aiKQIM29k3OYM5qQRuLX9rz/LJ12AeltUz2AYWuUlz8JtTGb6pPgH6NnsLaQgb85
	rX/5OFhpFyDWm3o2ZrtptRLTLiMcdDVuuxZIIX9MDdSWnSMLNc6+arA7jjqAq8gDcQ/EJfjSYPu
	TdjOEUVQNiZjUKvJ1mQhf4rnehV525aJYiw5WvlE5MZBmvth5qOzys7Ln+MAvVLZTGhZZCPjm7K
	6qxb7WWpMNHNk7ELOws/jOql6kPXRpVCC+9GWLHTBnJ7yJFttXVpqTlxBJuJFOdsT5AH7bvmYN3
	41C8pXD38GK53Jig7zo/Pe3nBLqXPA59wVsDPej6V3l8AyzOBK9OMpM5SDnhZfkO/YmDmv/UuOz
	wSsDabeMajCKJIbr+mwV/6mlxIpuMPhyrfzKfY4nxm9macN8ePamCbqRay/JZqk/AhNLS0a8M45
	XujC7cp5ZaVF5JTElEnrFLiAEBnzPaTZiFRCcauFmDuttF8h4Pyx11UJZ85kTBFYY7P7tWASVYT
	PPcrOyi/Jqv04G6x5c0QvVKLRto=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav

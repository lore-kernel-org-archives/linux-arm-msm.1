Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746592;
	b=hnwQ55aIQVOBV3F4BiUD5q/aOVMztXFlW9E6RdMtZC5R6edAsaNlRxixHU5sOjsgeEGU
	 J9PN3+4IJi8VyiRIJXFitNntM8IeM9ionmRVEjZLff4NdmzXPNxo6FIhaNMpCrag2MhT6
	 EUhbg+SEC5pie3cKddyu9xKcNzBYSRl5DCxn6qaIS+4Dd3YjPQ4PmZyTzNOPLEslyCDGH
	 jrQU5ol/w8e7OCBduij4dzqFeFepHZmJVoa+dDJkDrXQeggcdTh8vFpgyhXpkMxjoOW+4
	 SUt7imPuRgZysiqXKyxKPMgRW/XBeQFwIDBTAQKZZkawO0fJGdGVerJJXc19s0/dPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
	b=2U3CVIuOy+qESxIpZ5iA2x4x5CUiLP9uFzeeTBEYt4hCuZa10zZI9LUPwBWOp3q0KSRZ
	 59x4u0F1DoDii6KpIRlgiqFFbI3lJVXAIyM1JZV/naf/uO5NpycY6618bd4qZISHvEQBA
	 nGPqGRR/6j1w04vLQEvuDy6Y7uC36gqEGXJ/fXJNdZNBP29p0FeOVg6d1sYaDZObKPqss
	 4DoZO+teR2t5ESVl5BDAZIqr3F5TSLp8NKKH/swKW+yEFyNBItOELx56ihX0nHwPl05r5
	 FV5LnTN6tXTCa5GeVKOs9G9T2QxpsQWEfkaFu6Hgw4lVIaMawXIXglcbWFy9pGFgEJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxsYMrjn;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2668D606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 16:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2668D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxsYMrjn
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9215934a14cso14126d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796746591; x=1797351391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
        b=UxsYMrjnInLXIs2ceedzjaJDBPRyxhl4N6ACivAj5gMsRNuxwal/k+5X0jdB0Xe3bQ
         6m5BUsKHK5KBbapZScUDfoya/FIcepQRMQIJvFsrLKEJN4jbRl5nmZujijxm4wA7cfC/
         gWhXncSDZz4vgBKMSpkdVQ4kzDl2i/6onGnQQ3f9R+AGqAtF4TB3Zsk28XmenXzsNllV
         YIaDTVgc5fPWJDH/KrjLN38sc/lBKrJJl/wHRHEowRxNeKmprcPxSkGPBVen4h2bFyhP
         Bh4mxL1ghzQqBIPiSpjuKviuiTWxySKyVASFFUpeqnzw8QzTfB361nq9YDYt4ix2M0yD
         gpEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746591; x=1797351391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UYtVCNOhxS3DgtzlPTkV0T+JQmNfXVt11Q1q6QeYzTI=;
        b=PPnonPefyjmwYS/SisWmDMx76khZh304TdM/ectwbDbuv+t6E7vUzl3CgfOEBpx6I6
         bee6xdg5jQjO2vfDJ3/22HEhSj/lLRrgVbWBkjjsA/0CU6TlENO6RVR5ufVoXavINibg
         mIEeBWJR4qac5W3pTdwLnzEjfvbCpOS+YkAsSpJx3zMaT5DGrGlIMPF09MpMnDgd1JlN
         ZveXNKP5dMYkRw04BTGaZbsgiyKwKgLEOkL0PhvYMiJVZpW/FOm1zdR/SgfRieJehrXt
         SmuPg+gzBVZhZfjFp/Bbn1Kkh+kZx+ZZnkEcOt4RekwFcpX4koh9QVdB5UG1BdyqxHTT
         A6Ow==
X-Forwarded-Encrypted: i=1; AL+hErE+jCbxr5cO2jPqDC5ze3ZJgst84OIQdj1cY2Airc7/fuxfBC8hUp6B9bRYbSFsEYN79gzYdJCBIxe3OqCa@vger.kernel.org
X-Gm-Message-State: AB4q+uHEe9spDh6QwKWftFygNlLxPSg2vHaiW67J33NgdTA/g1NxVB3/
	W1jmBUiPxV6dvdCBIEcdJMmS7JMN/dEtPfIz17TQMvls5hDZpcYyKWzrA33zVkopSdE=
X-Gm-Gg: AZFdTZd64YImz4YWuVywpW7Zf+Fxspo6q1P0BtBTG/e2oAFTztbb3247qQX8+P7N7tv
	AwWJ7Olz3aSx3UVKoSipo1u26+Brtlxg2xBEA6aqLov9kgr8l1wGPAd101ZrP3wPi31X3BYNNkw
	neScpDDrgtomb/jBg9D8qvFm6dii5c4SJj50rfDuQ3DDlxP0xe5M9aFFwMCBvX4NGfAvH89IKxz
	GOKiX46+3qqIruwjJ0zBL3qyNM/iSL0T9UjaYmF7XmBwyL+FfeoDQkw28MF4XcppkNdgZWeXDFB
	zskdB7jll8VxdxwncBdXRdydFU1AjxlNzFb3KbAIR1Ppx4LMwPYyU6bwXR7+mU1uTfPiRePQ5h0
	4GBTmPERXqwWryu4cI8pny+iUCE2dYk/qP2MoSLvYcDGvvNG0Lg1h77Ed0zU0TnQNBECvTtXHvC
	WV6ijfjaCJUWgpgyKTdgUC8zVwCXuEEv8bE83nxRA64u2RMHQocO4Pjo10yvJ1gWYUgX8kiG1uV
	0xq46OTJdreOq0uC2SM5lNzQQrqbowS5ei3bPUvu8C2yuvFFlzm2LWuPVYUCb7TCLuLfNC2e2Lr
	RnEVxQrQiw==
X-Received: by 2002:a05:6214:2241:b0:921:d494:4a96 with SMTP id 6a1803df08f44-921e244e60bmr218701716d6.14.1796746591161;
        Tue, 08 Dec 2026 08:16:31 -0800 (PST)
Received: from behemoth ([2605:a601:9b7d:cc00::b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm118286016d6.32.2026.12.08.08.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:16:30 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Lloyd Hazlett <lloyd.hazlett@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block definition
Date: Tue,  8 Dec 2026 11:16:29 -0500
Message-ID: <20261208161629.14434-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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

On Tue, 08 Dec 2026 18:23:52 +0800, Wenmeng Liu wrote:
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]

Re-tested on a Dell XPS 13 9345 on 7.4-rc5 with the board DT [1] and
csiphy4 switched to RPMHPD_MX: two consecutive 10-frame RAW10 captures
via CAMSS and a 30-frame capture at ~30 fps through libcamera's
software ISP succeeded with no CAMSS, CSIPHY, or rpmhpd errors, and the
sensor's 2.8 V supply and privacy LED returned to idle afterward. The
carried Tested-by still holds.

[1] https://lore.kernel.org/all/20261011204125.8357-1-lnicoara@thinkoid.org/

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345

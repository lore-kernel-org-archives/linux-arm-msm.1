Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341713;
	b=4PkxfDNqfTmBJalLEzH/qUH4hzeu0asvDnGfwzzF09WSiUGnnWWrZt8afVo+1/ySbdDE
	 mIhcuOL7j1+25Ne5cXroYVvZP5ZywG4fNkMtrlrDbxceJBueJQRf9TKlFfCiLsB+SQNlr
	 xAS/oL8x2UJXNiti/90wsuNfhD4T+p3KSOUGRIMFxcWuCkJMkWxAwqPhbNVaGd5J3sUJl
	 m7u8j9mekStpGUW8jRRFGLWQrZtpQRC4Z6Ad4D8/CCaSEdYSQp2fB6A4oeYu7cOJv4/xM
	 cFC00n1Krd8aZ7pVp8SmBA/Gm9xd74haWTQmfDamJXQ9rlS7ho55Qk4Ps9pKcUjQ/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
	b=11D1IpbA+qfwiYkJXAiUjXiQDDUYbW4WMmA7ilFavxXSGd5NwMJQV04a0m6QNy/Dt6Kl
	 0WNJZ/CeIH4huzwfA9DiqLVsaHa/2i/Ij81wSMzGHub4IYVioBpoUFk/tctRIc+j6Ciii
	 K7MBuGmZnQ59jSJQ8p1T/rBQ4vdCiDDAwdFmNwDOfKD9ze5uJIyjOZFDjMqmvGH95LlN/
	 P30iAvqxhFQIuDkp96TbjH+12XFiTNteQIEqysl4Rqnsta1j9wK00GffP/GQ9SHx0fj2a
	 3YrUr0cQM/MyNhVnZK5ltCXzwqKClzxa/N6ILx1N8DP4rmjCgTGR7gyt1wc2KAlPvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="izD/SSgh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED9A606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=izD/SSgh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Xq6866899
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=; b=gVNIUfySpWLJd3Xu
	Daxp3cIsN9kiMzx+XRTf5/bfKqxBXy+0z/bhh0BT0wovIZ/CBw4q6Fcabi8+NT5E
	t17Ylne2ti3cKNiTIWyTIuHBf+sAiTLpA3KR9VGApDrwmF3wzIGu03nXUcbp//8X
	eG4micm9Nl6okO3GgjkTIof+46YmF3yZsIMwxNpRqwZwIi3qiy87NAMHhn27A+tU
	eC+dOtkt0RXvrS18pVt7MWuRbQgD7M5pwXAT3y4rhqFiqt4GtG9O6e91aLKm35TG
	sPX14CNt0ONhMrp9NA+Z99FFvAU/wYAx3lAL9r+knz/cUMepjaCblDrz/f+HyG67
	Tn6q1g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a301-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:35:11 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso654472b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341711; x=1797946511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=izD/SSghPUcBKzzCkLRuO52UcmSFJfvy7GkaeEJOokAG4dAuOKYcGjJoahpl71i+Ee
         cufrjEloUeM9qjigBCgHwtMaXmMTk7rRAou7hAS62W6aRwfiuhOTvjXkmBhQLtm2yFnA
         n6x17oJPwXG8J1jzvCDt6TAMGpaRZmCyrbownlwUGhjnbH/d1PvgudrytesnZF/QjTWy
         Oc9DeKlzitWVYWaslOkJAyzCWCQhzjc3cwM5WuSPVglfLWCfwJBWC9fsU1sBeOojsFw8
         Ku3LDGuGjKJnLzKOQ7m4sbFbfj7HgbvM1zYgOeX6mScnH5IuKoZCs/oiL6K6nVAjgV32
         lhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341711; x=1797946511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
        b=gaY/nHB95HShLCMbCn1TY/p5cjFWuWmL5tI5FYgKr2tWEi7edcPPER9aXdUbX7h1No
         ozlInrr+YNsaE+P1L2NT0Z0TOpz49kjfiag//rpLg/4XnhwxQzbU3c6/VSnU7GYkXyrq
         6Np0i4J+lRTH2Bgafigx0MVdpVYb1E1PFO+VHfAfbbG6Bj3YNKfIFwbTzRlBA+0tEOWw
         vTSLqErU2ZODDJ8alQ0lIZ7adO6LjmhRZOApcsCLSUOZkXDVN0iqcnOrDg0V8cIGKvpQ
         dpx3wpLBn3gnNA8FV5M9zZapjAqoOLyeU+QtyK4l6cagSxVJHtYao+iuNvFvYz7CP86N
         nXBg==
X-Gm-Message-State: AB4q+uFVrYF3CTGCqP7CYSQBCFlFkW1YfC7FahAehajOuM13b4BBm047
	UmNk/lEugmEiJmq3hYYxvB23FT/SbbwCcEvOZR9RuG5pIfjIPl4tWNqTHwJSUuIuI0VEAkdcaJY
	dBSKI+zPVvPUhSHlZp97Uev5uCMv+GCGpPiRb46JhNAAQOB53UOIHVzsvx4j7rAlvLp9E
X-Gm-Gg: AZFdTZdmKqbW/1Qy3DbC2uYHeyOcsOeUReBvEZ1Ax6RcpNvvbOBq0woTbTHkihufL8V
	Fi7/Te/LdYsKUxXhIKZiNBFHaWYOmZ8DdR9hgdXruDFW79qSz+ZMj0cozDXojMSUATvrF4oLNk+
	d5zmwsmb08VtDqG2PwaULplP7bdmUw+DXjtePaV1dpeJhKZCiAfnw3lXat+WtTK550Cm8VvTmN6
	zXFwQwiQgv1C3Iy3Ks5h6Dq5bkJTdo+EFUfyEquIvaSVwvNb8kV5HBh4d1PIQtr9kUNYcBgO32L
	gxW7dYpaoOnlvB9d88cDv2I2coAGIBNv0qWzBoJJizBW39b2nT5WGVOArHM5IcOlgAL5nNieqzY
	2KWl3aVCdTcZFQi6l8sHSM4R1jnAA0IKALYpBICe/AvEJrhY9UVZ/O+JAid5PrnfsKjwOCpE9cA
	==
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722064b3a.30.1797341711308;
        Tue, 15 Dec 2026 05:35:11 -0800 (PST)
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8ef4f400175mr1722019b3a.30.1797341710829;
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:35:10 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:42 +0530
Subject: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=755;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=DqoqClNEm1hXXElUAcz3ciRakq0kWX/3CTRWLMvr7c8=;
 b=uIfQ9mTkLpf5Iw2gbOOBdqGk24ZcWlEjm/7fW6LQdf6Mm2M5XoCIYpyaJ39cB3tr6hViSfNUy
 2iMG4+lUOuoBWH+mUsM/LmihnIJFxViqhraj1817Jj0zZgIXG7RXG7R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX0DUFLUQuUTTA
 EfaMzmgEOD6/53zeTP5EqHCIdj/s9YT9IuMPnCSAlwuppK72B5dDoUhcZrE8ywZJANlXNTrT3To
 baNP1Xv2Mqf8mUBQu7R++eaHD5YJok51CEU9LXCfUtahCUXc5x8LWDF7cPTSMVpOqhVxvg3D52c
 9LKIQ8ZmeJL+HJYLhsg7lvGb/HSa5peBxXBwxVRZAiDzcx4rli5fYOe+aseidyKXkv8/KPCJBal
 ADxYrycxXdRvqKT2Dh1AA7t8SNJI/bW+NJQe2a02jdMJQCOPoMl3puEHWggIPNgslGsjGMMBb1Z
 ZrHrxJn+KBlY4e0BA61wdeqN2BWR0VK98mWHVyfKLIoSPQgVlWe7AeXumT4MQji19Q1SFLyDnVl
 5npGeV7bwujLUZKsf6LzKel6xrZArtXW6imKwHQECoG5EIhFOKJYrh8pn96ivg0xHTp9egXPiBU
 Qq4mxcJ7Lkt+8PGiPwg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b214210 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bOBbJXBpTyr2JeYZIkIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxogd6A1LHucf
 pAZ0ahm7xFsgw/Gue4sRpp9Di4SSwB1SRSacr3xYcdAZxcFOjxEbz8zUMCZCIu8n+/xYmu9JiUt
 kWgGbYlfWkP0TNoBM3LNxWnQQl5UzaQ=
X-Proofpoint-ORIG-GUID: Fiz5hO28c4RR1nE-UyLbnW_l5YjefiZN
X-Proofpoint-GUID: Fiz5hO28c4RR1nE-UyLbnW_l5YjefiZN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Add the secure firmware name property and enable GPU support on
Maili MTP device.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..411873efdb53 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -805,6 +805,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/maili/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0


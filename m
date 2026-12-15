Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347688;
	b=Z58HygfWCU3jjPrZbJVpvvOelaV5CfEEYYmZI2Fl2rmrO7H4YwL68Ux2TM+SAYjgkolJ
	 j6XjhtYCLlIL+XQk27H0ZcxQQ/Sax4s75cPT/pmVF+KUmFyXyjqXI2ahE4zj4hHJgn/2l
	 mKc0uINSz+aQtV6ewgayPHv6m+681BBysx1NuH55HBS14nWLTWZbYJs3uMFm1WcH00nZ7
	 KkIbHdZ5PD0GZrJ9IfJWT7wLE78+tPuXmcxTxsuG6FFs8QQKDm5WY65bxzD17wGsy/TAa
	 j8b450QZXxgjIgsQqwlcCKzEeneNM3hU72RVh903A8n0Tg/oYrF4yvFqHWLKWzYGAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=IIpPRSueccWo9f/ifFUvPXvBx8yFlnfuYfQtnV2K2LZ/D7WglAdF9ra3ouAaC+J6eaF6
	 ZADMoQWPmdwhhVHknHOCBithMLTugpTvtnMSgH3Oa85z5k1Ks0vDVN0c2jTGk6JxiOowx
	 VhOfitqr53LSCF2190yY0wbfHQ9jo9oIgt0vG4fipBzR3P1Fa/apVV1zzwwtxTQ+ORzgP
	 kNxW+EtdRv0F3fyWOG4viHrHTLSzd/SlKSJsBNCOwFAjnsZ5j1u5U7zSBxdUJCWUA6doX
	 zGy6ZbG0gwrDewEO+DQ1wDZEPqAHCESIddvb3ZyPReAmVdnXU0IRf3rkPjejAArChiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C66606A338
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C66606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1oC6469209
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=BspAZDGSUYIJxU83
	QqL1h/J4yt2XF1RK+kNl+9rpnMvtAzAPuQJFxw02d5WJNKkeOMKnz78qoZM65PsC
	CX3N1d1sT0TyMKBOr0Iokk5PiWX3xiX8ENwd7PDpvFW8vIR4H3ipD00ehmvHVqbK
	VngGO//qi3iUOxgYwdyDFjbjoFm0BhTpgUcfjztu56h+Rtl9XY3gaTkb4zUedwEH
	OxdLRJprRHpJZDu3qxYYvCfBgYYDIFFzpaLDHeRHhQALHG0BONWLpr571wqGiyv8
	PTNyTxccsKfVyG5/37+QHMML/xL5DD5qKvlIxJTQZCtxYtQa9dJNuKJdrhJzafI/
	aUv0xA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt1w1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:14:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05b674e3eso10951725ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347686; x=1797952486; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=gsleIXzeP0M0BVdkL+Hf+iWirt3Ep7ZYQgmVTbTQtYvcOnmIU0PN7khSNblxpANYk3
         k4NtgzlsFA2hKN9xkUBoI/NNz6i8f3XyMYXlOGKoQLL6DWy6p/eJFUfxuUNLzwprkL2z
         myvcmw8BgA1sBCFex1PqHY5r0d8jEiDtIUTNqgJVJ8uImzQA/EZwVmbLkIyUFJgV5b1z
         pEfyKkoyAlQDcM9sbBJElUa9/sf9jS6kQVioQt7BWlCsRoov3AEqJSWTTozZes+Fy7pk
         VU8Ddz2DVwHeC9zoXbL4VAXF4AIeJFVaLvlXfqvqXIDkNf4Qxpd9MhdxH2uRPo3lIx0K
         gEJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347686; x=1797952486;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=Q0v3oHAK6mrWucXJHLqqLHT1TB4zzn1hE+OIZCvnqK8mhpLePAsfrGWqCJE6I1/PnW
         fyMMh8XHcP/zvAgHZkAMGYZm6cRb0D5H4oVdMXpMLNCqT99taINcgiyhEXqQo9LMNYSA
         8S5fJTrUyrs4E2qGpJKdA+Nh1dKpZxqjmWAdx8JHdlWwh+DTNj2MU1P9/ddfAJagBp4E
         uxaXJ6KZhQWsPCS5s9mEywC+If/E5XmS1AHILhPzpDSrfyp8OYHLivKrXcbA7xCPCRSC
         UKZQu68QJKdJsK9T0PirkG9Ne9MjpU9PUKOfIKAR4Oot0ItF3RlvshI5vkHzovU6KsN4
         mmhg==
X-Gm-Message-State: AB4q+uGQTq+KhxPsKdJKwuHaWZwTssQkDqVE0CtOOy+VLFh5ybJm5A12
	HVzKwNFNz50A3r7H1q3Cq11gkQXYCv3kGXNBiQQGw2x8+5xJyH9zmhYerRH2dkajjNepIOB1Ejy
	DfoNt1Uy1y26ewC8CenSVoG8ZH+bgMOLpR+vvgK2dBa1h5O4tY0mZsKudtCCjFDRnSpLc
X-Gm-Gg: AZFdTZcOLKxqGKEHBEr4IlVV3h43XpStqs0lChu4qhmf4uAWH+ppqNPeVmW2h8tfzrr
	3Q3njICm+fchU9WuqbFlUbLgPlG9u1HL6NLVLkPJnPvXObAMea91qlgZWi3skRpWov5ImAqZz/x
	ySgxcXddeMCbpOWQiuuW/AEFPCF9h0G6UwPNy6DeEatmS6bCDjiN18nXNB+O7eNO0hFj26zf1b8
	YEAG5eB9VVOlRmHu+RdELbbHbwUWpE5QxENn2dmytsdZzdvPs6icC11deOnaa43rnW2ExMzh7vt
	S8cGbaw7qIrxN448g3jYCijGW4tnbX8al7hhTDAbvMe99dSpocXXjhI+lVXokUAm/eTIxcmTTz4
	93NL49trq6reztBnVd/f7UK8N5Qo8pWW9QtqF2K8Lkg7XG8vXYpfBA41ysBeZMnX30oXo4+qF1O
	tKAc9+g4sS
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306625ad.45.1797347685840;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306195ad.45.1797347685081;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm23329355ad.13.2026.12.15.07.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:44 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:43:59 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347664; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=OYNYK1c05UiHU9jI7kfgV58H1wyhPF2yCJ4Ja5XYJinnXJI3ONPR7CFIaG4iVQey8J4mRZiRb
 ucVtEKE7he7CBlhnogIH5COqa50xoXfCykWbhxj4UXuPfgK8MiIufrl
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: eYPu5HMo1-4KbWPswGILDJgyH95431tH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+hSNwn58dF9b
 OROa0N55qRj2Ifv8P7UBWhRM7ba9s7yR9xV1AX0EaYZDmMG1+O/CCXzeZzmDSIsQkdDS2H6YQEl
 UiZDceeVahhr0zrCL3ng7uriFR39qXA=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215966 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXxRWcJ+IhSA+/
 P1YX69fMovtP7vjGlYuHRUfn/97F9V4P2/NYN2j/u4F/bFo787dCeSZo8SGOqgrEvVtmCQFrN2n
 zC+PXZVWeKirGDPw0tgeN9Dzsl/p7h6PKaF1YF5KBbRrJPD7i/6kq2SKNZIw+O0RBtTSjjHQjip
 i+knVUKLq8GwsHHPzscEi0+Lr9Enet69nU8VwAA3FCDyVDylTkIPtfNp7c4eQsB4m90vytOJugv
 tV2jGQw0wXDzy3hzoufed4Ud1M3c4/f3lQHBEAauGmQwFwGcD6WV7McyNQVgISQw6+2sMGm/AQL
 POsCNo1U3ha1QmMAohcquA0r4R1oMDIYltX9vlHmV2VYXSXr0gmAHtuI0cVz8Cmk8vYbBCSqZMy
 xifUjNn7Z7R0Fg7IeUpcVEhSDVSfV4+SDf0p703i7be432UoXlurgOyXpRv3z6Qbb5Ozqx8Sfbt
 yiIBcXhiyRVfcFoaWYw==
X-Proofpoint-ORIG-GUID: eYPu5HMo1-4KbWPswGILDJgyH95431tH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0


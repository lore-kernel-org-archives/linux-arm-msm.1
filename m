Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205763;
	b=docyP1+qVeD+biIhCmBG2XK3N1kbvKYn+npprSQ9Ccq2Re+0MyIIv/XG1UyBGUOvVzr8
	 bavAWGB1jEc1yhyuf60h9FCsGkej+KHpkS2b3/h1cbujdFxw4KY1GYdyY+Z9o/xpA9iF4
	 8mzdkrDm1QEVkKk0RDm6UZLvjhraP0tDcAaGaqZhWhh107z0Q07OcScM1PsiQJvndYOft
	 WRCsO4N0ICNoiwxYmkiTBZcOTK7xwirL86n3o6chcoPZhk5eBGIa6WqznO3Hb8gyW7acF
	 e7H+O2Zuh2eILBbMbbcm+P1BMM8YCugZ9/a7nsedaLBkzDjMwXXSIcRAYdUIItiafNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
	b=k9EJXdLh1x2cUl2h33Hw5IvfvVA5rrYgH0boGkGbWK4B+fbrkZRlKGTzqZEiwRHBb6mX
	 qEY4JY6ogEqHqrLKrdgD1s+vIOLzgSX7YuMFAht4kgu54dBFCVnknZMPRt9riV5laClrI
	 9WtwAzSErEm9wq5eQravgT+yDmVSb16vqSfgiIGYMlKbtSYiwZ7rmtMgMGEObXyjb/QG6
	 3j4yh/cTpHDEcUqQtjiKEwbzkvcQI4hqQLKLt1Fi1ROlu5PfbicYdp4eOB8Cj98tSz5+f
	 aP6maZC0tX3aT6t8LErHQNcCUtxxPZ1qjZ7yJCpjgdFzEjuifyj/wjMJ71nIIC4AESQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466E9606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466E9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2BO2201403
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:02:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=; b=hj43zCJgHB7kC8tJ
	KrGmQFSRy4tP6B78CKxVdQgbW0DYUF/wHQvG2QRXFfNYEtpS0V0EONGydzmKeVJe
	fSMUmJzGXU6RLoXZEqJTJ1MhDoj8OFIDaEZCPl8Qeb0pfaENfrZcKItVgaqMwFpe
	ity1zFP1xl4ir1FY787zBQOoyVV5fKB3kf1Q13vJoM4IfFjsznbzIjcFJPWsDbxs
	2h1MqntyDuWVEmhinV49BOJ+RjpuC/wzxXITUbKCwRlTHRwQzWTGkbYA4rzu//Ne
	WlqfP9aqVKdsk6240FrVEJYD9VhN5CWJSP7IIuGwrbZN/fzOuqIftkw3Iw8cDkYt
	d8cSQg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j83u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:02:41 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92179251e32so133620516d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205761; x=1796810561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=fGuilbbRfZxTOCKGhZAd+UqBsFWjEwwbKnU9fLSYa44px8tLUoOc6NolvnZEgjW1Vq
         NNGpm6mPpy3xuuEBocIKubnn+CDGS6afZTfhDGKk1JagcCA2c8LPplgxpJ1kWcTNzaHH
         4qAjy7t4HLSrkB5U6v+87fmmxi+nmrdB2GhqLHIpSSRjlpc/bQnToEU71oR0uhFEt0PU
         /4u2n7KtEP9wbP61+gQs036zQ2AuLFS5bYwEqNNsLJ6QihthTF8geQ0INBA6xHTnBitT
         tgyuTfvD5zuvu/65l/60Y6TPsxlbgeVGgLHe03LvHp1Sg6GLBJCft8aC4FI8xL/J6VXR
         26CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205761; x=1796810561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=UxXDWHPD30DnnIWXEzje8K85+FWOtRMTecuh5Q/UEk/q40OKDeT1yXNAxj3LYQfA6o
         77nPLU33KeAxNXaIZOLaGDhuokjfg1BqPRwniuJNHGNFFl7o6xyKrh0Bu7i6V1CX0t1J
         tD5BD1vME9NR40GWeLvtB6fZBDg1G8zjAcepwH+kx+okX+RgwX/J3x28K1EQKbCJ5Qxq
         q4gYzoY8ugTz2R2IOEqNPduVChhDuPPfBNTk/ky85i/FIh7Djrl9ahP+oqOG1HUwpSFg
         NxDcbwOLY9X7O2zngw+u3Fbwy4KMWyo8fuEM6QIGECC6FtNdBlyoFimeoc82Iq5y9X7N
         GZ5w==
X-Forwarded-Encrypted: i=1; AL+hErFX2s4wjRsHshJ2toc8vsTLkpZ4o/KQefKdaMe4Vklll5toCbiUN2Af/7QZYRMuEAh160yv3ylhZZpsAgbQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/TtKUvTjDNAhsfLaKwiEuDF1H7U9yzjiqlzD8lMO2B61YHtnza
	PAre/EwmrebK1pVndBn/YVezmpEtQtlek9jqrbtlwIifUEcTXSec8e9vLBl3W+t2kFFGdQgoP6n
	2iY0HXtZxrPSCEAJzqHbHmIEUwPJMU9SBw0B6aPEz6JYbAJwqgtGcj5IdzgxWVNDScfkc
X-Gm-Gg: AZFdTZfyzOVhHt11vWxTq4eVbP99CoHTgOn5cxkALodQRTVJJrYzM8b8M8c0w4Lg1WO
	cVufXitIVxIE9FvMME+jpEZhX4dM+43KxWQZDZtU3COr4C0RSl8018ag3Ju5MBEGv2V2gXNbxjz
	Va6qNeXQpOyF49u2G7MKZpffZbbxu01pbhDWareXiQgA7nxAfi2VAOxmZ9YKzotNr6pOL/9Ni+p
	FTKvBhtxOzFdTaiwyAulQsC21OvqxxKzxjo+xblrcJ1f6Zhk7+FN7uAwYODFxDCRXMaejWTUG38
	cXd5EQxmpBUfBodOHVj4K1qZx1JOKyB5iKQdp/Vbig4Zf3Vhu7Yke0mOdNM3Moe/3a4j3QfGod6
	BW2TueWeL5mpGeHU77eT2GkZeuSDrIcZX+iBEw+GKdnioHH/1Svs4LDlfVUNWrqgDJv1Maa7gYg
	qoLMy1YTqo72WPbkP590bA3Ekltalw0urPapXxRVp/AQ==
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251451936d6.38.1796205760796;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251450976d6.38.1796205760165;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:39 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:52 +0800
Subject: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1625;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=3UIIdmKQBGhTdqlb32xA/DtXGU+muInw96xmbhDFEKE=;
 b=AjyDNuGkcKTQBniZBIW565JFOVG5Fn0o+mAaDrm9mWeey939uxDQGFHXrfRgvsgk84t89I46/
 x/mi9e3p9hvAFkV3pQwnqFMzSZLYJKjqxth0V85pUqdPj/5+tIXMYA3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fecc1 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=LM6Kg1mColL0LhShjW8A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: YHyluy5JngDRVfQapZEpDWBUVLEqWVMo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX40PXZUwJhKHA
 CXfG5pLLLmwtBkRdPKrqmyP5fqIDt0iTgyoucZsjMlRbTHHe+6nFKi2/69k6PFp5vVFeaQqFyx4
 itnPS8nZVjjOWTtTGMEkjTyxHmYvgfM=
X-Proofpoint-ORIG-GUID: YHyluy5JngDRVfQapZEpDWBUVLEqWVMo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/PYjWjRgP2ZT
 cyF6M5FQskDzjZGh+Yt/Jp9nSgAQLax0wjnLumNA7Tr2M1Rv7pc7/S7SogC39azbjux48Rk6wKr
 wP73wv1Cr/YvV+J1/AqkldE/OkY6zzD//C+6aNvOu0Xdc4cpDMXfan9wPOLwKm+qSSLEuL/Zv5q
 h/2U+ER3lLfvh4vg2xugIQai431/czRGpXjGGlJcy7/DYYwAeWHl1tnoSBN0CrPq8YZDAVhCk14
 aCjdRlnWt22i7TB55NKzmcRefRmP4mWT/CV/22irB8gZKP0ijxhmkWcXx7GJvEY/KMYIBbZ+gKi
 BhT/mRrnGSiyk8WaeBPH3FYtp5d8gNTUhulpRk8UMwc9szJewKoC7NO9veC5lzCXPosgV6Z79Nr
 N+Z2UaYqpyRkmMSej//C0iy45SQI7YbhDVOoHO9Ur9g9y+xgBRjCFW7+vyH/++XMaEL/vHnxQRA
 taqZJujTgNiPx2wHWIQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
Eliza so camera sensor nodes can select the MCLK pin functions when
enabled.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio65";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio66";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio67";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio68";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio69";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio70";

-- 
2.34.1


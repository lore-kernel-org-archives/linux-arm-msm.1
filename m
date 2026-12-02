Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222552;
	b=Musc/PVd5hYXWbcKx4wTHAD8LD3LoSWtNnQpXO6WiUx5IRGNXWM32GGXuUfkVxXBC7Nx
	 y8XxcGeLt4gVyffjVlII1Jv+MYmDdd8i0iI0z4dIsDt/htLl7oXQTPCQ8h3Y6jHY0+RHx
	 M20UfbnkRVrNOcwX2hywWdeQHDhY2BbUiv9q7k8eou5rUMxskJjhBMzQeQVAwlCTC6E/d
	 2/ArbYos5SClE65WuxuxMzZud1g7WeJVffCrjZY8V9dUWslaz+nQSp4pfHU0SXICvrJKt
	 Baa+8BfwvNOOJuCXrPxG9jd8UoVv3g0o2tedQ6AiRpty/yBlV9I1WklSj4NhTUuzSuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
	b=ZJwFPjNpwm9A4qnUnYEvT6aWdUKYWVr5lc45eZ9df0qoWDggPAirtd0cGRci75oVN8rF
	 PUEzPEj2cJ+8c+zEi5lSZ6574GpXCh7cMPcTF0TEutJEFsCCT+NM2eZNrAE6CgsJOnnqT
	 HKdJNkR73og6LlcB1WtiFlPqRejoXo9+cpn8bg5nDe/HMUTBu+zzrT3IYkgpMpqRIpUni
	 6oImlfSsO897O/ts+UpnjMp5okCjpvpxLhIYYSFr0tSbbsJdEfgD/fyhMrTxcksupf2Wo
	 yGGek2O20wKSIqde52qXvYx7505mA3pWA4sclBH3dj4W8WqauSGiKyMZ0CkMum9umTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/uhrHxr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDXw+Ahc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B822606A688
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B822606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/uhrHxr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDXw+Ahc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQPQu3414344
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:42:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=; b=b/uhrHxr8WYh1ChN
	+rsoHglaA4i3lYfOn3iLMO++3iLo+tIxVDQmk8VUpjRtShFTa33oRrgohFTGzfLb
	0MmJaSlsGsB+ezvs1mNqodEAejm0hS7eeEu3e9GPoEu1fhUg4dtCJIKNyEumrg2r
	LaUoTFBFGVBYiR9BwIXe1fFlwMcTm0bN9mZsJ+OZc5K/7tBdjqu+em6hrYGeEx53
	Vmw4q11jqhO8QYVx1K074cecNvzn0EhkbuQ2N9JEgZmEQxmA+xVplBjS86vGOewA
	YVbQ0BvF1TItXXHPB5aM9qufpbezHR3wHA6hFsZ5dD4erDjj0xYHnvw++x3egtH6
	XX+9qw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9egatg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:42:31 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so12341355eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222551; x=1796827351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
        b=FDXw+Ahc1axFan1tUDNryPQ/5DzQDqJ4YvdwDbpf9NA1C5Z4B8ebCTUvxY8QOYDWQa
         Gv4hkTgteTz3skNyI0JDUvZHTj7MlEc3ebJLFs6jq2anGES5Uqf0IEhUW+Upms6AIuX7
         E1A1kfhop/U8bALieYpcnk+byzcyqUZW0n1adMtSyNxRG/RWHRz/CUuThrKXAy+Bz9Rf
         TdDHgrIsOPoxG4pNxOntj9YOnmoAM3dOZnp1VAYfe+sC6Kanq67M74YWYah7G4bD1zQa
         ub9Eekf6W/y3hB+2sJPHQ2pX+BUGaQTFgJ2Q5F5uR+HtEUqHzBEFX4b/B+Iq4jCCW7Zi
         WTkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222551; x=1796827351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o443dWc+BzCjVIdqsUl0UpaF/SY6kb4wZMFvpXquVBw=;
        b=wBiJTF2Ql0viiqprikxanxEWVhqAAz2ykivCmxS9v7wEQRTbvHsocWJ+TB2cZS4nRz
         vA0Yc9RTiAuSgOVSaEK7T2+T8VClnNpazPRs963as5DJiIDrJL7dHtqQNKRgTRRRcLs3
         sPgKQbVp3x8bxmckAg8sMHbXes+6JBVKeY1yoPqzv1hIzQm9vLs+ZPoZiMDANlBrUEZg
         O3XbQokDTaHkdAzajbhklsuo0oGvdkkP5ATmiD4eWOMkK07GAOwxV/LrazIKBiHyTY/z
         +IYg/xwBGqIZFmEe+1tsvJ5nuP9nbNavLsqvGVhHEL89kjuBpxsfForfm0TfS6JPu5K8
         P7rw==
X-Gm-Message-State: APuU4Z/ng4DY4omrgWb23KpHcdL+2DFikOoE3asbvdZFKre2qvOCZJVO
	difx82XRj8yJdrga1qhT86tf9FTKq7/tRog4iAIQQs0ymPx2OTh4AHh2fFdL6rN0YLomgkI+5FW
	OUnzyyvvS1wA+PXGAIVl8lHdhrZBaAYONIXD+04CaLgkgQ9eQqJeCH75L82KrtAeSUPmY
X-Gm-Gg: AZFdTZfqh4WVjNgbn0B27YyVmKcaUKRptqik5qAhUgUzzXX8Lt2aQcTbFmQVCphj72G
	pxo7n9r1WMV0K03zHD44r3m22bwNXSLcFHr1wps2FYEEdRwsByN94cdiURlJnTHTouObZ52ji4C
	2RPFnv2P+sVqWxkJOt9qK4dDRiKgcLaaltIU+s62o5ke8AbW3gRzdW+uGA0Zve+bmkbsbHRIWEM
	r723qthRe1zrCT26grRBik1f1TysuK001iu7UTk3AjInOINHDwTATRTkgPgOzxLQtV6agzxQQ/X
	C96qeKiCLEEbAUo8qqXU+/qCWBOdI/SeiGHSGPjdZNvvC65LnY7923PjpmM5X4JfPZp9lt5wSWn
	MtYOM7rwYTskiV57hHchdQ2KBGqQ2IsCp7h/J6ginFfVJixhaJmjY2qAPVQ3CrHzmsSZbfbtx+E
	xLDcIByLyZ/+P+tuPivJJ5VB3elufl9bEGDq3GWVktJcjktjxJO3JAANFWJCU=
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr32077044eec.6.1796222550191;
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr32077018eec.6.1796222549528;
        Wed, 02 Dec 2026 06:42:29 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:29 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:23 -0800
Subject: [PATCH v26 2/4] arm64: dts: qcom: kaanapali: Add CCI controller
 nodes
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
Message-Id: <20261202-kaanapali-camss-v26-2-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxtxRY2grX/m5
 JhRvrvQNa6XqzJJHLcYOHXDsQtjsABVudEztF8PexnAidtqK5aUTohnoE3ctrah8DrJ1gkzJ1XQ
 hBpPLPOA0h9IRIDAmXfHCG5xW83FEUg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX0eNva5ZUwv4q
 EJEVhytIRzYxOf8P/q5DLcsFiw86gvOxJHbiZJM3ccX8o1Efc1nX93C+6ecT8Ql5Yu4+daP3EEc
 zG+L9nQbVP0IPkWIfKgA0SS0p1XDFOuEwTDYdg2tT0ztYRDUzi51fVEUcX/fyfV7QvFQ7B0ZZaJ
 YsFGavGjtmmIm6RqRJFBBJ6Z2ABwP2l4QV6w1XAx/uQSP76yt1hVUsGl3l8Z2XoU+gFf7c7AtOC
 EjKNma2wMRFQWqDqEMV+raq1gHu4yHFUPd+a3mM4LjwQhDJHjXcfvQp4j+SlyDeklyODKZChcmv
 4LzyS1DJAzk6gYw2g3gpGlFxzVtGfv8U+C+15xwtOjNKggnewnUurkfb43Ie56iSwfNmJJwPT1F
 juRvZRqJ/vBRaxPGHFQFS4KPa8avvFqoJcqShSA67eujjkkD735zE5bOXMGX5ES6o6nQYB45ldy
 Y0taOyW+PZ/r1DmBxwQ==
X-Proofpoint-GUID: 3Rj5oa0jH85hWB0d1SriWrgdpF8jj0gk
X-Proofpoint-ORIG-GUID: 3Rj5oa0jH85hWB0d1SriWrgdpF8jj0gk
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b102e57 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=09nyjJ-fxQ_OzqxZyrIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

Add the three Camera Control Interface (CCI) controllers present on the
Kaanapali SoC. Each controller provides two I2C hosts used for camera
sensor control, so define the controller nodes and their pinctrl states.

The first bus has two CCI bus master pinouts:
cci_i2c_sda0 = gpio109
cci_i2c_scl0 = gpio110

cci_i2c_sda1 = gpio111
cci_i2c_scl1 = gpio112

The second bus has two CCI bus master pinouts:
cci_i2c_sda3 = gpio113
cci_i2c_scl3 = gpio114

cci_i2c_sda4 = gpio107
cci_i2c_scl4 = gpio160

The third bus has two CCI bus master pinouts:
cci_i2c_sda5 = gpio108
cci_i2c_scl5 = gpio149

cci_i2c_sda6 = gpio115
cci_i2c_scl6 = gpio116

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 303 ++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 807bca6d5bfa..382939c33915 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3763,6 +3763,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@941b000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_i2c0_default &cci0_i2c1_default>;
+			pinctrl-1 = <&cci0_i2c0_sleep &cci0_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@941c000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_i2c0_default &cci1_i2c1_default>;
+			pinctrl-1 = <&cci1_i2c0_sleep &cci1_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@941d000 {
+			compatible = "qcom,kaanapali-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_i2c0_default &cci2_i2c1_default>;
+			pinctrl-1 = <&cci2_i2c0_sleep &cci2_i2c1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@9523000 {
 			compatible = "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x09523000 0x0 0x2000>;
@@ -4552,6 +4663,198 @@ tlmm: pinctrl@f100000 {
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
 
+			cci0_i2c0_default: cci0-i2c0-default-state {
+				scl-pins {
+					pins = "gpio110";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio109";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c0_sleep: cci0-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio110";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio109";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c1_default: cci0-i2c1-default-state {
+				scl-pins {
+					pins = "gpio112";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_i2c1_sleep: cci0-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio112";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio111";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c0_default: cci1-i2c0-default-state {
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c0_sleep: cci1-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio114";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio113";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c1_default: cci1-i2c1-default-state {
+				scl-pins {
+					pins = "gpio160";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio107";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_i2c1_sleep: cci1-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio160";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio107";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c0_default: cci2-i2c0-default-state {
+				scl-pins {
+					pins = "gpio149";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio108";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c0_sleep: cci2-i2c0-sleep-state {
+				scl-pins {
+					pins = "gpio149";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio108";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c1_default: cci2-i2c1-default-state {
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci2_i2c1_sleep: cci2-i2c1-sleep-state {
+				scl-pins {
+					pins = "gpio116";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				sda-pins {
+					pins = "gpio115";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio66", "gpio67";

-- 
2.34.1


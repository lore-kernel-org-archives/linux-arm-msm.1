Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336564;
	b=j+LTs8cM3flC0KZcUdGhbnxwsvLuJPj3rQm/jOWpP/4M+oxdvQEL7RL7dulGmXMhVWV0
	 Baj1tE7QLKrWhuQaz3Po5DpTvYVvRuw/JA1zUvReNmipmGVomhohSeuyZVxpomDM/6eNS
	 VKlrB5ZUCiX4GF9oNnqju9/VGxTWKmyY0xV4/dvYy6F1Y6bJpq4fVA9zuwygc1Y88bmAV
	 ftUS9p7SZPkZkPPGPOK5szLWulFZ2t6JVvlM1i/ZHcWzno6hvOiEkacqyEgeaym4sKwnD
	 AneHYMgQn4tV9UzkoO03Xigk4fIk+v9Ah/tcq1QCTcv5Q25a0XLdb0Z3ycw6ZVZZCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
	b=r13AJDgeb/tGOoBxc+KaKE8QnLv3jkEUpTassrEYvA9s0CCjAA6BUuq+jhrEJRfua2xc
	 bs4hZCqT+0zjAUXfKZJl8Wsq4ilPUhTPGR93V7se5oPg5e4bChLRvW/FGydB2KIMfoa5E
	 ROBISUrktqo2TIrnLJAJ5S005hR/r5H6KBDtIPDGgoyMiD8FVM4EItAUdZNOtOJSzNo98
	 R8K0BJOULf7eD/mLTPn+lrjbDqt9BDoi5aCeqHw8ZO+kmixDsJi0ujH9w4cSFR6UqMOgL
	 1qWgwkEXL3wuQiVIz7qF18nNKAl0be5sBvcrNkHow4+uGSNttcppTtSRC3LjmjY6olw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TB56umjl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i8v30d5C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E01606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E01606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TB56umjl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i8v30d5C
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8n1Yq2170125
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=; b=TB56umjl3R+DeB38
	Lp2CBZF1blDM+suV7TEFR7Kd/P+8bYrvRhOXoqAglEFZa4lrwcwNAEFElMix8UpK
	RNaKRlvOnKvZNqYztMHUCy6JaOkIsd/8F0oXqZjLEdcsWMZx4JWg1L5l6wQ/p06+
	DmLqEj2ABhF8xE+ZU25RuJq5/Q7tJuAK5Jwjx5Fc3uR8r4gFcVdrxzXqyCCQvftz
	A77uiy++0APgBXZ25wa5h/hGIkfQcFwPMo7dJRVgwGvVbR6M2BiLpmeUTfUF8xtw
	FsG0uIadGG02dsSPIx47ryZxMnAX/BpKqxeQh2MQpnBY9R+8l5V8Fw3zPwIVA8ff
	LpkPDA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa9qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso702700a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336563; x=1797941363; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
        b=i8v30d5CTdjTYb/QgJSd5WYbajtdiHpd88k63Pv3xWG9EwwKTZjOl9MtQ8Hynl40yl
         Ug4uV6+4d6Hjo+gJPa5mRDP5rGvhjQALAiWEOlqOwd4bPGWAmVMkhEsAiKknPRtadxVD
         ouUQIHY+/H1AoNpsXKp6HtgngD9RQkrv6dz6ThYPCX7cFkFgSmU+e4gohw+x1YptJoEa
         4vLoJ8qh2rBwRVdYv74dSN9527SRYnOtcB4vRdUrn2SKBr1kDCDPiGpy2qnVb4l/s/tZ
         l1QBIOHsnLJfR1fs2mj4uU90GeGslsF1E6uwaE8lDk0+gU+fsSkBL5XhUfusJ83A9g/g
         2pKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336563; x=1797941363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
        b=YoZxbTIdgNr1zRtIkrGC4Ie5F8TvCZo3lMXpRAsDd1WLat1rq4SashsB1m4XqRS38y
         M3H8MBC9wJ3yKK7hzbF9Q6UOG6KdXe2DLWv8kseJp9gZ+4gTG8mFs2+0DwrWQVnJfKR/
         hKfBxZxfbVxIH/HpqohHYYtSVypp1YN/b3I5iQW7ZOB+yzJQvx7Ls2lKM8vcOI9kOUU6
         UZlKGd57Qw8o1l19AbmjPnW0Kztv7S16Jlfj8Ea6M+I5Tl+ujoirmcOwbzwodB0picQb
         s7PPqLhIJk+H2O0Asu9OtHsUSU2ww7qqsiWAGLFujqKKxHBxSNzv6C0f0QH8jxCWF3eH
         f8vA==
X-Gm-Message-State: AB4q+uHgojCHxfzAHmHKmCaVGtRY4SRBxvqgTsceCf0f+PY6XvjVPdOW
	AFi5BGjXeM9rjTfxo3fE2L99TFE4+GD0u8t5WwcmSKJ8cMaPGVOUaSICoTBteHCYTtNWwj+aVrW
	xDJqCuToRk/wvQf1efz/SzxhuOZCcEh2C3lJhZIycfKFSLVC9zz+ZfY/mEEb007wW/8LP
X-Gm-Gg: AZFdTZdYhhoqb4ElYGO6rkV2qU2XxeryqYErubWNnwHpTZGShFZV3pRHZE8pRB0QUJI
	Pongj0XyoM83MJWoMMzTtC/oh563vr5Zh6Oy41OPjHDk0yf0K3ks9QubA/v7mBg8vqNPcxF1/U0
	a/WxF5L2zXiaBDjztOwYTF+idM+IhpYT45rgvLGi5bwKH8Tht+nT/Md/7aIQGn11dlBu5Uyu3hw
	xeA+AjGj6yb1DtAj0MvZ//DEIA/pySRui5T0ARzWFc7q+SFOsK65Pr2dnwKZv08V5gigHT+kiHv
	ADLcj94nHHAHMgOnQ4QfB4PfMuxD2VbdCRTYWhutcLO0HBmLQfo6YiuX1zZryEP4Hopb/YaZLQY
	f7C/FKagPj2sqSAxAW/ESfPInOH+o6ZEfxiy6bdZQJahwwivSjnGS6SziZK15EWl80Ts2HNUY0d
	LYuAs=
X-Received: by 2002:a17:90b:5390:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b931af3652mr1829850a91.16.1797336562448;
        Tue, 15 Dec 2026 04:09:22 -0800 (PST)
X-Received: by 2002:a17:90b:5390:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b931af3652mr1829810a91.16.1797336561878;
        Tue, 15 Dec 2026 04:09:21 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:21 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:51 +0530
Subject: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2900;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cKFQMSflPTpqQzTXqc9ijMrkw7kTt2XIjLq6hv90TM4=;
 b=jNyAYESqiXymTYntmL5uuyW31tTTLvkg77Xz8/nawkNUN//O8fg2xUg73SaaV3CTrEFvbLujZ
 +2XWtsBn6L8DZMr17qwzc6pEJ5T2mvgAjJhrLqO5vPf/zXuLWZgYgSm
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXyEXc/KMwzMEr
 3Mj1CUs+YeP24LKF7KNpb3tFu6MNk3oj6K+ES8J1l7T7vEgXmaV1hp46VrPv8q4fyPXu5DUrUSc
 c1abpcXozywWaDK6MdcWs+iRPd2bYGA=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b212df3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: eqj8A1a8Tzzs3JGEN6ulfg5DGtrpGIl2
X-Proofpoint-GUID: eqj8A1a8Tzzs3JGEN6ulfg5DGtrpGIl2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX98ZvO2x/gSEK
 qvbKmZ8P905bseM4e7+enCbC0yllmUFW4O+I+M/YuckM99CbYuEkUhdsfv5t4C9nwcEq71wcCX5
 jeva4QV8T07yzzEYKkoVwqNkpKtPxDozmVV9NLzGG8m/sCh/dG3UKGBwQRt2+XAyTuLoHawYYk6
 4zu8hQ+eybtawKbYU5xzptCyVuwiNzNEUVjp35oCRuKV2pAbwUJWMLOSavFr+iBhH/PknqvSMag
 d5B9DKqIzSqWrA7KoKAsmWmnpevwjTxNNjziA+bHX4kqZvC7x/58MPUYGbNt0VTaU8L1vFqSvzT
 a4PoBbewn+avSBfQzV4q9AVlAYQEudLgXrFzTvCBtW+ianjrhdg0Ln799/LLDtiqtXogtG1BMpR
 StOdexQyk2xOiUHex+jpLIr3ObacDXMmKr0lI9//qI0s4tlpZOuiTBOYzOTHH+0++D3mcePlLRC
 bR+2YDhTk8A5Pvqs+WA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
sensor reset pin states on the TLMM GPIOs.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 73 +++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2cb29e9237c634d75c6a687a988ac1..af41044aa9cb2f7e9ef0b5393f62e1a9fd8ab1c9 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -7,6 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
@@ -780,6 +781,71 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam2_default &cam2_reset>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		afvdd-supply = <&vreg_l5m_2p8>;
+		vdda-supply = <&vreg_l7m_2p2>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+
+		port {
+			s5kjn5_ep: endpoint {
+				link-frequencies = /bits/ 64 <1248000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l1i_0p8>;
+	vdda-1p2-supply = <&vreg_l3d_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -934,6 +1000,13 @@ &tlmm {
 			       <119 2>, /* SoCCP */
 			       <144 2>; /* CXM UART */
 
+	cam2_reset: cam2-reset-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio101";
 		function = "gpio";

-- 
2.34.1


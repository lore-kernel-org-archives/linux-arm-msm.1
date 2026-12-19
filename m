Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655137;
	b=N4YppJ+vQkKpEb2q8XpIHEg7jqG5yQ4VR27zvjY4Zo6IQ7OWvbKWkfRHqzRX3dtl1ECK
	 MKIrMS25hKy1DMqv0/MohYkrVrovgW/JJDu34a+3ShrypYUdcVu9SXH0tWrgg4ijgs07W
	 JbHUn5vYbLYp4WuuesEVS9/dFJSXukhHqGVsREPnNeREaWGb+IqvWE/Aig91vxkWA/TeY
	 /KbEU67DezHFJAca1C5OJjJiB1jSTwmxUkoW0Wu9lvWPGpsyYyYSYnKclZ160iy9q6Qlx
	 IGfGWNa8mGJnePz0eHShm2PToSYooc3Zn2rw6kNIsqrj/J4KybbjnyvisveHRHMeGTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
	b=v980mlX0ZXgVEa6G2ZPUN9RmyJokGdD1NdMGH2Kb2zwKiB0tTd1KFFXPMrLRfxpyB1Ws
	 CK9C6Vk0lf+raxdq2ZO9m9A1xFGPlIpp65o3W6T3PB6s5AjB/Hb/qSqIuvabp1QsV8Si6
	 4V9f8tjJM9QpiM4S8/kOVFzNFFm0v9FVvxrQXtKxZA1S+TdpHe6clOSDmLlHuQP3HjZz8
	 qNhiJkFeRNEFygm8XXWvQcsjz3lpHolb/6jOxsH23yxS51vlvDX6wB6lAP2PBJo/Fkhr7
	 nPDKPGd5dj8xp/87VpXe6PqoTnAG4ijh/MVSCmTBL53mCNJkVGzBx4WzIFve8IB4drw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuOaPFX0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo4XgRS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007D3606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuOaPFX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo4XgRS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l7K5263210
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=; b=kuOaPFX0ednHNeP/
	iJInM4Aisb0WcgUZtmrONaF5jV5rF/STFN5q7cMPxJa878nRK3UuSl4CGwY8raYN
	7KQPuMnpJzLWwhq0JXTze01sNQVMFyTuWcCBNkbzcqc0nWaxVVt1NP/fLk1xl174
	cPnAV9bnwa3O4g2gLd/FVNyoRRrHrWxg9MvYDfZ09kGEZXhgt6XHz0PwrtbnlBxt
	GJJnERL8qS6P9EHJyL41ZlCoG6vVlK6RUKDlrLd5ps52hfCUv/mRrqHDnXeWABt+
	voS0QOArr9BTtX/qvq9sS0hCMBH/wUgi3l/8b/TO4yiIpDbS/niDECl+S6P0FeQ1
	e04+dA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmerga4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso3306371eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655136; x=1798259936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
        b=hZo4XgRSICe1+FJ/MJTJ+XkKMAgsnQJu1PKQIz/sjRn82hVHYeamz/3G/M6bU99hpr
         H2EPgTjBCfHDXr7WgiPxnSkOm/B0vTnptDw3uY4Fi/Dp1qIZechogkXmWX6zzNazRTa2
         EnoNSX81KonJbiKsxN0DVB94q0xlHDcAjRXVi372lqLlV8s4QGVcHcJtw7D4MR6OAueB
         W4PuJlOeSrv3ZyG8wPH/Wlkly3eLWdySBN5zVx4v1SXBprW1owqUKjuTEsDYF+RkM0/Z
         Mp1J2IzWLmnYvZqVIGIQNVhQJH8iw5jWRJjZ4hIand/mx0qGhMy+EbL3rsP+wa1hNTNi
         SKPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655136; x=1798259936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
        b=haQuI39A2ivGi0UhqgNy9ZAD2enY5eI00aI81HPoRmVWUdO+LIRzk00Vcpwx8KrCQJ
         bhwhFb7Qj00ueUkPnyBzAyPaJPwvXqgO1TY0E6livsSeBf6UCXQRi/8uU2jAis91XvKZ
         V2Ta9pdIlFvUe0NMg9+xh9RQHaldvWex4HGOAfCQWNLCjdUlhD6Iojt202XjSUHzsyhz
         acS7R8rFs9uuWYfygncxGIIDSoDjHZ6DvKG2/jBeyj7+H8YPmVRGn7g5zEG1joIIPnku
         v4VV64vB5IM7Ll4AE87ah2UznRymgtj5DSgPVsMuFUt9brJbKrpt0YHHEQd6+ZIlAqtD
         nyfw==
X-Gm-Message-State: AB4q+uFaAMuCsCF1pskknfGTfrlM4dp7olge2UFCrI2+h6MXrVsiwRUI
	nE1uIlqPpAEuetCDfDExEVcW/LTaBWtDUyg2h2l+nxGdJHV3/METjgnLFl6shU4Ka0QGuVuVE4U
	HTWI6WdykRYa7gQeDCwwKMS66Ahfsx0NcDchIsnzXWC0ZDXB4dCvMJwcaKXEHTFX8l0yH
X-Gm-Gg: AZFdTZcnvYnD+4pS5vg0WcNnZn8Y5ROeVftJG3Rn8FCHJpkQVCWZkP9k4GvhSGA5pEQ
	IrgWmCR+QLOKyVn9c3oOS2Os4cdoK6JTTQgjifDK6RlQkSPo4e4p8lu+dE6AppbG+jxF2HYxtC8
	hZ8D6Rxs2N1JLrwzH5ZWLtnrJlUAaap9xtFYBtp4IL2r9jlQl9uHjSaEljWcenIGGjC56+Yd6jd
	/Cpe1QXG4HcmjNy1mK+xZ7nRD88sRZNSXHgWLdDgKlAq06VoO8Kkialg7+Q45XYQYC8G4MSEgEG
	rrT7M6bCuKnPsu94Sghd/jfCJvOcUBQ6ro91OuBTx9JxXZtKGhpUvRdYGrC+Ot/bWFBr7xr1h6e
	j4714aVGGsZk+6v/MsDjkoTV8pqzmM2MNOmbf4KL0QS5JNq2fHtFmJB0V+YY0tW3hHauLmHLb3S
	A3G6XbLQO3VijgqAfY/n/c0frL+43VzjYM8av1egtHgrpkIE0CAAN7hjKZSu/HrhKwaylsqeg56
	mrk+gwIzGRZ3Lef
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr935952eec.16.1797655135571;
        Fri, 18 Dec 2026 20:38:55 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr935925eec.16.1797655135007;
        Fri, 18 Dec 2026 20:38:55 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:54 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:16 +0530
Subject: [PATCH v10 06/12] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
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
Message-Id: <20261219-08-dts-v10-6-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: sgD3YqP_ZOPUBmO_zvSLxsQfZoAmq2Rq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX7JT6walMtpaL
 mNSyVLBIKLt8AL/uz3kryo0Oe80yvo6WNNeF2rScYJqKYOFBfh9A6jWMS8K3XbfugjNmlK6Kq09
 CbNo2PhBpzFOlLvmVS2zZZNkEqwxiU5ONj6o4QdW/iw/ll9mSqzOtal4d3vcQ7E4gxzuOu2ZMEE
 9kD+4Q5bas0seUXieWKrS2bL3cEBNUrITzar3o7OxwBAfW/LfTu2Pj4uuueulh3SURraWxpeuG8
 AI7mwz9heQz+L0q1P+V8MqsP0TdbeHuCGazi8tD3hPjO8aiLeLEZDjpUzVpumAQsrFNQtlvXC86
 v4OopdTw0ZMqP5C2eOVjdtYmm4Pw3w6sFnI91pI/JVBG1C4DoJPfcXL886pCVVUpOk+JJiti8VG
 Jeu/LOqbbNGDJRgxCCoIeg2NaEugQwQCU8RqwsyY2wAxtTgtLtu36V4vTlh2klGlbJGsUbCk+tG
 wZ1VMnYynwSr/58wLVg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b260a60 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=htJOEU_H5k7FWxx7BZ4A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: sgD3YqP_ZOPUBmO_zvSLxsQfZoAmq2Rq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX2f9dI7Hnq4y+
 Py6WwC609Tg5K9vpolItyIC7r1oWHu3VdRtpy7kWj1tIQvwETSy0CT1wZtIc441ZtCYWw7VyMCW
 0neZjGZ5oO8y8H3P7ti2I1PbCywP2h8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
all CPU nodes.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 4b4546872021..133a683144fd 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -49,6 +49,7 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a53";
 			reg = <0x0>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -60,6 +61,7 @@ cpu1: cpu@1 {
 			compatible = "arm,cortex-a53";
 			reg = <0x1>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -71,6 +73,7 @@ cpu2: cpu@2 {
 			compatible = "arm,cortex-a53";
 			reg = <0x2>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -82,6 +85,7 @@ cpu3: cpu@3 {
 			compatible = "arm,cortex-a53";
 			reg = <0x3>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -93,6 +97,20 @@ l2_0: l2-cache {
 			cache-level = <2>;
 			cache-unified;
 		};
+
+		idle-states {
+			entry-method = "psci";
+
+			cpu_sleep_0: cpu-sleep-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <181>;
+				exit-latency-us = <149>;
+				min-residency-us = <703>;
+				local-timer-stop;
+			};
+		};
 	};
 
 	firmware {

-- 
2.34.1


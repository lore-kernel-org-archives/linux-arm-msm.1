Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678865;
	b=xlfCPfkFgL1zBpsPX6jK5LUk4YSBAkbza2bwAwiwxyHmuaCK2NWQH4+xyvLXKLB/x8dT
	 vpq9qGxkZtt1mc9QNvCOH0H06HGgSs4T3RIuOxqL5ZKXd5D5k7JL88+m6zZIlO7JsgzJq
	 Kkx+8kICSiQRW8PUMHpU5CRBU+WqTtvv01tErHPme9Dp8UL4rG3GoQErCTNR5NQE/PGbH
	 /cvp1/bo62kv160KVEkYc22Ivq3Y30Ms2K/uTIYY4UaDlDsRpSthi85wzlTeIVi91qAxP
	 aQgeJG1es48t/QM1cv5t7i7gzNRR8vleBYN3rtlEAbP9TsNMyCpQB/UpRrs1aVqV09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
	b=Xq8j1IykGHwuE5FuRrMTJI2Nb1fiXilNh2L0o3i+yQJmSDn3HzUnzRCSjoo3DF1shB4Z
	 n3jMosB5RELZqEgkt7vJOMp7tUat4PBm/EdLfLrCMpeqmrre9VfLCLCZGMvpPvS6KlUX5
	 x6Z8y0d3CchUKDjt9MMWIxadO+OnbCmqLNE63aNV0Brl4MzUPu74F4ZWFPKAyz7pP2KS2
	 ovVTYXQy3w0OJlZEWP/N//dpiPv73mHiSBxJBVROuFmm32JL3E0NOJX6BUge66kvh4nl2
	 w3DAEmfJDCOTR8jeYXHmdXe6tfAUl3DWWi0x4F+XNh74sDXJnL8gmosglYpLvVvVNWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnY9ua+L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CZC/upeu";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B518606A338
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B518606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnY9ua+L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CZC/upeu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vphp1583948
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=; b=QnY9ua+LwQ3hh2oX
	I6d75YpaTdArZIJCf+I7Ur7Bu+IapMEj79/BcsA6DrUDlLUMIcYY+L3WE/cCjfd1
	m+qYlL3oOE0zEk7OK3JMSxdREFyZX7Q9uNoApebBhFbglZTm3GgToi5lIo9xdoZQ
	JRv/plrnOTeyY5r5kqIbLWegEzPzb7uiL4XmCCBu2odhZpYItLRg4goHF1sPruFj
	x2G42kX2ZGZjnIoX7JtaQOOEEJcZ/YZ4C7Md0DHhLl3B03sfzQzxCAyu6W4kqxVa
	UuNCWG7z4ixNPo4iem0CXmqjcvvoPT9j1hZ0ly05y49UQN1A+MGvWK6+SZb8Wjtt
	5HCTuw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyguxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b03c45677so566633185a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678864; x=1798283664; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
        b=CZC/upeuq6MEqzw6OortF3Pdl5QeCRj3+dnYu27QCACfsRQ8bhld12Wf330h+xPUCh
         bCYVBxLFmj2Lmy0J+/mKSfgqWukGv92vRWwit+DagtAjh/47idi1aiYvggqOWio2RBhA
         pFyHQwZKn6pVlf8LHc4bKcUm9xfMCAEs1gOnBeYwogAC/i0YHBLneefWMREZrPOeYxqc
         eExjuogamp8Cj6CxiU2TOvn4q7OIbRjgkEQTzYjhWpUFBQub61Dfel0tOnYwLoUeDWLg
         Caz/cG0CXnKwKT95+PzkrwoC9qkGLQ8j4ooTCaMInvkqHgv3739aomRrkZqWvU2MWkbe
         G6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678864; x=1798283664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EKoaAwGSSjBHdnmCV4oBszVuIsp6d2RnAU4E7VVcCG8=;
        b=S64oY0PC3n8VNvyKMjPef7wt6e3MslJhC3kmEaU8y/lkGJOjLOUc+pnMcFQIJsfACD
         DkPG6vo4+7e2ge5UJCDMEj3qNDtrVZMDjigXp3gdHjz8hqR1KoxKsM7lJBNqXE+XxGBx
         vld2Jb27a43TQwBeF557xA5qzJRmklFfgTsFg6oOQ9X35y18RBVHed/y83Dbl8fiNJPt
         ZDFnzSBSsxrLi2scUfi5h+W+9ynKy844FULei2/IRphi/ad1a7USJOC2GZrCqHtBiIV5
         XYwP31a+UI+Tk3IOHjV+hBjIJjOFVrVrXNticqchY/PLZiapzPuEyC57ihET8dtRahPu
         JrgA==
X-Gm-Message-State: AB4q+uFYa3P0ZtX8cS3ok7uotAHyrVIWaL7jlVIKhnKl1AZGajgExnUf
	OHfxwmCGA1x9bGntfZHj0gTroboc+PsvNI8Mokm+ZKvYA+LTqbx6S+TJiYZ2qi+Hizuh1Jvf3K4
	4I9f4r5hH8k1ibWuyIhwSZ+uWR9hKDOH6Zwij9/Ys/2fPSNw4G3PqaDZUToIIhL9cXxbwtctMVa
	VY
X-Gm-Gg: AZFdTZcyu70PITG7s/Hzlx70Hv7jH6GBFWR/ziakVvtPszDUI0cPCWeA9oHx1uwWJ69
	58juKvbgcsY3MbIyFQMim/rOb7DpVztIR9s7++e5mw7TsvsuEAvGsp69MjMND5T5ywO2pwJqi8X
	H9oHCZfEESQ8m/Sdau3Zu9QaqM3ntwWhwXeCCgptBujZ5UXeXDM3JM8V8DlmAGHMbMXUeo4vUVV
	vft91J48z6yi8Y8JsEGJHANL7IB73OTqrXVT5CJ9HIjP/D5NxG/A1Kf4YH6AJsQJe1KhP9owOGI
	Kg9HqQZGNAqPE5TO8bLY5KLE6qzFL+33sknLfp7j4nHgSRe6wGXwl/I63YR5j/Xh6ZwVxniYP1o
	sZbGcavBpqi1IC9D+574i/jcWmVLFUKm5B441zn0pVlPzm8Exu1bJGfdZI3NBUXGeNd6OsAaA1w
	C1Rcc188p7UulQkQWHBVWMsUYUBEMC3O1qwRLIVVCyWElPROzVJ3e2FUtQ7WF+Bt6ZlhhQb1Oi
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr236720885a.3.1797678863797;
        Sat, 19 Dec 2026 03:14:23 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr236715985a.3.1797678863341;
        Sat, 19 Dec 2026 03:14:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:02 +0200
Subject: [PATCH v2 7/9] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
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
Message-Id: <20261219-fix-8996-venus-v2-7-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Egajv843gVT4L7wfnArqjdte7U7Ad2cLW8GoH2whTBw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb4KkvaFkGfPmbdJNO9VU2F8hj/DoI6gzmz0
 M5HWYIg1K6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+AAKCRCLPIo+Aiko
 1V1aB/9lFwSSrz0sPRpoi+9KT2y4g7lIPbZsaRoG+uAF594Sg649KR2W+OPCjqJW3n6znt19W29
 Vf523qEnPH3rEzaGgAI8EuNb8/x36o6xRUIeebGVK8MdGgxRKCBVb0gNaAYIWNJnBm+X7OWv0XQ
 006Lpcm1gPssVh/moqdXxdbQ8dZSZ40YDvi4Xah8NwSVcRBbnaxvSC3Eb7BMVbcFQZxpnmWfI0Y
 L0x5IYNwA9KSShZdQAljYmHEZVi/LrmSdTlHZ2gnVqBmYDjavRvlX0xGvhRzbXhLxcOB+mD7k21
 4/fsyfj7g60PJhC4PhNh7/d5CFQEJBgF+TWWo+5EsqCO/wWk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwtMVLi9IAio4
 NqevAg6ZkTcnRr1nVHv4GVabFtag6So/L3IpqSM5Pdm+elLqoEbK3ZtJYJmhCco+50S7ngRGCSI
 jdfFo/53g46dsZvEG9CYgwUce7AA2u4=
X-Proofpoint-GUID: mMsPLQ1VgE4-QGuHBeD0o1aMsFWdmzZt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX21Wykld9rm5q
 FOmpFKN3YNf3gAQCMPR+gIouTLXtQNs9sqhsP9nIFOmWM/9OpUy/AzvKBEJe45sZ4/sC3nfGHMs
 ldkrojMdZFsFi6sVXpStbCOsy8nSuxijZFrp3hImKAhIQ1mG5eNKynPxjjVdUlvX4w7/GAgEqlR
 lglUBOXhvjzpXS2H2y8Gsjho1gN4rG8YkA7Kpw76bD8YisflA2bjsJliV2sUoo848NHzMz87PE4
 J2Y+oya/32WfLpf+Qwjiqf2wmHJ7XsHoyQn7cy/h9tKz0dNTEZlahBgmeSZCrttBpgANoH7CBOx
 WQz0sME/sxUY9vC+K6BWAk9xSSWHRKSCbSLr+/EGJXrLFZKdC6zoTlhmOAo7wUe+ZJ9AhgaLamD
 uvgb2+ZXahjYa0iBT3OweVaJc856yGQqF8NkyYBwA7pKh7SemuzgbQuyPtvzVn7dQlj+K3eP4rD
 /XQdL6jz0CmnbZeBJIg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b266710 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=0d5zz_g62M3In1ZW4PEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: mMsPLQ1VgE4-QGuHBeD0o1aMsFWdmzZt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The MMSS clock controller drives clocks whose rate requires a matching
voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
core clock reaches 520 MHz for 4K decoding while CX is left wherever it
happens to be.

Make the MMSS clock controller a consumer of the CX rail, which also
makes its top-level GDSCs subdomains of CX so that performance states
requested by the multimedia devices reach the rail, and give the video
codec an operating-points-v2 table mapping its core clock rates to RPM
corners.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index a75347a2d4f8..2f5d6980c316 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -935,6 +935,9 @@ mmcc: clock-controller@8c0000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0x008c0000 0x40000>;
+
+			power-domains = <&rpmpd MSM8996_VDDCX>;
+
 			clocks = <&xo_board>,
 				 <&gcc GPLL0>,
 				 <&gcc GCC_MMSS_NOC_CFG_AHB_CLK>,
@@ -2425,8 +2428,33 @@ venus: video-codec@c00000 {
 				 <&venus_smmu 0x2d>,
 				 <&venus_smmu 0x31>;
 			memory-region = <&venus_mem>;
+			operating-points-v2 = <&venus_opp_table>;
 			status = "disabled";
 
+			venus_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-75000000 {
+					opp-hz = /bits/ 64 <75000000>;
+					required-opps = <&rpmpd_opp3>;
+				};
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmpd_opp3>;
+				};
+
+				opp-346666667 {
+					opp-hz = /bits/ 64 <346666667>;
+					required-opps = <&rpmpd_opp4>;
+				};
+
+				opp-520000000 {
+					opp-hz = /bits/ 64 <520000000>;
+					required-opps = <&rpmpd_opp6>;
+				};
+			};
+
 			video-decoder {
 				compatible = "venus-decoder";
 				clocks = <&mmcc VIDEO_SUBCORE0_CLK>;

-- 
2.47.3


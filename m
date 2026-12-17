Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514562;
	b=yudOkF2bBgZnMLcOsqm8GlXdNpmJvgUdDW0rerW7hOvfm9TKRazhHeleeCaozBvkwBDJ
	 VeX9v+TUy8iJhuCEczDppvbMCaEKuEXNn7W0QFUZdUIPWfo5VRdRX7IrR6rQo/KiMI0Mt
	 7gNKU9ihHICsCMle2t6cxU+NGTw7EuRbjAJnvS5UZ3dhABQtlPOT7VO+TuDr0SpLb9S2b
	 4rpcaEexs7kvAgQEuXd6QvrD5oyFQp6bxEW8jBHqjU61iBdhugBG2C38eLR55hBBwkTID
	 amj8k7ogx5Sq+SWeTq6JGFv0QGMDzwIcVpFdeXy9M0qhY/K8R+/UxVEYUYVa1B4pOug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=;
	b=CuWdox+wsUWrFNemSLWgd4B5bMYKVSX8CiEdsGY5Sv15oP+PwbrIRywd49aMC6dY6Shm
	 8MYpnYnmiSE1ItuLYbmvj3u0OQ0bqNcre+n/Wpo4rq8N7xjQy5kTO09xfCgP3Wx2YaRCC
	 q0qDLR8ARmuJHOtnUCQfuq8+jCu/ta94qN3AbHAl66ILtLx/H/vco5kOh/b/kNbFhe3Ff
	 7n8BgSypykAm5sQYCnMNaVqKeGJ+VMOdiKuLfffbugWGN5LRjAsC9j8vrYCwrqKw6w/DA
	 TdAU+kG6i/VldzcMwG1wK74UgAqaS5mPzMHbLeCYSVaSzJd7QYcXi5nrHlus1TqVRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5P+SI+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUuFloUD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63545606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63545606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5P+SI+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUuFloUD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQW1m453517
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=; b=S5P+SI+tkxjwh3e6
	CN1IpEZnV3hjNUP3RIz5Bdt4QMS7aI0s8tmU6qhpdlqCrpzRJVbntq/1GfS1TwhZ
	I7uBc3hp9HtYzpep7vrMX84YzKdqq2pKz+l3gC4540UD1Ua/mhDLr9Uko8li7cXI
	NTsS0+6nROaf1TTeXLixL0gHpDdJ/5iGF+ijMix86ABm0ztJNt/O5fqPEcZ4nz/d
	10qcRmxFr0SPwMqTOYioaqtVRywPpKUb39ZMCGGskz91fBs8MJfmly3ZhnyZQ7C/
	5CsA9dt83dWmiNJY01vt4SUzY4IZ8wpC6eVDW2iwr6U/QC3s3uPZw3W3hUcSrKyh
	DZR4ow==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2scar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:36:01 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so166954985a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514561; x=1798119361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=;
        b=HUuFloUDW28+Jby5mcAPbo7shky9892vfb8HEQ/Kl6qbyXw5ipq2hXXdOA87F4OyS/
         kmNVSRAV9ymkZijZAr1dNYwisfdrYi3zL1MLa5oHt14+CWSMUTlAnQhxjcvjnwxLBeAC
         s/9jcgL03ULMU0l2qJnu/5QWJbPkdF/xiX8DdGQaiirfNOVCpvxGG4qqwa7uOFdtUlJi
         lXTZZxBesuDTyQtvMN02M7oPRLXbAe8KXrqHs6ZJtoskb663Bngtwvhl7Zsnm89s/J/d
         4kvNvxYwU+bkvLUxUP13l0j+KHfaqKdhcAKvoubShWV6lp2zer2HVzPSxvp2QKChAqsq
         dZmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514561; x=1798119361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7KeMgTnsnE7i+Scfiie8pgwt4CuyspueFZ0qnMKlZY=;
        b=bx0miqtZy1j/gc8eJGNj+/wcoNd9+v1BcqtLhqwvBOAr4QKCmXx4XqeB4cpvGFuuOP
         Fh9+o9JLfSaIMGU0Rj6ln6+Rf+AuQ9avOkzaxs3oSnhpmE7JxVqkUnjfGQddN4I2UAE1
         E9XHEKua3sv7V1LjFuFqXaPB4QE/Aoc24lR4fehBf/1t5tCPlXiq1gELFWCfPDXL5xpr
         ZwBOHeu7GMt4LTGWs6uwcBaE5+8Zo15B4SgIFQTP1f9iQ/bFjLRq2CIjwhf5sUziuJ9P
         7S81zKPvgPqgivmHWl7wbJdTgkadB9EUz1eWYGywqfSFQsB4ga4T6aGua2Wi5Aw97J4j
         sWzw==
X-Gm-Message-State: AB4q+uGMlM8j2qlQwuOkL5LQUx+ttx6e4KEcEhrjRP/MjT0IddfuBJGJ
	d3M3Kzw47Al9cOAQzBjBY+RuamdU6i6sJ2IfBb7NHrOPhMZpk7S/6EpAeOSh3Jbmb2RD+kmiRcY
	drlCVbuQUrJCGUtVEu8BqTNRR7fs8Ln3SymroyDTgv8xUiHzTryJ1p0Qtdk5qpWWtlLhc
X-Gm-Gg: AZFdTZcZcdkGJtYereNMtHqK+pJJ2HQcP663UqWiNAQZ+842iVpJzDxizEHKEKCqDCi
	gdofAJ0NX/947Hh7i7sp3QHO9kFhrR2GxGmFj6KWncxTnbWFYnZTOU+NsmO13ApIsJ8FY3gfG/O
	Oe6PZ8R0TagXxAx/oQLEhgYAH2rNalbpQgSu2o8DxXMAw0FiV3+GMGJqfowtNXlCwJzleIJDe5T
	68jOyP6P8C1tQJiVLJEHyPHqu+ojhSSs12De4ZlijqTZgkTHElD6dlO32l/3VYaxhQK7L3ijEcz
	1QfRL0b/ID42un09Nm0WspRdqzuOj8xWlxEJuHWR6WQ/8TWcNhl3pwQskzdXVZG+EIqMRWJNfWh
	J997qDn2EfGDr4V7duBDv4L9mgfxHyF5DTljOu+kno95eBuKXNpaPecDHuf+lKHDr50dF4+X/Uj
	nVTY+gY9K0VNyLXnc1e52rZBKObv6dTFgYUh7SW0Aaj0BSjsMo38C4DQgwCCdL9Ch2gz/rpxtQ
X-Received: by 2002:a05:620a:2801:b0:94b:8ce:97f1 with SMTP id af79cd13be357-94f13b31602mr286323085a.75.1797514560722;
        Thu, 17 Dec 2026 05:36:00 -0800 (PST)
X-Received: by 2002:a05:620a:2801:b0:94b:8ce:97f1 with SMTP id af79cd13be357-94f13b31602mr286318085a.75.1797514560239;
        Thu, 17 Dec 2026 05:36:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:27 +0200
Subject: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the video
 codec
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
Message-Id: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2120;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RtqBSnecFHmhQNFR0tvseCYwVyj+p/RC9Iyja3eV8FU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uw4M/b9FS2FIHWOXFi0Ub+qaHGBqggMlZ8h
 sQsHSL6ufOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlMAAKCRCLPIo+Aiko
 1cJBB/9p6EVWwmJcfts7fffHYpbruc4/cgS4ACf/IRX3Lh1yxb+ZVdq0ugPChNDyAsR7l+CAPV7
 CZvoNxx8Cu/L3BW8t4MgyRAQ1XuUvQLyFBv/p8DGZ+0Y9ZNWST7B0836ChfAfOmEbz/HvtHQRSm
 QEJGVfYzWLZ6s9J7KnY6NQtQDCPK0xdKRkAFrOJiI29LbPUooNlPa1A3VOa64p7KIdNNVJWux1m
 1/4ipiCmyPWGKMxD59mJqEdk+CJ+7uzBrGUp5QjIBlUaZtNL5TSfAIzCnWA5qSTXdgjtUXq/Bow
 DfZY+VhY4s4pl2qiq5XzUlC0ihiskSFTUoKQaGXPnHRgOb13
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: vYDlRzBqlgxlpMbrSuj3e5yeh8yzavul
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXzWgwLGpeb9Wq
 Oi4sur0o5v2pM0hlFQfO82rkFsFWykCVh1XiRKgxrRGyR6dXL/z5lg23/WdUcCtYc11N59wSueL
 KKbfI41sY4ujUe14AzcGDlxJerkhnKg=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23e541 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=0d5zz_g62M3In1ZW4PEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX+KB62HgfcJJY
 /RiauhJN0SsZ82FFeQzMePXWOnAvmzoypCUCl8sXg1sARGoIQHndqPdfS1gDLycK0AITbcXn3h2
 HkjKX/OznHYMWF0LBk3SlavprRwU/IWocSntY70Gg+BjLuACbVHVkKVyP/vrfeI/ZhWlvXspwL6
 sljoTFM23fg79X+MPbF/RqkqHds7pH2xp50UQ8CXASQlU6j14cIZdfHtmtn4Xi+cLDi1GnLlEQU
 2ivXVxAvAyENmkYr6ZtIQ6AfTRAQRwKC2pZUTrmOXw79/CfqSFUL2PvJYXnSNNHgKU+IlL0RQ2+
 JmGOP9Z34RM4sZ6NlAB64FSs61/vt9p5aJp/bQOwdUfqEbBncgn7sdwnU9QQ2zB9DI/L+qI4qgZ
 DnH9g74mLH8eHoc3Plt3Pppo8xWIGW5HLr8gDo4+1JPvYVw52HGG/cNzTsHkMrnKxFsB/lR3mc1
 8jK6nVZjoMO1iacRhXw==
X-Proofpoint-GUID: vYDlRzBqlgxlpMbrSuj3e5yeh8yzavul
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

The MMSS clock controller drives clocks whose rate requires a matching
voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
core clock reaches 520 MHz for 4K decoding while CX is left wherever it
happens to be.

Make the MMSS clock controller a consumer of the CX rail, which also
makes its top-level GDSCs subdomains of CX so that performance states
requested by the multimedia devices reach the rail, and give the video
codec an operating-points-v2 table mapping its core clock rates to RPM
corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index a75347a2d4f8..f1050d528957 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -935,6 +935,10 @@ mmcc: clock-controller@8c0000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0x008c0000 0x40000>;
+
+			power-domains = <&rpmpd MSM8996_VDDCX>;
+			power-domain-names = "cx";
+
 			clocks = <&xo_board>,
 				 <&gcc GPLL0>,
 				 <&gcc GCC_MMSS_NOC_CFG_AHB_CLK>,
@@ -2425,8 +2429,33 @@ venus: video-codec@c00000 {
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


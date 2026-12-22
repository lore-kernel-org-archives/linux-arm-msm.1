Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943062;
	b=Hj8ba660iTvxbWKDFIj3zeObJzAhKTYwBHKDfqn76XE0gCcpzXH/cLEHZvcUkqmXkPE4
	 +h6pieVYnwVsq/XgY9gg3dLEeITWfsagSJL2qUGDK6YNz0t/B50jDlwjnMmjCbS+oJzez
	 dNkO2ROXVfuQ52imWbeZD34Jr6XS1fKarINhkE+G7p/WAyCOV1Qqz1yrlORahu/umH42n
	 ErX3Z//ReBy97dQTiynejJvzUbYMCraEFks5d7I6LmN4RQuxT9I5+bAS3ZKV2yc0wV2PA
	 AezaEXpC7rP1mq/XamkIl88VHP4958XZF5JRh4LRC0eDgffKfK04D3I3VO4fU549UZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=63xeTDSSkjIU2GOOXkcXsvzl31qY9nMgKpM8IgYmd/0=;
	b=itZwpdMxmLVEPbI0tHYkAhcmsJCZ1ORCBatT5U/at19LzMPtPfFmgXB6syoOiYRv97+m
	 zzOyuroDJl+5o9g8Rlfd0gLHm72IkemUJH8lqkURYt4jsPnIEdDuZAPi7tTi/c8PlucnX
	 KXWuUDbf605J/gfiWcTd8Dq8VWSTLelSYEpzJlAta9+uWN5T0URvhwvTPXJzp1Idt9TxH
	 nTdP3+aGBD3Fp+kpBa6Oef2Wk0u6WMrn5kmrnmkzg6rY9UjwPqF2+s9w0AyMBLAhg5vj+
	 IUmwzR+ejCcm8Ox5dmosGhVDadlowixEZZeYlAgDQ7OTQrAeNrqH3SH4mg9DJxEF2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSRmrPuB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsBsaTsN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCD1606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DCD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSRmrPuB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsBsaTsN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCa7lj472561
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=63xeTDSSkjIU2GOOXkcXsv
	zl31qY9nMgKpM8IgYmd/0=; b=YSRmrPuBn84y1W4V5cdb5uzZid8AI+h72hNOrZ
	HKKnXet7BtQXkzda+4d8c8kE326yZlncmZoja+1DssV+ymCTV+Vkca9wRyJxZinp
	dixSDuZp42534uCTEo5sGfgLj87fQOb6F1Zs5NMtnaeNeNJ6xHLcCTAujVoIp30c
	K24JN3Ihazg6llwaYvvRQdii4njUjiou37SiVx0L0rStxep+0b22zehrNRUUUIO2
	6KLso37N6SEqWtQJ7Z5STcceeSou7As2fXwGSMP+wRxo9guO7irvQVnoCYbTJt6S
	YFTuYkgDJTaX6AgR8CwybC3VK2qI9NI8P7ZBBMrImjOPn9Vw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dr9c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:37:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95306fbeb58so175979285a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797943061; x=1798547861; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=63xeTDSSkjIU2GOOXkcXsvzl31qY9nMgKpM8IgYmd/0=;
        b=FsBsaTsN6sMM2LbEA9q7wU8p0rHwTCuvu3/8WZHXTFdqfPkrxRSva5mzmFlzf+jYfI
         ZgnJpjckqdO+oDLtAEV88o5Oitwj7PZYuEFj7KtlXXajHRA/GwpvOAJ7qqK3RELSWXTr
         UZ5clL2TN4PLfdLqEjzUs+OmZxVUvgl43Ti+Jiyf0ls35m25IkBUIa+NTyhNJB/m5Wnq
         SIBOlYwbsidB2GVQIv37SG725S7hJ27mymDL/tnH7BU3OkvUY7mbA6ROHNPErm3bd6Y2
         rAxbT3Ol1/AxMWVmZ0liQl+G/CZpAsB23WzhGXvNPL5g9gl11DRkjf5YT4VioiWTWhhZ
         pyBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943061; x=1798547861;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=63xeTDSSkjIU2GOOXkcXsvzl31qY9nMgKpM8IgYmd/0=;
        b=sAYEuKGbsNo1uW4IkeKfiyHjee51PfrsKHx5ycweQjqag6Jsj161o979fMs6aga6Lx
         ET0/3hOVDY2b0w6jJlFpmaupFcnLBg9nfbjwzbezGyCFgTG5VJ0fFTz/seZwtZZfTDX/
         sGkiqyt9bZ5vLtRSsG27wPH4YOROVb5X0ArK4ZUHW8dIYxKISv+zfiyqY4aBAE6U35z+
         IvO8Zaj5KhuPiIwJSvS+078bLw6YLq3DZnFUcUhFe6d8KRnG+xm6hRnhxJLta+T666Tj
         CeRUCYV+xFC7vhRlZg0o4jVx+QiBk38W7GWPqX2Wq1yfLN5OITWYlZ77YDqWFTJ1LDi9
         +2YQ==
X-Gm-Message-State: AB4q+uG3fnjPiavLvGbU0Yan7moaB92uLkWVylUVqiEEvWRBhKBqXZS0
	q+o2f7PMHdt6W7hvi5OaWtonNpRGhGx4miOzqMJL4BzyGozw/EvTZDvcHJISMn4c4ZM5Zb3bYPC
	jYvu85Huo33GxWjX+9nwizPHg85pXaplfAh5VdQ7qhBAGWean2x9osypNAJbewiSOTzIK
X-Gm-Gg: AZFdTZfE7wvEWuq+N5lNM78pM5X23Sj1RWynBcQMYoF+D/Z7QGV4tU+T9D5rG7hxRAS
	MHlrX7JQN1hfpQ3Fz0UrhyAQmhde8cytB02zAiVUk6RoRk+dWX+1+2qL/lXyvXh72uKaRjeLXdW
	yhFhglR41YpL4gY2AoaezwcKFzhCcB/D4z5m2W6vVNi2bSDAOlwCl8yvjmPniZFk+Ctr/WbogD0
	B286VEyd+IZkYMAJy7+EFsut4DFECKZXeximOozz255LFbMOO3vf6puoIp9QPyUvAPHe4kHhllY
	tLkZOHYj0ZG1T+/l9TL6ZvUptuS5rOaQxs27w1zRydPGcbvMGq9zepeWBYSWJcJDDOXl0ChB/1r
	56EU7K25L3uwYFcU3qMyltfCNNfLUan38NzM29Onmre8F8G98yV3rwNUJeYyc6D0SCp6D/IAznE
	A415He4Ym6lBsudvo1IHu84EAjzxGqACJiYk/yGLKJIre0/974DBF2D/hnuTJ0kaItaaQ5r+Xc
X-Received: by 2002:a05:620a:40cf:b0:953:5ec2:583 with SMTP id af79cd13be357-9562b07b7f0mr321568985a.46.1797943060509;
        Tue, 22 Dec 2026 04:37:40 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:953:5ec2:583 with SMTP id af79cd13be357-9562b07b7f0mr321560185a.46.1797943059497;
        Tue, 22 Dec 2026 04:37:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5a7c285dcsm253072e87.65.2026.12.22.04.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:37:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:37:35 +0200
Subject: [PATCH] arm64: dts: qcom: sc8280xp: use the DISP1 clocks for the
 second MDSS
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
Message-Id: <20261222-sc8280-disp1-v1-1-98fa38d5b153@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA5vKmsC/yXMQQ5AMBBA0avIrDVpJyKNq4gF7WAsSjqIpHF3x
 fIt/k8gFJkEmiJBpJOF15BhygLc3IeJFPtsQI21QUQlzqLVyrNsRtl+sFU1OiSNkJMt0sjXt2u
 733IMC7n9fcB9P+WaLXxwAAAA
X-Change-ID: 20261222-sc8280-disp1-8ab844fc2e02
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Pengyu Luo <mitltlatltl@gmail.com>,
        Tianyu Gao <gty0622@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2811;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fMaK0xdjHrov2O4L9863mLilqSYOA1FG1Jt4hsQvFGw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm8Q/Qr0umakeoumFjG8eLgSxMVM3du1/GxYA
 7uy6lzPsXyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypvEAAKCRCLPIo+Aiko
 1crGB/sEBMZRn/o03cumV8odf9tdSMNwDpqN72PeMiGbub9KYbbrYr4wtakI0OSYuXvmhmRg3qK
 mN05L7anjz5YSGnKt90/5BsWBTy8RVTUxm9iRZmvviNF8OGuBz4CHnrHktKcL/iW8wDtWf03M6X
 iUdj+Ps/0h3ONsR/3Ppe0KkyAih+3vCEwFySOgaW3pSi5p0U6iebE8+juRv8wbFHSJ8h0nWcItm
 HQRZ1P3rM8zrlr5Mp/KAIuf0tAn3l+ssxeThEq2ZTDH5r4kQI3tvdhXpFQVKMPQgdFQUN6sd57w
 oZwvdVsUtfqhTAaE4JDPhwlysbi/vtJA4XYLHeQNPKHY5c04
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: unh_Uml1uy9vrXoVLh_c8oYENmCJpIbr
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a6f15 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=219yihRepV4s3D2uJXEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: unh_Uml1uy9vrXoVLh_c8oYENmCJpIbr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX5XQHZVtuh+KO
 9gtkajztTbzIPXDLCNEkWhZ8auUMKYA9vgL8/mlXYnxPSgyyq3oHGtwVYYplaO+gpVj+tm/rEPF
 fuI5FiUSIR928Qa59SGGdd325pn7N0M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfXxvnf5C2drHiv
 Iydi40Je/zWEmmxR6bXTeWBNPxvxiPCHDNzFSiE862O+1wvTcPqvfHaWPv22UEiOfGbqZ1qShFJ
 pW1CWAVEsXX36L5HZ9InVKmC5+ZhnDc8n+EKGtEjwycu7M9iekFAv06lyWih7Sg/Fz9Ij/C/Mpo
 7YWg9XoLvXRH9slYc16JP9URPPpBFLLR0f8FWcRJIr71VmHVT98Q1HeNA8muATDTFxjv41EWXKo
 yCV5JfeSbt8zKzlYXmroY2g35i0xo5pQRaHCFzQjRqz+7hJl4QBFOVosfRcuosglYsPoYvdyHEK
 QHTbephmROjI8EeEBIr3zHBU2tB1c7uzgqM34vFhAVuCfwA1F3DQarn/MYRnzb19fyIO6i+Yr8S
 g4oueni+U/WH1blJuj80gQ6FZPhb1cMGVM4Gcjzms+ea6C5vOY1qB05oCsG9BV3Y86e8M9p7+lx
 Rch4EgxlCPRJ7Q2RPPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034

The second MDSS, its display and DSI controllers and its clock
controller are described with the GCC bus clocks of the first MDSS,
although GCC provides a separate set for it. Nothing then requests the
AXI clocks that the second MDSS actually uses. Its offline rotator, for
one, does not complete a job unless GCC_DISP1_SF_AXI_CLK is running.

Use the GCC_DISP1 clocks for the second MDSS.

Fixes: 57d6ef683a15 ("arm64: dts: qcom: sc8280xp: Define some of the display blocks")
Fixes: 2f4c5dea9a28 ("arm64: dts: qcom: sc8280xp: Add dsi nodes on SC8280XP")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..aec3be8efdba 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -7511,7 +7511,7 @@ mdss1: display-subsystem@22000000 {
 			reg = <0 0x22000000 0 0x1000>;
 			reg-names = "mdss";
 
-			clocks = <&gcc GCC_DISP_AHB_CLK>,
+			clocks = <&gcc GCC_DISP1_AHB_CLK>,
 				 <&dispcc1 DISP_CC_MDSS_AHB_CLK>,
 				 <&dispcc1 DISP_CC_MDSS_MDP_CLK>;
 			clock-names = "iface",
@@ -7540,8 +7540,8 @@ mdss1_mdp: display-controller@22001000 {
 				      <0 0x220b0000 0 0x3000>;
 				reg-names = "mdp", "vbif";
 
-				clocks = <&gcc GCC_DISP_HF_AXI_CLK>,
-					 <&gcc GCC_DISP_SF_AXI_CLK>,
+				clocks = <&gcc GCC_DISP1_HF_AXI_CLK>,
+					 <&gcc GCC_DISP1_SF_AXI_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_AHB_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_MDP_LUT_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_MDP_CLK>,
@@ -7737,7 +7737,7 @@ mdss1_dsi0: dsi@22094000 {
 					 <&dispcc1 DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP1_HF_AXI_CLK>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
@@ -7819,7 +7819,7 @@ mdss1_dsi1: dsi@22096000 {
 					 <&dispcc1 DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc1 DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP1_HF_AXI_CLK>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
@@ -8162,7 +8162,7 @@ dispcc1: clock-controller@22100000 {
 			compatible = "qcom,sc8280xp-dispcc1";
 			reg = <0 0x22100000 0 0x20000>;
 
-			clocks = <&gcc GCC_DISP_AHB_CLK>,
+			clocks = <&gcc GCC_DISP1_AHB_CLK>,
 				 <&rpmhcc RPMH_CXO_CLK>,
 				 <0>,
 				 <&mdss1_dp0_phy 0>,

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261222-sc8280-disp1-8ab844fc2e02

Best regards,
--  
With best wishes
Dmitry


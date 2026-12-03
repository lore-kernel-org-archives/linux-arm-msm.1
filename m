Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273630;
	b=dVWR+SftKGmRbRNUX7OByNUhUII2t+z53QnysjyVPVdQ3GpybtbDlom8qsf08HEUyNKY
	 njzqjJv+rAQrerWjkkyPiHjqkJnhZQW6CYzIZjr+kUrAdCw5yM1ucxTXmo73gIMMvTJ+1
	 illZrr3JlrsjynyPw6u4ljyDZ3LVrPFKUm/EzmuJMWrG2c6UvUxIntBhQJs/N0vg/52bZ
	 Kgduc75Kzs8WQSbMaFAal3C7mtiwDU/9tIBqXlQczM8wrOWLgS34Vny4V3Nu9H/F0nA/e
	 vKdjzw5TfbHwPfZuL0kJPFNdGk2wWT6hAGHi9/LqRWhAVkdVkIT5t4NuGbOlmFWnF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273630;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fd0jxurE3HPPkHm1viZ9gMzEQ7Es2WBJfOTLf0sc+RY=;
	b=e1wsVogzuaiOmjvXwaasDUeA7Ef6yK8QdAb8wHNLmXc2OT063dpC473H0EphSDiLcsGv
	 ErZrxKicpKBhU6Y3V5vZHcVy7Rcq73kyipOfC8SNwaMbzHpb4+UL6h8qf3ql4cveyFps5
	 M+kz08ftQ+AvAvN3bQCNkJJ1cag8hxtFEKO5I+pfEXzq9XJvgegpgRUpUJfo7xz8dvp/3
	 ASi54YQGI8VsKa87RhoXmoYjeSaSD80dRhJXDk0OByNutR0Zr1aeGvuMMyN3Nao/P1lpY
	 RghoxGAq+/JJsscP97tIiIuYCnI2KORvXE8Orkiy9Ql+JFU0Ym8ppLS7ofGUUNAXvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ln9H2OBh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5HycPGG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EC7606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 04:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ln9H2OBh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5HycPGG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336JMX098613
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 04:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fd0jxurE3HPPkHm1viZ9gM
	zEQ7Es2WBJfOTLf0sc+RY=; b=ln9H2OBhxmC5ZjLcvZJzjGWf8csJWKFBYM8goV
	1n+KjYlTra/AfSfbduO/2ParX6Yhs2iqZbMdzT+jDqdExx3eRv1OY/eKw0lwCg+K
	l9ggA5DYo6ZV0/Ct6RylNCkG2bq1nEGf/LBz5P2CpOTKmbYu7aq1pnee9nAI4UDf
	piluVv8jAKo9mFMP1kfUNqTdbLjdjNevFPDSBzL5NnJVgW1vjjMH3QGt+bbpaCSV
	lGLMuDFBTMBpYhnTHG5kednYXmD5N16kM50kreGjVEQ+unMdl42BdJn50CuNlyFQ
	yjxaOZzucbkDt+ianMjCqGEPYNbLJftRlajt/Whv9XnCAQ1Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdrnhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:53:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so15782695eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 20:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796273627; x=1796878427; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fd0jxurE3HPPkHm1viZ9gMzEQ7Es2WBJfOTLf0sc+RY=;
        b=D5HycPGG+RivlK9tVjMqjYjCjXcU4PSt+UGt0kMijPrVgbp5vYncQlBMleX2CPZeJZ
         jYgIednbEcE/wRD045T6z4QG05y1KHkKJ5RcU7nc100yh8FkbRawHVxd6T/sDpcB2RpF
         DmQ5rMnA/582gCwUrZRRpuAaKwk1iH+Lp/wU20U4B60pspYy5LIfnAv86UtRJgnWmPv/
         7QZA6pGYclCp7mB4811WDu2o36IepP6sXCvJw3mSKKfg9zadR+27bsqNlg81lLAiX4eE
         Vyo0NFkmBNxzl9iA+xOKu+/+SB+j+OOezMqMvlPd4s181+VMEatKyHZQNGj30Yt78eLb
         4wdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273627; x=1796878427;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fd0jxurE3HPPkHm1viZ9gMzEQ7Es2WBJfOTLf0sc+RY=;
        b=JbapuflVgZHHoIVeYZF3sibPWzWhglqAiRdcXCHgTKl+MO3Eg0Gm6HQtaGqP6yoSfR
         ldWAu73RVGb95e4yKHB4abonIpZoSN/JqDrAkOigMgqJg8VoZ2EwXdJY1yO79y79fAWM
         up+F+od/QVszsLhR25k2+0qh6jgcnscOKM/K4zwk5N55raqy5hmlPQSWDkMBJy+eIDUF
         t2jOZIYG1s3/F86WZTJ/UFzQcf3ze6YtbKSPIK3s0xG8qvZhcLpG1tgkfVWX0QmJpldb
         TjNHMFLmaKIzpHe9Uokj+Hn1g3KA6wd1GFX7mRNDmwxzTmnzPqVlK1IRZuwMkltkmWgp
         tYkA==
X-Forwarded-Encrypted: i=1; AL+hErF7h2/ZN7tGxCe4PuzB4EoEOz2jBT9YuY1CTwrJDksp4ZgcIkPTfL6W1cbczfZOlYGQA753fMknYsRoYSLg@vger.kernel.org
X-Gm-Message-State: APuU4Z+ACBxXOYYH5npmSiBuk35InKNwrAvdFzreCulHMbAJdHOncH1j
	mPMR0Zmt/JRguovL1UIuonrEVR/S8m3WgRvdf2Mi5BYyLVDQVWc3t3eCyllPaI9LzS/yfnTFSvh
	WJiDkpygRETkRZJSE9yEuPhHKfiK7ICi9KraZEVHwPJZ5ALVCIDeTbNXmglRnKe6sEFhIH5VDRi
	Va
X-Gm-Gg: AZFdTZeaeT0/LWSW0oDZ2su7dwt9mpEwGb5KtJP4CV+ts5UO2T8NcNOPy4sz1PbxEjs
	BAnDpSe8pENJJF2W0LRvGdTrfhDfaZLxnylZu5zSW9JKd7MWaK+B5mmcFZjHztfKTDrQYhPzLs2
	9jx/VO4YgHRnwUJjD3ZtrLQxEt5I7yQrSzZCd29HoiXL7Pj4SB794N3dfL/sB4OOmcRgr3XN2tu
	+FnXQ9PRRMR+mfQRwglVvorSLwAsnF7PsEyxzO16ICzsvWY/fstOYJYwFSy9ZtlXv4YxtKM6Fuc
	FpODDtTe0X6k+fBxlhlautymbqyaNIGc4cTQbjuCwQlFYIBEgrQVSV72vqh8hymyLVC0cASCbdZ
	/92G6uARHH0xvNIbcJsds1yM9X3MPOooJED2S+QKbOqdhSsr5y+o6uedFNodWyto+OBUGo2WZ5c
	zgCPwt50CI3s4bk6DqaagNU5nWN/bGKJoV92LujAgn5Mppkl2lE394cUrDx4kOZV3yV4VI4S/Kt
	ikM+kNz504=
X-Received: by 2002:a05:7301:1a02:b0:376:b957:c08 with SMTP id 5a478bee46e88-3856fe5acd0mr40554489eec.9.1796273627051;
        Wed, 02 Dec 2026 20:53:47 -0800 (PST)
X-Received: by 2002:a05:7301:1a02:b0:376:b957:c08 with SMTP id 5a478bee46e88-3856fe5acd0mr40554462eec.9.1796273626540;
        Wed, 02 Dec 2026 20:53:46 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm109484216eec.19.2026.12.02.20.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:53:45 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 10:23:39 +0530
Subject: [PATCH] arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100 MHz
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
Message-Id: <20261203-ipq9650_pcie_rchng_rate-v1-1-c60642f2af98@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANL1EGsC/yXMQQ6CMBBA0auQWdtkWmijXsWQBssA46LWKRgTw
 t0tsHyL/1fIJEwZ7tUKQl/O/I4F+lJBmLo4kuK+GAwapw3WitPn5iz6FJi8hCmOXrqZlMXG9dh
 Yq68IpU5CA/+O86M9nZfni8K872Db/pESeb57AAAA
X-Change-ID: 20261203-ipq9650_pcie_rchng_rate-5046d0455180
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: r8KAX8TBBv3_JTzhxYYmt7Ya2Ru9YIMG
X-Proofpoint-GUID: r8KAX8TBBv3_JTzhxYYmt7Ya2Ru9YIMG
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b10f5dc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=MJ0A85dZqY9XjjfEj0UA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX+BlcODH2sKca
 M4/xqHSuEcz+d2NPCdELYO8k7o0sob5xnwlk37jUz+W/natRlh87nVK/mSzeZMTDSzi+ICy5+3E
 8tat6s4DVRGkQmIlBoClNe/PTfuMsqM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXwD9Dhcjavhs6
 ETqOF2Edtu4kwjte9uyctD1HitTB7wtJtkriYo9nQnMUfDlDLPHGqO/IS2WOmbx9ptKY6NjHs0e
 aeIBuHMQUKfkf3DWCHOPHiQXBOyWJxoGY4iHBIyrRuDEDZsquy/hTm5e7jPFLdxAj4Jj/+GQNLD
 EVDxdbkRUS+7wlv01RIPzyfVcUNgFAVDQtO8mj7TBFKvQU94tslB0KuUAgyb6eZdvikfAPw/j2N
 I1ZhCpJ9770SPXRitcucsnNrR6SULWmD8XWbIDUEnQY53Xv05mxjQtX4ikMggsgK4hnqS9BXVQ4
 dya0Se9SY6/IoiDMiGHqlhcaKYqjI0v7ERHtO6NEFe+fvL0iXzRNSq05thBhdnL4IR5Q91nh9Q4
 p+rIzfJyD2H3F7afYQOs9akqk6BvnG2Zqh9HJQyIqYDeY+y87Fp38iqlR0FD7HA9ikX2dn5fsYg
 nxLQIo5hRudTXtlrrBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030019

PCIe RCHNG clock runs at 24 MHz instead of the expected 100 MHz.
Sometimes the PCIe link becomes unstable due to this mismatch.
Fix it by setting the rate to 100 MHz to align with the frequency plan.

Fixes: d6aeb78f093f ("arm64: dts: qcom: ipq9650: add the PCIe support")
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Bjorn,

Commit d6aeb78f093f landed in v7.4-rc1, so can this be picked up as a
fix for v7.4?
---
 arch/arm64/boot/dts/qcom/ipq9650.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq9650.dtsi b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
index 9ace638e43e2..59993621b86e 100644
--- a/arch/arm64/boot/dts/qcom/ipq9650.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq9650.dtsi
@@ -591,6 +591,9 @@ pcie3: pcie@30000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE3_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE3_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE3_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE3_AXI_S_STICKY_RESET>,
@@ -691,6 +694,9 @@ pcie2: pcie@40000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE2_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE2_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE2_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE2_AXI_S_STICKY_RESET>,
@@ -791,6 +797,9 @@ pcie1: pcie@50000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE1_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE1_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE1_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE1_AXI_S_STICKY_RESET>,
@@ -891,6 +900,9 @@ pcie4: pcie@60000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE4_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE4_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE4_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE4_AXI_S_STICKY_RESET>,
@@ -991,6 +1003,9 @@ pcie0: pcie@70000000 {
 				      "ahb",
 				      "aux";
 
+			assigned-clocks = <&gcc GCC_PCIE0_RCHNG_CLK>;
+			assigned-clock-rates = <100000000>;
+
 			resets = <&gcc GCC_PCIE0_PIPE_CLK_ARES>,
 				 <&gcc GCC_PCIE0_CORE_STICKY_RESET>,
 				 <&gcc GCC_PCIE0_AXI_S_STICKY_RESET>,

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-ipq9650_pcie_rchng_rate-5046d0455180

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>


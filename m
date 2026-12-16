Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448569;
	b=VNm01Nhtr1GH+b8DO6GFu/BECXBKwZzeYS4d452xCZN2qYhK9aWdHcQG3Xk9fuPE53kl
	 HIl0cDk5bjaUh/k00ZGs8NlT96c55EVLHSMpwdroQSNDp4ts+iVFuq5XvFkklL5H7kCja
	 /fK70CFNmbg+Y0ziLRYjyC4TUhsSWsikRqEI7FA1nKqtyOFQLhxUDF/azvdByxTfWX3Ho
	 nSrfR0hPSHoEEdPWiWxMBddxU/glvw/zYT3enXFdxSUT/mKnjQNAIywCJXrOdZANvsAI9
	 wipi6pC/TnB6Wdd8q2+yjp7cJN3c/GVDz6pO9WQkY5HBZyMEozjwcQ/pAwSZr5XtELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
	b=UEADXdYPTF/GtCRQnskSBadSTOFA6Oo88vEVTjmI9Zmb8eN2p3C2IcjY3pPJ+Bc6Poum
	 STl91FCbJSOqvqnc3X6sjgwfEouqy5fTcn5vz8/BBm8p8mnVTEYB+CILQIq0kGHXZRUsK
	 W2rOCr8eRkHSBGyFRXvHYfndIl/I2BtuGkULdbWJ/Yv6CTXdVFU5cXytgsNff5S+xumn/
	 Siizz6GgS9zp2CB1UHCbej+/hLy7tTQbr26Jv7DTAkkRgzQGbMGx/8yC5/d73vXVfRD7o
	 ADTvzRfJsAajsjr3+TZ+NPQbEImO/AcRm9qxklcDhDu0Kdk5xwOitD6eAYI33ajflRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LP5MVx1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfafgzUc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF52606A698
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF52606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LP5MVx1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfafgzUc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFowEr667541
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:16:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=; b=LP5MVx1MvMXDiR4Q
	6BumAqe+qWEqaz51Ax1KUIOefJPh2F1N6geF8e/j5Ppb8Lb5Lo2h6PiL9PeDBQlE
	jvfSm9P4aBF3O2TAVLZufXpIO841KS0+BkcmzIQO56RxT1fBp0P8P/v4vSMYKvmO
	6wAAKiL1AZv4NiwVH80Ver2F5521gB3c4PChcOplFijCgy/PTokt3SlK+3MG7Tse
	3POLHYvS0HZOrcujqdd/K1jwQ6cgJZOatwZs34gowzF+1/IUUzixk1s8TRcNFeZ/
	CBpEHgDEkRnDmfPD8dn42pwpWW8Y3MwUgB8eY6I9JHb6PfYfYsYn0OPa4yoruRFz
	+Qf0Uw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscst492-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:16:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a46308c8bso160657eec.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448567; x=1798053367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
        b=IfafgzUcvdZGMtby81qhlqClXQZ0PycgEl2XlbEstf/FBIXK7g4P8jq+yMr+fQarRd
         xHwFtR17V7iqDnIlcOEcWRhYo2nZeoECwujEQ2SeGRM0PeDPxeYXBRAU/Y4MGNJ1PhVy
         V0oZKSm5LWBCptwArGIIP6VOVKAQyjWZFnZlP/Of1apZDg/Uy1+KstbSKwR9t+QMUEDO
         AemY9Hnu+o4oF/wjnzVX6zicZIa5robVGBYQ4Cx4VzMkh+3vn9JNeRStdV8XodRH+iL4
         nDZMRoTiOWU2ZeKICbnqBkNKNUADla4Yn9P5NDE04uHZy0ciRs3Uj8Y1TkJRQrWu7wYW
         +dvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448567; x=1798053367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
        b=bmXtvVM4I4OfDPfULLAttipYrPhXRav/oDQMnws2u40SYdaMQNH3lSeLm2e+wh2XVP
         DR39/HI/JKuTv+Yv77PQEePj8hh7cOO3kZM91wr+C6Ip4utDloMXiu42Gk+/YDXSZ4lh
         kuI09mvHCp9EAcskC+iHjhRHef1QtTkNHRvUCbcCQ6Ov1tpKQR9WlDI7MzKa4FDKBCCd
         JBVtVWdz58itfqM8JVc3US+pQejG3xxzGhyYmU2j5xgPgNKivWNDxfQu5hgtZLTkjKwT
         VWRohrA9an5Ws7rItY/v7ZBeRv9LVDaii1gd58MNZo2A0BSMd7wbIYw2GdyssieFjt14
         CtMQ==
X-Forwarded-Encrypted: i=1; AL+hErFw5fb54dtwYdnpR6bxk0VgjKso9iX3rzl7JO0BQ2r6tJhgsnjDvxsbUr7jXXuiAgmSJwW24wqnfF7uceIe@vger.kernel.org
X-Gm-Message-State: AB4q+uGpOm7BP1yWncZv78kx6g3HWIzPHKxidkrSOD7Ax2y3d6iVlUqi
	sQCpBxeNX7OfPq3LCPXRUvghkluL44AoR20jX6TUaiTHP6YyTfNuB/mUwEjV7CKOcDY2O/xz+UU
	qz1+ylHNcy5eMSsBGPRxDns+rpGxEx+6oMIYP2EqWd9OZ9o6W3MSyUtZqB21XJzVzslmL
X-Gm-Gg: AZFdTZdhX/rs9u02Snmh2xbW8TiIDIdZrmX4NCoNjEnyEIcHzMlzxFo0Wa+3QsQmVWg
	87BoKwcHcJ+tys4CVXsWHZy+8h1Tva+mrYSP+KgH/b/cLk4rzhnWv86Ca15lmTuMqFtTHGdisH4
	SY9jLXVUjFpCoh5rgyWfIlhZb/Lsppc4dQyp8BAJ5ycdyJTPH6IM34lSalV3E92UC3/9Kv3zDu5
	Fd48VmOTykHFCHN67sR24J7QVwQ45xhACUAiNFApBB9eG7F9gsWbzlrdLy6nzXJufEjWswjGooe
	b7BpvMOfcA+QS0TMmz0j+nSp3Bzr5YEOOpzyIlE4B247Qgcidd0B441nPip6CSbhSjuhwoI/6os
	tgYQpXtePb2KENvj2u+V5Vqx5c3/e+ZIlHMDpE4lHCEa8qiUCKQS8jDz399/XKHIUytOV3ved/2
	ADA0IImxF4kcgAQ/lI0RiA4L5t/l8mR3QoWvA8LeC8LmvQ
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr4684796eec.2.1797448566452;
        Wed, 16 Dec 2026 11:16:06 -0800 (PST)
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr4684757eec.2.1797448565855;
        Wed, 16 Dec 2026 11:16:05 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:05 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:58 -0800
Subject: [PATCH v5 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261216-mahua_iris_enable-v5-3-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=2815;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=WAvi2o9JhG9cfYplv4+YwGiz4CngvSlgLFN7K+GoQQU=;
 b=V7hcdQ/DY4w64aVO2XQozKQHgr7s+ARQjWtvZNdNFOhkar5JUNMornWSjQkueUq+opBCqm8UD
 7b8EMwfOq79DItGHRJblF5/1MJ9yF6lVhcQ+UIlONI1omRMT1OmSgNL
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22e377 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: EfB-qZx27PnIYBNI1IQmK2szU_Hfkeov
X-Proofpoint-ORIG-GUID: EfB-qZx27PnIYBNI1IQmK2szU_Hfkeov
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX5zDg9yIwu7nO
 eai6sSqcHnZXke1QDvJ6ZjaKk3+z+hmVd5scThaIBL8gb7kCxnMcXTdRd/nuGp67T3Xr7lquIu/
 4mplTapGewMB/MFdazrzHgtw3fsRlitVl0mN+12FbL73UEiVoaPbkbUWvpIIQMQ5r45SD6ktuvk
 89kPDHSafGVXlM5AVXzrCCQGAEWVFPDMi8uJiwAQ1X6LqnuCOPfNMGs1aESjM7bOqTezeRD+E+D
 RH3/yF0xnQs/fbzw9soOCXWj5PCFYTVUQc4vghj5Bu6uJC4NqEkBx5APIOSrKPg7zmVZf5i4DWQ
 gaHxDAsrUiaQwCRzNNmbSN3/fs25fBgOhMugYEuDUHTUB/HoMbx+zmQj9qhjoUwB1LDIaH5J/8Y
 e446MBKRdhy5d8ldaS+izbxbz4Gbf0/OE3ljsiXZ6gSuxx9YEUG+egpzLOdDeKacfTtZjzRyTxB
 +z+OvXP+/NDoqTYkI+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX7mbxS+60Sl9r
 cwvurPlhTpmwfa5GnQg/Cl8q1vWWhJbTOHmkz6VulJtxm3DkJRyCfgWZTP2boQEQG9R9xjrCtWB
 LNg6sNbzChX/juUev3ALk+HIZQ0yGAk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 76 +++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..cb42db4160e1fdd7b7de5eb6c975b0f0e9322721 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,82 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

